---
name: boda-nueva
description: Prepara el orden de una boda o un evento nuevo para un fotógrafo o videógrafo (carpetas siempre iguales, una nota que explica qué hay en cada una, la ficha del cliente) y vuelca las tarjetas de las cámaras y grabadoras a su sitio con copia comprobada, sin borrar ni formatear nada. Úsala cuando diga «boda nueva», «crea la carpeta de la boda de…», «organízame esta boda», «he metido las tarjetas», «vuelca las tarjetas», «descarga las tarjetas», «copia la tarjeta de la boda», o conecte tarjetas después de un trabajo.
---

# Boda nueva: orden y volcado de tarjetas

Lee antes `MI NEGOCIO.txt` (apartado MI EQUIPO y DÓNDE GUARDO), `REGLAS.txt`, `ESTADO.txt`,
`COPIAS.txt` y la ficha del cliente, los que existan. Si alguno no existe, sigue: lo que
haga falta se pregunta.

## Lo que no se negocia

- **Las tarjetas no se borran ni se formatean nunca desde aquí.** Tampoco se expulsan:
  la persona las saca cuando quiera.
- **Se copia, no se mueve.** Y cada copia se comprueba con el programita de esta receta.
- **Una tarjeta se puede formatear solo cuando lo suyo está en DOS sitios distintos y
  comprobado** (el disco de trabajo y la copia de seguridad). Hasta entonces, díselo
  claro: «no formatees la tarjeta todavía».

## La primera vez: su equipo y sus discos

Si `MI NEGOCIO.txt` no tiene los apartados MI EQUIPO y DÓNDE GUARDO, pregúntalo en un
solo mensaje, con un ejemplo:

- Qué cámaras, grabadoras, dron o móvil usa en un trabajo normal, y si lleva segundo
  fotógrafo o videógrafo.
- En qué disco trabaja las bodas, y en qué disco o nube hace la copia de seguridad.
- Si ya tiene una forma de ordenar las carpetas que le funcione. **Si la tiene, se usa
  la suya**, no la de abajo.

Guárdalo en `MI NEGOCIO.txt`. Para ver qué discos hay conectados, usa
`../copias-seguridad/scripts/tarjetas.sh` (Mac) o, en Windows, lista las unidades con
PowerShell (`Get-PSDrive -PSProvider FileSystem`). Así le dices los nombres que ve ella.
De lo que salga en la lista, enséñale solo las tarjetas y discos que tengan que ver con
este trabajo; los demás (su disco del sistema, discos de otras cosas) no los nombres.

## Crear la boda

Pregunta lo que falte de la ficha: nombres, fecha, lugar, y si es foto, vídeo o las dos.

En el disco de trabajo, dentro de la carpeta del año (la que ya use, por ejemplo
`BODAS 2026`; si no tiene, crea `2027`), crea:

```
<número>. <Nombres>/          ← «07. Andrea & Pol». El número sigue al más alto de ese año,
                                mirando el disco de trabajo Y el de copia, para no repetirlo.
  LEEME.txt                    ← qué es esta boda y qué hay en cada carpeta
  01 ORIGINALES/               ← lo que sale de las tarjetas, tal cual. No se toca.
     DIA 1/<aparato>/          ← una carpeta por cámara o grabadora: «CAMARA A», «DRON», «GRABADORA»
  02 TRABAJO/                  ← catálogo de Lightroom, proyecto de Premiere, selección
  03 ENTREGA/                  ← lo que recibe el cliente, final
  04 DOCUMENTOS/               ← contrato, guion del día, música, briefing
```

- Si solo hace foto o solo vídeo, la misma estructura vale. No crees carpetas que no use.
- Si su forma de ordenar es otra, crea la suya y apunta en `MI NEGOCIO.txt` cómo es.
- `LEEME.txt` en texto sencillo: nombres, fecha, lugar, qué hay en cada carpeta, y debajo
  un registro de volcados (fecha, tarjeta, cuántos archivos, resultado).
- Crea o actualiza la ficha del cliente (`CLIENTES/<cliente>/FICHA.txt`) con la ruta de la
  boda, y apunta en `ESTADO.txt`: «Andrea & Pol: carpetas creadas, falta volcar tarjetas».

## Volcar las tarjetas

1. **Mira qué hay conectado** con `tarjetas.sh` (Mac) o, en Windows, las unidades que
   tengan carpeta `DCIM` o `PRIVATE`. Dile en una línea por tarjeta: qué parece (cámara,
   grabadora), cuántas fotos y vídeos, y de qué fecha a qué fecha.
2. **Compara con su equipo.** Si falta la tarjeta de algún aparato que suele usar,
   pregúntalo antes de copiar: «No veo la de la grabadora. ¿La usaste?». Si hay material
   de fechas que no son de esta boda, avísalo: puede ser de otro trabajo.
3. **Una carpeta por aparato**, con el nombre que entienda ella: «CAMARA A», «CAMARA B»,
   «DRON», «GRABADORA». Si no sabes de qué aparato es una tarjeta, pregúntalo.
   Bodas de varios días: «DIA 1», «DIA 2» por la fecha de los archivos.
4. **Copia con comprobación:**
   - Mac: `bash ../copias-seguridad/scripts/copia.sh copiar "<tarjeta>" "<boda>/01 ORIGINALES/DIA 1/<aparato>"`
   - Windows: `powershell -ExecutionPolicy Bypass -File ..\copias-seguridad\scripts\copia.ps1 copiar "<tarjeta>" "<destino>"`
   Una tarjeta llena tarda: lánzalo en segundo plano (tarea de fondo), avisa «copiando la
   cámara A» y cada pocos minutos lee lo que va diciendo («… 450 de 1.240»).
   Si dice NO CABE, no copies nada más y díselo con los números.
   El programa deja su informe en `INFORMES DE COPIA`, en su carpeta de asistente, no
   dentro de la boda.
5. **Lee el resultado.** «TODO BIEN» con el número de archivos: se apunta en `LEEME.txt`.
   «HAY COSAS QUE MIRAR»: lee el informe y explícale qué falló, sin tecnicismos. Nunca
   digas que está copiado si el programa no dijo TODO BIEN.
6. **La copia de seguridad.** En cuanto estén todas las tarjetas, sigue con la receta
   `copias-seguridad` para hacer la segunda copia de esta boda. Hasta que no esté, en
   `ESTADO.txt`: «Andrea & Pol: tarjetas volcadas, falta copia de seguridad. No formatear
   tarjetas».

## Al acabar

Corto: dónde está la boda, una línea por tarjeta («Cámara A: 1.240 archivos, comprobados»),
si falta algo, y si ya se pueden formatear las tarjetas o todavía no.
