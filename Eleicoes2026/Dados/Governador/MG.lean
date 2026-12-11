import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.MG fontes/derivados/majoritarios-MG.tsv 3 MG`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.MG

/-- 1º turno, unidade eleitoral MG. -/
def turno1 : List Declarado := [
  ⟨10, 6321590, .eleito⟩,
  ⟨12, 403466, .naoEleito⟩,
  ⟨13, 3006088, .naoEleito⟩,
  ⟨14, 80308, .naoEleito⟩,
  ⟨15, 237051, .naoEleito⟩,
  ⟨16, 4764, .naoEleito⟩,
  ⟨21, 10957, .naoEleito⟩,
  ⟨22, 795193, .naoEleito⟩,
  ⟨29, 0, .naoEleito⟩,
  ⟨55, 530292, .naoEleito⟩,
  ⟨80, 20662, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.MG
