import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.TO fontes/derivados/majoritarios-TO.tsv 3 TO`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.TO

/-- 1º turno, unidade eleitoral TO. -/
def turno1 : List Declarado := [
  ⟨27, 1272, .naoEleito⟩,
  ⟨30, 13173, .naoEleito⟩,
  ⟨44, 386260, .segundoTurno⟩,
  ⟨45, 372848, .segundoTurno⟩,
  ⟨50, 5109, .naoEleito⟩,
  ⟨55, 69967, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral TO. -/
def turno2 : List Declarado := [
  ⟨44, 309076, .naoEleito⟩,
  ⟨45, 562083, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Governador.TO
