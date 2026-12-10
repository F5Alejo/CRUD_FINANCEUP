-- Distractores mas creibles en las preguntas del quiz + ajustes de los cursos.
-- Por que: cada pregunta tenia 3 opciones, con respuestas incorrectas poco
-- creibles ("No hacer nada nunca") y la correcta casi siempre la mas larga.
-- Ahora cada una tiene 4 opciones parecidas en largo y la correcta reparte su
-- posicion (1 a 4) por igual.
-- Solo toca las preguntas que aun tienen sus 3 opciones originales: si el Admin
-- ya las edito, no se pisan. Las 3 primeras opciones se reescriben y la 4.a se
-- crea; no borra nada y se puede correr varias veces.
-- Cursos: la duracion de 4 cursos no coincidia con la suma de sus clases y el
-- curso "Arma y rebalancea tu portafolio" tenia formato quiz, siendo un curso de lecturas.
-- Ejecutar: psql -d financeup -f 22_quiz_distractores_y_cursos.sql

BEGIN;

CREATE TEMP TABLE preguntas_por_mejorar ON COMMIT DROP AS
SELECT q."id_pregunta"
FROM "educacion"."quiz_pregunta" q
JOIN "educacion"."quiz_opcion" o ON o."id_pregunta" = q."id_pregunta"
GROUP BY q."id_pregunta"
HAVING count(*) = 3;

CREATE TEMP TABLE opciones_nuevas ON COMMIT DROP AS
SELECT q."id_pregunta", o."orden", o."texto", o."correcta"
FROM (VALUES
    ('presupuesto-50-30-20-l5', 1, 1, 'El 20 %', false),
    ('presupuesto-50-30-20-l5', 1, 2, 'El 30 %', false),
    ('presupuesto-50-30-20-l5', 1, 3, 'El 50 %', true),
    ('presupuesto-50-30-20-l5', 1, 4, 'El 70 %', false),
    ('presupuesto-50-30-20-l5', 2, 1, '200.000', false),
    ('presupuesto-50-30-20-l5', 2, 2, '400.000', true),
    ('presupuesto-50-30-20-l5', 2, 3, '600.000', false),
    ('presupuesto-50-30-20-l5', 2, 4, '1.000.000', false),
    ('presupuesto-50-30-20-l5', 3, 1, 'El arriendo', false),
    ('presupuesto-50-30-20-l5', 3, 2, 'El transporte para ir al trabajo', false),
    ('presupuesto-50-30-20-l5', 3, 3, 'Los servicios públicos', false),
    ('presupuesto-50-30-20-l5', 3, 4, 'Una suscripción de streaming', true),
    ('presupuesto-50-30-20-l5', 4, 1, 'En el 20 % de ahorro y deudas', true),
    ('presupuesto-50-30-20-l5', 4, 2, 'En el 50 % de necesidades', false),
    ('presupuesto-50-30-20-l5', 4, 3, 'En el 30 % de deseos', false),
    ('presupuesto-50-30-20-l5', 4, 4, 'Quedan por fuera de la regla', false),
    ('presupuesto-50-30-20-l5', 5, 1, 'Ahorrar solo lo que sobre a fin de mes', false),
    ('presupuesto-50-30-20-l5', 5, 2, 'Dejar de ahorrar hasta que suba el ingreso', false),
    ('presupuesto-50-30-20-l5', 5, 3, 'Pagar las necesidades con la tarjeta de crédito', false),
    ('presupuesto-50-30-20-l5', 5, 4, 'Recortar deseos y revisar qué necesidades se pueden bajar', true),
    ('tarjetas-responsable-l5', 1, 1, 'El último día para pagar sin que te cobren mora', false),
    ('tarjetas-responsable-l5', 1, 2, 'El día en que el banco cierra el periodo y arma tu extracto', true),
    ('tarjetas-responsable-l5', 1, 3, 'La fecha en la que vence el plástico de la tarjeta', false),
    ('tarjetas-responsable-l5', 1, 4, 'El día del mes en que el banco revisa y sube tu cupo', false),
    ('tarjetas-responsable-l5', 2, 1, 'Los intereses del mes se perdonan', false),
    ('tarjetas-responsable-l5', 2, 2, 'El banco lo reporta como un pago incumplido', false),
    ('tarjetas-responsable-l5', 2, 3, 'El saldo restante sigue generando intereses y la deuda dura más', true),
    ('tarjetas-responsable-l5', 2, 4, 'La deuda se termina de pagar más rápido', false),
    ('tarjetas-responsable-l5', 3, 1, 'Pagando el total antes de la fecha límite de pago', true),
    ('tarjetas-responsable-l5', 3, 2, 'Pagando solo la cuota mínima', false),
    ('tarjetas-responsable-l5', 3, 3, 'Difiriendo la compra a 36 cuotas', false),
    ('tarjetas-responsable-l5', 3, 4, 'Pagando después de la fecha límite, pero antes del siguiente corte', false),
    ('tarjetas-responsable-l5', 4, 1, 'Todo el cupo, para mostrar que lo usas', false),
    ('tarjetas-responsable-l5', 4, 2, 'Cerca del 90 %, para que el banco te suba el cupo', false),
    ('tarjetas-responsable-l5', 4, 3, 'Nada: lo mejor es no usar nunca la tarjeta', false),
    ('tarjetas-responsable-l5', 4, 4, 'Alrededor del 30 % o menos', true),
    ('historial-desde-cero-l5', 1, 1, 'Las centrales de riesgo, como Datacrédito y TransUnion', true),
    ('historial-desde-cero-l5', 1, 2, 'La DIAN, junto con tus declaraciones de impuestos', false),
    ('historial-desde-cero-l5', 1, 3, 'El banco donde tienes tu cuenta de ahorros', false),
    ('historial-desde-cero-l5', 1, 4, 'La Superintendencia Financiera, que guarda tu reporte', false),
    ('historial-desde-cero-l5', 2, 1, 'Tu nivel de ingresos', false),
    ('historial-desde-cero-l5', 2, 2, 'La cantidad de cuentas de ahorro que tienes', false),
    ('historial-desde-cero-l5', 2, 3, 'El saldo que tienes en tus cuentas', false),
    ('historial-desde-cero-l5', 2, 4, 'El pago a tiempo de tus obligaciones', true),
    ('historial-desde-cero-l5', 3, 1, 'Sí, cada consulta resta puntos', false),
    ('historial-desde-cero-l5', 3, 2, 'No, consultar tu propio reporte no lo afecta', true),
    ('historial-desde-cero-l5', 3, 3, 'Solo si lo consultas más de una vez al año', false),
    ('historial-desde-cero-l5', 3, 4, 'Solo si el reporte muestra deudas en mora', false),
    ('historial-desde-cero-l5', 4, 1, 'Pedir varios créditos grandes al mismo tiempo', false),
    ('historial-desde-cero-l5', 4, 2, 'Esperar a que el historial se cree solo', false),
    ('historial-desde-cero-l5', 4, 3, 'Usar un producto pequeño, como una tarjeta de bajo cupo, y pagarlo a tiempo', true),
    ('historial-desde-cero-l5', 4, 4, 'Ser codeudor de varios conocidos para sumar historial', false),
    ('salir-de-deudas-l4', 1, 1, 'La de tasa de interés más alta', false),
    ('salir-de-deudas-l4', 1, 2, 'La de saldo más pequeño', true),
    ('salir-de-deudas-l4', 1, 3, 'La más antigua', false),
    ('salir-de-deudas-l4', 1, 4, 'La de cuota mensual más alta', false),
    ('salir-de-deudas-l4', 2, 1, 'La de saldo más pequeño', false),
    ('salir-de-deudas-l4', 2, 2, 'La de cuota mensual más baja', false),
    ('salir-de-deudas-l4', 2, 3, 'La que venció primero', false),
    ('salir-de-deudas-l4', 2, 4, 'La de tasa de interés más alta', true),
    ('salir-de-deudas-l4', 3, 1, 'Avalancha, porque reduce primero los intereses más altos', true),
    ('salir-de-deudas-l4', 3, 2, 'Bola de nieve, porque cierras deudas más rápido', false),
    ('salir-de-deudas-l4', 3, 3, 'Los dos ahorran exactamente lo mismo', false),
    ('salir-de-deudas-l4', 3, 4, 'Ninguno: pagar solo las cuotas mínimas es lo más barato', false),
    ('salir-de-deudas-l4', 4, 1, 'Un nuevo crédito para ponerte al día sin avisar al banco', false),
    ('salir-de-deudas-l4', 4, 2, 'Solo la disposición de pagar lo que el banco pida', false),
    ('salir-de-deudas-l4', 4, 3, 'Una propuesta de pago que puedas cumplir según tu presupuesto', true),
    ('salir-de-deudas-l4', 4, 4, 'Un pago inicial grande, aunque dejes de cubrir tus necesidades', false),
    ('intro-bolsa-l4', 1, 1, 'Un préstamo que le haces a la empresa', false),
    ('intro-bolsa-l4', 1, 2, 'Un seguro contra pérdidas', false),
    ('intro-bolsa-l4', 1, 3, 'Una pequeña parte de la propiedad de una empresa', true),
    ('intro-bolsa-l4', 1, 4, 'Una cuenta con rentabilidad garantizada por la bolsa', false),
    ('intro-bolsa-l4', 2, 1, 'Un préstamo a una empresa o gobierno que paga intereses', true),
    ('intro-bolsa-l4', 2, 2, 'Una parte de la empresa con derecho a voto', false),
    ('intro-bolsa-l4', 2, 3, 'Una cuenta de ahorros con tasa fija', false),
    ('intro-bolsa-l4', 2, 4, 'Un seguro que devuelve lo perdido en la bolsa', false),
    ('intro-bolsa-l4', 3, 1, 'Garantiza que nunca pierdes dinero', false),
    ('intro-bolsa-l4', 3, 2, 'No cobra ninguna comisión', false),
    ('intro-bolsa-l4', 3, 3, 'Te asegura una rentabilidad mínima cada mes', false),
    ('intro-bolsa-l4', 3, 4, 'Diversifica tu dinero con montos pequeños y gestión profesional', true),
    ('intro-bolsa-l4', 4, 1, 'Cualquier persona por redes sociales', false),
    ('intro-bolsa-l4', 4, 2, 'Una sociedad comisionista de bolsa', true),
    ('intro-bolsa-l4', 4, 3, 'El Banco de la República', false),
    ('intro-bolsa-l4', 4, 4, 'La Superintendencia Financiera', false),
    ('intro-criptomonedas-l4', 1, 1, 'El precio de la moneda sube y baja', false),
    ('intro-criptomonedas-l4', 1, 2, 'La plataforma te pide verificar tu identidad', false),
    ('intro-criptomonedas-l4', 1, 3, 'El proyecto publica quién lo gestiona y cómo funciona', false),
    ('intro-criptomonedas-l4', 1, 4, 'Te prometen rentabilidad fija y garantizada cada mes', true),
    ('intro-criptomonedas-l4', 2, 1, 'Una cuenta bancaria en línea', false),
    ('intro-criptomonedas-l4', 2, 2, 'Un registro compartido de transacciones que es muy difícil alterar', true),
    ('intro-criptomonedas-l4', 2, 3, 'Una moneda emitida por el Banco de la República', false),
    ('intro-criptomonedas-l4', 2, 4, 'Un programa que predice el precio de las monedas', false),
    ('intro-criptomonedas-l4', 3, 1, 'Puedes perder el acceso a tus monedas para siempre', true),
    ('intro-criptomonedas-l4', 3, 2, 'El soporte de la plataforma te la recupera', false),
    ('intro-criptomonedas-l4', 3, 3, 'Se restablece con tu correo y tu número de cédula', false),
    ('intro-criptomonedas-l4', 3, 4, 'Solo pierdes las ganancias, no el dinero que pusiste', false),
    ('intro-criptomonedas-l4', 4, 1, 'Todos, para aprovechar la subida', false),
    ('intro-criptomonedas-l4', 4, 2, 'La mitad, para equilibrar', false),
    ('intro-criptomonedas-l4', 4, 3, 'Solo una parte pequeña que puedas perder sin afectar tus metas', true),
    ('intro-criptomonedas-l4', 4, 4, 'Entre el 30 % y el 40 %, como cualquier otra inversión', false),
    ('gestion-portafolio-l4', 1, 1, 'Volver a ajustar los pesos de cada inversión a los porcentajes objetivo', true),
    ('gestion-portafolio-l4', 1, 2, 'Vender todo cuando el mercado baja', false),
    ('gestion-portafolio-l4', 1, 3, 'Cambiar de comisionista cada año', false),
    ('gestion-portafolio-l4', 1, 4, 'Comprar solo la inversión que más ha subido', false),
    ('gestion-portafolio-l4', 2, 1, 'Comprar más acciones porque van ganando', false),
    ('gestion-portafolio-l4', 2, 2, 'Vender los bonos y quedarte 100 % en acciones', false),
    ('gestion-portafolio-l4', 2, 3, 'Vender 12 puntos de acciones y comprar bonos hasta volver a 60/40', true),
    ('gestion-portafolio-l4', 2, 4, 'No hacer nada: el portafolio se corrige solo', false),
    ('gestion-portafolio-l4', 3, 1, 'Uno agresivo, con muchas acciones', false),
    ('gestion-portafolio-l4', 3, 2, 'Uno conservador, con menos volatilidad', true),
    ('gestion-portafolio-l4', 3, 3, 'Uno concentrado en una sola empresa que te guste', false),
    ('gestion-portafolio-l4', 3, 4, 'Uno que cambies cada semana según las noticias', false),
    ('gestion-portafolio-l4', 4, 1, 'Cuántas acciones distintas tiene', false),
    ('gestion-portafolio-l4', 4, 2, 'Cuántas veces se rebalanceó', false),
    ('gestion-portafolio-l4', 4, 3, 'Cuánto cobra el comisionista por mes', false),
    ('gestion-portafolio-l4', 4, 4, 'Cuánto ganó o perdió frente a lo invertido', true)
) AS o("slug", "pregunta", "orden", "texto", "correcta")
JOIN "educacion"."leccion" l ON l."slug" = o."slug"
JOIN "educacion"."quiz_pregunta" q ON q."id_leccion" = l."id_leccion" AND q."orden" = o."pregunta"
WHERE q."id_pregunta" IN (SELECT "id_pregunta" FROM preguntas_por_mejorar);

UPDATE "educacion"."quiz_opcion" x
SET "texto" = n."texto", "es_correcta" = n."correcta"
FROM opciones_nuevas n
WHERE x."id_pregunta" = n."id_pregunta" AND x."orden" = n."orden";

INSERT INTO "educacion"."quiz_opcion" ("id_pregunta", "orden", "texto", "es_correcta")
SELECT n."id_pregunta", n."orden", n."texto", n."correcta"
FROM opciones_nuevas n
WHERE n."orden" = 4
  AND NOT EXISTS (SELECT 1 FROM "educacion"."quiz_opcion" x
                  WHERE x."id_pregunta" = n."id_pregunta" AND x."orden" = 4);

-- ------------------------------------------------------------
-- Cursos: duracion = suma de las clases activas; formato segun el contenido.
-- ------------------------------------------------------------
UPDATE "educacion"."modulo_educativo" m
SET "duracion" = s."total" || ' minutos'
FROM (
    SELECT "id_modulo", sum("duracion_minutos") AS "total"
    FROM "educacion"."leccion"
    WHERE "activo" AND "duracion_minutos" IS NOT NULL
    GROUP BY "id_modulo"
) s
WHERE s."id_modulo" = m."id_modulo"
  AND m."slug" IN ('presupuesto-50-30-20', 'tarjetas-responsable', 'historial-desde-cero', 'gestion-portafolio')
  AND m."duracion" IS DISTINCT FROM s."total" || ' minutos';

UPDATE "educacion"."modulo_educativo"
SET "formato" = 'articulo'
WHERE "slug" = 'gestion-portafolio' AND "formato" = 'quiz';

COMMIT;
