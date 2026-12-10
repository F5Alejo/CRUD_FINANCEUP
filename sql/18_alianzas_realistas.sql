-- 18: contenido de alianzas que simula productos financieros reales (proyecto de muestra SENA).
-- Los valores son de muestra: rangos coherentes con el mercado colombiano (diciembre 2026), no ofertas reales.
-- Solo UPDATE e INSERT idempotentes; no borra nada.

-- 1) Vigencias legibles, sin cifras inventadas de solicitudes ni IDs
UPDATE negocio.producto_crediticio SET vigencia = CASE id_producto
    WHEN 5  THEN 'Campaña vigente hasta fin de año'
    WHEN 6  THEN 'Vigente todo el año'
    WHEN 7  THEN 'Cupo abierto todo el año'
    WHEN 8  THEN 'Tasa fija promocional por tiempo limitado'
    WHEN 9  THEN 'Vigente todo el año'
    WHEN 10 THEN 'Apertura sin costo todo el año'
  END
 WHERE id_producto BETWEEN 5 AND 10 AND vigencia LIKE '%·%';

-- 2) Detalles de los productos 1 a 4 (solo los tipos que aún no tienen)
INSERT INTO negocio.producto_detalle (id_producto, tipo, texto, orden, activo)
SELECT v.p, v.t, v.x, v.o, true
  FROM (VALUES
    (1,'caracteristica','Desembolso en tu cuenta de ahorros',1),
    (1,'caracteristica','Cuota fija durante todo el plazo',2),
    (1,'caracteristica','Abonos extra sin penalidad',3),
    (1,'requisito','Ser mayor de 18 años y residir en Colombia',1),
    (1,'requisito','Ingresos mensuales desde 1,5 salarios mínimos',2),
    (1,'requisito','Historial crediticio sin reportes negativos',3),
    (1,'documento','Cédula de ciudadanía',1),
    (1,'documento','Últimos 3 desprendibles de pago o certificado de ingresos',2),
    (1,'perfil','Empleado con contrato vigente o independiente con renta declarada',1),
    (2,'caracteristica','Financiación de vivienda nueva o usada',1),
    (2,'caracteristica','Tasa fija en pesos o en UVR',2),
    (2,'caracteristica','Seguro de vida y de incendio incluidos en la cuota',3),
    (2,'requisito','Cuota inicial mínima del 30 % del valor de la vivienda',1),
    (2,'requisito','Antigüedad laboral mínima de 12 meses',2),
    (2,'requisito','Capacidad de pago: cuota hasta el 30 % de los ingresos',3),
    (2,'documento','Cédula y certificado laboral',1),
    (2,'documento','Certificado de tradición y libertad del inmueble',2),
    (2,'documento','Promesa de compraventa y avalúo comercial',3),
    (2,'perfil','Personas que compran su primera vivienda',1),
    (3,'caracteristica','Montos desde $500.000 para capital de trabajo',1),
    (3,'caracteristica','Pagos semanales, quincenales o mensuales',2),
    (3,'caracteristica','Asesor que visita tu negocio',3),
    (3,'requisito','Negocio con al menos 6 meses de operación',1),
    (3,'requisito','Ventas demostrables mensuales',2),
    (3,'documento','Cédula del titular',1),
    (3,'documento','Registro de cámara de comercio o RUT si lo tienes',2),
    (3,'perfil','Tenderos, vendedores y emprendedores informales',1),
    (4,'caracteristica','Financia hasta el 80 % del valor del vehículo',1),
    (4,'caracteristica','Plazos de 24 a 84 meses',2),
    (4,'caracteristica','Prenda sobre el vehículo como garantía',3),
    (4,'requisito','Cuota inicial mínima del 20 %',1),
    (4,'requisito','Seguro todo riesgo vigente durante el crédito',2),
    (4,'documento','Cédula y certificados de ingresos',1),
    (4,'documento','Cotización o factura del vehículo',2),
    (4,'perfil','Compradores de vehículo particular nuevo o usado',1)
  ) AS v(p, t, x, o)
 WHERE NOT EXISTS (SELECT 1 FROM negocio.producto_detalle d
                    WHERE d.id_producto = v.p AND d.tipo = v.t);

-- 3) Tarifas de los productos 1 a 4 (si no tienen)
INSERT INTO negocio.producto_tarifa (id_producto, concepto, valor, orden, activo)
SELECT v.p, v.c, v.val, v.o, true
  FROM (VALUES
    (1,'Estudio de crédito','Sin costo',1),
    (1,'Seguro de vida deudores','0,45 % mensual sobre saldo',2),
    (1,'Comisión por prepago','Sin comisión',3),
    (2,'Estudio de crédito y avalúo','$450.000 (una sola vez)',1),
    (2,'Seguro de vida e incendio','Incluido en la cuota',2),
    (2,'Comisión por prepago','Sin comisión',3),
    (3,'Estudio de crédito','Sin costo',1),
    (3,'Cuota de seguimiento','$12.000 por desembolso',2),
    (3,'Mora','Hasta la tasa máxima legal vigente',3),
    (4,'Estudio de crédito','$120.000 (una sola vez)',1),
    (4,'Prenda y trámite de runt','$380.000 (una sola vez)',2),
    (4,'Comisión por prepago','Sin comisión',3)
  ) AS v(p, c, val, o)
 WHERE NOT EXISTS (SELECT 1 FROM negocio.producto_tarifa t WHERE t.id_producto = v.p);

-- 4) Más preguntas frecuentes para los productos 1 a 4 (hasta tener 3)
INSERT INTO negocio.producto_pregunta (id_producto, pregunta, respuesta, orden, activo)
SELECT v.p, v.q, v.r, v.o, true
  FROM (VALUES
    (1,'¿Cuánto tarda el desembolso?','Una vez aprobado, el dinero llega a tu cuenta en 24 horas hábiles.',2),
    (1,'¿Qué pasa si me atraso en una cuota?','Se cobran intereses de mora y se reporta a las centrales de riesgo después de 30 días.',3),
    (2,'¿Puedo usar mi subsidio de vivienda?','Sí, el subsidio cuenta como parte de la cuota inicial si lo tienes aprobado.',2),
    (2,'¿La tasa puede cambiar?','Con tasa fija no cambia; en UVR la cuota se ajusta según la inflación.',3),
    (3,'¿Puedo pedir un segundo crédito?','Sí, cuando hayas pagado al menos el 50 % del primero y estés al día.',2),
    (3,'¿Cómo pago las cuotas?','Por la app, en corresponsales o directamente con tu asesor.',3),
    (4,'¿Cuánto financian de un vehículo usado?','Hasta el 70 % del valor comercial, según el modelo y la antigüedad.',2),
    (4,'¿Quién queda como dueño del vehículo?','Tú, pero con prenda a favor del banco hasta que termines de pagar.',3)
  ) AS v(p, q, r, o)
 WHERE (SELECT count(*) FROM negocio.producto_pregunta x WHERE x.id_producto = v.p) < 3
   AND NOT EXISTS (SELECT 1 FROM negocio.producto_pregunta x WHERE x.id_producto = v.p AND x.pregunta = v.q);

-- 5) Banco Pacífico no tenía productos: se le añade una tarjeta de crédito
INSERT INTO negocio.producto_crediticio
  (id_banco, slug, nombre_producto, familia, beneficio, descripcion, promesa, vigencia,
   monto_minimo, monto_maximo, tasa_minima, tasa_maxima, plazo_minimo, plazo_maximo,
   requisitos, tiempo_aprobacion, destacada, cta_primaria, cta_secundaria, activo)
SELECT 4, 'tarjeta-pacifico', 'Tarjeta Pacífico Clásica', 'tarjetas',
       'cashback',
       'Tarjeta de crédito para compras diarias, con cuotas de 1 a 36 meses y un punto por cada $2.000 gastados.',
       'Compra hoy y paga hasta en 36 cuotas',
       'Vigente todo el año',
       1000000, 15000000, 23.50, 27.50, 1, 36,
       'Ingresos desde 2 salarios mínimos y sin reportes negativos',
       '2 días hábiles', false, 'Solicitar tarjeta', 'Conocer el producto', true
 WHERE NOT EXISTS (SELECT 1 FROM negocio.producto_crediticio WHERE slug = 'tarjeta-pacifico');

INSERT INTO negocio.producto_detalle (id_producto, tipo, texto, orden, activo)
SELECT p.id_producto, v.t, v.x, v.o, true
  FROM negocio.producto_crediticio p,
       (VALUES
         ('etiqueta','Puntos por compras',1),('etiqueta','Hasta 36 cuotas',2),
         ('caracteristica','Un punto por cada $2.000 gastados',1),
         ('caracteristica','Avances en cajeros de la red',2),
         ('caracteristica','Bloqueo inmediato desde la app',3),
         ('requisito','Ingresos desde 2 salarios mínimos',1),
         ('requisito','Sin reportes negativos',2),
         ('documento','Cédula de ciudadanía',1),
         ('documento','Certificado de ingresos',2),
         ('perfil','Personas con ingresos estables que quieren comprar a cuotas',1)
       ) AS v(t, x, o)
 WHERE p.slug = 'tarjeta-pacifico'
   AND NOT EXISTS (SELECT 1 FROM negocio.producto_detalle d WHERE d.id_producto = p.id_producto);

INSERT INTO negocio.producto_tarifa (id_producto, concepto, valor, orden, activo)
SELECT p.id_producto, v.c, v.val, v.o, true
  FROM negocio.producto_crediticio p,
       (VALUES
         ('Cuota de manejo','$21.900 mensuales (gratis si compras $600.000 al mes)',1),
         ('Avance en cajero','$9.500 por transacción',2),
         ('Reposición de plástico','$12.000',3)
       ) AS v(c, val, o)
 WHERE p.slug = 'tarjeta-pacifico'
   AND NOT EXISTS (SELECT 1 FROM negocio.producto_tarifa t WHERE t.id_producto = p.id_producto);

INSERT INTO negocio.producto_pregunta (id_producto, pregunta, respuesta, orden, activo)
SELECT p.id_producto, v.q, v.r, v.o, true
  FROM negocio.producto_crediticio p,
       (VALUES
         ('¿Cómo se calcula mi cupo?','Según tus ingresos y tu historial de pagos; puede subir con el buen uso.',1),
         ('¿Cuándo debo pagar?','El pago mínimo vence 15 días después del corte mensual.',2),
         ('¿Qué hago si pierdo la tarjeta?','Bloquéala desde la app y pide la reposición sin esperar.',3)
       ) AS v(q, r, o)
 WHERE p.slug = 'tarjeta-pacifico'
   AND NOT EXISTS (SELECT 1 FROM negocio.producto_pregunta x WHERE x.id_producto = p.id_producto);
