import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.AC fontes/derivados/majoritarios-AC.tsv 5 AC`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.AC

/-- 1º turno, unidade eleitoral AC. -/
def turno1 : List Declarado := [
  ⟨100, 157104, .eleito⟩,
  ⟨111, 0, .naoEleito⟩,
  ⟨131, 124063, .naoEleito⟩,
  ⟨222, 223972, .eleito⟩,
  ⟨277, 19283, .naoEleito⟩,
  ⟨500, 19659, .naoEleito⟩,
  ⟨555, 90849, .naoEleito⟩,
  ⟨777, 95128, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.AC
