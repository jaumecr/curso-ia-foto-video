---
name: video-basico
description: Hace las tareas repetitivas de vídeo con ffmpeg sin tocar los originales: proxies para montar ligero, sacar el audio, convertir clips de cámaras antiguas o de móvil, sacar fotogramas para elegir portada, unir trozos, y decir qué hay en una carpeta de vídeos (duración, resolución, cámara, hora). Úsala cuando un videógrafo diga «hazme proxies», «Premiere va lento», «convierte estos vídeos», «saca el audio de…», «sácame fotogramas», «qué hay en esta carpeta», «cuánto dura todo esto», o cuando otra receta necesite preparar vídeo.
---

# Vídeo básico

Lee antes `MI ORDENADOR.txt` (dónde está ffmpeg, qué ordenador es) y `REGLAS.txt`, si
existen. Si no tiene ffmpeg, ofrece la receta `preparar-ordenador`. Usa ffmpeg y ffprobe
de la misma carpeta.

Si no existe `MI ORDENADOR.txt`, lanza el programa de mirar de la receta `preparar-ordenador`
(solo mira, no instala) para saber dónde están ffmpeg, exiftool y la transcripción, y apúntalo.

## Lo que no se negocia

- **Los originales no se tocan.** Todo lo nuevo va a una carpeta hermana (`PROXY`,
  `AUDIO`, `FOTOGRAMAS`, `CONVERTIDOS`) o a la que diga la persona.
- **Nada de borrar** archivos, ni siquiera los que se acaban de generar mal: se apartan.
- **Se comprueba el resultado:** cada archivo nuevo se abre con ffprobe (duración igual a la
  del original, se puede leer). «No ha dado error» no es lo mismo que «está bien».
- Antes de un trabajo grande, **comprueba el espacio** y di cuánto ocupará más o menos.

## Lo que sabe hacer

**La hora de los vídeos:** en los MOV y MP4, exiftool da la hora en tiempo universal (UTC)
salvo que se le pida la local: usa siempre `exiftool -api QuickTimeUTC`. Si no, un vídeo y un
audio grabados a la vez parecerán separados por una o dos horas. Si aun así todas las cámaras
salen desplazadas lo mismo respecto a la grabadora, sospecha de la zona horaria antes que de
los relojes.

**¿Qué hay en esta carpeta?** Con ffprobe y exiftool: número de clips, duración total,
resolución y fotogramas por segundo, cámara (por modelo o por nombre de archivo) y la hora
real de grabación. En una tabla corta, agrupado por cámara. Avisa si hay clips de otra
fecha, y si se mezclan fotogramas por segundo distintos (25 y 30): conviene saberlo antes de
montar.

**Proxies** (copias ligeras para montar). Por defecto 1080p en H.264, buena calidad para
ver (unos 8 Mbps), mismo nombre que el original, audio incluido. Si monta en Premiere,
explica cómo vincularlos (en Premiere en español: clic derecho → Proxy → Adjuntar
proxies) o ofrece hacerlo por él si tiene esa
herramienta. En Mac con chip M, usa la codificación por hardware si va más rápida
(`h264_videotoolbox`). Lánzalo en segundo plano y di cuánto lleva.

**Sacar el audio** de un clip, en WAV, para transcribir o para música.

**Convertir** clips que el programa de montaje no lee bien (cámaras antiguas, móviles con
velocidad variable) a un formato estable, con el mismo nombre y `_conv` al final.

**Fotogramas** para portadas o miniaturas: uno cada N segundos o en minutos concretos, en
JPG a tamaño completo.

**Unir trozos** de una toma que la cámara partió en varios archivos, sin volver a
comprimir, solo si todos son del mismo formato.

## Al acabar

Una línea por tarea: cuántos archivos, dónde están, cuánto ocupan, y si alguno falló
(cuál y por qué, en sencillo). Apunta en `ESTADO.txt` lo que quede a medias.
