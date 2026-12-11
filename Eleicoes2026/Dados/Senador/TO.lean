import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.TO fontes/derivados/majoritarios-TO.tsv 5 TO`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.TO

/-- 1º turno, unidade eleitoral TO. -/
def turno1 : List Declarado := [
  ⟨100, 271829, .naoEleito⟩,
  ⟨133, 129838, .naoEleito⟩,
  ⟨153, 316786, .eleito⟩,
  ⟨180, 7802, .naoEleito⟩,
  ⟨200, 67987, .naoEleito⟩,
  ⟨202, 93009, .naoEleito⟩,
  ⟨222, 450191, .eleito⟩,
  ⟨277, 2198, .naoEleito⟩,
  ⟨303, 14558, .naoEleito⟩,
  ⟨351, 0, .naoEleito⟩,
  ⟨355, 4943, .naoEleito⟩,
  ⟨444, 255548, .naoEleito⟩,
  ⟨500, 35722, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.TO
