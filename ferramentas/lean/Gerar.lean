import Std.Data.HashMap

/-!
# Gerador de dados (`lake exe gerar`)

* `gerar tsv <CD_CARGO[,CD_CARGO...]>`: lê da entrada padrão um CSV `votacao_candidato_munzona` do TSE, já
  convertido para UTF-8, e escreve uma tabela por (cargo, unidade eleitoral, turno, candidato): soma dos votos
  nominais, soma dos votos nominais válidos e situação de totalização.
* `gerar lean <Sufixo> <tabela.tsv> <CD_CARGO> <SG_UE>`: escreve o módulo `Eleicoes2026.Dados.<Sufixo>` com as
  linhas do cargo e da unidade eleitoral pedidos.

O gerador não faz parte da base de confiança das provas: o que ele escreve é conferido pelo kernel contra a regra,
e o CI regenera tudo a partir dos arquivos travados por SHA-256 e compara byte a byte.
-/

open Std

/-- Divide uma linha de CSV do TSE (separador `;`, campos de texto entre aspas). -/
def dividir (linha : String) : Array String := Id.run do
  let mut campos : Array String := #[]
  let mut atual : String := ""
  let mut aspas := false
  for c in linha.toList do
    if c == '"' then
      aspas := !aspas
    else if c == ';' && !aspas then
      campos := campos.push atual
      atual := ""
    else if c == '\n' || c == '\r' then
      pure ()
    else
      atual := atual.push c
  return campos.push atual

structure Registro where
  nome : String
  nominais : Nat
  validos : Nat
  situacao : String

structure Chave where
  cargo : Nat
  ue : String
  turno : Nat
  numero : Nat
  deriving BEq, Hashable

def Chave.menor (a b : Chave) : Bool :=
  if a.cargo != b.cargo then a.cargo < b.cargo
  else if a.ue != b.ue then a.ue < b.ue
  else if a.turno != b.turno then a.turno < b.turno
  else a.numero < b.numero

def falhar {α : Type} (msg : String) : IO α :=
  throw (IO.userError msg)

def indice (cabecalho : Array String) (coluna : String) : IO Nat :=
  match cabecalho.findIdx? (· == coluna) with
  | some i => pure i
  | none => falhar s!"coluna ausente no CSV: {coluna}"

def numero (campos : Array String) (i : Nat) (linha : Nat) : IO Nat :=
  match (campos[i]!).toNat? with
  | some n => pure n
  | none => falhar s!"linha {linha}: valor não numérico na coluna {i}: {campos[i]!}"

def modoTsv (cargos : List String) : IO Unit := do
  let entrada ← IO.getStdin
  let saida ← IO.getStdout
  let cabecalho := dividir (← entrada.getLine)
  let iUe ← indice cabecalho "SG_UE"
  let iTurno ← indice cabecalho "NR_TURNO"
  let iCargo ← indice cabecalho "CD_CARGO"
  let iNumero ← indice cabecalho "NR_CANDIDATO"
  let iNome ← indice cabecalho "NM_URNA_CANDIDATO"
  let iNominais ← indice cabecalho "QT_VOTOS_NOMINAIS"
  let iValidos ← indice cabecalho "QT_VOTOS_NOMINAIS_VALIDOS"
  let iSituacao ← indice cabecalho "DS_SIT_TOT_TURNO"
  let colunas := cabecalho.size
  let mut mapa : HashMap Chave Registro := {}
  let mut linha := 1
  repeat
    let texto ← entrada.getLine
    if texto.isEmpty then break
    linha := linha + 1
    let campos := dividir texto
    if campos.size != colunas then
      falhar s!"linha {linha}: {campos.size} campos, esperados {colunas}"
    if cargos.contains campos[iCargo]! then
      let chave : Chave :=
        { cargo := ← numero campos iCargo linha, ue := campos[iUe]!, turno := ← numero campos iTurno linha,
          numero := ← numero campos iNumero linha }
      let nominais ← numero campos iNominais linha
      let validos ← numero campos iValidos linha
      let situacao := campos[iSituacao]!
      match mapa[chave]? with
      | none =>
        mapa := mapa.insert chave { nome := campos[iNome]!, nominais, validos, situacao }
      | some r =>
        if r.situacao != situacao then
          falhar s!"linha {linha}: situação divergente para o candidato {chave.numero} em {chave.ue}"
        mapa := mapa.insert chave { r with nominais := r.nominais + nominais, validos := r.validos + validos }
  let ordenado := mapa.toArray.qsort fun a b => a.1.menor b.1
  saida.putStrLn
    "CD_CARGO\tSG_UE\tNR_TURNO\tNR_CANDIDATO\tNM_URNA_CANDIDATO\tQT_VOTOS_NOMINAIS\tQT_VOTOS_NOMINAIS_VALIDOS\tDS_SIT_TOT_TURNO"
  for (c, r) in ordenado do
    saida.putStrLn s!"{c.cargo}\t{c.ue}\t{c.turno}\t{c.numero}\t{r.nome}\t{r.nominais}\t{r.validos}\t{r.situacao}"

def situacaoLean (s : String) : IO String :=
  if s == "ELEITO" then pure ".eleito"
  else if s == "2º TURNO" then pure ".segundoTurno"
  else if s == "NÃO ELEITO" then pure ".naoEleito"
  else falhar s!"situação de totalização não prevista para cargo majoritário: {s}"

def modoLean (sufixo tabela cargo ue : String) : IO Unit := do
  let saida ← IO.getStdout
  let linhas := (← IO.FS.lines tabela).toList.drop 1
  let mut turnos : Array (Nat × Array String) := #[]
  for l in linhas do
    let campos := (l.splitOn "\t").toArray
    if campos.size != 8 then
      falhar s!"linha de tabela com {campos.size} campos: {l}"
    if campos[0]! == cargo && campos[1]! == ue then
      let some turno := (campos[2]!).toNat? | falhar s!"turno inválido: {l}"
      let some num := (campos[3]!).toNat? | falhar s!"número inválido: {l}"
      let some votos := (campos[6]!).toNat? | falhar s!"votos inválidos: {l}"
      let sit ← situacaoLean campos[7]!
      let item := s!"⟨{num}, {votos}, {sit}⟩"
      match turnos.findIdx? (·.1 == turno) with
      | some i => turnos := turnos.modify i fun (t, itens) => (t, itens.push item)
      | none => turnos := turnos.push (turno, #[item])
  if !(turnos.any (·.1 == 1)) then
    falhar s!"nenhuma linha de 1º turno para o cargo {cargo} em {ue} na tabela {tabela}"
  saida.putStrLn "import Eleicoes2026.Nucleo.Conferencia"
  saida.putStrLn ""
  saida.putStrLn "/-!"
  saida.putStrLn s!"GERADO por `lake exe gerar lean {sufixo} {tabela} {cargo} {ue}`. Não edite à mão."
  saida.putStrLn "Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE."
  saida.putStrLn "-/"
  saida.putStrLn ""
  saida.putStrLn s!"namespace Eleicoes2026.Dados.{sufixo}"
  for (turno, itens) in turnos do
    saida.putStrLn ""
    saida.putStrLn s!"/-- {turno}º turno, unidade eleitoral {ue}. -/"
    saida.putStrLn s!"def turno{turno} : List Declarado := ["
    saida.putStrLn ("  " ++ ",\n  ".intercalate itens.toList)
    saida.putStrLn "]"
  saida.putStrLn ""
  saida.putStrLn "/-- Segundo turno, se houve. -/"
  if turnos.any (·.1 == 2) then
    saida.putStrLn "def segundoTurno : Option (List Declarado) := some turno2"
  else
    saida.putStrLn "def segundoTurno : Option (List Declarado) := none"
  saida.putStrLn ""
  saida.putStrLn s!"end Eleicoes2026.Dados.{sufixo}"

def main (args : List String) : IO UInt32 := do
  match args with
  | ["tsv", cargos] => modoTsv (cargos.splitOn ","); pure 0
  | ["lean", sufixo, tabela, cargo, ue] => modoLean sufixo tabela cargo ue; pure 0
  | _ =>
    IO.eprintln "uso: gerar tsv <CD_CARGO[,CD_CARGO...]> < votacao_candidato_munzona.csv (UTF-8)"
    IO.eprintln "     gerar lean <Sufixo> <tabela.tsv> <CD_CARGO> <SG_UE>"
    pure 2
