import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.AP fontes/derivados/majoritarios-AP.tsv 3 AP`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.AP

/-- 1º turno, unidade eleitoral AP. -/
def turno1 : List Declarado := [
  ⟨16, 561, .naoEleito⟩,
  ⟨27, 376, .naoEleito⟩,
  ⟨29, 315, .naoEleito⟩,
  ⟨44, 165900, .naoEleito⟩,
  ⟨55, 281595, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.AP
