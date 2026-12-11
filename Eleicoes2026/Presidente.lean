import Eleicoes2026.Dados.Presidente

/-!
# Presidente da República, 2026

Conferência, pelo kernel do Lean, de que a situação de totalização publicada pelo TSE para cada candidato a
presidente é a que a regra dos arts. 77, §§ 2º e 3º, da Constituição determina, dados os votos nominais válidos
por candidato de `votacao_candidato_munzona_2026_BR.csv` (soma de todos os municípios, zonas e do exterior).

O que estes teoremas não dizem: que cada urna registrou o voto do eleitor corretamente.
-/

namespace Eleicoes2026.Presidente

open Eleicoes2026.Dados.Presidente

/-- Primeiro turno (04/10/2026): nenhum candidato teve a maioria absoluta dos votos válidos, e os dois que o TSE
declarou para o segundo turno são os dois mais votados. -/
theorem primeiro_turno : ConfereSegundoTurno turno1 := by decide

/-- O segundo turno foi disputado exatamente pelos dois candidatos declarados para ele no primeiro. -/
theorem candidatos_do_segundo_turno : MesmosCandidatos turno1 turno2 := by decide

/-- Segundo turno (25/10/2026): o candidato que o TSE declarou eleito é o que teve a maioria dos votos válidos. -/
theorem segundo_turno : ConfereEleitoPorMaioria turno2 := by decide

/-- Resultado completo da eleição presidencial de 2026: os três fatos acima, numa só proposição. -/
theorem resultado : ConfereMajoritario turno1 segundoTurno := by decide

end Eleicoes2026.Presidente
