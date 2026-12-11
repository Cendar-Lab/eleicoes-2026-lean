import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.BA fontes/derivados/majoritarios-BA.tsv 5 BA`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.BA

/-- 1º turno, unidade eleitoral BA. -/
def turno1 : List Declarado := [
  ⟨100, 2898885, .naoEleito⟩,
  ⟨130, 3986690, .eleito⟩,
  ⟨133, 4335196, .eleito⟩,
  ⟨180, 50929, .naoEleito⟩,
  ⟨222, 2879443, .naoEleito⟩,
  ⟨277, 13173, .naoEleito⟩,
  ⟨290, 4920, .naoEleito⟩,
  ⟨333, 21374, .naoEleito⟩,
  ⟨500, 215190, .naoEleito⟩,
  ⟨800, 12609, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.BA
