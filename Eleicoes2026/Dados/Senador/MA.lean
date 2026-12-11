import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.MA fontes/derivados/majoritarios-MA.tsv 5 MA`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.MA

/-- 1º turno, unidade eleitoral MA. -/
def turno1 : List Declarado := [
  ⟨111, 1530187, .eleito⟩,
  ⟨123, 1086318, .naoEleito⟩,
  ⟨133, 696298, .naoEleito⟩,
  ⟨151, 1171634, .naoEleito⟩,
  ⟨160, 10908, .naoEleito⟩,
  ⟨212, 5019, .naoEleito⟩,
  ⟨222, 602997, .naoEleito⟩,
  ⟨277, 0, .naoEleito⟩,
  ⟨300, 1471859, .eleito⟩,
  ⟨333, 458681, .naoEleito⟩,
  ⟨500, 83949, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.MA
