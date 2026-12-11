import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.RS fontes/derivados/majoritarios-RS.tsv 5 RS`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.RS

/-- 1º turno, unidade eleitoral RS. -/
def turno1 : List Declarado := [
  ⟨131, 1870301, .naoEleito⟩,
  ⟨151, 420722, .naoEleito⟩,
  ⟨160, 26844, .naoEleito⟩,
  ⟨161, 3991, .naoEleito⟩,
  ⟨222, 3453316, .eleito⟩,
  ⟨234, 16428, .naoEleito⟩,
  ⟨290, 0, .naoEleito⟩,
  ⟨300, 3449053, .eleito⟩,
  ⟨455, 25937, .naoEleito⟩,
  ⟨500, 1957697, .naoEleito⟩,
  ⟨555, 223643, .naoEleito⟩,
  ⟨800, 5658, .naoEleito⟩,
  ⟨808, 12192, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.RS
