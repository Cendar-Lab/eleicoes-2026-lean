import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.SC fontes/derivados/majoritarios-SC.tsv 3 SC`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.SC

/-- 1º turno, unidade eleitoral SC. -/
def turno1 : List Declarado := [
  ⟨14, 46624, .naoEleito⟩,
  ⟨16, 6682, .naoEleito⟩,
  ⟨22, 2942386, .eleito⟩,
  ⟨25, 9000, .naoEleito⟩,
  ⟨29, 2413, .naoEleito⟩,
  ⟨40, 668021, .naoEleito⟩,
  ⟨55, 569263, .naoEleito⟩,
  ⟨80, 21252, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.SC
