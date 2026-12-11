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
UFS="AC AL AM AP BA CE DF ES GO MA MG MS MT PA PB PE PI PR RJ RN RO RR RS SC SE SP TO"

mkdir -p "$SAIDA/fontes/derivados" "$SAIDA/Eleicoes2026/Dados/Governador" "$SAIDA/Eleicoes2026/Dados/Senador"
nice -n 19 ionice -c 3 lake build gerar
GERAR="$RAIZ/.lake/build/bin/gerar"

# csv_do_tse <arquivo dentro do zip>: escreve o CSV em UTF-8 na saida padrao.
csv_do_tse() {
  unzip -p "$MUNZONA" "$1" | iconv -f ISO-8859-1 -t UTF-8
}

# modulo <Sufixo> <tabela> <CD_CARGO> <SG_UE> <arquivo.lean>: grava o modulo Lean (caminhos relativos a $SAIDA).
modulo() {
  (cd "$SAIDA" && "$GERAR" lean "$1" "$2" "$3" "$4" > "$5.tmp" && mv "$5.tmp" "$5")
}

echo "Presidente (CD_CARGO=1, unidade eleitoral BR)"
csv_do_tse votacao_candidato_munzona_2026_BR.csv \
  | nice -n 19 ionice -c 3 "$GERAR" tsv 1 > "$SAIDA/fontes/derivados/presidente.tsv"
modulo Presidente fontes/derivados/presidente.tsv 1 BR Eleicoes2026/Dados/Presidente.lean

for uf in $UFS; do
  echo "Governador e senador (CD_CARGO=3 e 5), $uf"
  csv_do_tse "votacao_candidato_munzona_2026_$uf.csv" \
    | nice -n 19 ionice -c 3 "$GERAR" tsv 3,5 > "$SAIDA/fontes/derivados/majoritarios-$uf.tsv"
  modulo "Governador.$uf" "fontes/derivados/majoritarios-$uf.tsv" 3 "$uf" "Eleicoes2026/Dados/Governador/$uf.lean"
  modulo "Senador.$uf" "fontes/derivados/majoritarios-$uf.tsv" 5 "$uf" "Eleicoes2026/Dados/Senador/$uf.lean"
done

echo "Dados gerados em $SAIDA"
