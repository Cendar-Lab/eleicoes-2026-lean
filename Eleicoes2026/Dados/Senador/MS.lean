import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.MS fontes/derivados/majoritarios-MS.tsv 5 MS`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.MS

/-- 1º turno, unidade eleitoral MS. -/
def turno1 : List Declarado := [
  ⟨133, 361920, .naoEleito⟩,
  ⟨221, 856045, .eleito⟩,
  ⟨222, 903554, .eleito⟩,
  ⟨258, 16396, .naoEleito⟩,
  ⟨277, 4947, .naoEleito⟩,
  ⟨290, 3197, .naoEleito⟩,
  ⟨300, 103184, .naoEleito⟩,
  ⟨400, 340788, .naoEleito⟩,
  ⟨500, 18028, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.MS
