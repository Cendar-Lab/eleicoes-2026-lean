import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.AL fontes/derivados/majoritarios-AL.tsv 3 AL`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.AL

/-- 1º turno, unidade eleitoral AL. -/
def turno1 : List Declarado := [
  ⟨15, 809796, .naoEleito⟩,
  ⟨35, 880, .naoEleito⟩,
  ⟨45, 892484, .eleito⟩,
  ⟨80, 6454, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.AL
