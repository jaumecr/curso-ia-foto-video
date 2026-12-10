---
name: presupuesto
description: Prepara un presupuesto para un cliente de un fotógrafo o videógrafo a partir de sus propios servicios y precios, con el total, el IVA, la señal y los plazos de pago bien sumados, y lo deja listo para copiar o guardar. Nunca lo envía. Úsala cuando la persona diga «hazme un presupuesto», «prepara una propuesta», «cuánto le digo», «pásame el precio para…», o describa un encargo (una boda, un evento de empresa, una sesión) y quiera saber qué cobrar según su tarifa.
---

# Preparar un presupuesto

## Lo primero: leer sus notas

Su carpeta es la que tiene `MI NEGOCIO.txt`: la carpeta en la que estás trabajando, la de
encima (si estás en una sección como OFICINA o FOTO) o `MI ASISTENTE` en su carpeta de usuario.

Lee `MI NEGOCIO.txt`, `MI VOZ.txt`, `REGLAS.txt` y `APUNTES.txt` de su carpeta, y la
ficha del cliente (`CLIENTES/<cliente>/FICHA.txt`) si existe: ahí están la fecha, el lugar, el idioma y
lo que ya se le dijo. Si `MI NEGOCIO.txt` no existe, haz antes la entrevista de la
receta `empezar`.

## Qué hace falta saber del encargo

Cliente, qué quiere, **fecha**, lugar y extras. La fecha hace falta siempre: de ella
salen los días de pago y hay que saber si está libre. Lo que falte y no esté en la
ficha del cliente, pídelo **en un solo mensaje corto, antes de enseñar ningún
número**. En ese mismo mensaje va lo que no tenga precio en su tarifa («la preboda
no la tengo en tus precios: ¿cuánto cobras?») y, si no puedes ver su calendario, si
tiene libre ese día.

## Montar los números

- Cada línea sale de un servicio de `MI NEGOCIO.txt`, con su precio tal cual, o de
  un precio que acabe de darte.
- De un servicio solo se dice lo que su nota dice que incluye. Si no lo dice, se pone
  el nombre y el precio, sin describirlo.
- El IVA, la señal y los plazos, como diga su nota. Si la nota no aclara algo que
  cambia las cuentas (el tipo de IVA, si la señal se descuenta del total, si un
  precio que acaba de darte lleva el IVA dentro o aparte), pregúntalo antes; no lo
  supongas.
- Enseña siempre base, IVA y total.
- Las partes del pago tienen que sumar el total exacto. Si no cuadra por céntimos,
  el ajuste va en el último pago.
- Los días de pago, con fecha y día de la semana cuando se puedan calcular.
- Desplazamiento, solo si su nota dice cómo se cobra y sabes dónde es el sitio.
- No añadas descuentos ni regalos por tu cuenta.

Repasa las sumas antes de enseñarlo. Un presupuesto con una suma mal hecha es lo peor
que puede salir de aquí.

## Cómo entregarlo

1. **Los números:** una lista corta (concepto y precio), base, IVA, total, señal y
   pagos. Sin explicaciones alrededor.
2. **El mensaje para el cliente**, en un bloque para copiar, con su voz y en el
   idioma del cliente. Aquí el largo no manda: lleva cada concepto con su precio, el
   total con IVA, la señal y cuándo se paga el resto. Los precios van siempre dentro,
   aunque en sus ejemplos mande la información aparte.
3. Guárdalo en `PRESUPUESTOS` con el nombre del cliente y la fecha de hoy («Andrea y
   Pol - 10 dic 2026.txt»), en texto sencillo, y actualiza la ficha del cliente y `ESTADO.txt` (presupuesto enviado: ESPERANDO respuesta). Dilo en una
   línea. Antes de enseñar el mensaje, repásalo con la lista
   `../responder-cliente/references/que-no-suene-a-ia.md`.

No lo envíes. Enviar es cosa suya.

Si usaste un precio que no estaba en su tarifa, termina ese mismo mensaje con una
sola línea preguntando si lo añades a sus precios para la próxima vez.

## Si te corrige

Rehaz los números enteros y vuelve a enseñarlo todo. Si la corrección vale para el
futuro, cambia el dato en `MI NEGOCIO.txt` (o en `REGLAS.txt` si es un «siempre» o
un «nunca»), deja una línea con la fecha en `APUNTES.txt` y dile que ha quedado
guardado.
