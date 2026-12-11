#!/usr/bin/env bash
# Verificacao completa: C11 + ASan/UBSan + SHA-256 das fontes + dados regenerados + Lean 4 + auditoria de regras.
# EL26_PULAR_DADOS=1 pula o que depende dos arquivos do TSE (hash dos zips e regeneracao), para maquina sem eles.
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

echo "== [1/8] Compilando ferramentas C (C11 estrito) =="
nice -n 19 ionice -c 3 make -C ferramentas/c clean all

echo "== [2/8] Testes das ferramentas C (ASan + UBSan) =="
nice -n 19 ionice -c 3 make -C ferramentas/c test

echo "== [3/8] Manifesto SHA-256 das fontes versionadas =="
./ferramentas/bin/el26_hash --verificar fontes/MANIFESTO.sha256

echo "== [4/8] Manifesto SHA-256 dos arquivos do TSE em $EL26_DADOS =="
if [ "${EL26_PULAR_DADOS:-0}" = 1 ]; then
  echo "AVISO: EL26_PULAR_DADOS=1, conferencia dos arquivos do TSE pulada."
else
  (cd "$EL26_DADOS" && nice -n 19 ionice -c 3 "$RAIZ/ferramentas/bin/el26_hash" --verificar "$RAIZ/fontes/MANIFESTO-DADOS.sha256")
fi

echo "== [5/8] Regenerando dados a partir dos arquivos do TSE e comparando byte a byte =="
if [ "${EL26_PULAR_DADOS:-0}" = 1 ]; then
  echo "AVISO: EL26_PULAR_DADOS=1, regeneracao pulada."
else
  REGEN="$TMPDIR/regen-$$"
  trap 'rm -rf "$REGEN"' EXIT
  EL26_SAIDA="$REGEN" bash scripts/gerar-dados.sh
  for gerado in $(find fontes/derivados Eleicoes2026/Dados -type f | sort); do
    if ! cmp -s "$gerado" "$REGEN/$gerado"; then
      echo "ERRO: $gerado diverge do que os arquivos do TSE geram. Rode scripts/gerar-dados.sh." >&2
      exit 1
    fi
  done
  NO_REPO=$(find fontes/derivados Eleicoes2026/Dados -type f | wc -l)
  NA_REGEN=$(cd "$REGEN" && find fontes/derivados Eleicoes2026/Dados -type f | wc -l)
  if [ "$NO_REPO" != "$NA_REGEN" ]; then
    echo "ERRO: $NO_REPO arquivos gerados no repositorio, $NA_REGEN na regeneracao." >&2
    exit 1
  fi
  echo "$NO_REPO arquivos gerados reproduzidos byte a byte."
fi

echo "== [6/8] Compilando biblioteca Lean 4 ($(lean --version | head -n 1)) =="
nice -n 19 ionice -c 3 lake build

echo "== [7/8] Testes: axiomas usados e rejeicao de resultados errados =="
AXIOMAS=$(nice -n 19 ionice -c 3 lake env lean testes/Axiomas.lean)
echo "$AXIOMAS"
FORA=$(echo "$AXIOMAS" | grep -o '\[.*\]' | tr -d '[] ' | tr ',' '\n' | grep -v -x -E 'propext|Quot\.sound|Classical\.choice' || true)
if [ -n "$FORA" ]; then
  echo "ERRO: axioma fora dos 3 permitidos: $FORA" >&2
  exit 1
fi
nice -n 19 ionice -c 3 lake env lean testes/Rejeicoes.lean
nice -n 19 ionice -c 3 lake env lean testes/RejeicoesTotalizacao.lean
echo "Axiomas dentro do permitido; resultados errados rejeitados."

echo "== [8/8] Auditoria de regras =="
PROIBIDOS='(^|[^A-Za-z0-9_])(sorry|admit|axiom|native_decide|unsafe|partial)($|[^A-Za-z0-9_])'
if grep -rnE "$PROIBIDOS" Eleicoes2026.lean Eleicoes2026 testes/Rejeicoes.lean testes/RejeicoesTotalizacao.lean 2>/dev/null; then
  echo "ERRO: termo proibido na biblioteca (AGENTS.md, regra 2)." >&2
  exit 1
fi
echo "Biblioteca sem termos proibidos."
PYTHON=$(git ls-files | grep -E '(\.py$|(^|/)requirements\.txt$|(^|/)pyproject\.toml$)' || true)
if [ -n "$PYTHON" ]; then
  echo "ERRO: arquivo Python no repositorio (AGENTS.md, regra 1):" >&2
  echo "$PYTHON" >&2
  exit 1
fi
echo "Repositorio sem Python."
if [ -d .github/workflows ]; then
  echo "ERRO: .github/workflows nao e permitido." >&2
  exit 1
fi

echo ""
echo "CI VERDE: C11 + ASan/UBSan + SHA-256 + dados regenerados + Lean 4 + testes + auditoria OK."

if [ "${EL26_SECOES:-0}" = 1 ]; then
  echo ""
  echo "== [extra] Soma das secoes (EL26_SECOES=1) =="
  SECOES="$TMPDIR/secoes-$$"
  EL26_SAIDA="$SECOES" bash scripts/conferir-secoes.sh
  if ! cmp -s fontes/conferencias/secoes.tsv "$SECOES/fontes/conferencias/secoes.tsv"; then
    rm -rf "$SECOES"
    echo "ERRO: fontes/conferencias/secoes.tsv diverge da conferencia refeita." >&2
    exit 1
  fi
  rm -rf "$SECOES"
  echo "CI VERDE tambem na soma das secoes."
fi
