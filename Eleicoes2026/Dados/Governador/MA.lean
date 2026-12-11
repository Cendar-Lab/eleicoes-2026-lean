import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.MA fontes/derivados/majoritarios-MA.tsv 3 MA`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.MA

/-- 1º turno, unidade eleitoral MA. -/
def turno1 : List Declarado := [
  ⟨13, 374039, .naoEleito⟩,
  ⟨14, 7905, .naoEleito⟩,
  ⟨15, 1354044, .naoEleito⟩,
  ⟨16, 4693, .naoEleito⟩,
  ⟨21, 1096, .naoEleito⟩,
  ⟨28, 0, .naoEleito⟩,
  ⟨29, 257, .naoEleito⟩,
  ⟨55, 2104122, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.MA
