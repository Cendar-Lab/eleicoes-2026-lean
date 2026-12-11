# Soma das seções (etapa 7)

## Nível de garantia

**Execução de programa verificado**, não "conferido pelo kernel". São dezenas de milhões de linhas de seção; não
cabem como literais no kernel.

- Provado no Lean (`Eleicoes2026/Nucleo/Secoes.lean`): `somar_correto`. Acumular as linhas numa tabela com
  `acumular` dá, para cada chave, exatamente a soma dos votos das linhas daquela chave.
- Executado: `lake exe somar`, que usa esse mesmo `acumular` linha a linha.
- Fora da prova, declarado: a leitura do CSV, o laço de entrada e saída, a comparação final e o compilador do Lean.

## O que o programa confere

Para presidente (arquivo `BR`, que inclui o exterior) e para governador e senador (um arquivo por UF):

1. **Seções × município e zona.** A soma de `QT_VOTOS` de `votacao_secao` por (cargo, turno, município, zona,
   votável) é igual à soma de `QT_VOTOS_NOMINAIS` de `votacao_candidato_munzona` para cada candidato.
2. **Brancos, nulos e nulos técnicos.** Por cargo e turno, os votos de seção em branco (votável 95), nulos (96) e
   dados a votável que não consta em `votacao_candidato_munzona` são iguais a `QT_VOTOS_BRANCOS`,
   `QT_VOTOS_NULOS` e `QT_VOTOS_NULOS_TECNICOS` de `detalhe_votacao_munzona`.
3. **Destinação.** Em cada linha de `votacao_candidato_munzona`, os votos válidos são iguais aos nominais ou são
   zero (coluna `LINHAS_OUTRA_DESTINACAO` = 0).

Resultado em `fontes/conferencias/secoes.tsv`, uma linha por arquivo. `bash scripts/conferir-secoes.sh` refaz tudo
(cerca de 10 minutos na KVM 4) e sai com erro se houver divergência. No CI, roda com `EL26_SECOES=1`.

## Como as etapas se encadeiam

| De | Para | Etapa | Garantia |
|---|---|---|---|
| votos por seção | votos nominais por município e zona | 7 | programa verificado |
| votos nominais | votos válidos por município e zona | hipótese nomeada | destinação publicada pelo TSE (válidos = nominais ou zero) |
| votos válidos por município e zona | total por candidato | 6 | kernel |
| total por candidato | eleitos | 3 a 5 | kernel |

## Achado

Há votos de seção para votáveis que não constam na lista de candidatos (por exemplo, 5.246 votos para o número 28
na eleição presidencial). São exatamente os "nulos técnicos" do arquivo de detalhe do TSE, e a conferência 2 os
fecha por cargo e turno.
