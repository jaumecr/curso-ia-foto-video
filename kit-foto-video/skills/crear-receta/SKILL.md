---
name: crear-receta
description: Convierte algo que un fotógrafo o videógrafo hace una y otra vez en una receta propia para su asistente, para que a partir de entonces lo haga siempre igual con una frase. Le entrevista, escribe la receta, la prueba con un caso real y la deja instalada y guardada. Úsala cuando diga «quiero que siempre lo hagas así», «convierte esto en una receta», «haz una skill», «esto lo hago cada semana», «enséñate a hacer…», «guárdate este proceso», o cuando se repita tres veces la misma petición con los mismos pasos.
---

# Crear una receta propia

Es lo que hace que el asistente sea suyo: cada cosa que repite se convierte en una receta, y la
próxima vez basta una frase.

## Crear o mejorar

Si la receta ya existe (suya o del kit) y lo que quiere es que haga algo distinto, **mejórala**
en vez de crear otra: lee la receta, lee en `APUNTES.txt` lo que le ha corregido al usarla,
propón los cambios en una lista corta y, con su sí, cámbialos. Las recetas del kit se pueden
sobrescribir al actualizar el kit: si cambias una del kit, haz mejor una propia con otro nombre
que la sustituya, y dilo.

## Cuándo merece la pena

Si lo hace más de una vez al mes y siempre con los mismos pasos. Si es algo de una vez, no hace
falta receta: basta con pedirlo.

Si ya tienes una receta del kit que hace casi lo mismo, propón mejor apuntar su forma de hacerlo
en `APUNTES.txt` o en `REGLAS.txt`, en vez de una receta nueva.

## La entrevista (corta, dictando)

En un solo mensaje, con un ejemplo:

1. ¿Qué quieres que haga, en una frase?
2. ¿Qué frase dirás para pedírmelo? (Y dos o tres maneras más de decirlo.)
3. ¿Qué necesito para hacerlo? (Una carpeta, un archivo, un dato del cliente.)
4. Los pasos, como se los contarías a un ayudante nuevo.
5. ¿Qué no debo hacer nunca en esto?
6. ¿Cómo sabes que está bien hecho? (Qué tiene que quedar al final.)

Si acaba de hacerlo contigo en esta conversación, no preguntes lo que ya has visto: propónselo
escrito y que corrija.

## Que no choque con otra

Antes de escribirla, mira las descripciones de las recetas que ya tiene (las del kit y las suyas).
Si sus frases de activación se parecen («aquí tienes la galería…» ya lo usa `galeria-a-post`),
elige frases distintas o di en la descripción de cada una cuándo es una y cuándo la otra.

## Escribirla

Nombre corto en minúsculas y con guiones, que diga lo que hace (`album-boda`,
`entrega-pareja`). La receta es un archivo `SKILL.md` con:

- arriba, entre dos líneas `---`: `name:` (el nombre) y `description:` (qué hace y **todas las
  frases con las que la pedirá**: de eso depende que se active sola);
- debajo, en sencillo: qué leer antes, los pasos, lo que no se hace nunca y cómo se comprueba
  que está bien.

Las reglas de oro de `REGLAS.txt` valen siempre: no hace falta repetirlas, pero si esta receta
envía, borra o toca originales, escribe expresamente que no se hace sin su OK.

## Probarla

1. Guárdala en su carpeta de recetas de Claude (`.claude/skills/<nombre>/SKILL.md` en su carpeta
   de usuario) y una copia legible en `MIS RECETAS/<nombre>.txt` de su carpeta de asistente.
2. Pídele que abra una conversación nueva y diga su frase con un caso real.
3. Si no se activa, mejora la descripción con las palabras que usó. Si se activa pero hace algo
   mal, corrige los pasos. Repite hasta que salga bien.

## Al acabar

Dile la frase con la que la pedirá desde hoy, y apúntala en `PROGRESO.txt` y en la hoja de la
sección que la usará (en «Recetas que usa»).
