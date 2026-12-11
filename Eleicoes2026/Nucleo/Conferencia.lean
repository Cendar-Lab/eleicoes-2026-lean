import Eleicoes2026.Nucleo.Majoritario

/-!
# Conferência entre a regra e a situação declarada pelo TSE

Cada linha de dados traz o número do candidato, seus votos nominais válidos e a situação de totalização que o TSE
publicou (`DS_SIT_TOT_TURNO`). As proposições abaixo dizem que essa situação é exatamente a que a regra majoritária
determina. Todas são decidíveis: para os dados de 2026, o kernel do Lean as confere por cálculo.
-/

namespace Eleicoes2026

/-- Situação de totalização publicada pelo TSE para um candidato a cargo majoritário. -/
inductive Situacao where
  | eleito
  | segundoTurno
  | naoEleito
  deriving DecidableEq, Repr

/-- Linha de dados: candidato, votos nominais válidos e situação declarada pelo TSE. -/
structure Declarado where
  numero : Nat
  votos : Nat
  situacao : Situacao
  deriving DecidableEq, Repr

/-- Votações de uma lista de linhas de dados. -/
def votacoes (l : List Declarado) : List Votacao :=
  l.map fun d => ⟨d.numero, d.votos⟩

/-- Números dos candidatos, na ordem dos dados. -/
def numeros (l : List Declarado) : List Nat :=
  l.map fun d => d.numero

/-- O TSE declarou eleito exatamente o candidato que tem a maioria absoluta dos votos válidos, e ninguém foi
declarado para segundo turno. -/
def ConfereEleitoPorMaioria (l : List Declarado) : Prop :=
  (numeros l).Nodup ∧
  ∃ c, c ∈ votacoes l ∧ MaioriaAbsoluta (votacoes l) c ∧
    ∀ d, d ∈ l → (d.situacao = .eleito ↔ d.numero = c.numero) ∧ d.situacao ≠ .segundoTurno

/-- Ninguém teve a maioria absoluta, e o TSE declarou para o segundo turno exatamente os dois mais votados. -/
def ConfereSegundoTurno (l : List Declarado) : Prop :=
  (numeros l).Nodup ∧
  ∃ a, a ∈ votacoes l ∧ ∃ b, b ∈ votacoes l ∧ VaoAoSegundoTurno (votacoes l) a b ∧
    ∀ d, d ∈ l →
      (d.situacao = .segundoTurno ↔ (d.numero = a.numero ∨ d.numero = b.numero)) ∧ d.situacao ≠ .eleito

/-- O TSE declarou eleitos exatamente os dois mais votados (duas vagas de senador). -/
def ConfereDoisEleitos (l : List Declarado) : Prop :=
  (numeros l).Nodup ∧
  ∃ a, a ∈ votacoes l ∧ ∃ b, b ∈ votacoes l ∧ DoisMaisVotados (votacoes l) a b ∧
    ∀ d, d ∈ l →
      (d.situacao = .eleito ↔ (d.numero = a.numero ∨ d.numero = b.numero)) ∧ d.situacao ≠ .segundoTurno

/-- Os candidatos do segundo turno são exatamente os declarados para ele no primeiro. -/
def MesmosCandidatos (primeiro segundo : List Declarado) : Prop :=
  (∀ d, d ∈ primeiro → (d.situacao = .segundoTurno ↔ d.numero ∈ numeros segundo)) ∧
  ∀ n, n ∈ numeros segundo → n ∈ numeros primeiro

/-- Resultado completo de uma eleição para presidente ou governador. Sem segundo turno, o eleito teve a maioria
absoluta no primeiro. Com segundo turno, ninguém a teve no primeiro, os dois mais votados foram ao segundo, e o
eleito teve a maioria dos votos válidos do segundo. -/
def ConfereMajoritario (primeiro : List Declarado) : Option (List Declarado) → Prop
  | none => ConfereEleitoPorMaioria primeiro
  | some segundo =>
    ConfereSegundoTurno primeiro ∧ MesmosCandidatos primeiro segundo ∧ ConfereEleitoPorMaioria segundo

instance (l : List Declarado) : Decidable (ConfereEleitoPorMaioria l) := by
  unfold ConfereEleitoPorMaioria; exact inferInstance

instance (l : List Declarado) : Decidable (ConfereSegundoTurno l) := by
  unfold ConfereSegundoTurno; exact inferInstance

instance (l : List Declarado) : Decidable (ConfereDoisEleitos l) := by
  unfold ConfereDoisEleitos; exact inferInstance

instance (p s : List Declarado) : Decidable (MesmosCandidatos p s) := by
  unfold MesmosCandidatos; exact inferInstance

instance (p : List Declarado) (s : Option (List Declarado)) : Decidable (ConfereMajoritario p s) :=
  match s with
  | none => inferInstanceAs (Decidable (ConfereEleitoPorMaioria p))
  | some t =>
    inferInstanceAs (Decidable (ConfereSegundoTurno p ∧ MesmosCandidatos p t ∧ ConfereEleitoPorMaioria t))

end Eleicoes2026
