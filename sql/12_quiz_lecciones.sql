-- Preguntas de las evaluaciones (lecciones tipo quiz).
-- Cada pregunta pertenece a una leccion y tiene varias opciones; solo una es
-- la correcta. El MID nunca envia al cliente cual es la correcta: califica
-- las respuestas y marca la leccion como completada si se aprueba (70 %).
-- Crea las tablas si no existen y agrega las preguntas de las evaluaciones
-- de la semilla (enlazadas por el slug de la leccion). No borra datos y se
-- puede correr varias veces.
-- Ejecutar: psql -d financeup -f 12_quiz_lecciones.sql

CREATE TABLE IF NOT EXISTS "educacion"."quiz_pregunta" (
    "id_pregunta"         SERIAL PRIMARY KEY,
    "id_leccion"          INT          NOT NULL
                              REFERENCES "educacion"."leccion"("id_leccion") ON DELETE RESTRICT,
    "enunciado"           TEXT         NOT NULL,
    "orden"               INT          NOT NULL DEFAULT 1,
    "activo"              BOOLEAN      NOT NULL DEFAULT true,
    "fecha_creacion"      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS "idx_quiz_pregunta_leccion"
    ON "educacion"."quiz_pregunta" ("id_leccion");

CREATE OR REPLACE TRIGGER trg_quiz_pregunta_mod
    BEFORE UPDATE ON "educacion"."quiz_pregunta"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();

CREATE TABLE IF NOT EXISTS "educacion"."quiz_opcion" (
    "id_opcion"           SERIAL PRIMARY KEY,
    "id_pregunta"         INT          NOT NULL
                              REFERENCES "educacion"."quiz_pregunta"("id_pregunta") ON DELETE RESTRICT,
    "texto"               VARCHAR(300) NOT NULL,
    "es_correcta"         BOOLEAN      NOT NULL DEFAULT false,
    "orden"               INT          NOT NULL DEFAULT 1,
    "activo"              BOOLEAN      NOT NULL DEFAULT true,
    "fecha_creacion"      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS "idx_quiz_opcion_pregunta"
    ON "educacion"."quiz_opcion" ("id_pregunta");

CREATE OR REPLACE TRIGGER trg_quiz_opcion_mod
    BEFORE UPDATE ON "educacion"."quiz_opcion"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();


-- ------------------------------------------------------------
-- Preguntas de la semilla: (slug de la leccion, orden, enunciado)
-- Solo se insertan si esa leccion aun no tiene una pregunta con ese orden.
-- ------------------------------------------------------------
INSERT INTO "educacion"."quiz_pregunta" ("id_leccion", "orden", "enunciado")
SELECT l."id_leccion", p."orden", p."enunciado"
FROM (VALUES
    ('presupuesto-50-30-20-l5', 1, 'Con la regla 50/30/20, ¿qué parte del ingreso va a las necesidades?'),
    ('presupuesto-50-30-20-l5', 2, 'Si ganas 2.000.000 al mes, ¿cuánto deberías destinar al ahorro según la regla?'),
    ('presupuesto-50-30-20-l5', 3, '¿Cuál de estos gastos es un deseo y no una necesidad?'),
    ('presupuesto-50-30-20-l5', 4, '¿Dónde entran los pagos extra a una deuda dentro de la regla?'),
    ('presupuesto-50-30-20-l5', 5, 'Tus necesidades ya suman el 65 % del ingreso. ¿Qué es lo más sensato?'),

    ('tarjetas-responsable-l5', 1, '¿Qué es la fecha de corte de una tarjeta de crédito?'),
    ('tarjetas-responsable-l5', 2, 'Si solo pagas la cuota mínima cada mes, ¿qué ocurre?'),
    ('tarjetas-responsable-l5', 3, '¿Cómo evitas pagar intereses en compras a una sola cuota?'),
    ('tarjetas-responsable-l5', 4, '¿Qué porcentaje del cupo conviene usar para cuidar tu historial?'),

    ('historial-desde-cero-l5', 1, '¿Qué entidades llevan el historial crediticio en Colombia?'),
    ('historial-desde-cero-l5', 2, '¿Qué es lo que más pesa en tu puntaje de crédito?'),
    ('historial-desde-cero-l5', 3, '¿Consultar tu propio historial baja tu puntaje?'),
    ('historial-desde-cero-l5', 4, 'Nunca has tenido crédito. ¿Cuál es una forma razonable de empezar tu historial?'),

    ('salir-de-deudas-l4', 1, 'En el método bola de nieve, ¿qué deuda pagas primero?'),
    ('salir-de-deudas-l4', 2, 'En el método avalancha, ¿qué deuda pagas primero?'),
    ('salir-de-deudas-l4', 3, '¿Qué método suele ahorrar más dinero en intereses?'),
    ('salir-de-deudas-l4', 4, 'Antes de negociar con un banco, ¿qué conviene tener listo?'),

    ('intro-bolsa-l4', 1, 'Al comprar una acción, ¿qué estás adquiriendo?'),
    ('intro-bolsa-l4', 2, '¿Qué es un bono?'),
    ('intro-bolsa-l4', 3, '¿Qué ventaja tiene un fondo de inversión colectiva para quien empieza?'),
    ('intro-bolsa-l4', 4, 'En Colombia, ¿a través de quién se compran acciones en la bolsa?'),

    ('intro-criptomonedas-l4', 1, '¿Cuál de estas es una bandera roja en una oferta de criptomonedas?'),
    ('intro-criptomonedas-l4', 2, '¿Qué es una blockchain?'),
    ('intro-criptomonedas-l4', 3, '¿Qué pasa si pierdes la frase de recuperación de tu billetera?'),
    ('intro-criptomonedas-l4', 4, '¿Cuánto de tus ahorros conviene poner en criptomonedas si estás empezando?'),

    ('gestion-portafolio-l4', 1, '¿Qué significa rebalancear un portafolio?'),
    ('gestion-portafolio-l4', 2, 'Tu objetivo es 60 % acciones y 40 % bonos, y hoy tienes 72 % y 28 %. ¿Qué haces?'),
    ('gestion-portafolio-l4', 3, 'Si tu horizonte de inversión es corto, ¿qué perfil encaja mejor?'),
    ('gestion-portafolio-l4', 4, '¿Qué mide la rentabilidad de un portafolio?')
) AS p("slug", "orden", "enunciado")
JOIN "educacion"."leccion" l ON l."slug" = p."slug"
WHERE NOT EXISTS (
    SELECT 1 FROM "educacion"."quiz_pregunta" q
    WHERE q."id_leccion" = l."id_leccion" AND q."orden" = p."orden"
);


-- ------------------------------------------------------------
-- Opciones: (slug de la leccion, orden de la pregunta, orden, texto, correcta)
-- ------------------------------------------------------------
INSERT INTO "educacion"."quiz_opcion" ("id_pregunta", "orden", "texto", "es_correcta")
SELECT q."id_pregunta", o."orden", o."texto", o."correcta"
FROM (VALUES
    ('presupuesto-50-30-20-l5', 1, 1, 'El 50 %', true),
    ('presupuesto-50-30-20-l5', 1, 2, 'El 30 %', false),
    ('presupuesto-50-30-20-l5', 1, 3, 'El 20 %', false),
    ('presupuesto-50-30-20-l5', 2, 1, '200.000', false),
    ('presupuesto-50-30-20-l5', 2, 2, '400.000', true),
    ('presupuesto-50-30-20-l5', 2, 3, '600.000', false),
    ('presupuesto-50-30-20-l5', 3, 1, 'El arriendo', false),
    ('presupuesto-50-30-20-l5', 3, 2, 'Una suscripción de streaming', true),
    ('presupuesto-50-30-20-l5', 3, 3, 'Los servicios públicos', false),
    ('presupuesto-50-30-20-l5', 4, 1, 'En el 20 % de ahorro y deudas', true),
    ('presupuesto-50-30-20-l5', 4, 2, 'En el 30 % de deseos', false),
    ('presupuesto-50-30-20-l5', 4, 3, 'No entran en la regla', false),
    ('presupuesto-50-30-20-l5', 5, 1, 'Dejar de ahorrar hasta que suba el ingreso', false),
    ('presupuesto-50-30-20-l5', 5, 2, 'Recortar deseos y revisar qué necesidades se pueden bajar', true),
    ('presupuesto-50-30-20-l5', 5, 3, 'Pagar las necesidades con la tarjeta de crédito', false),

    ('tarjetas-responsable-l5', 1, 1, 'El día en que el banco cierra las compras del periodo y arma el extracto', true),
    ('tarjetas-responsable-l5', 1, 2, 'El último día para pagar sin intereses de mora', false),
    ('tarjetas-responsable-l5', 1, 3, 'La fecha en que vence la tarjeta', false),
    ('tarjetas-responsable-l5', 2, 1, 'La deuda se cancela más rápido', false),
    ('tarjetas-responsable-l5', 2, 2, 'El saldo restante sigue generando intereses', true),
    ('tarjetas-responsable-l5', 2, 3, 'El banco te congela la tarjeta', false),
    ('tarjetas-responsable-l5', 3, 1, 'Pagando el total antes de la fecha límite de pago', true),
    ('tarjetas-responsable-l5', 3, 2, 'Pagando la cuota mínima', false),
    ('tarjetas-responsable-l5', 3, 3, 'Difiriendo la compra a 36 cuotas', false),
    ('tarjetas-responsable-l5', 4, 1, 'Todo el cupo, para mostrar que lo usas', false),
    ('tarjetas-responsable-l5', 4, 2, 'Alrededor del 30 % o menos', true),
    ('tarjetas-responsable-l5', 4, 3, 'Exactamente el 50 %', false),

    ('historial-desde-cero-l5', 1, 1, 'Las centrales de riesgo, como Datacrédito y TransUnion', true),
    ('historial-desde-cero-l5', 1, 2, 'La DIAN', false),
    ('historial-desde-cero-l5', 1, 3, 'El banco donde tienes tu cuenta de ahorros', false),
    ('historial-desde-cero-l5', 2, 1, 'Tu nivel de ingresos', false),
    ('historial-desde-cero-l5', 2, 2, 'El pago a tiempo de tus obligaciones', true),
    ('historial-desde-cero-l5', 2, 3, 'La cantidad de cuentas de ahorro que tienes', false),
    ('historial-desde-cero-l5', 3, 1, 'Sí, cada consulta resta puntos', false),
    ('historial-desde-cero-l5', 3, 2, 'No, consultar tu propio reporte no lo afecta', true),
    ('historial-desde-cero-l5', 3, 3, 'Solo si lo consultas más de una vez al año', false),
    ('historial-desde-cero-l5', 4, 1, 'Pedir varios créditos grandes al mismo tiempo', false),
    ('historial-desde-cero-l5', 4, 2, 'Usar un producto pequeño, como una tarjeta de bajo cupo, y pagarlo a tiempo', true),
    ('historial-desde-cero-l5', 4, 3, 'Esperar a que el historial se cree solo', false),

    ('salir-de-deudas-l4', 1, 1, 'La de saldo más pequeño', true),
    ('salir-de-deudas-l4', 1, 2, 'La de tasa de interés más alta', false),
    ('salir-de-deudas-l4', 1, 3, 'La más antigua', false),
    ('salir-de-deudas-l4', 2, 1, 'La de saldo más pequeño', false),
    ('salir-de-deudas-l4', 2, 2, 'La de tasa de interés más alta', true),
    ('salir-de-deudas-l4', 2, 3, 'La de cuota mensual más baja', false),
    ('salir-de-deudas-l4', 3, 1, 'Bola de nieve', false),
    ('salir-de-deudas-l4', 3, 2, 'Avalancha', true),
    ('salir-de-deudas-l4', 3, 3, 'Los dos ahorran lo mismo', false),
    ('salir-de-deudas-l4', 4, 1, 'Una propuesta de pago que puedas cumplir según tu presupuesto', true),
    ('salir-de-deudas-l4', 4, 2, 'Un nuevo crédito para pagar sin contar a nadie', false),
    ('salir-de-deudas-l4', 4, 3, 'Nada: el banco propone todo', false),

    ('intro-bolsa-l4', 1, 1, 'Una pequeña parte de la propiedad de una empresa', true),
    ('intro-bolsa-l4', 1, 2, 'Un préstamo que le haces a la empresa', false),
    ('intro-bolsa-l4', 1, 3, 'Un seguro contra pérdidas', false),
    ('intro-bolsa-l4', 2, 1, 'Una parte de la empresa con derecho a voto', false),
    ('intro-bolsa-l4', 2, 2, 'Un préstamo a una empresa o gobierno que paga intereses', true),
    ('intro-bolsa-l4', 2, 3, 'Una cuenta de ahorros con tasa fija', false),
    ('intro-bolsa-l4', 3, 1, 'Garantiza que nunca pierdes dinero', false),
    ('intro-bolsa-l4', 3, 2, 'Diversifica tu dinero con montos pequeños y gestión profesional', true),
    ('intro-bolsa-l4', 3, 3, 'No cobra ninguna comisión', false),
    ('intro-bolsa-l4', 4, 1, 'Una sociedad comisionista de bolsa', true),
    ('intro-bolsa-l4', 4, 2, 'Cualquier persona por redes sociales', false),
    ('intro-bolsa-l4', 4, 3, 'La Superintendencia Financiera', false),

    ('intro-criptomonedas-l4', 1, 1, 'Te prometen rentabilidad fija y garantizada cada mes', true),
    ('intro-criptomonedas-l4', 1, 2, 'El precio de la moneda sube y baja', false),
    ('intro-criptomonedas-l4', 1, 3, 'La plataforma te pide verificar tu identidad', false),
    ('intro-criptomonedas-l4', 2, 1, 'Un registro compartido de transacciones que es muy difícil alterar', true),
    ('intro-criptomonedas-l4', 2, 2, 'Una cuenta bancaria en línea', false),
    ('intro-criptomonedas-l4', 2, 3, 'Una moneda emitida por el Banco de la República', false),
    ('intro-criptomonedas-l4', 3, 1, 'El soporte de la plataforma te la recupera', false),
    ('intro-criptomonedas-l4', 3, 2, 'Puedes perder el acceso a tus monedas para siempre', true),
    ('intro-criptomonedas-l4', 3, 3, 'Nada, la billetera se reinicia sola', false),
    ('intro-criptomonedas-l4', 4, 1, 'Todos, para aprovechar la subida', false),
    ('intro-criptomonedas-l4', 4, 2, 'Solo una parte pequeña que puedas perder sin afectar tus metas', true),
    ('intro-criptomonedas-l4', 4, 3, 'La mitad, para equilibrar', false),

    ('gestion-portafolio-l4', 1, 1, 'Volver a ajustar los pesos de cada inversión a los porcentajes objetivo', true),
    ('gestion-portafolio-l4', 1, 2, 'Vender todo cuando el mercado baja', false),
    ('gestion-portafolio-l4', 1, 3, 'Cambiar de comisionista cada año', false),
    ('gestion-portafolio-l4', 2, 1, 'Comprar más acciones porque van ganando', false),
    ('gestion-portafolio-l4', 2, 2, 'Vender 12 puntos de acciones y comprar bonos hasta volver a 60/40', true),
    ('gestion-portafolio-l4', 2, 3, 'No hacer nada nunca', false),
    ('gestion-portafolio-l4', 3, 1, 'Uno conservador, con menos volatilidad', true),
    ('gestion-portafolio-l4', 3, 2, 'Uno agresivo, con muchas acciones', false),
    ('gestion-portafolio-l4', 3, 3, 'Solo criptomonedas', false),
    ('gestion-portafolio-l4', 4, 1, 'Cuánto ganó o perdió frente a lo invertido', true),
    ('gestion-portafolio-l4', 4, 2, 'Cuántas acciones distintas tiene', false),
    ('gestion-portafolio-l4', 4, 3, 'Cuántas veces se rebalanceó', false)
) AS o("slug", "pregunta", "orden", "texto", "correcta")
JOIN "educacion"."leccion" l ON l."slug" = o."slug"
JOIN "educacion"."quiz_pregunta" q ON q."id_leccion" = l."id_leccion" AND q."orden" = o."pregunta"
-- Solo se llenan preguntas que aun no tienen opciones: si alguien ya las edito
-- desde el panel, no se tocan.
WHERE NOT EXISTS (
    SELECT 1 FROM "educacion"."quiz_opcion" x
    WHERE x."id_pregunta" = q."id_pregunta"
);
