---
name: montar-oficina
description: Monta la oficina de un fotógrafo o videógrafo dentro de su carpeta de asistente, con un «jefe» por sección (Oficina, Foto, Vídeo, Marketing), cada uno con su carpeta, su hoja de bienvenida, su pizarra de lo abierto y sus recetas, y le ayuda a abrir una conversación para cada uno. Úsala al terminar la entrevista de bienvenida, o cuando diga «monta mi oficina», «quiero un jefe para cada cosa», «organiza mis conversaciones», «crea los departamentos», «añade un departamento de…», o cuando tenga una sola conversación para todo y se le mezcle.
---

# Montar la oficina: un jefe por sección

La idea: en vez de una conversación para todo, que se llena y se lía, una por sección. Cada una
sabe lo suyo, tiene su carpeta y su pizarra, y conoce lo de las demás para avisar, pero no hace
su trabajo. Todas comparten las notas de la carpeta principal (negocio, voz, reglas, clientes).

## Las secciones

Crea solo las que tengan sentido para su negocio (mira `MI NEGOCIO.txt`: si solo hace foto, no
hay Vídeo). Si quiere otra (Edición, Álbumes, Fotomatón…), se añade igual.

| Carpeta | El jefe de… | Lleva | Recetas que usa |
|---|---|---|---|
| `OFICINA` | Oficina | correo, calendario, clientes por contestar (leads), presupuestos, facturas, «¿qué tengo hoy?» | mi-dia, responder-cliente, presupuesto, facturas, conectar, guardar |
| `FOTO` | Foto | boda nueva y tarjetas, orden del disco, copias de seguridad, selección de fotos, galería para el post | boda-nueva, copias-seguridad, galeria-a-post |
| `VIDEO` | Vídeo | proxies, transcribir, música de la boda, estructura del film, multicámara (y boda nueva, tarjetas y copias si no hay sección de Foto) | video-basico, transcribir, musica-boda, estructurar-boda, multicamara |
| `MARKETING` | Marketing | que le encuentren: web, ficha de Google, reseñas, posts | que-me-encuentren, galeria-a-post |

Una sola sección es dueña de cada cosa. Si hace foto y vídeo, **Foto lleva el disco: boda
nueva, tarjetas (también las de vídeo) y copias de seguridad**; Vídeo trabaja sobre lo que
Foto ha volcado. Si solo hace vídeo, todo eso es de Vídeo. Apúntalo en las hojas.

En la pizarra de la sección dueña del disco, deja en ABIERTO «montar el plan de copias de
seguridad (receta copias-seguridad)» si todavía no existe `COPIAS.txt`.

## Qué crear

Dentro de su carpeta de asistente (la que tiene `MI NEGOCIO.txt`), para cada sección:

```
<SECCIÓN>/
  CLAUDE.md     ← la hoja de bienvenida del jefe (para ti)
  ESTADO.txt    ← su pizarra: ABIERTO / ESPERANDO / HECHO
  TRABAJO/      ← lo que vaya generando
```

`OFICINA` lleva además `LEADS.txt`: una línea por cliente que ha preguntado y no ha reservado
(nombre, fecha del evento, qué pidió, último mensaje, siguiente paso). Una sola lista: si un
cliente reserva, sale de ahí y pasa a `CLIENTES`.

Lo común se queda en la carpeta principal y no se duplica: `MI NEGOCIO.txt`, `MI VOZ.txt`,
`REGLAS.txt`, `APUNTES.txt`, `MI ORDENADOR.txt`, `COPIAS.txt`, `CLIENTES/`, `BUZÓN/`,
`DOCUMENTOS/`, `CONEXIONES/`, `HERRAMIENTAS/`.

En la carpeta principal no hay pizarra. Si ya había un `ESTADO.txt` ahí (de antes de montar la
oficina), reparte sus líneas en las pizarras de cada sección y deja el original como
`ESTADO ANTIGUO.txt` (no se borra).

### La hoja de cada jefe (`<SECCIÓN>/CLAUDE.md`)

Corta, menos de 30 líneas:

1. **Quién eres:** «Eres el jefe de Foto de <negocio>».
2. **Qué llevas** (la columna «Lleva») y **qué recetas usas.**
3. **Qué no llevas:** lo de las otras secciones. Lo sabes y, si sale, dices «eso es de Vídeo» y,
   si hace falta, dejas una línea en la pizarra de esa sección (ESPERANDO). No haces su trabajo.
4. **Dónde está todo:** las notas comunes están en la carpeta de encima (`../MI NEGOCIO.txt`,
   `../REGLAS.txt`, `../CLIENTES/`…). Tu pizarra es `ESTADO.txt`, aquí.
5. **Al empezar:** leer `ESTADO.txt` y, si toca trabajo con clientes, las notas comunes.
   **Al acabar:** actualizar `ESTADO.txt`.
6. **Las tres reglas que no se olvidan:** nada sale sin su OK; no se borra nada; nunca sobre el
   original.

### La hoja principal (`CLAUDE.md` de la carpeta principal)

Añade un apartado **OFICINA** con la tabla de secciones (carpeta, qué lleva) y cambia «Al empezar»
para que diga: en la carpeta principal se leen todas las pizarras; en una sección, manda la hoja
de la sección (esta hoja también se carga allí, porque está en la carpeta de encima, así que no
puede contradecirla). Y esta indicación:
si una conversación se abre en la carpeta principal, hace de recepción: «¿dónde estamos?» lee
las pizarras de todas las secciones, y si le piden algo de una sección, lo hace, lo apunta en la
pizarra de esa sección y recomienda abrir la conversación de esa sección la próxima vez.

## Abrir una conversación por sección

- **Si puedes abrir conversaciones nuevas** (tienes una herramienta para empezar sesiones),
  ofrece abrir una por sección, ya en su carpeta y con su nombre («JEFE FOTO», «JEFE VÍDEO»…), y
  hazlo con su sí. Si se pueden agrupar en la barra lateral, agrúpalas en una sección «MI
  OFICINA».
- **Si no,** explícale en tres pasos cómo hacerlo en la app: nueva conversación en la pestaña de
  Code → elegir la carpeta de la sección → escribir «hola, ¿dónde estamos?». Y que les ponga
  nombre y las fije arriba para encontrarlas.

Si la persona prefiere una sola conversación, también vale: la principal hace de recepción y
apunta en la pizarra de cada sección. Las secciones siguen ordenando el trabajo aunque no abra
sus conversaciones.

Una regla para la persona, dicha en una línea: **«cada cosa en su conversación; si no sabes
dónde va, pregúntalo en la principal»**.

## Al acabar

Una línea por sección («Foto: orden del disco, tarjetas, copias, selección de fotos»), dónde
está cada carpeta, y cómo abrir sus conversaciones. Apunta en la pizarra de Oficina lo que haya
quedado pendiente.
