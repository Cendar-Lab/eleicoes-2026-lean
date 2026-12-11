import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.SP fontes/derivados/majoritarios-SP.tsv 5 SP`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.SP

/-- 1º turno, unidade eleitoral SP. -/
def turno1 : List Declarado := [
  ⟨111, 13273880, .eleito⟩,
  ⟨144, 392916, .naoEleito⟩,
  ⟨160, 20503, .naoEleito⟩,
  ⟨161, 65200, .naoEleito⟩,
  ⟨180, 7862400, .naoEleito⟩,
  ⟨200, 0, .naoEleito⟩,
  ⟨211, 28311, .naoEleito⟩,
  ⟨222, 12703089, .eleito⟩,
  ⟨232, 165707, .naoEleito⟩,
  ⟨360, 0, .naoEleito⟩,
  ⟨400, 8342968, .naoEleito⟩,
  ⟨800, 45178, .naoEleito⟩,
  ⟨808, 91283, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.SP
