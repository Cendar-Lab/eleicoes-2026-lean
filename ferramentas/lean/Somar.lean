import Eleicoes2026.Nucleo.Secoes

/-!
# Conferência das seções (`lake exe somar`)

`somar <rotulo> <CD_CARGO[,CD_CARGO...]> <votacao_candidato_munzona.csv> <detalhe_votacao_munzona.csv> < votacao_secao.csv`

Os três CSVs do TSE já convertidos para UTF-8. O programa:

1. soma `QT_VOTOS_NOMINAIS` de `votacao_candidato_munzona` por (cargo, turno, município, zona, candidato);
2. soma `QT_VOTOS` de `votacao_secao` por (cargo, turno, município, zona, votável);
3. compara as duas tabelas;
4. soma, por cargo e turno, os votos de seção em branco (votável 95), nulos (96) e dados a votável que não está em
   `votacao_candidato_munzona`, e compara com `QT_VOTOS_BRANCOS`, `QT_VOTOS_NULOS` e `QT_VOTOS_NULOS_TECNICOS`
   de `detalhe_votacao_munzona`;
5. escreve uma linha de resumo na saída padrão.

As duas somas usam `Eleicoes2026.acumular`, cuja correção está provada em `Eleicoes2026.Nucleo.Secoes`.
Sai com código 1 se houver qualquer divergência.
-/

open Eleicoes2026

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

/-- Contagens da leitura de `votacao_candidato_munzona`. -/
structure Destinacao where
  linhas : Nat := 0
  validosIguais : Nat := 0
  validosZero : Nat := 0
  votosSemValidade : Nat := 0
  outros : Nat := 0

def lerMunzona (caminho : String) (cargos : List String) : IO (Tabela × Destinacao) := do
  let h ← IO.FS.Handle.mk caminho .read
  let cabecalho := dividir (← h.getLine)
  let iCargo ← indice cabecalho "CD_CARGO"
  let iTurno ← indice cabecalho "NR_TURNO"
  let iMunicipio ← indice cabecalho "CD_MUNICIPIO"
  let iZona ← indice cabecalho "NR_ZONA"
  let iNumero ← indice cabecalho "NR_CANDIDATO"
  let iNominais ← indice cabecalho "QT_VOTOS_NOMINAIS"
  let iValidos ← indice cabecalho "QT_VOTOS_NOMINAIS_VALIDOS"
  let colunas := cabecalho.size
  let mut t : Tabela := {}
  let mut d : Destinacao := {}
  let mut linha := 1
  repeat
    let texto ← h.getLine
    if texto.isEmpty then break
    linha := linha + 1
    let campos := dividir texto
    if campos.size != colunas then
      falhar s!"{caminho}, linha {linha}: {campos.size} campos, esperados {colunas}"
    if cargos.contains campos[iCargo]! then
      let chave : ChaveZona :=
        (← numero campos iCargo linha, ← numero campos iTurno linha, ← numero campos iMunicipio linha,
         ← numero campos iZona linha, ← numero campos iNumero linha)
      let nominais ← numero campos iNominais linha
      let validos ← numero campos iValidos linha
      t := acumular t { chave, votos := nominais }
      d := { d with linhas := d.linhas + 1 }
      if validos == nominais then
        d := { d with validosIguais := d.validosIguais + 1 }
      else if validos == 0 then
        d := { d with validosZero := d.validosZero + 1, votosSemValidade := d.votosSemValidade + nominais }
      else
        d := { d with outros := d.outros + 1 }
  return (t, d)

def lerSecoes (cargos : List String) : IO (Tabela × Nat) := do
  let h ← IO.getStdin
  let cabecalho := dividir (← h.getLine)
  let iCargo ← indice cabecalho "CD_CARGO"
  let iTurno ← indice cabecalho "NR_TURNO"
  let iMunicipio ← indice cabecalho "CD_MUNICIPIO"
  let iZona ← indice cabecalho "NR_ZONA"
  let iNumero ← indice cabecalho "NR_VOTAVEL"
  let iVotos ← indice cabecalho "QT_VOTOS"
  let colunas := cabecalho.size
  let mut t : Tabela := {}
  let mut lidas := 0
  let mut linha := 1
  repeat
    let texto ← h.getLine
    if texto.isEmpty then break
    linha := linha + 1
    let campos := dividir texto
    if campos.size != colunas then
      falhar s!"seções, linha {linha}: {campos.size} campos, esperados {colunas}"
    if cargos.contains campos[iCargo]! then
      let chave : ChaveZona :=
        (← numero campos iCargo linha, ← numero campos iTurno linha, ← numero campos iMunicipio linha,
         ← numero campos iZona linha, ← numero campos iNumero linha)
      t := acumular t { chave, votos := ← numero campos iVotos linha }
      lidas := lidas + 1
  return (t, lidas)

/-- Soma brancos (tipo 95), nulos (96) e nulos técnicos (97) de `detalhe_votacao_munzona` por cargo e turno.
A chave usa município e zona zerados. -/
def lerDetalhe (caminho : String) (cargos : List String) : IO Tabela := do
  let h ← IO.FS.Handle.mk caminho .read
  let cabecalho := dividir (← h.getLine)
  let iCargo ← indice cabecalho "CD_CARGO"
  let iTurno ← indice cabecalho "NR_TURNO"
  let iBrancos ← indice cabecalho "QT_VOTOS_BRANCOS"
  let iNulos ← indice cabecalho "QT_VOTOS_NULOS"
  let iTecnicos ← indice cabecalho "QT_VOTOS_NULOS_TECNICOS"
  let colunas := cabecalho.size
  let mut t : Tabela := {}
  let mut linha := 1
  repeat
    let texto ← h.getLine
    if texto.isEmpty then break
    linha := linha + 1
    let campos := dividir texto
    if campos.size != colunas then
      falhar s!"{caminho}, linha {linha}: {campos.size} campos, esperados {colunas}"
    if cargos.contains campos[iCargo]! then
      let cargo ← numero campos iCargo linha
      let turno ← numero campos iTurno linha
      t := acumular t { chave := (cargo, turno, 0, 0, 95), votos := ← numero campos iBrancos linha }
      t := acumular t { chave := (cargo, turno, 0, 0, 96), votos := ← numero campos iNulos linha }
      t := acumular t { chave := (cargo, turno, 0, 0, 97), votos := ← numero campos iTecnicos linha }
  return t

def cabecalhoResumo : String :=
  "ROTULO\tLINHAS_SECAO\tCHAVES_MUNZONA\tVOTOS_NOMINAIS_MUNZONA\tCHAVES_IGUAIS\tCHAVES_DIVERGENTES\t" ++
  "CHAVES_SO_NAS_SECOES\tVOTOS_SO_NAS_SECOES\tVOTOS_BRANCOS\tVOTOS_NULOS\t" ++
  "LINHAS_MUNZONA\tLINHAS_VALIDOS_IGUAIS\tLINHAS_VALIDOS_ZERO\tVOTOS_NOMINAIS_NAO_VALIDOS\tLINHAS_OUTRA_DESTINACAO\t" ++
  "TOTAIS_DETALHE_IGUAIS\tTOTAIS_DETALHE_DIVERGENTES"

def main (args : List String) : IO UInt32 := do
  match args with
  | ["cabecalho"] => IO.println cabecalhoResumo; pure 0
  | [rotulo, cargos, munzona, detalhe] =>
    let lista := cargos.splitOn ","
    let (esperado, d) ← lerMunzona munzona lista
    let (somado, lidas) ← lerSecoes lista
    let oficial ← lerDetalhe detalhe lista
    let mut iguais := 0
    let mut divergentes := 0
    let mut votosEsperados := 0
    for (k, v) in esperado do
      votosEsperados := votosEsperados + v
      let s := somado.getD k 0
      if s == v then
        iguais := iguais + 1
      else
        divergentes := divergentes + 1
        if divergentes ≤ 20 then
          IO.eprintln s!"{rotulo}: divergência em {k}: munzona {v}, seções {s}"
    let mut soSecoes := 0
    let mut votosSoSecoes := 0
    let mut brancos := 0
    let mut nulos := 0
    let mut porTipo : Tabela := {}
    for (k, v) in somado do
      if !esperado.contains k then
        let votavel := k.2.2.2.2
        if votavel == 95 then
          brancos := brancos + v
          porTipo := acumular porTipo { chave := (k.1, k.2.1, 0, 0, 95), votos := v }
        else if votavel == 96 then
          nulos := nulos + v
          porTipo := acumular porTipo { chave := (k.1, k.2.1, 0, 0, 96), votos := v }
        else
          porTipo := acumular porTipo { chave := (k.1, k.2.1, 0, 0, 97), votos := v }
          soSecoes := soSecoes + 1
          votosSoSecoes := votosSoSecoes + v
    let mut detalheIguais := 0
    let mut detalheDivergentes := 0
    for (k, v) in oficial do
      if porTipo.getD k 0 == v then
        detalheIguais := detalheIguais + 1
      else
        detalheDivergentes := detalheDivergentes + 1
        IO.eprintln s!"{rotulo}: total {k} diverge: detalhe {v}, seções {porTipo.getD k 0}"
    for (k, v) in porTipo do
      if !oficial.contains k && v != 0 then
        detalheDivergentes := detalheDivergentes + 1
        IO.eprintln s!"{rotulo}: total {k} só nas seções: {v}"
    IO.println (s!"{rotulo}\t{lidas}\t{esperado.size}\t{votosEsperados}\t{iguais}\t{divergentes}\t" ++
      s!"{soSecoes}\t{votosSoSecoes}\t{brancos}\t{nulos}\t" ++
      s!"{d.linhas}\t{d.validosIguais}\t{d.validosZero}\t{d.votosSemValidade}\t{d.outros}\t" ++
      s!"{detalheIguais}\t{detalheDivergentes}")
    pure (if divergentes == 0 && d.outros == 0 && detalheDivergentes == 0 then 0 else 1)
  | _ =>
    IO.eprintln "uso: somar <rotulo> <CD_CARGO[,...]> <votacao_candidato_munzona.csv> <detalhe_votacao_munzona.csv> < votacao_secao.csv"
    IO.eprintln "     somar cabecalho"
    pure 2
