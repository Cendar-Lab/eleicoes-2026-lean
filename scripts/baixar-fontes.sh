#!/usr/bin/env bash
# Baixa os arquivos do TSE listados em fontes/tse-arquivos.tsv para $EL26_DADOS/tse e regrava
# fontes/MANIFESTO-DADOS.sha256 (URL, Last-Modified, tamanho e SHA-256 de cada arquivo).
# Arquivo ja baixado nao e baixado de novo; para recapturar, apague-o ou use EL26_RECAPTURAR=1.
# Uso: bash scripts/baixar-fontes.sh
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

CDN="https://cdn.tse.jus.br/estatistica/sead/odsele"
LISTA="fontes/tse-arquivos.tsv"
MANIFESTO="fontes/MANIFESTO-DADOS.sha256"
HASH="$RAIZ/ferramentas/bin/el26_hash"

[ -x "$HASH" ] || make -C ferramentas/c all

NOVO="$TMPDIR/manifesto-dados-$$.tmp"
trap 'rm -f "$NOVO" "$TMPDIR/cabecalho-$$.tmp"' EXIT

{
  echo "# Manifesto SHA-256 dos arquivos do TSE (ficam fora do Git, em \$EL26_DADOS)"
  echo "# Formato: <64-hex-sha256>  <caminho-relativo-a-\$EL26_DADOS>"
  echo "# Gerado por: bash scripts/baixar-fontes.sh"
  echo "# Verificado por: (cd \"\$EL26_DADOS\" && el26_hash --verificar <este arquivo>)"
  echo "# Origem: $CDN/<caminho sem o prefixo tse/>"
} > "$NOVO"

while IFS= read -r caminho; do
  case "$caminho" in ''|'#'*) continue ;; esac
  destino="$EL26_DADOS/tse/$caminho"
  mkdir -p "$(dirname "$destino")"
  if [ "${EL26_RECAPTURAR:-0}" = 1 ]; then
    rm -f "$destino" "$destino.meta"
  fi
  if [ ! -s "$destino" ] || [ ! -s "$destino.meta" ]; then
    echo "Baixando $caminho"
    nice -n 19 ionice -c 3 curl -fsSL --retry 5 --retry-delay 10 -D "$TMPDIR/cabecalho-$$.tmp" \
      -o "$destino.parcial" "$CDN/$caminho"
    modificado=$(tr -d '\r' < "$TMPDIR/cabecalho-$$.tmp" | awk 'tolower($1)=="last-modified:"{$1="";sub(/^ /,"");v=$0} END{print v}')
    mv "$destino.parcial" "$destino"
    echo "captura_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ) last_modified=$modificado" > "$destino.meta"
  fi
  bytes=$(wc -c < "$destino")
  echo "# $(cat "$destino.meta") bytes=$bytes" >> "$NOVO"
  (cd "$EL26_DADOS" && nice -n 19 ionice -c 3 "$HASH" --gerar "tse/$caminho") >> "$NOVO"
done < "$LISTA"

mv "$NOVO" "$MANIFESTO"
echo "Manifesto regravado: $MANIFESTO ($(grep -c -v -e '^#' -e '^$' "$MANIFESTO") arquivos)"
