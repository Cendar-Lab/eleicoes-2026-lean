import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.MT fontes/derivados/majoritarios-MT.tsv 3 MT`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.MT

/-- 1º turno, unidade eleitoral MT. -/
def turno1 : List Declarado := [
  ⟨10, 1128099, .eleito⟩,
  ⟨14, 10300, .naoEleito⟩,
  ⟨22, 430442, .naoEleito⟩,
  ⟨33, 2694, .naoEleito⟩,
  ⟨36, 3210, .naoEleito⟩,
  ⟨55, 281548, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.MT
