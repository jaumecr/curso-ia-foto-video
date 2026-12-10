---
name: galeria-a-post
description: A partir de la carpeta con la galería de una boda o un evento, mira todas las fotos, elige las 10 con más fuerza para Instagram, propone el orden del carrusel y el recorte, escribe el texto del post con la voz de la persona, y prepara una página para la web pensada para salir en Google. Nunca publica nada. Úsala cuando un fotógrafo o videógrafo diga «sácame las mejores fotos», «prepárame un post de esta boda», «qué fotos subo a Instagram», «hazme el carrusel», «escríbeme el blog de esta boda», o pase una carpeta de fotos pidiendo elegir o publicar. Si solo dice «aquí tienes la galería» sin decir para qué (puede ser para entregarla a la pareja), pregunta antes qué quiere.
---

# De la galería al post

Lee antes `MI NEGOCIO.txt`, `MI VOZ.txt`, `REGLAS.txt` y `APUNTES.txt`, y la ficha del
cliente (`CLIENTES/<cliente>/FICHA.txt`) si existe. Si no tiene esas notas todavía, no
pares: pregunta en qué idioma publica y pídele un post suyo anterior como ejemplo de voz.

Aquí «la persona» es quien hace las fotos o el vídeo. No des por hecho si es hombre o
mujer.

## Lo que no se toca

- **La galería original no se toca:** ni se mueve, ni se renombra, ni se edita, ni se
  borra nada. Todo lo que hagas va a una carpeta de trabajo nueva:
  `TRABAJO/<nombre de la boda>/` dentro de su carpeta de asistente.
- **No se publica nada.** Tú preparas; publicar es cosa suya.

## Antes de empezar: tres preguntas, en un solo mensaje

1. ¿Dónde está la galería? Que sea la carpeta de la boda entera: miras también dentro
   de sus subcarpetas. (Si ya la ha dado, no lo preguntes.)
2. Nombre de la pareja o del evento, lugar y fecha, si no están en su ficha.
3. Permisos: ¿la pareja deja publicar sus fotos? ¿Y fotos donde se reconozca a
   invitados (en su contrato suele estar)? Si no lo sabe, sigue igual pero avisa arriba
   del todo de que no se publique hasta tenerlo.

## Paso 1: copias pequeñas para mirar

Mirar las fotos a tamaño completo es lento y caro. Haz copias pequeñas (lado largo de
800 píxeles) en `TRABAJO/<boda>/miniaturas/` con el programita que va en esta receta.
Funciona con espacios, «&» y acentos en los nombres, y mira dentro de las subcarpetas:

- **Mac:** `bash scripts/miniaturas.sh "<galería>" "<miniaturas>"`
- **Windows:** `powershell -ExecutionPolicy Bypass -File scripts\miniaturas.ps1 "<galería>" "<miniaturas>"`

(`scripts/` está dentro de la carpeta de esta receta.) Deja en `miniaturas/lista.txt`
una línea por foto: nombre de la copia, de dónde sale y la hora. La persona no tiene que
hacer nada de esto: lo lanzas tú y le dices en una línea cuántas fotos hay.

**Fotos RAW:** si `sips` no puede con un RAW (o estás en Windows), saca la vista previa
JPG que lleva dentro con exiftool (`exiftool -b -PreviewImage` o `-JpgFromRaw`) y reduce
esa. Mira en `MI ORDENADOR.txt` si tiene exiftool; si no, ofrece la receta
`preparar-ordenador`. La hora real de captura también la da exiftool (`DateTimeOriginal`).

**La hora:** si casi todas las fotos tienen la misma hora o una hora de hoy, es la de
exportar o copiar, no la de la boda. Entonces ordénalas por nombre, dilo, y pon el orden
del día tú al mirarlas (preparativos antes que ceremonia, etc.). Si no puedes hacer
copias, mira los originales y avisa de que con más de 300 fotos se hará largo.

## Paso 2: mirarlas todas

Míralas **todas**, por tandas de unas 20, en orden. De cada tanda apunta en
`TRABAJO/<boda>/notas.txt`, una línea por foto que valga la pena: nombre, momento del
día (preparativos, ceremonia, retratos, cóctel, banquete, fiesta, detalles), qué se ve
y una nota del 1 al 5.

Cuando haya varias fotos casi iguales seguidas (una ráfaga), quédate solo con la mejor:
ojos abiertos, cara nítida, mejor gesto.

**Fuera siempre:**
- Cualquier foto donde salga un menor, aunque sea de fondo. Ante la duda, fuera.
- Ojos cerrados, caras desenfocadas, gestos poco favorecedores de cualquiera.
- Invitados reconocibles en primer plano, si no hay permiso para ellos (pregunta 3). Si
  lo hay, sí valen: un abrazo con un invitado puede ser la mejor foto del día. Si una
  foto así es de las mejores y no hay permiso, ponla en reserva y dilo.
- Lo que sus `REGLAS.txt` digan que no se publica.

## Antes de elegir: ¿está el día entero?

Mira qué momentos has visto. Si faltan los importantes (la pareja junta, la ceremonia,
los retratos, la fiesta), no elijas todavía: dile qué has visto y qué falta, y pregunta
si hay más fotos en otra carpeta. Elegir 10 de una galería a medias da un carrusel
cojo.

## Paso 3: las 10 con más fuerza

Sé honesto: **nadie puede saber cuántos «me gusta» tendrá una foto.** Lo que sí se
puede es elegir las que tienen más papeletas. Para cada candidata, piensa:

- **Para el dedo en un segundo:** se entiende a tamaño móvil, una sola idea clara.
- **Emoción real:** una risa, una mirada, un abrazo. Gana a la foto perfecta y fría.
- **Aguanta el recorte vertical 4:5,** que es como ocupa más pantalla en Instagram.
- **Luz y color** que se distinguen del resto del perfil.
- **Algo que solo pasó en esta boda:** el sitio, un detalle, un momento irrepetible.

Si te pasa las estadísticas de sus publicaciones (las fotos que mejor le han
funcionado), úsalas: valen más que esta lista. Apúntalas en `MI NEGOCIO.txt` para la
próxima vez.

Elige 10 y, si puedes, 3 de reserva. Que haya variedad de momentos: no 10 retratos.

## Paso 4: el orden del carrusel y el recorte

- **1, la portada:** la que para el dedo. Emoción o imagen muy limpia, que funcione
  sola y en pequeño.
- **2:** algo distinto en tamaño o tono, para que quieran seguir pasando.
- **3 a 8:** la historia del día en orden, alternando planos abiertos y cerrados.
- **9:** un detalle o un momento tranquilo.
- **10:** cierre con fuerza, la segunda mejor foto o la más emocionante.

Para cada una, di cómo recortarla a 4:5 («recortar por los lados, dejar a la pareja a
la derecha»). Si una no aguanta el recorte, dilo y propón otra.

Copia (no muevas) los originales elegidos a `TRABAJO/<boda>/seleccion/`, renombrados
con su orden delante: `01_<nombre original>.jpg`.

## Paso 5: el texto del post

- En el idioma en que publica, con su voz de `MI VOZ.txt`.
- La primera línea es la que se ve sin pulsar «más»: tiene que enganchar sola.
- Cuenta algo de esa boda que no se ve en las fotos, si te lo dice. Si no, pregunta
  una cosa: «¿algo de ese día que te gustaría contar?».
- Ubicación del sitio, mención a la pareja solo si tiene su permiso, y menciones a los
  proveedores (lugar, flores, vestido) si te los dice.
- Entre 3 y 8 etiquetas (hashtags) que la gente busca de verdad: del sitio, de la zona,
  del tipo de boda. Nada de listas de 30.
- Pásalo por `references/que-no-suene-a-ia.md` (dentro de esta receta).

## Paso 6: la página para la web (para salir en Google)

Que alguien que busque «boda en <lugar>» o «fotógrafo de bodas en <zona>» la encuentre
y quiera casarse ahí:

- **Cuenta una historia,** no hagas un inventario de fotos («en la foto 3 vemos…»). La
  luz, el sitio, lo que pasó, cómo se sintió el día.
- **Título** con el sitio y la zona, de menos de 60 letras.
- **Descripción para Google** de menos de 155 letras, que invite a entrar.
- **Dirección de la página** corta, con guiones: `boda-<pareja>-<lugar>`.
- **3 o 4 apartados** con subtítulos naturales que incluyan el sitio o la zona.
- Entre 400 y 700 palabras.
- **Un texto alternativo por foto** (qué se ve, en una frase), que sirve a Google y a
  las personas ciegas.
- Sin precios ni dinero si sus `REGLAS.txt` o su negocio lo piden.
- Pásala también por `references/que-no-suene-a-ia.md`.
- Datos que no sepas (proveedores, anécdotas), no te los inventes: pregúntalos o déjalos
  fuera.

## Lo que entregas

En `TRABAJO/<boda>/`:

- `seleccion/` con las 10 fotos en orden.
- `POST INSTAGRAM.txt`: el texto, las etiquetas, la ubicación, y el orden con el recorte.
- `PAGINA WEB.txt`: título, descripción, dirección, el texto con sus subtítulos y los
  textos alternativos.
- `VISTA PREVIA.html`: una página sencilla, que funcione sin internet, con el carrusel en
  orden (las miniaturas a 4:5), debajo el texto del post y debajo la página web. Que se
  vea bien en el móvil. Las fotos enlazadas desde `miniaturas/`, no metidas dentro;
  en los enlaces, los caracteres raros del nombre escritos de forma segura («&» como
  `%26`, espacios como `%20`). Ábrela y comprueba que se ven las 10 antes de darla.
- `notas.txt` con lo que miraste.

En la conversación, corto: las 10 en orden con una frase de por qué cada una, la
portada destacada, y dónde está la vista previa. Ofrece abrirla. Apunta en
`ESTADO.txt` que el post está preparado y pendiente de que lo revise y lo publique.
