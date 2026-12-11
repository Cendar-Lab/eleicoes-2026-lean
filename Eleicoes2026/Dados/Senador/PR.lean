import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.PR fontes/derivados/majoritarios-PR.tsv 5 PR`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.PR

/-- 1º turno, unidade eleitoral PR. -/
def turno1 : List Declarado := [
  ⟨100, 1947135, .naoEleito⟩,
  ⟨131, 1542636, .naoEleito⟩,
  ⟨132, 1154143, .naoEleito⟩,
  ⟨144, 93198, .naoEleito⟩,
  ⟨222, 3148583, .eleito⟩,
  ⟨290, 0, .naoEleito⟩,
  ⟨300, 2904594, .eleito⟩,
  ⟨555, 737893, .naoEleito⟩,
  ⟨800, 15457, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.PR
