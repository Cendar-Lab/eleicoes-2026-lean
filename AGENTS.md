# Regras do projeto (`Cendar-Lab/eleicoes-2026-lean`)

Leia antes de qualquer alteração. O padrão geral de Git e máquinas do grupo está em `Msc-Company-Org/factory`
(`agentes/padrao-trabalho.md`). Projeto irmão, com as mesmas regras de rigor: `Cendar-Lab/constituicao-1988-lean`.

## Regras de rigor (inegociáveis)

1. **Zero Python.** Ferramenta auxiliar é escrita em Lean 4 (`ferramentas/lean/`) ou em C11
   (`gcc -Wall -Wextra -Werror -Wpedantic`), com shell POSIX mínimo só para orquestração. O `scripts/ci.sh` falha se
   encontrar `.py`, `requirements.txt` ou `pyproject.toml`.
2. **Zero prova incompleta.** `sorry`, `admit`, `axiom`, `native_decide`, `unsafe` e `partial` quebram o CI em
   `Eleicoes2026/`. Essas palavras não aparecem nem em comentário. Programas em `ferramentas/lean/` podem usar
   `partial` em laço de leitura de arquivo, e só ali.
3. **Dado oficial nunca sai da memória.** Todo número de voto vem de arquivo do TSE registrado em
   `fontes/MANIFESTO-DADOS.sha256` (URL, data da captura, tamanho e SHA-256). Texto legal vem de arquivo registrado em
   `fontes/MANIFESTO.sha256`.
4. **`Eleicoes2026/Dados/` é gerado**, nunca editado à mão. O CI regenera a partir das fontes travadas e compara byte a
   byte.
5. **Dois níveis de garantia, sempre rotulados.** "Conferido pelo kernel" (teorema fechado por `decide`/`rfl`) não se
   mistura com "execução de programa verificado" (soma das seções). Relatório e README dizem qual é qual.
6. **Escolha interpretativa tem nome.** Voto sub judice, eleição anulada, empate e qualquer leitura jurídica entram como
   hipótese explícita, nunca escondidos no código.
7. **Não afirmar mais do que foi provado.** O projeto prova que o resultado declarado decorre dos dados publicados pelo
   TSE segundo a regra legal. Não prova que a urna registrou o voto certo, nem elegibilidade.
8. **Quem revisa não é quem formalizou.** Módulo só é dado como revisado depois de conferência por outro agente ou por
   revisor humano.
9. **Errata visível.** Erro de modelagem ou de leitura dos dados vira errata datada em `docs/erratas.md`.
10. **Repositório público (decisão do titular em 11/12/2026), ainda sem auditoria independente.** Não registre aqui
    IP, hostname, credenciais, e-mail pessoal nem caminhos internos além dos de `scripts/env-kvm4.sh`. Commits saem com
    o autor `Cendar Lab` e e-mail `noreply` do GitHub. Divulgação externa (posts, artigos) depende do titular.

## Operação na KVM 4

- Diretório: `/srv/eleicoes-2026-lean/{repo,dados,tmp,runs}`. Os zips do TSE ficam em `dados/`, fora do Git.
- Todo build e todo processamento roda com `nice -n 19 ionice -c 3` e `LEAN_NUM_THREADS=2` (`scripts/env-kvm4.sh`).
- O toolchain Lean é o de `/srv/matematica/.elan`, só leitura.
- Não rode `apt`, não abra portas, não crie serviço ou cron, não toque fora de `/srv/eleicoes-2026-lean`.
- Não crie `.github/workflows/*` (regra do grupo: sem GitHub Actions).

## Git

- Uma etapa = uma branch `feat/etapa-N-<assunto>` = um PR. Commits `tipo(escopo): descrição`, em português.
- Decisão do titular (11/12/2026): este repositório não é operado pelo robô `prs-em-dia`. Com `bash scripts/ci.sh`
  verde na KVM 4, o PR é mesclado na `main` na hora.
- Antes de encerrar: `bash scripts/ci.sh` verde na KVM 4, `git status` limpo e nenhum commit só local.
