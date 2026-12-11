#!/usr/bin/env bash
# Ambiente de execucao do projeto eleicoes-2026-lean.
# Na KVM 4, reutiliza o toolchain Lean de /srv/matematica/.elan (somente leitura), grava temporarios em
# /srv/eleicoes-2026-lean/tmp e le os arquivos do TSE em /srv/eleicoes-2026-lean/dados. Em qualquer outra maquina,
# usa o elan do usuario (~/.elan) e as pastas tmp/ e dados/ na raiz do repositorio (ignoradas pelo Git).
# Nos dois casos limita as threads do Lean para nao competir com outros servicos.

RAIZ="${RAIZ:-$(pwd -P)}"

if [ -z "${ELAN_HOME:-}" ] && [ -d /srv/matematica/.elan ]; then
  export ELAN_HOME=/srv/matematica/.elan
fi

if [ -z "${TMPDIR:-}" ] || [ "${TMPDIR:-}" = /tmp ]; then
  if [ -d /srv/eleicoes-2026-lean ]; then
    export TMPDIR=/srv/eleicoes-2026-lean/tmp
  else
    export TMPDIR="$RAIZ/tmp"
  fi
fi

if [ -z "${EL26_DADOS:-}" ]; then
  if [ -d /srv/eleicoes-2026-lean ]; then
    export EL26_DADOS=/srv/eleicoes-2026-lean/dados
  else
    export EL26_DADOS="$RAIZ/dados"
  fi
fi

export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"

mkdir -p "$TMPDIR" "$EL26_DADOS"

ELAN_BIN="${ELAN_HOME:-$HOME/.elan}/bin"
case ":$PATH:" in
  *":$ELAN_BIN:"*) ;;
  *) [ -d "$ELAN_BIN" ] && export PATH="$ELAN_BIN:$PATH" ;;
esac
