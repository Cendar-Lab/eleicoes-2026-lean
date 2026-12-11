import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.AL fontes/derivados/majoritarios-AL.tsv 5 AL`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.AL

/-- 1º turno, unidade eleitoral AL. -/
def turno1 : List Declarado := [
  ⟨100, 293008, .naoEleito⟩,
  ⟨111, 948703, .eleito⟩,
  ⟨151, 731045, .naoEleito⟩,
  ⟨156, 358478, .naoEleito⟩,
  ⟨355, 2459, .naoEleito⟩,
  ⟨456, 926860, .eleito⟩,
  ⟨800, 26048, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.AL
