import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.ES fontes/derivados/majoritarios-ES.tsv 3 ES`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.ES

/-- 1º turno, unidade eleitoral ES. -/
def turno1 : List Declarado := [
  ⟨10, 1048633, .segundoTurno⟩,
  ⟨13, 323483, .naoEleito⟩,
  ⟨14, 17988, .naoEleito⟩,
  ⟨15, 719397, .segundoTurno⟩,
  ⟨80, 2670, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral ES. -/
def turno2 : List Declarado := [
  ⟨10, 1151818, .eleito⟩,
  ⟨15, 1056119, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Governador.ES
