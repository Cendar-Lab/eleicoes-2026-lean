/-!
# Eleições Gerais de 2026 em Lean 4

Módulo raiz da biblioteca. Os módulos entram por etapa:

* `Eleicoes2026.Nucleo.Majoritario`: regra de eleição majoritária (etapa 2).
* `Eleicoes2026.Presidente`, `Governadores`, `Senadores`: resultados conferidos (etapas 3 a 5).
* `Eleicoes2026.Nucleo.Totalizacao` e `Conferencia`: soma por nível (etapas 6 e 7).
-/
