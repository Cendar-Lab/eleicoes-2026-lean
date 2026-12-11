import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.PR fontes/derivados/majoritarios-PR.tsv 3 PR`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.PR

/-- 1º turno, unidade eleitoral PR. -/
def turno1 : List Declarado := [
  ⟨12, 1465601, .naoEleito⟩,
  ⟨14, 44581, .naoEleito⟩,
  ⟨16, 2080, .naoEleito⟩,
  ⟨22, 3127911, .eleito⟩,
  ⟨29, 0, .naoEleito⟩,
  ⟨33, 4144, .naoEleito⟩,
  ⟨55, 1583764, .naoEleito⟩,
  ⟨80, 14193, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.PR
