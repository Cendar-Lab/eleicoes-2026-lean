import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.PB fontes/derivados/majoritarios-PB.tsv 3 PB`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.PB

/-- 1º turno, unidade eleitoral PB. -/
def turno1 : List Declarado := [
  ⟨11, 1470252, .eleito⟩,
  ⟨15, 252884, .naoEleito⟩,
  ⟨22, 552836, .naoEleito⟩,
  ⟨29, 2378, .naoEleito⟩,
  ⟨80, 8272, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.PB
