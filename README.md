# Eleições 2026 em Lean 4

Pesquisa da **Cendar Lab**: formalizar em **Lean 4 puro** a apuração das Eleições Gerais de 2026 no Brasil
(presidente, governadores e senadores), a partir dos dados abertos do TSE.

## O que o projeto prova

1. **Resultado.** Os eleitos para presidente, governador (27 UFs) e senador (54 vagas) são os que a regra legal manda
   eleger, dados os votos nominais válidos por candidato.
2. **Totalização.** O total de cada candidato é a soma dos seus votos por município e zona, e essa soma por
   município e zona reproduz a soma das seções.

## O que o projeto não prova

- Que a urna registrou o voto do eleitor corretamente.
- A elegibilidade de candidato, nem o acerto jurídico de cada anulação de votos: a regra é aplicada aos votos
  válidos como o TSE os publicou ([hipótese nomeada](docs/01-fontes-tse.md)).
- Nada sobre deputados: o sistema proporcional ainda não foi formalizado.

As provas partem dos arquivos publicados pelo TSE, travados por SHA-256, e verificam o modelo declarado da regra.
**Ainda não houve auditoria independente** (etapa 8): ninguém além de quem escreveu revisou a leitura jurídica nem
recontou os dados com outra ferramenta.

## Dois níveis de garantia

| Nível | O que cobre | Como |
|---|---|---|
| Kernel do Lean | regra dos eleitos; soma município e zona → total por candidato | `decide` e `decide +kernel`, sem `native_decide` |
| Programa verificado | soma seção → município e zona | função com teorema de correção, executada compilada |

Cadeia completa:

| De | Para | Garantia |
|---|---|---|
| votos por seção | votos nominais por município e zona | programa verificado ([etapa 7](docs/03-secoes.md)) |
| votos nominais | votos válidos | destinação publicada pelo TSE (válidos = nominais ou zero, conferido) |
| votos válidos por município e zona | total por candidato | kernel ([etapa 6](docs/02-totalizacao.md)) |
| total por candidato | eleitos | kernel (etapas 3 a 5) |

## Estado atual (dados capturados em 11/12/2026)

- **Presidente:** primeiro turno sem maioria absoluta, os dois mais votados no segundo turno, eleito com a maioria
  dos votos válidos. Totalização das 27 UFs e do exterior nos dois turnos.
- **Governadores:** 27 de 27 UFs (21 decididas no primeiro turno, 6 no segundo).
- **Senadores:** 27 de 27 UFs; os 54 eleitos são os dois mais votados de cada uma.
- **Teoremas:** 15 gerais (com quantificador) e 113 conferências fechadas sobre os dados de 2026 (58 de resultado,
  55 de totalização). Nenhum `sorry`; axiomas só `propext`, `Quot.sound` e `Classical.choice`.
- **Seções:** 28 de 28 arquivos sem divergência, incluindo brancos, nulos e nulos técnicos
  (`fontes/conferencias/secoes.tsv`).
- **Testes:** 15 casos, 13 deles com dados alterados que o kernel prova serem rejeitados e 2 de controle.

Os arquivos do TSE ainda podiam mudar até a diplomação. Uma recaptura que altere algum hash obriga a regerar os
dados e refazer as conferências.

## Etapas

| # | Etapa | Situação |
|---|---|---|
| 0 | Fundação (repositório, CI, regras) | feita |
| 1 | Fontes do TSE e textos legais travados por SHA-256 | feita |
| 2 | Núcleo majoritário (regra e teoremas gerais) | feita |
| 3 | Presidente | feita |
| 4 | Governadores | feita: 27 de 27 UFs |
| 5 | Senadores | feita: 27 de 27 UFs, 54 eleitos |
| 6 | Totalização no kernel | feita: município e zona → total, 3 cargos, 55 teoremas |
| 7 | Soma das seções | feita: 28 de 28 arquivos sem divergência (programa verificado) |
| 8 | Auditoria independente e recaptura após a diplomação | a fazer |
| 9 | Deputados (sistema proporcional) | a fazer |

## Mapa do repositório

| Caminho | O que contém |
|---|---|
| `Eleicoes2026/Nucleo/Majoritario.lean` | maioria absoluta, dois mais votados, segundo turno e teoremas gerais |
| `Eleicoes2026/Nucleo/Conferencia.lean` | proposições decidíveis: regra × situação declarada pelo TSE |
| `Eleicoes2026/Nucleo/Totalizacao.lean` | soma por município e zona e a proposição de totalização |
| `Eleicoes2026/Nucleo/Secoes.lean` | correção da soma usada pelo programa das seções (`somar_correto`) |
| `Eleicoes2026/Presidente.lean`, `Governadores.lean`, `Senadores.lean` | resultados conferidos pelo kernel |
| `Eleicoes2026/Totalizacao/` | totalização conferida pelo kernel, por cargo |
| `Eleicoes2026/Dados/` | módulos **gerados** a partir dos arquivos do TSE (não editar) |
| `ferramentas/lean/` | `gerar` (CSV do TSE → tabelas e módulos Lean) e `somar` (conferência das seções) |
| `ferramentas/c/` | SHA-256 e verificador de manifesto em C11 |
| `fontes/` | manifestos SHA-256, textos legais, leiames do TSE, tabelas derivadas e resultado das conferências |
| `testes/` | axiomas usados e rejeição de dados alterados |
| `scripts/` | download, geração, conferência das seções e CI |
| `docs/` | [fontes e colunas](docs/01-fontes-tse.md), [totalização](docs/02-totalizacao.md), [seções](docs/03-secoes.md) |

## Como rodar

Requer Linux com `gcc`, `make`, `curl`, `unzip`, `iconv`, `ionice` e o [elan](https://github.com/leanprover/elan).
A versão do Lean está fixada em `lean-toolchain`. Sem dependências além do Lean core e da biblioteca padrão do C.

```bash
bash scripts/baixar-fontes.sh    # baixa os 32 arquivos do TSE (3,2 GB) listados em fontes/tse-arquivos.tsv
bash scripts/ci.sh               # C11 + SHA-256 das fontes + dados regenerados + Lean 4 + testes
bash scripts/conferir-secoes.sh  # soma das seções (cerca de 10 minutos)
```

Sem os arquivos do TSE, `EL26_PULAR_DADOS=1 bash scripts/ci.sh` compila e confere todos os teoremas a partir dos
dados já versionados. Se o TSE tiver republicado algum arquivo, o download regrava o manifesto com o novo hash
(`git diff` mostra) e a regeneração dos dados no CI acusa qualquer diferença.

Regras do projeto: [AGENTS.md](AGENTS.md). Licença do código e das provas: [MIT](LICENSE). Os textos legais, os leiames
e os dados em `fontes/` e `Eleicoes2026/Dados/` são documentos e dados públicos da Câmara dos Deputados e do TSE.
