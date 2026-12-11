import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.ES fontes/derivados/majoritarios-ES.tsv 5 ES`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.ES

/-- 1º turno, unidade eleitoral ES. -/
def turno1 : List Declarado := [
  ⟨100, 982978, .eleito⟩,
  ⟨133, 521431, .naoEleito⟩,
  ⟨156, 164383, .naoEleito⟩,
  ⟨222, 761722, .naoEleito⟩,
  ⟨277, 50150, .naoEleito⟩,
  ⟨280, 15698, .naoEleito⟩,
  ⟨300, 25505, .naoEleito⟩,
  ⟨400, 995361, .eleito⟩,
  ⟨500, 42902, .naoEleito⟩,
  ⟨556, 301897, .naoEleito⟩,
  ⟨700, 167900, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.ES
