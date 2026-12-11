import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.SE fontes/derivados/majoritarios-SE.tsv 3 SE`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.SE

/-- 1º turno, unidade eleitoral SE. -/
def turno1 : List Declarado := [
  ⟨10, 459908, .naoEleito⟩,
  ⟨27, 2728, .naoEleito⟩,
  ⟨50, 0, .naoEleito⟩,
  ⟨55, 727291, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.SE
