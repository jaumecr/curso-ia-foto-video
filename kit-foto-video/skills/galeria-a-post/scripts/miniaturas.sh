#!/bin/bash
# Copias pequeñas de una galería, sin tocar los originales (Mac).
# Uso: bash miniaturas.sh "<carpeta de la galería>" "<carpeta de miniaturas>"
# Mira también dentro de las subcarpetas. Saca una lista con nombre, carpeta y hora de captura.
set -u
ORIGEN="$1"; DESTINO="$2"
mkdir -p "$DESTINO"
LISTA="$DESTINO/lista.txt"; : > "$LISTA"
n=0; fallos=0
while IFS= read -r -d '' f; do
  rel="${f#$ORIGEN/}"; nombre="$(echo "$rel" | tr '/' '_')"; nombre="${nombre%.*}.jpg"
  if sips -Z 800 -s format jpeg "$f" --out "$DESTINO/$nombre" >/dev/null 2>&1; then
    hora="$(mdls -raw -name kMDItemContentCreationDate "$f" 2>/dev/null)"
    printf '%s\t%s\t%s\n' "$nombre" "$rel" "$hora" >> "$LISTA"; n=$((n+1))
  else fallos=$((fallos+1)); fi
done < <(find "$ORIGEN" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.heic' -o -iname '*.tif' -o -iname '*.tiff' \) -print0)
echo "Hechas: $n · Fallos: $fallos · Lista: $LISTA"
