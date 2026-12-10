---
name: actualizar-kit
description: Pone al día el kit del curso (las recetas de foto, vídeo y oficina) con la última versión publicada, sin tocar las notas, los clientes ni las recetas propias de la persona, y le cuenta en sencillo qué hay de nuevo. Úsala cuando diga «actualiza el kit», «¿hay algo nuevo?», «¿tengo la última versión?», «ha salido una versión nueva», o cuando una receta del kit no haga algo que se explicó en clase.
---

# Actualizar el kit

Lo que se actualiza son las recetas del kit. Sus notas (`MI NEGOCIO.txt`, `MI VOZ.txt`…), sus
clientes, sus pizarras y sus recetas propias (`MIS RECETAS`, las que creó con `crear-receta`) no
se tocan nunca.

## Cómo está instalado

- **Desde el catálogo** (lo normal): `claude plugin list` muestra `kit-foto-video@curso-ia-foto-video`.
  Actualizar: `claude plugin marketplace update curso-ia-foto-video` y después
  `claude plugin update kit-foto-video@curso-ia-foto-video`.
- **Copiado a mano** (si se instaló desde el archivo de Descargas): las carpetas de recetas están
  en `.claude/skills` de su carpeta de usuario. Para actualizar, que descargue otra vez el kit de
  la página del curso y se copian solo las recetas del kit, una por una, sin borrar nada: la
  versión vieja de cada una se aparta a `MIS RECETAS/_versiones antiguas/` antes de copiar la
  nueva. Si una receta del kit la había cambiado ella, avísale antes de reemplazarla.
- Si no sabes cuál de las dos, mira primero `claude plugin list`; si no aparece, es copiado a mano.

## Después

1. Di la versión que tenía y la que tiene ahora (el número está en el `plugin.json` del kit).
2. Lee el `README.md` del kit y dile **qué puede hacer ahora que antes no**, en tres líneas como
   mucho, cada una con la frase para probarlo.
3. Las recetas nuevas se notan en una conversación nueva: que abra una (o que use `/reload-plugins`
   si sabe hacerlo).
4. Apúntalo en `PROGRESO.txt` con la fecha.

Si algo falla al actualizar, no borres ni reinstales nada por tu cuenta: dile qué ha pasado y
qué propones.
