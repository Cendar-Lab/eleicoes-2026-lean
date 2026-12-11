import Eleicoes2026

/-! Lista os axiomas de que dependem os teoremas principais. O `scripts/ci.sh` falha se aparecer algum fora de
`propext`, `Quot.sound` e `Classical.choice`. -/

#print axioms Eleicoes2026.maioria_absoluta_unica
#print axioms Eleicoes2026.maioria_absoluta_mais_votado
#print axioms Eleicoes2026.dois_mais_votados_unicos
#print axioms Eleicoes2026.maioria_entre_dois
#print axioms Eleicoes2026.maioria_entre_dois_inv
#print axioms Eleicoes2026.Presidente.primeiro_turno
#print axioms Eleicoes2026.Presidente.candidatos_do_segundo_turno
#print axioms Eleicoes2026.Presidente.segundo_turno
