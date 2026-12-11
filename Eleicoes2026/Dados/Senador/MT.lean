import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.MT fontes/derivados/majoritarios-MT.tsv 5 MT`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.MT

/-- 1º turno, unidade eleitoral MT. -/
def turno1 : List Declarado := [
  ⟨111, 65559, .naoEleito⟩,
  ⟨150, 519434, .naoEleito⟩,
  ⟨222, 977777, .eleito⟩,
  ⟨351, 12819, .naoEleito⟩,
  ⟨360, 5563, .naoEleito⟩,
  ⟨365, 1854, .naoEleito⟩,
  ⟨400, 224621, .naoEleito⟩,
  ⟨444, 1187352, .eleito⟩,
  ⟨555, 411020, .naoEleito⟩,
  ⟨700, 169265, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.MT
