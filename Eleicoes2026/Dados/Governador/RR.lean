import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.RR fontes/derivados/majoritarios-RR.tsv 3 RR`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.RR

/-- 1º turno, unidade eleitoral RR. -/
def turno1 : List Declarado := [
  ⟨10, 93434, .naoEleito⟩,
  ⟨22, 220809, .eleito⟩,
  ⟨29, 0, .naoEleito⟩,
  ⟨50, 4880, .naoEleito⟩,
  ⟨77, 213, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.RR
