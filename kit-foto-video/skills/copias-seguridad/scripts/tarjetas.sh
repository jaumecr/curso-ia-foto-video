#!/bin/bash
# Lista las tarjetas y discos conectados al Mac, sin tocar nada.
# Para cada uno: nombre, tamaño, libre, si parece una tarjeta de cámara o grabadora,
# cuántos archivos de foto, vídeo y audio lleva, la cámara (si se puede saber) y
# la fecha del archivo más antiguo y del más nuevo.
#   bash tarjetas.sh
for v in /Volumes/*; do
  [ -d "$v" ] || continue
  nombre="$(basename "$v")"
  [ "$nombre" = "Macintosh HD" ] && continue
  info=$(df -h "$v" | awk 'NR==2{print $2" total, "$4" libres"}')
  tipo="disco"
  { [ -d "$v/DCIM" ] || [ -d "$v/PRIVATE" ] || [ -d "$v/AVCHD" ] || [ -d "$v/CLIP" ] || [ -d "$v/MISC" ]; } && tipo="TARJETA DE CÁMARA"
  gb=$(df -k "$v" | awk 'NR==2{print int($2/1048576)}')
  if [ "$tipo" = "disco" ] && [ "$gb" -gt 512 ]; then echo "· $nombre — DISCO — $info"; echo "  ruta: $v"; continue; fi
  fotos=$(find "$v" -maxdepth 5 -type f ! -name '.*' \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.rw2' -o -iname '*.cr2' -o -iname '*.cr3' -o -iname '*.arw' -o -iname '*.nef' -o -iname '*.raf' -o -iname '*.dng' -o -iname '*.heic' \) 2>/dev/null | wc -l | tr -d ' ')
  videos=$(find "$v" -maxdepth 5 -type f ! -name '.*' \( -iname '*.mov' -o -iname '*.mp4' -o -iname '*.mts' -o -iname '*.mxf' -o -iname '*.avi' \) 2>/dev/null | wc -l | tr -d ' ')
  audios=$(find "$v" -maxdepth 5 -type f ! -name '.*' \( -iname '*.wav' -o -iname '*.mp3' \) 2>/dev/null | wc -l | tr -d ' ')
  [ "$tipo" = "disco" ] && [ "$audios" -gt 0 ] && [ $((fotos+videos)) -eq 0 ] && tipo="TARJETA DE GRABADORA (probablemente)"
  find "$v" -maxdepth 4 -type f -name 'DJI_*' 2>/dev/null | head -1 | grep -q . && tipo="TARJETA DE DRON O CÁMARA DJI (probablemente)"
  primero=$(find "$v" -maxdepth 5 -type f ! -name '.*' \( -iname '*.jpg' -o -iname '*.rw2' -o -iname '*.cr3' -o -iname '*.arw' -o -iname '*.nef' -o -iname '*.mov' -o -iname '*.mp4' -o -iname '*.wav' \) 2>/dev/null | head -1)
  camara=""; [ -n "$primero" ] && camara=$(mdls -raw -name kMDItemAcquisitionModel "$primero" 2>/dev/null | grep -v -e '(null)' -e 'could not')
  # Si el Mac no lo sabe, la pista está en el nombre de las carpetas (100CANON, 100_PANA, 100MSDCF…)
  [ -z "$camara" ] && camara=$(ls "$v/DCIM" 2>/dev/null | grep -v '^\.' | head -3 | tr '\n' ' ' | sed 's/ $//') && [ -n "$camara" ] && camara="carpetas $camara"
  fechas=$(find "$v" -maxdepth 5 -type f ! -name '.*' \( -iname '*.jpg' -o -iname '*.rw2' -o -iname '*.cr2' -o -iname '*.cr3' -o -iname '*.arw' -o -iname '*.nef' -o -iname '*.raf' -o -iname '*.mov' -o -iname '*.mp4' -o -iname '*.mts' -o -iname '*.wav' -o -iname '*.mp3' \) -exec stat -f '%Sm' -t '%Y-%m-%d %H:%M' {} + 2>/dev/null | sort | sed -n '1p;$p' | paste -sd'|' - | sed 's/|/ a /')
  echo "· $nombre — $tipo — $info — fotos: $fotos · vídeos: $videos · audios: $audios${camara:+ — cámara: $camara}${fechas:+ — de $fechas}"
  echo "  ruta: $v"
done
