import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.RO fontes/derivados/majoritarios-RO.tsv 3 RO`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.RO

/-- 1º turno, unidade eleitoral RO. -/
def turno1 : List Declarado := [
  ⟨13, 72851, .naoEleito⟩,
  ⟨15, 6591, .naoEleito⟩,
  ⟨22, 537370, .eleito⟩,
  ⟨40, 4344, .naoEleito⟩,
  ⟨44, 134355, .naoEleito⟩,
  ⟨55, 189547, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.RO
