import Eleicoes2026.Nucleo.Majoritario
import Eleicoes2026.Nucleo.Conferencia
import Eleicoes2026.Nucleo.Totalizacao
import Eleicoes2026.Nucleo.Secoes
import Eleicoes2026.Presidente
import Eleicoes2026.Governadores
import Eleicoes2026.Senadores
import Eleicoes2026.Totalizacao.Presidente
import Eleicoes2026.Totalizacao.Governadores
import Eleicoes2026.Totalizacao.Senadores

/-!
# Eleições Gerais de 2026 em Lean 4

Módulo raiz da biblioteca.

* `Eleicoes2026.Nucleo.Majoritario`: regra de eleição majoritária e teoremas gerais.
* `Eleicoes2026.Nucleo.Conferencia`: regra × situação declarada pelo TSE.
* `Eleicoes2026.Nucleo.Totalizacao`: soma dos votos por município e zona.
* `Eleicoes2026.Nucleo.Secoes`: correção da soma das seções, usada por `lake exe somar`.
* `Eleicoes2026.Dados`: módulos gerados a partir dos arquivos do TSE.
* `Eleicoes2026.Presidente`, `Governadores`, `Senadores`: resultados conferidos pelo kernel.
* `Eleicoes2026.Totalizacao`: totais por candidato conferidos pelo kernel contra as parcelas por município e zona.
-/
