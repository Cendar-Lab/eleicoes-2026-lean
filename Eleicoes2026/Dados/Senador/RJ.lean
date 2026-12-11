import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.RJ fontes/derivados/majoritarios-RJ.tsv 5 RJ`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.RJ

/-- 1º turno, unidade eleitoral RJ. -/
def turno1 : List Declarado := [
  ⟨100, 539598, .naoEleito⟩,
  ⟨101, 116453, .naoEleito⟩,
  ⟨131, 3220765, .naoEleito⟩,
  ⟨144, 131065, .naoEleito⟩,
  ⟨160, 27631, .naoEleito⟩,
  ⟨200, 194605, .naoEleito⟩,
  ⟨221, 3912405, .eleito⟩,
  ⟨222, 4264932, .eleito⟩,
  ⟨280, 23911, .naoEleito⟩,
  ⟨290, 0, .naoEleito⟩,
  ⟨355, 9176, .naoEleito⟩,
  ⟨500, 1538444, .naoEleito⟩,
  ⟨555, 1904352, .naoEleito⟩,
  ⟨800, 31492, .naoEleito⟩,
  ⟨808, 8828, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.RJ
