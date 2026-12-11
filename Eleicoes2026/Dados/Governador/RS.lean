import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.RS fontes/derivados/majoritarios-RS.tsv 3 RS`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.RS

/-- 1º turno, unidade eleitoral RS. -/
def turno1 : List Declarado := [
  ⟨12, 1917374, .naoEleito⟩,
  ⟨15, 510698, .naoEleito⟩,
  ⟨16, 3492, .naoEleito⟩,
  ⟨22, 3516048, .eleito⟩,
  ⟨29, 0, .naoEleito⟩,
  ⟨45, 101978, .naoEleito⟩,
  ⟨80, 5716, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.RS
