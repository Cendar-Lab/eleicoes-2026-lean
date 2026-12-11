import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.PA fontes/derivados/majoritarios-PA.tsv 3 PA`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.PA

/-- 1º turno, unidade eleitoral PA. -/
def turno1 : List Declarado := [
  ⟨15, 2125084, .naoEleito⟩,
  ⟨16, 2676, .naoEleito⟩,
  ⟨20, 2345721, .eleito⟩,
  ⟨35, 0, .naoEleito⟩,
  ⟨50, 85857, .naoEleito⟩,
  ⟨80, 5503, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.PA
