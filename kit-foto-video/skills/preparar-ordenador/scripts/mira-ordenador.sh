#!/bin/bash
# Mira el ordenador (Mac) y dice qué tiene y qué herramientas de foto, vídeo y audio hay.
# Solo mira: no instala, no cambia ni borra nada.
#   bash mira-ordenador.sh
HERR="$HOME/MI ASISTENTE/HERRAMIENTAS"

echo "ORDENADOR"
modelo=$(sysctl -n hw.model 2>/dev/null)
chip=$(sysctl -n machdep.cpu.brand_string 2>/dev/null)
ram=$(( $(sysctl -n hw.memsize) / 1073741824 ))
nucleos=$(sysctl -n hw.ncpu)
arq=$(uname -m)
gpu=$(system_profiler SPDisplaysDataType 2>/dev/null | awk -F': ' '/Chipset Model/{print $2; exit}')
gpun=$(system_profiler SPDisplaysDataType 2>/dev/null | awk -F': ' '/Total Number of Cores/{print $2; exit}')
macos=$(sw_vers -productVersion)
libre=$(df -g "$HOME" | awk 'NR==2{print $4}')
total=$(df -g "$HOME" | awk 'NR==2{print $2}')
echo "- Sistema: macOS $macos · $modelo"
echo "- Procesador: $chip ($nucleos núcleos, $arq)"
echo "- Gráfica: ${gpu:-desconocida}${gpun:+ ($gpun núcleos)}"
echo "- Memoria: $ram GB"
echo "- Disco del sistema: $libre GB libres de $total GB"
if [ "$arq" = "arm64" ]; then
  echo "- Tipo: Apple Silicon (chip M). Tiene motor neuronal: la IA local y el vídeo van rápidos."
else
  echo "- Tipo: Mac con Intel. Todo funciona, pero la IA local y los vídeos 4K irán más lentos."
fi
[ "$libre" -lt 30 ] && echo "- AVISO: queda poco disco libre ($libre GB). Las herramientas grandes y los proxies necesitan sitio."

echo
echo "DISCOS CONECTADOS"
for v in /Volumes/*; do
  [ -d "$v" ] || continue; n=$(basename "$v"); [ "$n" = "Macintosh HD" ] && continue
  extra=""; { [ -d "$v/DCIM" ] || [ -d "$v/PRIVATE" ]; } && extra=" (TARJETA DE CÁMARA)"
  df -h "$v" | awk -v n="$n" -v e="$extra" 'NR==2{print "- " n ": " $4 " libres de " $2 e}'
done

echo
echo "HERRAMIENTAS (✓ la tiene · ✗ no la tiene)"
busca() { # nombre, explicación, rutas extra…
  local nombre="$1" para="$2"; shift 2; local p
  p=$(command -v "$nombre" 2>/dev/null)
  if [ -z "$p" ]; then for r in "$HERR/$nombre" "$HERR/bin/$nombre" "$@"; do [ -x "$r" ] && { p="$r"; break; }; done; fi
  if [ -n "$p" ]; then echo "✓ $nombre — $para — $p"; else echo "✗ $nombre — $para"; fi
}
# Muchos programas de vídeo llevan ffmpeg dentro (Shutter Encoder, HandBrake…): también vale.
# Se busca una carpeta que tenga ffmpeg Y ffprobe juntos, para usar los dos del mismo programa.
FF_APP=""; FP_APP=""
while IFS= read -r f; do d=$(dirname "$f"); if [ -x "$d/ffprobe" ]; then FF_APP="$f"; FP_APP="$d/ffprobe"; break; fi
done < <(find /Applications "$HOME/Applications" -maxdepth 6 -type f -name ffmpeg -perm -u+x 2>/dev/null)
[ -z "$FF_APP" ] && FF_APP=$(find /Applications -maxdepth 6 -type f -name ffmpeg -perm -u+x 2>/dev/null | head -1)
busca ffmpeg   "vídeo y audio: convertir, proxies, recortar, sacar fotogramas y audio" \
  "/opt/homebrew/bin/ffmpeg" "/usr/local/bin/ffmpeg" ${FF_APP:+"$FF_APP"}
busca ffprobe  "vídeo: leer duración, códec, resolución y fecha de un clip" \
  "/opt/homebrew/bin/ffprobe" "/usr/local/bin/ffprobe" ${FP_APP:+"$FP_APP"}
busca exiftool "fotos y vídeos: leer cámara, objetivo, fecha y hora exactas, sacar la vista previa de un RAW" \
  "/usr/local/bin/exiftool" "/opt/homebrew/bin/exiftool" "$HERR/Image-ExifTool/exiftool"
# Transcripción: whisperfile, transcribefile o whisper-cli, sueltos o dentro de otro programa, y sus modelos.
TR=""; for n in whisperfile transcribefile whisper-cli; do
  TR=$(command -v $n 2>/dev/null); [ -z "$TR" ] && for r in "$HERR/$n" "$HERR/bin/$n"; do [ -x "$r" ] && TR="$r" && break; done
  [ -z "$TR" ] && TR=$(find /Applications "$HOME/Applications" -maxdepth 7 -type f -name "$n" -perm -u+x 2>/dev/null | head -1)
  [ -n "$TR" ] && break; done
if [ -n "$TR" ]; then echo "✓ transcripción ($(basename "$TR")) — audio: pasar a texto discursos, votos y entrevistas, sin internet — $TR"
else echo "✗ transcripción — audio: pasar a texto discursos, votos y entrevistas, sin internet"; fi
MODELOS=$(find "$HERR" /Applications "$HOME/Applications" -maxdepth 7 -type f -name 'ggml-*.bin' 2>/dev/null)
[ -n "$MODELOS" ] && echo "$MODELOS" | while IFS= read -r m; do echo "  · modelo de voz: $(basename "$m") ($(du -h "$m" | cut -f1)) — $m"; done
busca sips     "fotos: cambiar tamaño y formato (viene con el Mac)"
busca mdls     "fotos y vídeos: datos básicos del archivo (viene con el Mac)"
busca rsync    "copias: copiar carpetas grandes (viene con el Mac)"
busca shasum   "copias: comprobar que una copia es idéntica (viene con el Mac)"
busca perl     "lo necesita exiftool para funcionar (viene con el Mac)"
busca python3  "para programas más avanzados (opcional)"
busca uv       "instala Python y librerías sin permisos de administrador (opcional)" "$HOME/.local/bin/uv"
busca brew     "instalador de programas para Mac (opcional; pide la contraseña del Mac)" "/opt/homebrew/bin/brew" "/usr/local/bin/brew"

echo
echo "PROGRAMAS DE FOTO Y VÍDEO"
for app in "Adobe Lightroom Classic" "Adobe Lightroom" "Adobe Premiere Pro" "Adobe Photoshop" "Adobe Media Encoder" \
           "Capture One" "DaVinci Resolve" "Final Cut Pro" "Photo Mechanic" "Aftershoot" "Imagen" "Shutter Encoder" \
           "Google Drive" "Dropbox" "WhatsApp" "Claude"; do
  encontrado=$(find /Applications "$HOME/Applications" -maxdepth 2 -iname "$app*.app" 2>/dev/null | head -1)
  [ -n "$encontrado" ] && echo "✓ $(basename "$encontrado" .app)"
done

echo
echo "PERMISOS ÚTILES"
# Solo se mira si existe la carpeta de WhatsApp; no se abre nada.
if [ -d "$HOME/Library/Group Containers/group.net.whatsapp.WhatsApp.shared" ]; then
  echo "- WhatsApp de escritorio instalado. Para que el asistente lo lea hace falta «Acceso total al disco» (receta conectar)."
fi
