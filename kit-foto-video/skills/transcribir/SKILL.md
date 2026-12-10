---
name: transcribir
description: Pasa a texto el audio de una boda o un evento (discursos, votos, entrevistas, ceremonia) en el propio ordenador y sin internet, saca subtítulos en español y en inglés, y busca las mejores frases para el film o el tráiler. Nunca toca los originales. Úsala cuando un videógrafo o fotógrafo diga «pásame a texto…», «transcribe los discursos», «hazme los subtítulos», «busca la mejor frase de los votos», «qué dijo el padrino», o pase un audio o un vídeo con voz.
---

# Transcribir y buscar frases

Es la mejor forma de empezar con la IA en vídeo: aburrida, segura y ahorra horas.

## Antes

- Lee `MI ORDENADOR.txt` y la ficha del cliente si existen. Si no hay `MI ORDENADOR.txt`,
  lanza el programa de mirar de la receta `preparar-ordenador` (solo mira, no instala) para
  saber qué hay, y apúntalo.
- Hace falta **ffmpeg** (para sacar el audio) y un programa de
  transcripción (whisperfile, whisper-cli o parecido). Si no los tiene, ofrece la receta
  `preparar-ordenador`.
- Pregunta qué archivos (o carpeta) y en qué idioma hablan. Si no lo sabe, que lo detecte.
- Los originales no se tocan. Lo que hagas va a `TRABAJO/<boda>/TEXTOS/` de la sección en la
  que estás (por ejemplo `VIDEO/TRABAJO/`); si la boda tiene su carpeta en el disco de
  trabajo (receta `boda-nueva`), a su `02 TRABAJO`. El material de la boda: la ruta está en la
  ficha del cliente o en el `LEEME.txt` de la boda; si no, pregúntala.

## Pasos

1. **Sacar el audio** de cada clip a un WAV de 16 kHz mono (es lo que esperan estos
   programas): `ffmpeg -i "<clip>" -ac 1 -ar 16000 "<TEXTOS>/<nombre>.wav"`. Si hay una
   grabadora aparte, usa esa: suena mejor que la cámara.
2. **Antes de transcribir, pregunta los nombres propios** que saldrán (la pareja, padres,
   padrinos, el sitio) si no están en la ficha. Pásalos al programa como pista: así no salen
   «Paul» por «Pol» ni «Masmarroch» por «Mas Marroch».
3. **Transcribir** cada WAV y guardar el subtítulo con tiempos (`.srt`) y el texto (`.txt`).
   Con whisper-cli, whisperfile o transcribefile, las opciones son las mismas:
   `-m <modelo> -l es --prompt "Andrea, Pol, Mas Marroch" --vad -vm <modelo de VAD> -mc 0 -ml 42 -sow -osrt -otxt -f <audio.wav>`
   - `--vad -vm <modelo silero>` salta los silencios y el ruido de sala. **Sin él, con ruido
     de fondo, el programa se inventa frases** («Gracias por ver el vídeo», «Suscríbete») y
     pierde lo que se dice de verdad. El modelo de VAD (`ggml-silero-…bin`, menos de 1 MB) suele
     estar junto a los demás modelos; si no está, bájalo de la misma página que el modelo.
   - `-mc 0` evita que repita la misma frase una y otra vez.
   - `-ml 42 -sow` corta las líneas a unas 42 letras sin partir palabras.
   - `-l` es el idioma; si no lo sabes, `-l auto`.
   El programa puede estar dentro de una subcarpeta de otro programa (por ejemplo
   `bin/whisper-metal/whisper-cli`): la ruta buena es la que dice `MI ORDENADOR.txt`.
   **Comprueba el resultado:** si salen frases que nadie diría en una boda o la misma frase
   repetida, algo ha ido mal; no lo des por bueno.
   Un modelo grande va mejor, pero tarda: con chip M o gráfica NVIDIA, el grande; si no, el
   mediano o el pequeño. Lánzalo en segundo plano y di por cuál va.
4. **Revisar nombres:** aun así, repasa los nombres propios y corrígelos en una copia
   (`_corregido`), sin tocar la transcripción original.
5. **Subtítulos en inglés** si los pide: traduce el `.srt` respetando los tiempos y frases
   cortas (dos líneas como mucho, unos 42 caracteres por línea), igual que en español.

## Buscar las mejores frases

Si pide frases para el film o el tráiler:

- Lee todo el texto, no solo el principio.
- Propón entre 5 y 10 frases que se entiendan solas, sin contexto: emoción, humor, una
  promesa, algo que solo dirían ellos.
- Si una frase empieza o acaba a mitad de un subtítulo, da el minuto donde empieza de verdad.
- De cada una: quién la dice, el archivo y el minuto exacto (para encontrarla en el
  programa de montaje), y la frase tal cual, sin retocarla.
- Marca las que tengan ruido, risas encima o se corten.

## Al acabar

Una línea por archivo (duración, idioma, dónde está el texto) y las frases elegidas. Apunta
en `ESTADO.txt` que los textos están listos. Si es contenido delicado (un discurso muy
personal), recuerda que no se publica sin permiso de la pareja.
