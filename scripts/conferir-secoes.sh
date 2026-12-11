#!/usr/bin/env bash
# Etapa 7: soma os votos por secao (votacao_secao) e compara com os votos nominais por municipio e zona
# (votacao_candidato_munzona) e com brancos, nulos e nulos tecnicos (detalhe_votacao_munzona), para presidente (arquivo BR, que inclui o exterior) e para governador e senador
# (um arquivo por UF). Regrava fontes/conferencias/secoes.tsv. Com EL26_SAIDA=<pasta>, grava nela.
# Sai com erro se houver qualquer divergencia. Leva varios minutos: le todos os arquivos de secao.
# Uso: bash scripts/conferir-secoes.sh
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

SAIDA="${EL26_SAIDA:-$RAIZ}"
TSE="$EL26_DADOS/tse"
MUNZONA="$TSE/votacao_candidato_munzona/votacao_candidato_munzona_2026.zip"
UFS="AC AL AM AP BA CE DF ES GO MA MG MS MT PA PB PE PI PR RJ RN RO RR RS SC SE SP TO"

mkdir -p "$SAIDA/fontes/conferencias"
nice -n 19 ionice -c 3 lake build somar
SOMAR="$RAIZ/.lake/build/bin/somar"
CSV="$TMPDIR/conferir-secoes-$$.csv"
RESUMO="$TMPDIR/conferir-secoes-$$.tsv"
DET="$TMPDIR/conferir-secoes-$$-detalhe.csv"
DETALHE="$TSE/detalhe_votacao_munzona/detalhe_votacao_munzona_2026.zip"
trap 'rm -f "$CSV" "$RESUMO" "$DET"' EXIT

"$SOMAR" cabecalho > "$RESUMO"
FALHAS=0

# conferir <rotulo> <cargos> <sufixo dos CSVs de munzona e detalhe> <zip de secoes>
conferir() {
  echo "Conferindo $1"
  unzip -p "$MUNZONA" "votacao_candidato_munzona_2026_$3.csv" | iconv -f ISO-8859-1 -t UTF-8 > "$CSV"
  unzip -p "$DETALHE" "detalhe_votacao_munzona_2026_$3.csv" | iconv -f ISO-8859-1 -t UTF-8 > "$DET"
  if ! unzip -p "$4" '*.csv' | iconv -f ISO-8859-1 -t UTF-8 \
      | nice -n 19 ionice -c 3 "$SOMAR" "$1" "$2" "$CSV" "$DET" >> "$RESUMO"; then
    FALHAS=$((FALHAS + 1))
  fi
}

conferir BR 1 BR "$TSE/votacao_secao/votacao_secao_2026_BR.zip"
for uf in $UFS; do
  conferir "$uf" 3,5 "$uf" "$TSE/votacao_secao/votacao_secao_2026_$uf.zip"
done

mv "$RESUMO" "$SAIDA/fontes/conferencias/secoes.tsv"
echo "Resumo: $SAIDA/fontes/conferencias/secoes.tsv"
if [ "$FALHAS" != 0 ]; then
  echo "ERRO: $FALHAS arquivo(s) com divergencia entre secoes e municipio/zona." >&2
  exit 1
fi
echo "Secoes conferidas: 28 de 28 arquivos sem divergencia."
