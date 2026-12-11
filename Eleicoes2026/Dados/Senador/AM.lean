import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.AM fontes/derivados/majoritarios-AM.tsv 5 AM`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.AM

/-- 1º turno, unidade eleitoral AM. -/
def turno1 : List Declarado := [
  ⟨155, 1240471, .eleito⟩,
  ⟨161, 5022, .naoEleito⟩,
  ⟨222, 909155, .naoEleito⟩,
  ⟨277, 13913, .naoEleito⟩,
  ⟨333, 46757, .naoEleito⟩,
  ⟨444, 456854, .naoEleito⟩,
  ⟨455, 948793, .eleito⟩,
  ⟨500, 220880, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.AM
