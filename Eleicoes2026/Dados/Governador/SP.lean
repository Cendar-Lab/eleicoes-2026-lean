import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.SP fontes/derivados/majoritarios-SP.tsv 3 SP`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.SP

/-- 1º turno, unidade eleitoral SP. -/
def turno1 : List Declarado := [
  ⟨10, 14491874, .eleito⟩,
  ⟨13, 8423656, .naoEleito⟩,
  ⟨16, 75641, .naoEleito⟩,
  ⟨21, 58862, .naoEleito⟩,
  ⟨80, 80480, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Governador.SP
