import Eleicoes2026.Nucleo.Conferencia

/-!
# Totalização por município e zona

O total de cada candidato usado nas conferências de resultado é a soma dos seus votos nominais válidos em cada
município e zona eleitoral (uma parcela por linha de `votacao_candidato_munzona`, já somados os votos em trânsito).
Este módulo define essa soma e a proposição decidível que o kernel confere para os dados de 2026.

Os dados vêm em blocos: um bloco por unidade da Federação (e um para o exterior) na eleição presidencial, um só
bloco nas eleições de governador e senador.
-/

namespace Eleicoes2026

/-- Votos nominais válidos de um candidato num município e zona. -/
structure Parcela where
  municipio : Nat
  zona : Nat
  votos : Nat
  deriving DecidableEq, Repr

/-- Parcelas de um candidato dentro de um bloco. -/
structure PorCandidato where
  numero : Nat
  parcelas : List Parcela
  deriving DecidableEq, Repr

/-- Soma dos votos de uma lista de parcelas. -/
def somaParcelas : List Parcela → Nat
  | [] => 0
  | p :: resto => p.votos + somaParcelas resto

/-- `p` vem antes de `q` na ordem (município, zona). -/
def Parcela.antes (p q : Parcela) : Bool :=
  p.municipio < q.municipio || (p.municipio == q.municipio && p.zona < q.zona)

/-- As parcelas estão em ordem estritamente crescente de (município, zona); logo nenhum par (município, zona)
aparece duas vezes. -/
def emOrdem : List Parcela → Bool
  | [] => true
  | [_] => true
  | p :: q :: resto => p.antes q && emOrdem (q :: resto)

/-- Votos do candidato de número `n` num bloco. -/
def totalNoBloco (n : Nat) : List PorCandidato → Nat
  | [] => 0
  | c :: resto => (if c.numero = n then somaParcelas c.parcelas else 0) + totalNoBloco n resto

/-- Votos do candidato de número `n` em todos os blocos. -/
def totalDe (n : Nat) : List (List PorCandidato) → Nat
  | [] => 0
  | b :: resto => totalNoBloco n b + totalDe n resto

/-- A soma das parcelas por município e zona reproduz o total de cada candidato:

* cada candidato aparece no máximo uma vez por bloco, e nenhuma parcela se repete;
* todo candidato com parcela está na lista de totais;
* para cada candidato da lista, a soma das parcelas em todos os blocos é o seu total. -/
def ConfereTotalizacao (blocos : List (List PorCandidato)) (l : List Declarado) : Prop :=
  (∀ b, b ∈ blocos → (b.map fun c => c.numero).Nodup ∧
    ∀ c, c ∈ b → emOrdem c.parcelas = true ∧ c.numero ∈ numeros l) ∧
  ∀ d, d ∈ l → totalDe d.numero blocos = d.votos

instance (blocos : List (List PorCandidato)) (l : List Declarado) : Decidable (ConfereTotalizacao blocos l) := by
  unfold ConfereTotalizacao; exact inferInstance

/-- Totalização dos dois turnos. Sem segundo turno declarado, não pode haver parcela de segundo turno. -/
def ConfereTotalizacaoTurnos (blocos1 blocos2 : List (List PorCandidato)) (primeiro : List Declarado)
    (segundo : Option (List Declarado)) : Prop :=
  ConfereTotalizacao blocos1 primeiro ∧ ConfereTotalizacao blocos2 (segundo.getD [])

instance (b1 b2 : List (List PorCandidato)) (p : List Declarado) (s : Option (List Declarado)) :
    Decidable (ConfereTotalizacaoTurnos b1 b2 p s) := by
  unfold ConfereTotalizacaoTurnos; exact inferInstance

/-- A soma de duas listas de parcelas juntas é a soma das somas. -/
theorem somaParcelas_append (a b : List Parcela) :
    somaParcelas (a ++ b) = somaParcelas a + somaParcelas b := by
  induction a with
  | nil => simp [somaParcelas]
  | cons p t ih => simp only [List.cons_append, somaParcelas, ih]; omega

/-- O total em todos os blocos é a soma dos totais de dois grupos de blocos: somar por unidade da Federação e
depois somar as unidades dá o mesmo que somar tudo. -/
theorem totalDe_append (n : Nat) (a b : List (List PorCandidato)) :
    totalDe n (a ++ b) = totalDe n a + totalDe n b := by
  induction a with
  | nil => simp [totalDe]
  | cons x t ih => simp only [List.cons_append, totalDe, ih]; omega

/-- Nenhuma parcela de um candidato supera o seu total. -/
theorem parcela_le_soma {l : List Parcela} {p : Parcela} (h : p ∈ l) : p.votos ≤ somaParcelas l := by
  induction l with
  | nil => cases h
  | cons a t ih =>
    simp only [somaParcelas]
    rcases List.mem_cons.mp h with hpa | hpt
    · subst hpa; omega
    · have := ih hpt; omega

end Eleicoes2026
