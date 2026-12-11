import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.SC fontes/derivados/majoritarios-SC.tsv 5 SC`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.SC

/-- 1º turno, unidade eleitoral SC. -/
def turno1 : List Declarado := [
  ⟨111, 1233034, .naoEleito⟩,
  ⟨133, 823200, .naoEleito⟩,
  ⟨144, 59365, .naoEleito⟩,
  ⟨155, 482413, .naoEleito⟩,
  ⟨160, 6228, .naoEleito⟩,
  ⟨161, 3651, .naoEleito⟩,
  ⟨221, 2694918, .eleito⟩,
  ⟨222, 2041840, .eleito⟩,
  ⟨250, 14060, .naoEleito⟩,
  ⟨290, 0, .naoEleito⟩,
  ⟨500, 657451, .naoEleito⟩,
  ⟨800, 17200, .naoEleito⟩,
  ⟨808, 7740, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.SC
