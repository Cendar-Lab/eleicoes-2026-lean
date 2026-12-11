import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.CE fontes/derivados/majoritarios-CE.tsv 5 CE`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.CE

/-- 1º turno, unidade eleitoral CE. -/
def turno1 : List Declarado := [
  ⟨162, 7065, .naoEleito⟩,
  ⟨180, 2822806, .eleito⟩,
  ⟨222, 1776782, .naoEleito⟩,
  ⟨290, 0, .naoEleito⟩,
  ⟨300, 24218, .naoEleito⟩,
  ⟨400, 3033562, .eleito⟩,
  ⟨445, 2011388, .naoEleito⟩,
  ⟨800, 39185, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.CE
