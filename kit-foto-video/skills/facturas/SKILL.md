---
name: facturas
description: Prepara facturas, facturas de anticipo y proformas para un fotógrafo o videógrafo autónomo en España, con el programa que use, y las deja en borrador para que las emita él. Decide qué documento toca, con qué fechas y cuántas facturas salen de un pago partido. Úsala cuando diga «factura esto», «hazme una factura», «ya me han pagado», «ha entrado la señal», «necesito una proforma», mencione un cobro o un anticipo, o pegue los datos de un cliente (nombre, DNI, importe) sin decir qué hacer.
---

# Facturar

Lee antes `MI NEGOCIO.txt` (precios, IVA, señal, programa de facturas), `REGLAS.txt` y
`APUNTES.txt`, y la ficha del cliente (`CLIENTES/<cliente>/FICHA.txt`) si existe.

Esto son reglas generales de la normativa española para autónomos. No es asesoría: si algo no
encaja en lo de abajo, dile que lo consulte con su gestoría y no lo decidas tú.

## Las reglas que no se negocian

1. **Todo queda en borrador.** Una factura emitida no se corrige: se rectifica. Rellénala
   entera y que la emita ella.
2. **Un anticipo se factura cuando el dinero ya ha entrado, nunca antes.** La fecha de la
   operación es la del cobro. Si aún no ha pagado, o proforma o nada.
3. **Factura completa, no tique**, salvo que el total con IVA no pase de 400 € y el cliente no
   pida factura. Casi todo en bodas y eventos pasa de 400 €.
4. **Precios solo de `MI NEGOCIO.txt` o de lo que ella diga.** Nunca de memoria.
5. **Los DNI, NIF y direcciones los da ella o el cliente.** No los busques por tu cuenta ni
   los deduzcas; si ella te dice en qué documento están, léelos de ahí. No los copies a ninguna nota.

## Qué documento sale

- Particular, ya ha pagado todo → una factura.
- Pago partido (señal + resto): entra la señal → factura de anticipo por la señal; entra el
  resto → segunda factura por el resto. Nunca la segunda por adelantado.
- Empresa que necesita un papel para poder pagar antes del servicio → proforma; la factura,
  cuando pague.
- Servicio ya hecho → factura directamente, aunque no haya pagado todavía.
- No ha pagado y nadie pide papel → nada; explícale que se hace al cobrar.

## Las dos fechas

Mira la fecha de hoy en el reloj del ordenador; no la supongas. Si dice «el viernes», calcula
qué día era y díselo para que lo confirme.

- **Fecha de la factura:** hoy.
- **Fecha de la operación:** el día del servicio o, en un anticipo, el día que entró el dinero.
  Si dice «ya me han pagado» sin día, pregúntalo.

## Datos del cliente

- Particular: nombre y apellidos, DNI o NIE, dirección, código postal, municipio y provincia.
  Solo de quien paga.
- Empresa: razón social, CIF sin «ES» delante, domicilio fiscal.
- Si ella te dice que un dato está en un documento suyo (el contrato), léelo de ahí.
- Pide todo lo que falte en un solo mensaje. Si ella tampoco lo tiene, prepara el borrador
  igual con «FALTA: dirección» en su sitio, apúntalo en `ESTADO.txt` y ofrécele el mensaje
  para pedírselo al cliente.
- Si no sabes si un importe cobrado lleva el IVA dentro (por ejemplo, la señal), pregúntalo
  antes de calcular: cambia la base. Si lo dice su `MI NEGOCIO.txt`, no preguntes.
- Consejo para ella: pedir estos datos al reservar, no al entregar.

## Hacerlo en su programa

Mira en `MI NEGOCIO.txt` cómo quedó conectado (receta `conectar`). Si no está conectado:
prepárale todos los datos de la factura en una lista, un dato por línea, para que los copie
en su programa, y ofrece conectarlo.

## Al acabar

Resumen en tres líneas: qué documento, a quién, base + IVA = total, fecha de operación. Que lo
revise y lo emita. Si queda un segundo pago, dile cuándo tocará la siguiente factura y apúntalo
en la ficha del cliente y en `ESTADO.txt` (ABIERTO: «emitir la factura de X», hasta que diga que
la ha emitido).
