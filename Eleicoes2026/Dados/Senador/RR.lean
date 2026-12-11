import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.RR fontes/derivados/majoritarios-RR.tsv 5 RR`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.RR

/-- 1º turno, unidade eleitoral RR. -/
def turno1 : List Declarado := [
  ⟨155, 117270, .eleito⟩,
  ⟨222, 79038, .naoEleito⟩,
  ⟨227, 138269, .eleito⟩,
  ⟨277, 843, .naoEleito⟩,
  ⟨300, 45367, .naoEleito⟩,
  ⟨400, 81845, .naoEleito⟩,
  ⟨433, 0, .naoEleito⟩,
  ⟨444, 18046, .naoEleito⟩,
  ⟨456, 0, .naoEleito⟩,
  ⟨500, 9846, .naoEleito⟩,
  ⟨505, 1453, .naoEleito⟩,
  ⟨555, 106652, .naoEleito⟩,
  ⟨700, 4736, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.RR
