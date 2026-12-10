---
name: copias-seguridad
description: Monta y mantiene el sistema de copias de seguridad de un fotógrafo o videógrafo (qué se copia, dónde y cada cuánto), hace las copias comprobadas sin borrar nada, y responde si un trabajo está a salvo antes de que borre o formatee algo. Úsala cuando diga «copia de seguridad», «backup», «haz la copia», «¿está todo a salvo?», «¿puedo borrar esto?», «¿puedo formatear la tarjeta?», «se me ha llenado el disco», «tengo miedo de perder una boda», o cuando la receta boda-nueva termine de volcar tarjetas.
---

# Copias de seguridad

Una boda no se puede repetir. La regla de esta receta: **todo trabajo de un cliente tiene
que estar en dos discos distintos, y mejor si uno de los dos (o una nube) está fuera de
casa.** Si se roba, se quema o se moja la casa, la copia de fuera salva el trabajo.

## Lo que no se negocia

- **No se borra nada, nunca, en ningún disco.** Ni en el origen ni en la copia. Borrar es
  cosa de la persona, a mano, y solo después de que esta receta le diga que está a salvo.
- **Una copia no está hecha hasta que el programa dice TODO BIEN.** Ni «parece que sí».
- Contraseñas de la nube o del disco las pone ella.

## La primera vez: el plan

Si no existe `COPIAS.txt` en su carpeta de asistente, monta el plan con ella. Pregunta en un
solo mensaje:

1. Qué discos tiene (que los conecte todos) y para qué usa cada uno.
2. Si tiene nube (Google Drive, Dropbox, iCloud, OneDrive…) y cuánto espacio libre.
3. Si tiene algún disco que pueda vivir fuera de casa (en casa de un familiar, en el
   estudio).

Mira los discos con `scripts/tarjetas.sh` (Mac) o `Get-PSDrive -PSProvider FileSystem`
(Windows) y escribe `COPIAS.txt`, en texto sencillo:

- **QUÉ SE COPIA:** las carpetas de trabajos (por ejemplo, el año entero del disco de bodas)
  y su carpeta de asistente, y también sus recetas propias de Claude (la carpeta `.claude/skills` de
  su carpeta de usuario): son su trabajo de meses.
- **DÓNDE:** disco de trabajo → disco de copia. Y qué va fuera de casa o a la nube, si hay.
- **CUÁNDO:** después de volcar cada boda, y una vez por semana todo lo demás.
- **REGISTRO:** debajo, una línea por copia hecha (fecha, qué, resultado).

Al montar el plan, mira también:

- **Que el disco de copia sea igual o más grande que lo que tiene que copiar.** Si es más
  pequeño, dilo ya, con los números: no esperes a que falle la copia.
- **Que el disco de copia no tenga cosas que no están en el de trabajo** (con `comprobar`
  al revés: copia contra trabajo). Si las tiene, esas cosas solo existen ahí: apúntalas en
  `COPIAS.txt` como «ÚNICA COPIA» y díselo.

Si solo tiene un disco, díselo claro y sin asustar: hoy sus bodas existen en un solo sitio.
Recomienda un segundo disco igual o más grande que el de trabajo. No recomiendes marcas ni
pongas precios de memoria: si pregunta, búscalo en el momento y di de dónde sale.

Si la nube está sincronizada en el ordenador (una carpeta de Google Drive o Dropbox), copiar
a esa carpeta es copiar a la nube. Avisa de que los vídeos ocupan mucho y llenan la nube
rápido; mejor solo las entregas y los documentos, salvo que tenga espacio de sobra.

## Hacer la copia

Para cada línea del plan:

- Mac: `bash scripts/copia.sh copiar "<origen>" "<destino>"`
- Windows: `powershell -ExecutionPolicy Bypass -File scripts\copia.ps1 copiar "<origen>" "<destino>"`

El programa copia solo lo que falta, comprueba cada archivo, nunca pisa uno distinto (lo
guarda con « (2)») y nunca borra. Su informe queda en `INFORMES DE COPIA`, dentro de su
carpeta de asistente.

**Si dice NO CABE:** no copies nada más y díselo con los números. Después ofrece, en este
orden: copiar solo lo más urgente (la boda nueva) si eso sí cabe; o conectar un disco más
grande. **Nunca propongas borrar del disco de copia para hacer sitio** sin comprobar antes
que lo que se borraría está entero en otro sitio (ver «¿Puedo borrar esto?»).

**Copias largas:** una tarjeta llena o un año de bodas tarda mucho. Lánzala en segundo
plano (como tarea de fondo, no esperando a que acabe) y cada pocos minutos lee lo que ha
escrito: el programa va diciendo «… 450 de 1.240». Díselo en una línea. Al acabar, apunta en el registro
de `COPIAS.txt` y en `ESTADO.txt` (HECHO: «copia de seguridad de Andrea & Pol, comprobada»).
Si una boda tenía «no formatear tarjetas» en `ESTADO.txt` y ya está en dos discos, quítalo y
dile que ya puede formatearlas.

## «¿Está a salvo?» y «¿puedo borrar esto?»

Antes de que borre o formatee algo, comprueba que está entero en otro sitio.

1. **Busca dónde más está.** Mira en `COPIAS.txt` qué discos son copia de qué, y busca en
   todos los discos conectados una carpeta con el mismo nombre. Para una tarjeta, su copia
   está en la carpeta de la boda (lo dice el `LEEME.txt`) y en el disco de copia.
2. **Compara con cada sitio donde esté:**
   - Mac: `bash scripts/copia.sh comprobar "<lo que quiere borrar>" "<la otra copia>"`
   - Windows: `... copia.ps1 comprobar "<lo que quiere borrar>" "<la otra copia>"`
3. **Si no la encuentras en ningún otro sitio,** o el programa dice «No encuentro la
   carpeta de destino», la respuesta es **NO: es la única copia.** Dilo así de claro.

Para formatear una tarjeta hacen falta DOS sitios con TODO BIEN (el disco de trabajo y la
copia de seguridad), no uno.

Contesta con la respuesta primero:

- **TODO BIEN** y además está en un segundo sitio → «Sí, está entero en X y en Y. Puedes
  borrarlo tú.» No lo borras tú.
- **TODO BIEN** pero solo en un sitio → «Está copiado en X, pero sería la única copia. Yo
  no lo borraría hasta tener otra.»
- **HAY COSAS QUE MIRAR** → «No. Faltan N archivos en la copia» y cuáles (los primeros). Ofrece
  copiar lo que falta.

## Revisión semanal

Si `COPIAS.txt` dice que la última copia es de hace más de 7 días, la receta `mi-dia` lo
avisa. Cuando la persona diga «haz la copia», sigue el plan entero.

También avisa si un disco tiene menos de un 10 % libre: un disco lleno no deja copiar.
