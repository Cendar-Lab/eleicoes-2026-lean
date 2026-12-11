#!/usr/bin/env bash
# Verificacao completa: C11 + ASan/UBSan + SHA-256 das fontes + Lean 4 + auditoria de regras.
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

echo "== [1/6] Compilando ferramentas C (C11 estrito) =="
nice -n 19 ionice -c 3 make -C ferramentas/c clean all

echo "== [2/6] Testes das ferramentas C (ASan + UBSan) =="
nice -n 19 ionice -c 3 make -C ferramentas/c test

echo "== [3/6] Manifesto SHA-256 das fontes versionadas =="
./ferramentas/bin/el26_hash --verificar fontes/MANIFESTO.sha256

echo "== [4/6] Manifesto SHA-256 dos arquivos do TSE em $EL26_DADOS =="
ENTRADAS_DADOS=$(grep -c -v -e '^#' -e '^$' fontes/MANIFESTO-DADOS.sha256 || true)
if [ "$ENTRADAS_DADOS" = 0 ]; then
  echo "Manifesto de dados ainda vazio (etapa 1 nao concluida)."
elif [ "${EL26_PULAR_DADOS:-0}" = 1 ]; then
  echo "AVISO: EL26_PULAR_DADOS=1, conferencia dos $ENTRADAS_DADOS arquivos do TSE pulada."
else
  (cd "$EL26_DADOS" && nice -n 19 ionice -c 3 "$RAIZ/ferramentas/bin/el26_hash" --verificar "$RAIZ/fontes/MANIFESTO-DADOS.sha256")
fi

echo "== [5/6] Compilando biblioteca Lean 4 ($(lean --version | head -n 1)) =="
nice -n 19 ionice -c 3 lake build

echo "== [6/6] Auditoria de regras =="
PROIBIDOS='(^|[^A-Za-z0-9_])(sorry|admit|axiom|native_decide|unsafe|partial)($|[^A-Za-z0-9_])'
if grep -rnE "$PROIBIDOS" Eleicoes2026.lean Eleicoes2026 2>/dev/null; then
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
echo "CI VERDE: C11 + ASan/UBSan + SHA-256 + Lean 4 + auditoria OK."
