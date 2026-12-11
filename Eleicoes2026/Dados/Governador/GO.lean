import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.GO fontes/derivados/majoritarios-GO.tsv 3 GO`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.GO

/-- 1º turno, unidade eleitoral GO. -/
def turno1 : List Declarado := [
  ⟨13, 356692, .naoEleito⟩,
  ⟨15, 2148218, .eleito⟩,
  ⟨22, 797141, .naoEleito⟩,
  ⟨29, 1217, .naoEleito⟩,
  ⟨45, 315676, .naoEleito⟩,
  ⟨80, 11632, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.GO
