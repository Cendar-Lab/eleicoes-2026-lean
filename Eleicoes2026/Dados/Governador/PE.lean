import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.PE fontes/derivados/majoritarios-PE.tsv 3 PE`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.PE

/-- 1º turno, unidade eleitoral PE. -/
def turno1 : List Declarado := [
  ⟨14, 18340, .naoEleito⟩,
  ⟨16, 987, .naoEleito⟩,
  ⟨29, 424, .naoEleito⟩,
  ⟨40, 2360469, .naoEleito⟩,
  ⟨50, 77699, .naoEleito⟩,
  ⟨55, 2805438, .eleito⟩,
  ⟨80, 3495, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.PE
