import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.DF fontes/derivados/majoritarios-DF.tsv 3 DF`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.DF

/-- 1º turno, unidade eleitoral DF. -/
def turno1 : List Declarado := [
  ⟨11, 825530, .segundoTurno⟩,
  ⟨13, 569930, .segundoTurno⟩,
  ⟨16, 1640, .naoEleito⟩,
  ⟨28, 0, .naoEleito⟩,
  ⟨29, 595, .naoEleito⟩,
  ⟨30, 72148, .naoEleito⟩,
  ⟨36, 0, .naoEleito⟩,
  ⟨40, 36828, .naoEleito⟩,
  ⟨45, 140765, .naoEleito⟩,
  ⟨80, 3958, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral DF. -/
def turno2 : List Declarado := [
  ⟨11, 987142, .eleito⟩,
  ⟨13, 739130, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Governador.DF
