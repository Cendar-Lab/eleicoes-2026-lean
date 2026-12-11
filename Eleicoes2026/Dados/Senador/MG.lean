import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.MG fontes/derivados/majoritarios-MG.tsv 5 MG`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.MG

/-- 1º turno, unidade eleitoral MG. -/
def turno1 : List Declarado := [
  ⟨111, 2387973, .naoEleito⟩,
  ⟨131, 3990864, .eleito⟩,
  ⟨150, 43227, .naoEleito⟩,
  ⟨155, 40714, .naoEleito⟩,
  ⟨160, 7282, .naoEleito⟩,
  ⟨161, 17444, .naoEleito⟩,
  ⟨222, 4968829, .eleito⟩,
  ⟨277, 14463, .naoEleito⟩,
  ⟨290, 0, .naoEleito⟩,
  ⟨300, 1895603, .naoEleito⟩,
  ⟨456, 836595, .naoEleito⟩,
  ⟨500, 2664763, .naoEleito⟩,
  ⟨555, 3583487, .naoEleito⟩,
  ⟨700, 35892, .naoEleito⟩,
  ⟨800, 7546, .naoEleito⟩,
  ⟨808, 27620, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.MG
