import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.PI fontes/derivados/majoritarios-PI.tsv 3 PI`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.PI

/-- 1º turno, unidade eleitoral PI. -/
def turno1 : List Declarado := [
  ⟨11, 557972, .naoEleito⟩,
  ⟨13, 1436697, .eleito⟩,
  ⟨16, 0, .naoEleito⟩,
  ⟨27, 0, .naoEleito⟩,
  ⟨29, 0, .naoEleito⟩,
  ⟨30, 5141, .naoEleito⟩,
  ⟨35, 0, .naoEleito⟩,
  ⟨45, 9611, .naoEleito⟩,
  ⟨50, 10002, .naoEleito⟩,
  ⟨80, 1777, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.PI
