import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.PE fontes/derivados/majoritarios-PE.tsv 5 PE`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.PE

/-- 1º turno, unidade eleitoral PE. -/
def turno1 : List Declarado := [
  ⟨111, 1289058, .naoEleito⟩,
  ⟨123, 2325127, .eleito⟩,
  ⟨130, 2531389, .eleito⟩,
  ⟨161, 2417, .naoEleito⟩,
  ⟨180, 34062, .naoEleito⟩,
  ⟨222, 1728587, .naoEleito⟩,
  ⟨290, 1158, .naoEleito⟩,
  ⟨300, 698316, .naoEleito⟩,
  ⟨555, 671975, .naoEleito⟩,
  ⟨800, 3744, .naoEleito⟩,
  ⟨801, 6945, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.PE
