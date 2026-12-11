import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.CE fontes/derivados/majoritarios-CE.tsv 3 CE`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.CE

/-- 1º turno, unidade eleitoral CE. -/
def turno1 : List Declarado := [
  ⟨13, 2875573, .eleito⟩,
  ⟨14, 17219, .naoEleito⟩,
  ⟨16, 2161, .naoEleito⟩,
  ⟨29, 463, .naoEleito⟩,
  ⟨30, 5701, .naoEleito⟩,
  ⟨35, 1743, .naoEleito⟩,
  ⟨45, 2498891, .naoEleito⟩,
  ⟨80, 4344, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.CE
