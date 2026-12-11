import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Governador.AC fontes/derivados/majoritarios-AC.tsv 3 AC`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Governador.AC

/-- 1º turno, unidade eleitoral AC. -/
def turno1 : List Declarado := [
  ⟨10, 141859, .segundoTurno⟩,
  ⟨11, 218760, .segundoTurno⟩,
  ⟨21, 715, .naoEleito⟩,
  ⟨36, 404, .naoEleito⟩,
  ⟨40, 32963, .naoEleito⟩,
  ⟨45, 44946, .naoEleito⟩
]

/-- 2º turno, unidade eleitoral AC. -/
def turno2 : List Declarado := [
  ⟨10, 139108, .naoEleito⟩,
  ⟨11, 272635, .eleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := some turno2

end Eleicoes2026.Dados.Governador.AC
