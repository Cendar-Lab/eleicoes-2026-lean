import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.GO fontes/derivados/majoritarios-GO.tsv 5 GO`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.GO

/-- 1º turno, unidade eleitoral GO. -/
def turno1 : List Declarado := [
  ⟨155, 998319, .naoEleito⟩,
  ⟨222, 1639247, .eleito⟩,
  ⟨227, 676930, .naoEleito⟩,
  ⟨234, 23714, .naoEleito⟩,
  ⟨251, 578418, .naoEleito⟩,
  ⟨400, 348290, .naoEleito⟩,
  ⟨444, 1458522, .eleito⟩,
  ⟨456, 28927, .naoEleito⟩,
  ⟨500, 288637, .naoEleito⟩,
  ⟨555, 633843, .naoEleito⟩,
  ⟨800, 7147, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.GO
