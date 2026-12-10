---
name: estructurar-boda
description: Ordena una boda grabada y propone cómo contarla: la línea del día por hora real (qué cámara grabó qué, qué momentos hay y cuáles faltan), las mejores frases con su minuto, la música que sonó, y dos o tres propuestas de estructura para el tráiler y el film, con las voces y el tipo de música de cada parte. No monta ni toca el proyecto; prepara el guion para que el editor monte rápido. Úsala cuando un videógrafo diga «ayúdame a estructurar esta boda», «cómo cuento esta boda», «hazme el guion del film», «qué momentos tengo», «ordena la boda», o le pase la carpeta de una boda para montar.
---

# Estructurar una boda

Lee la ficha del cliente, `MI NEGOCIO.txt` (qué entrega: tráiler, film, duración) y `MI VOZ.txt`
si existen. Si tiene notas sobre cómo le gusta montar (en `APUNTES.txt` o `REGLAS.txt`), mandan
sobre lo de abajo.

Si no existe `MI ORDENADOR.txt`, lanza el programa de mirar de la receta `preparar-ordenador`
(solo mira, no instala) para saber dónde están ffmpeg, exiftool y la transcripción, y apúntalo.

## Lo que no se negocia

- **No se toca nada del proyecto ni de los originales.** Esto es un guion en papel.
- **El gusto es suyo.** Propones opciones y por qué; ella elige. Nada de «esta es la buena».
- **Lo que no has visto, no lo describas.** Si un momento solo lo conoces por la hora del clip,
  dilo así.

## Paso 1: la línea del día

**La hora de los vídeos:** en los MOV y MP4, exiftool da la hora en tiempo universal (UTC)
salvo que se le pida la local: usa siempre `exiftool -api QuickTimeUTC`. Si no, un vídeo y un
audio grabados a la vez parecerán separados por una o dos horas. Si aun así todas las cámaras
salen desplazadas lo mismo respecto a la grabadora, sospecha de la zona horaria antes que de
los relojes.

Con exiftool (hora real de grabación y cámara) y ffprobe (duración), haz la línea del día:
bloques de tiempo con qué cámaras grababan y cuánto. Ponle nombre a cada bloque con lo que sepas
(ficha, horario del día, lo que se ve en un fotograma o lo que se oye en la transcripción):
preparativos, ceremonia, cóctel, banquete, discursos, primer baile, fiesta.

- **Relojes:** si dos cámaras marcan horas que no cuadran (la misma escena con 3 minutos de
  diferencia), dilo y calcula la diferencia. No lo arregles en los archivos.
- **Huecos:** momentos que se esperaban y no están, o que solo tiene una cámara.

Si hace falta ver de qué va un clip, saca un fotograma (receta `video-basico`) y míralo.

## Paso 2: el material de voz y música

- Si no hay transcripción de ceremonia y discursos, ofrece la receta `transcribir`. Con ella,
  elige las frases que se entienden solas (emoción, humor, promesas), con clip y minuto.
- Si no hay lista de canciones, ofrece la receta `musica-boda`.

## Paso 3: dos o tres maneras de contarla

Para el **tráiler** (1 a 3 minutos) y el **film** (el largo que entregue), propón dos o tres
estructuras distintas. Cada una, corta:

- **La idea en una frase** («la boda contada desde la carta del padre»).
- **Las partes, en orden,** con su duración aproximada: qué momentos entran, qué voz va encima
  (frase con clip y minuto) y qué tipo de música (tranquila, con ritmo, de fiesta), sin
  elegir canciones con derechos por ella.
- **Por qué funciona y qué riesgo tiene** (una línea cada cosa).

Pautas que suelen funcionar, si ella no tiene las suyas:
- Empezar con una voz o un momento que enganche, no con el plano del sitio.
- Que la voz cuente la historia y la imagen la acompañe; la ceremonia y los discursos dan las
  frases.
- Un respiro en medio (un momento tranquilo) antes de subir a la fiesta.
- Cerrar con la frase o el momento más emocionante, no con la fiesta sin más.

## Lo que entregas

En `TRABAJO/<boda>/ESTRUCTURA/`:
- `LINEA DEL DIA.txt`: los bloques por hora, cámaras y huecos.
- `FRASES.txt` y, si hay, `CANCIONES.txt`.
- `PROPUESTAS.txt`: las estructuras, cada una con sus partes.
- Si lo quiere ver mejor, `ESTRUCTURA.html`: la línea del día en colores por cámara y las
  propuestas debajo, que funcione sin internet y en el móvil.

En la conversación: las propuestas en pocas líneas cada una, y la pregunta de cuál le gusta.
Con su elección, prepara la lista de montaje: parte por parte, qué clip y qué minuto, para que
monte sin buscar. Apunta en `ESTADO.txt` en qué punto queda.
