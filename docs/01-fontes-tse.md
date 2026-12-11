# Fontes do TSE e colunas usadas

Origem: Portal de Dados Abertos do TSE, conjunto "Resultados 2026", arquivos em
`https://cdn.tse.jus.br/estatistica/sead/odsele/`. Lista em `fontes/tse-arquivos.tsv`; URL, data da captura,
`Last-Modified`, tamanho e SHA-256 em `fontes/MANIFESTO-DADOS.sha256`. Os zips ficam fora do Git.

Captura: 11/12/2026. Três arquivos tinham sido republicados pelo TSE em 10/12/2026
(`consulta_cand`, `detalhe_votacao_munzona`, `votacao_candidato_munzona`); os de seção são de 26/10/2026. Os
arquivos ainda podem mudar até a diplomação: recapturar na etapa 8 e registrar qualquer diferença.

## `votacao_candidato_munzona_2026` (um CSV por UF, mais `BR` para presidente)

Uma linha por candidato × município × zona × turno. Latin-1, separador `;`, texto entre aspas.

| Coluna | Uso no projeto |
|---|---|
| `SG_UE` | unidade eleitoral: `BR` para presidente, a UF para governador e senador |
| `NR_TURNO` | 1 ou 2 |
| `CD_CARGO` | 1 presidente, 3 governador, 5 senador |
| `NR_CANDIDATO` | identifica o candidato |
| `NM_URNA_CANDIDATO` | só para leitura humana nas tabelas derivadas |
| `QT_VOTOS_NOMINAIS` | votos nominais totalizados |
| `QT_VOTOS_NOMINAIS_VALIDOS` | votos nominais válidos totalizados: é o número que entra na regra |
| `NM_TIPO_DESTINACAO_VOTOS` | destinação dos votos ("Válido" etc.); ainda não usada |
| `DS_SIT_TOT_TURNO` | situação de totalização declarada: `ELEITO`, `2º TURNO`, `NÃO ELEITO` |

O dicionário oficial está em `fontes/tse-leiame-votacao-candidato-munzona-2026.pdf`.

## `detalhe_votacao_munzona_2026`

Uma linha por município × zona × cargo × turno, com aptos, comparecimento, válidos, brancos, nulos e anulados.
Serve de conferência cruzada: a soma dos válidos de presidente bate com a soma por candidato
(119.300.788 no 1º turno e 124.082.273 no 2º, recontados com `awk` em 11/12/2026).

## `votacao_secao_2026_<UF>` (`BR` para presidente, `ZZ` para o exterior)

Uma linha por seção × votável. Colunas `NR_ZONA`, `NR_SECAO`, `CD_CARGO`, `NR_VOTAVEL`, `QT_VOTOS`. Entram na
etapa 7 (soma das seções).

## Tabelas derivadas

`fontes/derivados/*.tsv` são geradas por `scripts/gerar-dados.sh` e conferidas no CI byte a byte.

## Observações da captura

- No CSV do Amapá (`_AP`) só há linhas de governador e senador; não há deputado federal nem estadual. Não afeta as
  etapas 3 a 5. Conferir na recaptura, antes da etapa 9.
- Para presidente, `QT_VOTOS_NOMINAIS` e `QT_VOTOS_NOMINAIS_VALIDOS` coincidem em todos os candidatos, e os totais
  de anulados e anulados sub judice são zero nos dois turnos.

## Hipótese nomeada: destinação dos votos

Para governador e senador, há candidatos com votos nominais totalizados e **zero votos nominais válidos** (por
exemplo, o senador de número 111 no Acre: 145.244 nominais, 0 válidos). São votos que o TSE não destinou como
válidos; o motivo de cada caso não foi apurado aqui. As tabelas `fontes/derivados/majoritarios-<UF>.tsv` mostram
as duas colunas lado a lado.

O projeto **adota a destinação publicada pelo TSE**: a regra é aplicada a `QT_VOTOS_NOMINAIS_VALIDOS`. Os teoremas
não avaliam se cada anulação foi juridicamente correta; mudança de destinação por decisão judicial posterior muda
os arquivos do TSE e obriga a recapturar e regerar.
