---
name: musica-boda
description: Averigua qué canciones suenan en los vídeos de una boda o un evento (la entrada, el primer baile, la fiesta) y en qué clip y minuto, para el montaje, para los créditos o para no equivocarse con lo que pidió la pareja. También puede analizar la música de vídeos de referencia. Nunca toca los originales. Úsala cuando un videógrafo diga «qué canciones suenan», «analízame la música de la boda», «qué bailaron», «qué canción es esta», «haz la lista de canciones del día», o pase vídeos y pregunte por la música.
---

# La música de la boda

Lee `MI ORDENADOR.txt` y la ficha del cliente, si existen (a veces la pareja ya dijo sus
canciones: entrada, primer baile; ahí se comprueba, no se adivina).

Si no existe `MI ORDENADOR.txt`, lanza el programa de mirar de la receta `preparar-ordenador`
(solo mira, no instala) para saber dónde están ffmpeg, exiftool y la transcripción, y apúntalo.

## Antes de empezar, en sencillo

- **Para reconocer canciones no hay una herramienta oficial gratuita.** La opción práctica es
  una librería no oficial que pregunta a Shazam. Funciona bien, pero puede dejar de funcionar o
  ir lenta si se le pregunta mucho. Hay servicios de pago oficiales (con clave y precio por
  consulta). Explícaselo y que elija. Si no quiere instalar nada, se puede hacer a mano: le
  preparas los trozos de audio y ella los pasa por Shazam en el móvil.
- **Saber qué suena no da permiso para usarla.** La música comercial en un vídeo que se entrega
  o se publica necesita licencia. Esta receta sirve para saber qué sonó, no para decidir qué se
  puede usar. Si pregunta, dile que lo consulte y que hay bibliotecas de música con licencia.
- Si elige la librería: va en `HERRAMIENTAS/` con Python aislado (uv), sin administrador, con
  su OK y diciendo cuánto ocupa.

## Pasos

1. **Qué clips:** los momentos con música (entrada, salida, primer baile, fiesta). Si no sabe
   cuáles, usa los más largos de la tarde y la noche (la receta `video-basico` dice qué hay).
   Si hay grabadora o audio de mesa, mejor que el de la cámara.
2. **Trozos de audio:** con ffmpeg, un trozo de unos 12 segundos cada minuto de cada clip, en
   una carpeta `TRABAJO/<boda>/MUSICA/trozos/`. Los originales no se tocan.
3. **Reconocer** cada trozo, despacio (un par de segundos entre consulta y consulta), en
   segundo plano. Di por dónde va.
4. **Juntar:** varios trozos seguidos con la misma canción son una sola entrada. Una canción que
   sale solo una vez, entre otras, márcala como dudosa.
5. **Comprobar** contra lo que dijo la pareja (ficha del cliente): si pidieron una canción para
   la entrada y suena otra, dilo.

## Lo que entregas

`TRABAJO/<boda>/MUSICA/CANCIONES.txt` y en la conversación, corto: una línea por canción con
momento del día, clip y minuto, canción y artista, y si es dudosa. Debajo, lo que no se pudo
reconocer (clip y minuto) para que lo escuche ella. Apunta en `ESTADO.txt` que la lista está.
