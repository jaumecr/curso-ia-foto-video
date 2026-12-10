#!/bin/bash
# Copia comprobada (Mac). No borra NUNCA nada, ni en el origen ni en el destino.
#
#   bash copia.sh copiar    "<origen>" "<destino>"   copia lo que falte y lo comprueba
#   bash copia.sh comprobar "<origen>" "<destino>"   solo mira: qué falta o es distinto
#
# - Un archivo que ya está en el destino con el mismo tamaño y la misma huella se salta.
# - Si en el destino hay uno con el mismo nombre pero distinto, NO se pisa: el nuevo se
#   guarda con « (2)» delante de la extensión y se avisa.
# - La huella: el archivo entero si pesa menos de 64 MB; si pesa más, tres trozos de 8 MB
#   (principio, mitad y final) más el tamaño. Es rápida y caza copias rotas o a medias.
# - Al final escribe un informe de texto y lo dice. Sale con 0 si todo está bien.
set -u
MODO="${1:-}"; ORIGEN="${2:-}"; DESTINO="${3:-}"
if [ -z "$MODO" ] || [ -z "$ORIGEN" ] || [ -z "$DESTINO" ]; then
  echo "Uso: bash copia.sh copiar|comprobar \"<origen>\" \"<destino>\""; exit 2; fi
ORIGEN="${ORIGEN%/}"; DESTINO="${DESTINO%/}"
[ -d "$ORIGEN" ] || { echo "No encuentro la carpeta de origen: $ORIGEN"; exit 2; }
[ "$MODO" = "comprobar" ] && { [ -d "$DESTINO" ] || { echo "No encuentro la carpeta de destino: $DESTINO"; exit 2; }; }

TROZO=$((8*1024*1024)); PEQUE=$((64*1024*1024))
tamano() { stat -f %z "$1"; }
huella() {
  local f="$1" t; t=$(tamano "$f")
  if [ "$t" -le "$PEQUE" ]; then shasum -a 1 "$f" | cut -d' ' -f1; return; fi
  local medio=$(( (t / 2) / TROZO )) final=$(( (t - TROZO) / TROZO ))
  { dd if="$f" bs=$TROZO count=1 2>/dev/null
    dd if="$f" bs=$TROZO skip=$medio count=1 2>/dev/null
    dd if="$f" bs=$TROZO skip=$final count=1 2>/dev/null
    echo "$t"; } | shasum -a 1 | cut -d' ' -f1
}
libre_mb() { df -m "$1" | awk 'NR==2{print $4}'; }

AHORA=$(date '+%Y-%m-%d %H.%M.%S')
if [ "$MODO" = "copiar" ]; then
  # Espacio: solo cuenta lo que todavía no está en el destino con el mismo tamaño.
  NECESITA=0
  while IFS= read -r -d '' f; do
    d="$DESTINO/${f#$ORIGEN/}"
    if [ ! -f "$d" ] || [ "$(tamano "$f")" != "$(tamano "$d")" ]; then NECESITA=$((NECESITA + $(tamano "$f"))); fi
  done < <(find "$ORIGEN" -type f ! -name '.*' -print0)
  NECESITA=$((NECESITA/1048576 + 1))
  existe="$DESTINO"; while [ ! -d "$existe" ]; do existe="$(dirname "$existe")"; done
  LIBRE=$(libre_mb "$existe")
  if [ "$NECESITA" -gt "${LIBRE:-0}" ]; then
    echo "NO CABE: hacen falta ${NECESITA} MB y en el destino quedan ${LIBRE} MB. No he copiado nada."; exit 3; fi
  mkdir -p "$DESTINO" || { echo "No puedo crear el destino: $DESTINO"; exit 2; }
fi
# Los informes no se dejan dentro de lo copiado: van a «MI ASISTENTE/INFORMES DE COPIA».
CARPETA_INFORMES="${CARPETA_INFORMES:-$HOME/MI ASISTENTE/INFORMES DE COPIA}"
mkdir -p "$CARPETA_INFORMES" 2>/dev/null || CARPETA_INFORMES="${TMPDIR:-/tmp}"
ETIQUETA=$(basename "$ORIGEN" | tr '/:' '--')
if [ "$MODO" = "copiar" ]; then INFORME="$CARPETA_INFORMES/$AHORA COPIA $ETIQUETA.txt"
else INFORME="$CARPETA_INFORMES/$AHORA COMPROBACIÓN $ETIQUETA.txt"; fi
: > "$INFORME" 2>/dev/null || INFORME="${TMPDIR:-/tmp}/_informe_copia_$$.txt"
TOTAL_PREVISTO=$(find "$ORIGEN" -type f ! -name '.*' ! -path '*/.Spotlight-V100/*' ! -path '*/.Trashes/*' | wc -l | tr -d ' ')
echo "Archivos a revisar: $TOTAL_PREVISTO"

total=0; iguales=0; copiados=0; renombrados=0; faltan=0; distintos=0; fallos=0
while IFS= read -r -d '' f; do
  rel="${f#$ORIGEN/}"; d="$DESTINO/$rel"; total=$((total+1))
  [ $((total % 50)) -eq 0 ] && echo "… $total de $TOTAL_PREVISTO"
  if [ -f "$d" ] && [ "$(tamano "$f")" = "$(tamano "$d")" ] && [ "$(huella "$f")" = "$(huella "$d")" ]; then
    iguales=$((iguales+1)); continue; fi
  if [ "$MODO" = "comprobar" ]; then
    if [ -f "$d" ]; then distintos=$((distintos+1)); echo "DISTINTO  $rel" >> "$INFORME"
    else faltan=$((faltan+1)); echo "FALTA     $rel" >> "$INFORME"; fi
    continue; fi
  destino_final="$d"
  if [ -e "$d" ]; then
    base="${d%.*}"; ext="${d##*.}"; [ "$base" = "$d" ] && ext="" || ext=".$ext"
    n=2; while [ -e "$base ($n)$ext" ]; do n=$((n+1)); done
    destino_final="$base ($n)$ext"; renombrados=$((renombrados+1))
    echo "YA HABÍA UNO DISTINTO CON ESE NOMBRE, guardado como: ${destino_final#$DESTINO/}" >> "$INFORME"
  fi
  mkdir -p "$(dirname "$destino_final")"
  if cp -p "$f" "$destino_final" && [ "$(tamano "$f")" = "$(tamano "$destino_final")" ] && [ "$(huella "$f")" = "$(huella "$destino_final")" ]; then
    copiados=$((copiados+1))
  else
    fallos=$((fallos+1)); echo "FALLO AL COPIAR  $rel" >> "$INFORME"
  fi
done < <(find "$ORIGEN" -type f ! -name '.*' ! -path '*/.Spotlight-V100/*' ! -path '*/.Trashes/*' -print0)

if [ "$MODO" = "copiar" ]; then
  RESUMEN="Copia $AHORA · $ORIGEN → $DESTINO · archivos: $total · ya estaban: $iguales · copiados y comprobados: $copiados · guardados con otro nombre: $renombrados · fallos: $fallos"
else
  RESUMEN="Comprobación $AHORA · $ORIGEN contra $DESTINO · archivos: $total · iguales: $iguales · faltan: $faltan · distintos: $distintos"
fi
{ echo "$RESUMEN"; echo; } | cat - "$INFORME" > "$INFORME.tmp" && mv "$INFORME.tmp" "$INFORME"
echo "$RESUMEN"
echo "Informe: $INFORME"
if [ $((fallos+faltan+distintos)) -eq 0 ]; then echo "TODO BIEN"; exit 0; else echo "HAY COSAS QUE MIRAR"; exit 1; fi
