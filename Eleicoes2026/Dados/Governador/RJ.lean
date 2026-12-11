import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.RJ fontes/derivados/majoritarios-RJ.tsv 3 RJ`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.RJ

/-- 1º turno, unidade eleitoral RJ. -/
def turno1 : List Declarado := [
  ⟨14, 84889, .naoEleito⟩,
  ⟨16, 14642, .naoEleito⟩,
  ⟨22, 4271199, .eleito⟩,
  ⟨29, 2777, .naoEleito⟩,
  ⟨30, 45359, .naoEleito⟩,
  ⟨50, 235347, .naoEleito⟩,
  ⟨55, 3706984, .naoEleito⟩,
  ⟨80, 33430, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.RJ
