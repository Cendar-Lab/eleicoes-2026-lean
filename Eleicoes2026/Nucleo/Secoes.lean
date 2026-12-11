import Std.Data.HashMap

/-!
# Soma das seções

A soma dos votos por seção até o nível de município e zona envolve dezenas de milhões de linhas; não cabe como
literal no kernel. Ela é feita por um programa (`lake exe somar`) cujo passo de acumulação é a função `acumular`
deste módulo. Aqui se prova que acumular todas as linhas numa tabela dá, para cada chave, exatamente a soma dos
votos das linhas com aquela chave (`somar_correto`).

O que fica fora da prova, e é declarado: a leitura do CSV, o laço de entrada e saída do programa e o compilador
do Lean. Por isso o resultado da etapa 7 é rotulado "execução de programa verificado", não "conferido pelo kernel".
-/

namespace Eleicoes2026

/-- Chave de totalização: (cargo, turno, município, zona, número do votável). -/
abbrev ChaveZona := Nat × Nat × Nat × Nat × Nat

/-- Uma linha de votos já lida: a chave e a quantidade de votos. -/
structure LinhaVotos where
  chave : ChaveZona
  votos : Nat

/-- Tabela de votos por chave. -/
abbrev Tabela := Std.HashMap ChaveZona Nat

/-- Passo do programa: soma os votos da linha ao valor guardado para a chave dela. -/
def acumular (t : Tabela) (l : LinhaVotos) : Tabela :=
  t.insert l.chave (t.getD l.chave 0 + l.votos)

/-- Especificação: soma dos votos das linhas cuja chave é `k`. -/
def somaDe (k : ChaveZona) : List LinhaVotos → Nat
  | [] => 0
  | l :: resto => (if l.chave = k then l.votos else 0) + somaDe k resto

/-- Acumula todas as linhas a partir da tabela vazia. -/
def somar (linhas : List LinhaVotos) : Tabela :=
  linhas.foldl acumular {}

/-- Um passo soma os votos da linha à chave dela e não mexe nas outras chaves. -/
theorem getD_acumular (t : Tabela) (l : LinhaVotos) (k : ChaveZona) :
    (acumular t l).getD k 0 = t.getD k 0 + (if l.chave = k then l.votos else 0) := by
  unfold acumular
  rw [Std.HashMap.getD_insert]
  by_cases h : l.chave = k
  · subst h; simp
  · simp [h]

/-- Acumular uma lista de linhas sobre uma tabela soma, em cada chave, os votos das linhas daquela chave. -/
theorem getD_foldl_acumular (linhas : List LinhaVotos) (t : Tabela) (k : ChaveZona) :
    (linhas.foldl acumular t).getD k 0 = t.getD k 0 + somaDe k linhas := by
  induction linhas generalizing t with
  | nil => simp [somaDe]
  | cons l resto ih =>
    simp only [List.foldl_cons, ih, getD_acumular, somaDe]
    omega

/-- Correção da soma: para toda chave, a tabela produzida guarda a soma dos votos das linhas daquela chave. -/
theorem somar_correto (linhas : List LinhaVotos) (k : ChaveZona) :
    (somar linhas).getD k 0 = somaDe k linhas := by
  unfold somar
  rw [getD_foldl_acumular]
  simp

/-- A soma não depende de como as linhas são divididas em dois lotes. -/
theorem somaDe_append (k : ChaveZona) (a b : List LinhaVotos) :
    somaDe k (a ++ b) = somaDe k a + somaDe k b := by
  induction a with
  | nil => simp [somaDe]
  | cons l t ih => simp only [List.cons_append, somaDe, ih]; omega

end Eleicoes2026
