import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.PB fontes/derivados/majoritarios-PB.tsv 5 PB`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.PB

/-- 1º turno, unidade eleitoral PB. -/
def turno1 : List Declarado := [
  ⟨100, 895398, .naoEleito⟩,
  ⟨151, 121172, .naoEleito⟩,
  ⟨155, 974550, .eleito⟩,
  ⟨222, 533723, .naoEleito⟩,
  ⟨272, 8519, .naoEleito⟩,
  ⟨290, 2676, .naoEleito⟩,
  ⟨300, 329160, .naoEleito⟩,
  ⟨400, 1391994, .eleito⟩,
  ⟨800, 21471, .naoEleito⟩,
  ⟨801, 4099, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.PB
