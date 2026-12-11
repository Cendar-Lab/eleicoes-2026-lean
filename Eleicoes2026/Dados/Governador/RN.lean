import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.RN fontes/derivados/majoritarios-RN.tsv 3 RN`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.RN

/-- 1º turno, unidade eleitoral RN. -/
def turno1 : List Declarado := [
  ⟨13, 718300, .segundoTurno⟩,
  ⟨16, 1388, .naoEleito⟩,
  ⟨22, 530580, .naoEleito⟩,
  ⟨27, 464, .naoEleito⟩,
  ⟨36, 434, .naoEleito⟩,
  ⟨44, 733809, .segundoTurno⟩,
  ⟨80, 1466, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral RN. -/
def turno2 : List Declarado := [
  ⟨13, 1073024, .eleito⟩,
  ⟨44, 1040399, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Governador.RN
