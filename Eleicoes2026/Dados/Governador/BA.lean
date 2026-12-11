import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.BA fontes/derivados/majoritarios-BA.tsv 3 BA`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.BA

/-- 1º turno, unidade eleitoral BA. -/
def turno1 : List Declarado := [
  ⟨13, 4626509, .eleito⟩,
  ⟨27, 2845, .naoEleito⟩,
  ⟨29, 4028, .naoEleito⟩,
  ⟨44, 3625227, .naoEleito⟩,
  ⟨50, 27243, .naoEleito⟩,
  ⟨80, 5238, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.BA
