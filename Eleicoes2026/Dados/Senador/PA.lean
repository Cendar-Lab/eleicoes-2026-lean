import Eleicoes2026.Nucleo.Conferencia

/-!
GERADO por `lake exe gerar lean Senador.PA fontes/derivados/majoritarios-PA.tsv 5 PA`. Não edite à mão.
Cada linha: número do candidato, votos nominais válidos e situação declarada pelo TSE.
-/

namespace Eleicoes2026.Dados.Senador.PA

/-- 1º turno, unidade eleitoral PA. -/
def turno1 : List Declarado := [
  ⟨123, 526994, .naoEleito⟩,
  ⟨151, 2342070, .eleito⟩,
  ⟨200, 1889653, .naoEleito⟩,
  ⟨222, 1997768, .naoEleito⟩,
  ⟨277, 12547, .naoEleito⟩,
  ⟨333, 0, .naoEleito⟩,
  ⟨355, 0, .naoEleito⟩,
  ⟨444, 2014409, .eleito⟩,
  ⟨500, 35138, .naoEleito⟩,
  ⟨505, 85760, .naoEleito⟩,
  ⟨777, 39864, .naoEleito⟩,
  ⟨800, 13359, .naoEleito⟩
]

/-- Segundo turno, se houve. -/
def segundoTurno : Option (List Declarado) := none

end Eleicoes2026.Dados.Senador.PA
