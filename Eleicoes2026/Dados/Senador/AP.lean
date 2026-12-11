import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.AP fontes/derivados/majoritarios-AP.tsv 5 AP`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.AP

/-- 1º turno, unidade eleitoral AP. -/
def turno1 : List Declarado := [
  ⟨130, 163857, .naoEleito⟩,
  ⟨151, 131321, .naoEleito⟩,
  ⟨200, 264799, .eleito⟩,
  ⟨272, 1068, .naoEleito⟩,
  ⟨277, 2616, .naoEleito⟩,
  ⟨290, 696, .naoEleito⟩,
  ⟨401, 19380, .naoEleito⟩,
  ⟨444, 85540, .naoEleito⟩,
  ⟨555, 213948, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.AP
