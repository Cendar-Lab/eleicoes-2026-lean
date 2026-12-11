import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.PI fontes/derivados/majoritarios-PI.tsv 5 PI`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.PI

/-- 1º turno, unidade eleitoral PI. -/
def turno1 : List Declarado := [
  ⟨111, 904961, .naoEleito⟩,
  ⟨151, 1307833, .eleito⟩,
  ⟨166, 0, .naoEleito⟩,
  ⟨222, 324530, .naoEleito⟩,
  ⟨277, 0, .naoEleito⟩,
  ⟨278, 0, .naoEleito⟩,
  ⟨291, 0, .naoEleito⟩,
  ⟨300, 38544, .naoEleito⟩,
  ⟨350, 0, .naoEleito⟩,
  ⟨355, 0, .naoEleito⟩,
  ⟨456, 9174, .naoEleito⟩,
  ⟨500, 11429, .naoEleito⟩,
  ⟨505, 27015, .naoEleito⟩,
  ⟨555, 989146, .eleito⟩,
  ⟨700, 22408, .naoEleito⟩,
  ⟨800, 5909, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.PI
