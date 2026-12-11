import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Presidente fontes/derivados/presidente.tsv 1 BR`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Presidente

/-- 1º turno, unidade eleitoral BR. -/
def turno1 : List Declarado := [
  ⟨13, 53879538, .segundoTurno⟩,
  ⟨14, 2675887, .naoEleito⟩,
  ⟨16, 43103, .naoEleito⟩,
  ⟨21, 22693, .naoEleito⟩,
  ⟨22, 56104503, .segundoTurno⟩,
  ⟨27, 40043, .naoEleito⟩,
  ⟨29, 15024, .naoEleito⟩,
  ⟨30, 326488, .naoEleito⟩,
  ⟨35, 16881, .naoEleito⟩,
  ⟨55, 2605148, .naoEleito⟩,
  ⟨70, 3448569, .naoEleito⟩,
  ⟨80, 122911, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral BR. -/
def turno2 : List Declarado := [
  ⟨13, 64256232, .eleito⟩,
  ⟨22, 59826041, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Presidente
