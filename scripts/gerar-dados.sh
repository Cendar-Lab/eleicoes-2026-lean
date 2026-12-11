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
D=Eleicoes2026/Dados

mkdir -p "$SAIDA/fontes/derivados" "$SAIDA/$D/Governador" "$SAIDA/$D/Senador" \
  "$SAIDA/$D/Zonas/Presidente" "$SAIDA/$D/Zonas/Governador" "$SAIDA/$D/Zonas/Senador"
nice -n 19 ionice -c 3 lake build gerar
GERAR="$RAIZ/.lake/build/bin/gerar"
CSV="$TMPDIR/gerar-dados-$$.csv"
trap 'rm -f "$CSV"' EXIT

# csv_do_tse <arquivo dentro do zip>: grava o CSV em UTF-8 em $CSV.
csv_do_tse() {
  unzip -p "$MUNZONA" "$1" | iconv -f ISO-8859-1 -t UTF-8 > "$CSV"
}

# modulo <Sufixo> <tabela> <CD_CARGO> <SG_UE> <arquivo.lean>: grava o modulo Lean (caminhos relativos a $SAIDA).
modulo() {
  (cd "$SAIDA" && "$GERAR" lean "$1" "$2" "$3" "$4" > "$5.tmp" && mv "$5.tmp" "$5")
}

# zonas <SG_UF> <pedido>...: grava os modulos de votos por municipio e zona (caminhos relativos a $SAIDA).
zonas() {
  (cd "$SAIDA" && nice -n 19 ionice -c 3 "$GERAR" zonas "$@" < "$CSV")
}

echo "Presidente (CD_CARGO=1, unidade eleitoral BR)"
csv_do_tse votacao_candidato_munzona_2026_BR.csv
nice -n 19 ionice -c 3 "$GERAR" tsv 1 < "$CSV" > "$SAIDA/fontes/derivados/presidente.tsv"
modulo Presidente fontes/derivados/presidente.tsv 1 BR "$D/Presidente.lean"
for uf in $UFS ZZ; do
  zonas "$uf" "1:Zonas.Presidente.$uf:$D/Zonas/Presidente/$uf.lean"
done

for uf in $UFS; do
  echo "Governador e senador (CD_CARGO=3 e 5), $uf"
  csv_do_tse "votacao_candidato_munzona_2026_$uf.csv"
  nice -n 19 ionice -c 3 "$GERAR" tsv 3,5 < "$CSV" > "$SAIDA/fontes/derivados/majoritarios-$uf.tsv"
  modulo "Governador.$uf" "fontes/derivados/majoritarios-$uf.tsv" 3 "$uf" "$D/Governador/$uf.lean"
  modulo "Senador.$uf" "fontes/derivados/majoritarios-$uf.tsv" 5 "$uf" "$D/Senador/$uf.lean"
  zonas "$uf" "3:Zonas.Governador.$uf:$D/Zonas/Governador/$uf.lean" "5:Zonas.Senador.$uf:$D/Zonas/Senador/$uf.lean"
done

echo "Dados gerados em $SAIDA"
