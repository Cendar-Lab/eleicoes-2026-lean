import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.RN fontes/derivados/majoritarios-RN.tsv 5 RN`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.RN

/-- 1º turno, unidade eleitoral RN. -/
def turno1 : List Declarado := [
  ⟨123, 510674, .naoEleito⟩,
  ⟨131, 635924, .eleito⟩,
  ⟨161, 2486, .naoEleito⟩,
  ⟨166, 3795, .naoEleito⟩,
  ⟨200, 1055000, .eleito⟩,
  ⟨222, 620354, .naoEleito⟩,
  ⟨360, 1698, .naoEleito⟩,
  ⟨369, 1796, .naoEleito⟩,
  ⟨444, 102834, .naoEleito⟩,
  ⟨500, 22237, .naoEleito⟩,
  ⟨501, 14338, .naoEleito⟩,
  ⟨555, 630159, .naoEleito⟩,
  ⟨800, 5511, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.RN
