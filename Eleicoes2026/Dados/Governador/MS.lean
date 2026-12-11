import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.MS fontes/derivados/majoritarios-MS.tsv 3 MS`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.MS

/-- 1º turno, unidade eleitoral MS. -/
def turno1 : List Declarado := [
  ⟨11, 914323, .eleito⟩,
  ⟨13, 322807, .naoEleito⟩,
  ⟨25, 14431, .naoEleito⟩,
  ⟨27, 5589, .naoEleito⟩,
  ⟨29, 2115, .naoEleito⟩,
  ⟨30, 98677, .naoEleito⟩,
  ⟨36, 912, .naoEleito⟩,
  ⟨50, 4444, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.MS
