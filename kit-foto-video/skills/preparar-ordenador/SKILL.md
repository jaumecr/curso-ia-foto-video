---
name: preparar-ordenador
description: Revisa el ordenador de un fotógrafo o videógrafo (procesador, memoria, gráfica, disco, discos conectados, programas y herramientas que ya tiene) y le explica en sencillo qué puede hacer con él. Luego, con su OK, descarga e instala desde la fuente oficial las herramientas que faltan para trabajar foto, vídeo y audio (ffmpeg, exiftool, transcripción de voz) y comprueba que funcionan. Úsala cuando diga «prepara mi ordenador», «qué puedo hacer con mi ordenador», «instala lo que haga falta», «qué herramientas tengo», «mi ordenador sirve para esto», al terminar la entrevista de bienvenida, o cuando otra receta necesite ffmpeg, exiftool o pasar audio a texto y no lo encuentre.
---

# Preparar el ordenador

El objetivo: que la persona sepa qué tiene, y que su asistente pueda leer fotos, vídeos y
audio sin que ella tenga que instalar nada a mano.

## Paso 1: mirar (no cambia nada)

- Mac: `bash scripts/mira-ordenador.sh`
- Windows: `powershell -ExecutionPolicy Bypass -File scripts\mira-ordenador.ps1`

(`scripts/` está dentro de la carpeta de esta receta.)

## Paso 2: explicárselo en sencillo

No le leas la lista. Tradúcela a lo que puede hacer, en pocas líneas:

- **Qué ordenador es y para qué da**, con un ejemplo de su oficio. «Es un Mac con chip M1 y
  16 GB: puede hacer proxies de una boda entera y pasar a texto los discursos sin internet.»
  «Es un portátil sin gráfica dedicada: todo funciona, pero pasar a texto una ceremonia de
  una hora tardará un rato largo.»
- **Avisos de verdad**, si los hay: poco disco libre, un solo disco para todo.
- **Qué herramientas ya tiene** y para qué le sirven. Si ffmpeg está dentro de otro programa
  (Shutter Encoder…), vale: apúntalo y úsalo desde ahí.
- **Qué le falta** y qué podría hacer si lo tuviera.

Guarda el resultado en `MI ORDENADOR.txt`, en su carpeta de asistente, en texto sencillo: el
ordenador, los discos, y una línea por herramienta (qué es, para qué la usa el kit, dónde está).
Las demás recetas lo leen para saber qué pueden usar.

## Paso 3: instalar lo que falte (con su OK)

El paquete básico. Las tres son gratuitas y de fuentes oficiales:

| Herramienta | Para qué en su trabajo |
|---|---|
| **ffmpeg** (con ffprobe) | Hacer proxies, convertir y recortar vídeos, sacar el audio de un clip, sacar fotogramas de un vídeo para elegir portadas, leer la duración y la fecha de un clip. |
| **exiftool** | Leer la cámara, el objetivo y la hora exacta de cada foto o clip (ordenar dos cámaras por hora real), y sacar la vista previa JPG que llevan dentro los RAW, para mirar fotos RAW en cualquier ordenador. |
| **Transcripción de voz** (whisperfile, de Mozilla) | Pasar a texto discursos, votos y entrevistas, sin internet y sin pagar por minuto. Útil para subtítulos y para elegir frases del film. |

Antes de descargar nada:

1. **Dile qué vas a descargar, de dónde y cuánto ocupa,** y espera su sí. Una línea por cosa.
2. **Solo de la web oficial o de lo que la web oficial enlaza.** Comprueba la página en el
   momento, no de memoria:
   - ffmpeg en **Windows**: las versiones que enlaza ffmpeg.org (Gyan o BtbN), o con el
     instalador de Windows: `winget install Gyan.FFmpeg`.
   - ffmpeg en **Mac**: ffmpeg.org no tiene versión oficial para chip M (la que enlaza es
     para Intel). Lo más fácil y seguro para alguien sin conocimientos técnicos: **instalar
     Shutter Encoder** (gratis, desde su web oficial, shutterencoder.com). Trae ffmpeg y
     ffprobe para chip M dentro y además es un programa útil para convertir vídeos con
     botones. El programa de mirar lo encuentra solo. La alternativa es Homebrew
     (`brew install ffmpeg`), pero pide la contraseña del Mac: solo si ella quiere y la
     escribe ella.
   - exiftool: exiftool.org (en Mac funciona con el Perl que trae el Mac, sin instalar; en
     Windows, el paquete de Windows que enlaza la misma web, o `winget`).
   - Transcripción: **mira primero si ya la tiene** dentro de otro programa (el programa de
     mirar lo dice, con sus modelos). Si no: el programa `whisperfile` (o su sucesor
     `transcribefile`) de las versiones del proyecto llamafile de Mozilla en GitHub, y el
     modelo de voz aparte, de la página `ggerganov/whisper.cpp` en Hugging Face. Modelo
     según el ordenador: con 16 GB o más y chip M o gráfica NVIDIA, `large-v3-turbo`
     (1,6 GB); con 8 GB o Intel, `small` (unos 0,5 GB). En Mac hay que darle permiso para
     ejecutarse (`chmod +x`); en Windows, renombrarlo acabando en `.exe`.
   - **Antes de bajar algo grande, mira el espacio libre.** Si después de bajarlo quedarían
     menos de 10 GB, no lo bajes: díselo y elige un modelo más pequeño.
   Si la web ofrece una huella (hash, «checksum», «sha256») para comprobar la descarga,
   compruébala (`shasum -a 256` en Mac, `Get-FileHash` en Windows). Una firma que necesite
   programas que no tiene (gpg) no se puede comprobar: dilo.
3. **Sin contraseña de administrador.** Todo va a `MI ASISTENTE/HERRAMIENTAS/` (en Windows,
   `winget` instala para su usuario). Si algo pidiera la contraseña del ordenador, para: la
   pone ella o se busca otra forma.
4. **Nada de programas de páginas que no sean la oficial,** aunque salgan primero en un
   buscador. Nada de «versiones completas» ni de terceros.

Después de cada una, **comprueba que funciona** con algo real: `ffmpeg -version`, leer la
cámara de una foto suya con exiftool, pasar a texto 20 segundos de un audio suyo. Una
herramienta no está instalada hasta que la prueba sale bien. Apúntala en `MI ORDENADOR.txt`.

En Mac, si el sistema bloquea una herramienta recién descargada («no se puede abrir porque
es de un desarrollador no identificado»), explícale cómo permitirla desde **Ajustes del
Sistema → Privacidad y seguridad**, y que solo lo haga con lo que se ha bajado de la web
oficial.

## Más adelante, si lo pide

Solo si la persona quiere ir más allá, y explicando antes qué es y cuánto ocupa:

- **Python con uv** (sin administrador), para programas propios: caras y ojos cerrados en
  fotos, reconocer canciones, análisis de audio.
- **Herramientas que traen sus programas:** Lightroom, Premiere o DaVinci ya instalados se
  pueden usar con el asistente a través de sus propias funciones (exportar, importar XMP o
  XML). Apúntalos en `MI ORDENADOR.txt`.

## Qué decirle al acabar

Corto: qué ordenador tiene, qué herramientas tiene ya listas y una frase de ejemplo para cada
una que puede usar desde hoy («Pásame a texto el audio de los votos», «Hazme proxies de esta
carpeta», «Ordena estas fotos por la hora real de cada cámara»).
