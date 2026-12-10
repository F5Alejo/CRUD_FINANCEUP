-- 17: completa datos que se veían vacíos en la presentación.
-- Idempotente y sin borrados: solo UPDATE donde falta el dato e INSERT si no existe.
-- Los valores de los aliados son orientativos (muestra SENA, no son ofertas reales).

-- Cursos: texto de presentación donde falta
UPDATE educacion.modulo_educativo SET titulo = 'Usa bien tu tarjeta de crédito'
 WHERE id_modulo = 6 AND titulo = 'Usa bien tu tarjeta de crédito1';

UPDATE educacion.modulo_educativo SET contenido = CASE id_modulo
  WHEN 5 THEN 'Aprende a repartir tu ingreso mensual en tres bolsillos: 50 % para necesidades, 30 % para gustos y 20 % para ahorro o deudas. Al terminar tendrás tu primer presupuesto armado con tus propios números.'
  WHEN 6 THEN 'Descubre cómo se calculan el cupo, la cuota mínima y los intereses de una tarjeta. Verás cuándo conviene diferir a cuotas y qué señales indican que la tarjeta se te está saliendo de control.'
  WHEN 7 THEN 'Entiende qué mira una entidad cuando consulta tu historial, qué factores mueven tu puntaje y cuáles mitos conviene ignorar. Termina con un plan de seis meses para mejorarlo.'
  WHEN 8 THEN 'Haz el inventario de tus deudas, compara los métodos bola de nieve y avalancha y aprende a negociar con la entidad para que el pago de cada mes sea realista.'
  WHEN 9 THEN 'Conoce qué se compra y se vende en una bolsa de valores, la diferencia entre acciones, bonos y fondos, y los pasos para abrir tu primera cuenta de inversión.'
  WHEN 10 THEN 'Qué hay detrás de una criptomoneda, cómo funciona una blockchain con un ejemplo sencillo y cómo reconocer las estafas más frecuentes antes de poner dinero.'
  WHEN 11 THEN 'Define los pesos de tu portafolio según tu horizonte, aprende cuándo y cómo rebalancear y qué tres métricas usar para hacerle seguimiento.'
END
 WHERE id_modulo BETWEEN 5 AND 11 AND COALESCE(contenido, '') = '';

-- Aliados 1 a 4: monograma en lugar de logos de ejemplo que no cargan
UPDATE negocio.banco SET url_logo = NULL,
       logo_texto = CASE id_banco WHEN 1 THEN 'BC' WHEN 2 THEN 'BM' WHEN 3 THEN 'BO' WHEN 4 THEN 'BP' END,
       logo_fondo = CASE id_banco
         WHEN 1 THEN 'linear-gradient(135deg, #0f3d22 0%, #17a34a 100%)'
         WHEN 2 THEN 'linear-gradient(135deg, #3f4a44 0%, #0a5c28 100%)'
         WHEN 3 THEN 'linear-gradient(135deg, #0a5c28 0%, #1b2320 100%)'
         WHEN 4 THEN 'linear-gradient(135deg, #17a34a 0%, #3f4a44 100%)' END
 WHERE id_banco BETWEEN 1 AND 4 AND COALESCE(logo_texto, '') = '';

-- Productos 1 a 4: promesa, vigencia, aprobación y requisitos legibles
UPDATE negocio.producto_crediticio SET
  promesa = COALESCE(NULLIF(promesa, ''), CASE id_producto
    WHEN 1 THEN 'Dinero para lo que necesites, con cuota fija'
    WHEN 2 THEN 'Tu vivienda con plazos largos y tasa baja'
    WHEN 3 THEN 'Capital para hacer crecer tu negocio'
    WHEN 4 THEN 'Estrena vehículo con cuotas a tu medida' END),
  vigencia = COALESCE(NULLIF(vigencia, ''), 'Vigente todo el año'),
  tiempo_aprobacion = COALESCE(NULLIF(tiempo_aprobacion, ''), CASE id_producto
    WHEN 1 THEN '2 días hábiles' WHEN 2 THEN '10 días hábiles'
    WHEN 3 THEN '3 días hábiles' WHEN 4 THEN '5 días hábiles' END),
  requisitos = CASE id_producto
    WHEN 1 THEN 'Cédula; Comprobante de ingresos'
    WHEN 2 THEN 'Cédula; Avalúo del inmueble; Comprobante de ingresos'
    WHEN 3 THEN 'Cédula; Plan de negocio'
    WHEN 4 THEN 'Cédula; Documento del vehículo' END
 WHERE id_producto BETWEEN 1 AND 4;

-- Etiquetas y preguntas para los productos 1 a 4 (solo si no tienen)
INSERT INTO negocio.producto_detalle (id_producto, tipo, texto, orden, activo)
SELECT p, 'etiqueta', t, o, true
  FROM (VALUES
    (1,'Cuota fija',1),(1,'Sin garantía',2),
    (2,'Plazo hasta 30 años',1),(2,'Tasa baja',2),
    (3,'Para negocios pequeños',1),(3,'Desembolso ágil',2),
    (4,'Vehículo nuevo o usado',1),(4,'Plazo hasta 7 años',2)
  ) AS v(p, t, o)
 WHERE NOT EXISTS (SELECT 1 FROM negocio.producto_detalle d WHERE d.id_producto = v.p);

INSERT INTO negocio.producto_pregunta (id_producto, pregunta, respuesta, orden, activo)
SELECT p, q, r, 1, true
  FROM (VALUES
    (1,'¿Puedo pagar antes de tiempo?','Sí, puedes abonar a capital cuando quieras y la cuota o el plazo se reducen.'),
    (2,'¿Qué porcentaje financian?','Depende del avalúo; la entidad define el porcentaje al revisar tu solicitud.'),
    (3,'¿Necesito tener el negocio formalizado?','No es obligatorio, pero ayuda a obtener mejores condiciones.'),
    (4,'¿Puedo financiar un vehículo usado?','Sí, siempre que cumpla la antigüedad que exige la entidad.')
  ) AS v(p, q, r)
 WHERE NOT EXISTS (SELECT 1 FROM negocio.producto_pregunta x WHERE x.id_producto = v.p);
