import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.RO fontes/derivados/majoritarios-RO.tsv 5 RO`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.RO

/-- 1º turno, unidade eleitoral RO. -/
def turno1 : List Declarado := [
  ⟨100, 207398, .naoEleito⟩,
  ⟨111, 304061, .naoEleito⟩,
  ⟨123, 72490, .naoEleito⟩,
  ⟨133, 96391, .naoEleito⟩,
  ⟨144, 7594, .naoEleito⟩,
  ⟨221, 570799, .eleito⟩,
  ⟨222, 474226, .eleito⟩,
  ⟨400, 0, .naoEleito⟩,
  ⟨432, 3202, .naoEleito⟩,
  ⟨555, 23737, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.RO
