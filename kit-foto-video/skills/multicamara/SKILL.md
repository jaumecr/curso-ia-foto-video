---
name: multicamara
description: Prepara el multicámara de una boda o un evento: agrupa los clips de todas las cámaras y grabadoras que se grabaron a la vez (ceremonia, discursos, primer baile), comprueba los relojes, y guía paso a paso para crear el multicámara sincronizado por audio en Premiere o DaVinci Resolve. No toca los originales ni el proyecto sin permiso. Úsala cuando un videógrafo diga «móntame el multicámara», «sincroniza las cámaras», «junta las cámaras de la ceremonia», «tengo tres cámaras y una grabadora», o pregunte cómo sincronizar.
---

# Multicámara

Lee `MI ORDENADOR.txt`, la ficha del cliente y el `LEEME.txt` de la boda si existen.

Si no existe `MI ORDENADOR.txt`, lanza el programa de mirar de la receta `preparar-ordenador`
(solo mira, no instala) para saber dónde están ffmpeg, exiftool y la transcripción, y apúntalo.

## Lo que no se negocia

- **Los originales no se tocan,** ni sus nombres ni sus fechas.
- **El proyecto de montaje, solo una copia.** Si se va a trabajar dentro de Premiere o DaVinci,
  que ella haga antes una copia del proyecto, o que trabaje en uno nuevo.
- **Multicámara solo donde sirve:** ceremonia, discursos, primer baile y lo que se grabó con
  voz desde varias cámaras a la vez. No hace falta en todo.

## Paso 1: qué se grabó a la vez

**La hora de los vídeos:** en los MOV y MP4, exiftool da la hora en tiempo universal (UTC)
salvo que se le pida la local: usa siempre `exiftool -api QuickTimeUTC`. Si no, un vídeo y un
audio grabados a la vez parecerán separados por una o dos horas. Si aun así todas las cámaras
salen desplazadas lo mismo respecto a la grabadora, sospecha de la zona horaria antes que de
los relojes.

Con exiftool (hora real de inicio y cámara) y ffprobe (duración), busca los momentos en que dos
o más cámaras o grabadoras grababan al mismo tiempo. De cada momento:

- nombre (por la hora y lo que sepas: «CEREMONIA 17.30-18.15»),
- qué clips de cada cámara y qué audio entran,
- cuál es el mejor audio (la grabadora o el micro de corbata, normalmente).

**Relojes:** si las cámaras no tenían la hora igualada, los momentos se cruzan mal. Compara un
mismo instante en dos cámaras (un fotograma, un aplauso en la transcripción) y di la diferencia
de cada cámara. Para agrupar, úsala; los archivos no se cambian.

Entrega la lista por momento en `TRABAJO/<boda>/MULTICAMARA/MOMENTOS.txt`.

## Paso 2: crear el multicámara en su programa

La sincronización por audio la hacen muy bien los propios programas. Guíala paso a paso, con los
nombres de menú de su versión (si no los ves, pídele una captura):

- **Premiere:** importar los clips del momento → seleccionarlos todos (cámaras y audio) → clic
  derecho → **Crear secuencia de origen multicámara** → sincronizar por **Audio** → elegir el
  mejor audio como pista principal. Luego, una secuencia nueva desde ella.
- **DaVinci Resolve:** en el Media Pool, seleccionar los clips → clic derecho → **Create New
  Multicam Clip Using Selected Clips** → Angle Sync: **Sound**.

Si en algún momento el programa no sincroniza (mucho ruido, un clip sin audio), dilo y usa la
diferencia de reloj del paso 1 como punto de partida para ajustarlo a mano.

## Si quiere ir más allá

Hay herramientas que preparan el proyecto entero por código (archivos XML que el programa
importa). Es un trabajo grande y depende de su programa y su versión: proponlo como proyecto
aparte, con pruebas en una boda de prueba, nunca directamente en una real.

## Al acabar

Una línea por momento (cuántas cámaras, cuánto dura, qué audio), las diferencias de reloj si las
hay, y apunta en `ESTADO.txt` qué momentos están hechos.
