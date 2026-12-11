# Eleições 2026 em Lean 4

Pesquisa da **Cendar Lab**: formalizar em **Lean 4 puro** a apuração das Eleições Gerais de 2026 no Brasil, a partir
dos dados abertos do TSE.

## O que o projeto prova

1. **Resultado:** os eleitos para presidente, governador (27 UFs) e senador (54 vagas) são os que a regra legal manda
   eleger, dados os totais oficiais por candidato.
2. **Totalização:** a soma dos votos por seção reproduz os totais oficiais (seção → município/zona → UF → Brasil).

## O que o projeto não prova

Que a urna registrou o voto do eleitor corretamente, nem a elegibilidade de candidato. As provas partem dos arquivos
publicados pelo TSE, travados por SHA-256, e verificam o modelo declarado da regra legal.

## Dois níveis de garantia

| Nível | O que cobre | Como |
|---|---|---|
| Kernel do Lean | regra dos eleitos; somas município/zona → UF → Brasil | `decide` e `decide +kernel`, sem `native_decide` |
| Programa verificado | soma seção → município/zona | função com teorema de correção, executada compilada |

## Etapas

| # | Etapa | Situação |
|---|---|---|
| 0 | Fundação (repositório, CI, regras) | feita |
| 1 | Fontes do TSE e textos legais travados por SHA-256 | feita |
| 2 | Núcleo majoritário (regra e teoremas gerais) | feita |
| 3 | Presidente | feita: 3 teoremas conferidos pelo kernel |
| 4 | Governadores | feita: 27 de 27 UFs conferidas pelo kernel |
| 5 | Senadores | feita: 27 de 27 UFs, 54 eleitos conferidos pelo kernel |
| 6 | Totalização no kernel | feita: município e zona → total, 3 cargos, 55 teoremas |
| 7 | Totalização das seções | feita: 28 de 28 arquivos sem divergência (programa verificado) |
| 8 | Auditoria independente e relatório | a fazer |
| 9 | Deputados (sistema proporcional) | depois |

## Como rodar

Requer Linux com `gcc`, `make`, `curl`, `ionice` e o [elan](https://github.com/leanprover/elan). A versão do Lean
está fixada em `lean-toolchain`. Sem dependências além do Lean core e da biblioteca padrão do C.

```bash
bash scripts/baixar-fontes.sh   # baixa os arquivos do TSE listados em fontes/tse-arquivos.tsv
bash scripts/ci.sh              # C11 + SHA-256 das fontes + dados regenerados + Lean 4 + testes
bash scripts/conferir-secoes.sh # soma das seções (cerca de 10 minutos)
```

Regras do projeto: [AGENTS.md](AGENTS.md).
