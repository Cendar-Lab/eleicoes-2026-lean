import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.AM fontes/derivados/majoritarios-AM.tsv 3 AM`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.AM

/-- 1º turno, unidade eleitoral AM. -/
def turno1 : List Declarado := [
  ⟨16, 2783, .naoEleito⟩,
  ⟨18, 11459, .naoEleito⟩,
  ⟨22, 507335, .segundoTurno⟩,
  ⟨33, 36176, .naoEleito⟩,
  ⟨44, 453896, .naoEleito⟩,
  ⟨55, 841846, .segundoTurno⟩,
  ⟨70, 218490, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral AM. -/
def turno2 : List Declarado := [
  ⟨22, 800328, .naoEleito⟩,
  ⟨55, 1273975, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Governador.AM
