import Eleicoes2026

/-!
# Rejeição de resultados errados

As conferências não passam com qualquer dado: o kernel prova que versões alteradas dos dados de 2026 são rejeitadas.
-/

namespace Eleicoes2026.Testes

open Eleicoes2026.Dados.Presidente

/-- Troca a situação declarada do candidato de número `n`. -/
def comSituacao (l : List Declarado) (n : Nat) (s : Situacao) : List Declarado :=
  l.map fun d => if d.numero = n then { d with situacao := s } else d

/-- Troca os votos do candidato de número `n`. -/
def comVotos (l : List Declarado) (n : Nat) (v : Nat) : List Declarado :=
  l.map fun d => if d.numero = n then { d with votos := v } else d

/-- Segundo turno: declarar eleito o menos votado é rejeitado. -/
example : ¬ ConfereEleitoPorMaioria (comSituacao (comSituacao turno2 13 .naoEleito) 22 .eleito) := by decide

/-- Segundo turno: declarar os dois eleitos é rejeitado. -/
example : ¬ ConfereEleitoPorMaioria (comSituacao turno2 22 .eleito) := by decide

/-- Segundo turno: ninguém declarado eleito é rejeitado. -/
example : ¬ ConfereEleitoPorMaioria (comSituacao turno2 13 .naoEleito) := by decide

/-- Primeiro turno: mandar o terceiro colocado ao segundo turno no lugar do segundo é rejeitado. -/
example : ¬ ConfereSegundoTurno (comSituacao (comSituacao turno1 13 .naoEleito) 70 .segundoTurno) := by decide

/-- Primeiro turno: um terceiro candidato declarado para o segundo turno é rejeitado. -/
example : ¬ ConfereSegundoTurno (comSituacao turno1 70 .segundoTurno) := by decide

/-- Primeiro turno: se o mais votado tivesse a maioria absoluta, declarar segundo turno seria rejeitado. -/
example : ¬ ConfereSegundoTurno (comVotos turno1 22 200000000) := by decide

/-- Primeiro turno: os dados reais não permitem declarar eleito o mais votado. -/
example : ¬ ConfereEleitoPorMaioria (comSituacao (comSituacao turno1 22 .eleito) 13 .naoEleito) := by decide

/-- Um voto a menos para o eleito não muda o resultado: a conferência continua valendo. -/
example : ConfereEleitoPorMaioria (comVotos turno2 13 64256231) := by decide

end Eleicoes2026.Testes
