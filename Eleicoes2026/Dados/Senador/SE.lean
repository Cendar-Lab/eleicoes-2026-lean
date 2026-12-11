import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.SE fontes/derivados/majoritarios-SE.tsv 5 SE`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.SE

/-- 1º turno, unidade eleitoral SE. -/
def turno1 : List Declarado := [
  ⟨100, 222727, .naoEleito⟩,
  ⟨101, 378710, .naoEleito⟩,
  ⟨123, 187491, .naoEleito⟩,
  ⟨131, 511142, .eleito⟩,
  ⟨155, 399775, .eleito⟩,
  ⟨221, 40372, .naoEleito⟩,
  ⟨222, 129356, .naoEleito⟩,
  ⟨277, 7527, .naoEleito⟩,
  ⟨444, 377669, .naoEleito⟩,
  ⟨500, 0, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.SE
