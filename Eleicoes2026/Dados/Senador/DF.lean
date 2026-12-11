import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.DF fontes/derivados/majoritarios-DF.tsv 5 DF`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.DF

/-- 1º turno, unidade eleitoral DF. -/
def turno1 : List Declarado := [
  ⟨123, 686340, .naoEleito⟩,
  ⟨131, 610950, .naoEleito⟩,
  ⟨161, 3572, .naoEleito⟩,
  ⟨222, 938496, .eleito⟩,
  ⟨223, 886616, .eleito⟩,
  ⟨290, 2032, .naoEleito⟩,
  ⟨300, 67396, .naoEleito⟩,
  ⟨360, 0, .naoEleito⟩,
  ⟨456, 9534, .naoEleito⟩,
  ⟨700, 6522, .naoEleito⟩,
  ⟨800, 14861, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.DF
