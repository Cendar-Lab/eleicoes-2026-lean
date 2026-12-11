#!/usr/bin/env bash
# Regenera as tabelas derivadas (fontes/derivados/) e os modulos Eleicoes2026/Dados/ a partir dos arquivos do TSE
# em $EL26_DADOS. Com EL26_SAIDA=<pasta>, grava nessa pasta em vez de gravar no repositorio (usado pelo ci.sh para
# comparar byte a byte).
# Uso: bash scripts/gerar-dados.sh
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

SAIDA="${EL26_SAIDA:-$RAIZ}"
MUNZONA="$EL26_DADOS/tse/votacao_candidato_munzona/votacao_candidato_munzona_2026.zip"

mkdir -p "$SAIDA/fontes/derivados" "$SAIDA/Eleicoes2026/Dados"
nice -n 19 ionice -c 3 lake build gerar
GERAR="$RAIZ/.lake/build/bin/gerar"

# csv_do_tse <arquivo dentro do zip>: escreve o CSV em UTF-8 na saida padrao.
csv_do_tse() {
  unzip -p "$MUNZONA" "$1" | iconv -f ISO-8859-1 -t UTF-8
}

echo "Presidente (CD_CARGO=1, unidade eleitoral BR)"
csv_do_tse votacao_candidato_munzona_2026_BR.csv | nice -n 19 "$GERAR" tsv 1 > "$SAIDA/fontes/derivados/presidente.tsv"
(cd "$SAIDA" && "$GERAR" lean Presidente fontes/derivados/presidente.tsv BR > Eleicoes2026/Dados/Presidente.lean.tmp)
mv "$SAIDA/Eleicoes2026/Dados/Presidente.lean.tmp" "$SAIDA/Eleicoes2026/Dados/Presidente.lean"

echo "Dados gerados em $SAIDA"
