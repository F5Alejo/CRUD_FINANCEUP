-- Explicacion de cada pregunta del quiz.
-- Por que: al calificar, la clase pinta en verde la respuesta correcta y en
-- rojo la elegida; la explicacion dice en una o dos frases por que.
-- Solo rellena la explicacion vacia: no pisa lo que el Admin haya escrito.
-- No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 21_explicacion_preguntas.sql

ALTER TABLE "educacion"."quiz_pregunta"
    ADD COLUMN IF NOT EXISTS "explicacion" TEXT NOT NULL DEFAULT '';

UPDATE "educacion"."quiz_pregunta" AS q
SET "explicacion" = e."texto",
    "fecha_modificacion" = CURRENT_TIMESTAMP
FROM (VALUES
    ('presupuesto-50-30-20-l5', 1, 'La regla reparte el ingreso así: 50 % necesidades, 30 % deseos y 20 % ahorro y deudas.'),
    ('presupuesto-50-30-20-l5', 2, 'El 20 % de 2.000.000 es 400.000. Calcula siempre el porcentaje sobre el ingreso total.'),
    ('presupuesto-50-30-20-l5', 3, 'El streaming es un gusto que puedes pausar sin afectar tu vida diaria; el arriendo y los servicios públicos son necesidades.'),
    ('presupuesto-50-30-20-l5', 4, 'Los pagos extra a una deuda cuentan como ahorro y deudas, el 20 %, porque reducen lo que debes.'),
    ('presupuesto-50-30-20-l5', 5, 'Primero se recortan los deseos y se buscan necesidades más baratas. Dejar de ahorrar o endeudarte para lo básico empeora el problema.'),

    ('tarjetas-responsable-l5', 1, 'El corte es el día en que el banco cierra el periodo y arma tu extracto. La fecha límite de pago llega después.'),
    ('tarjetas-responsable-l5', 2, 'Con la cuota mínima el saldo restante sigue generando intereses, y la deuda dura mucho más.'),
    ('tarjetas-responsable-l5', 3, 'Si pagas el total antes de la fecha límite, una compra a una cuota no genera intereses.'),
    ('tarjetas-responsable-l5', 4, 'Usar cerca del 30 % del cupo o menos muestra manejo sano; agotarlo hace que parezcas un riesgo.'),

    ('historial-desde-cero-l5', 1, 'El historial lo llevan las centrales de riesgo, como Datacrédito y TransUnion. La DIAN maneja impuestos, no crédito.'),
    ('historial-desde-cero-l5', 2, 'Pagar a tiempo es lo que más pesa en el puntaje; el ingreso no lo mide directamente.'),
    ('historial-desde-cero-l5', 3, 'Consultar tu propio reporte es una consulta informativa y no baja el puntaje.'),
    ('historial-desde-cero-l5', 4, 'Un producto pequeño pagado a tiempo construye historial sin sobreendeudarte. Pedir varios créditos a la vez te hace ver riesgoso.'),

    ('salir-de-deudas-l4', 1, 'Bola de nieve: pagas primero la de menor saldo para cerrar deudas rápido y ganar motivación.'),
    ('salir-de-deudas-l4', 2, 'Avalancha: pagas primero la de mayor tasa, porque es la que más intereses genera.'),
    ('salir-de-deudas-l4', 3, 'La avalancha ahorra más intereses porque ataca primero la deuda más cara.'),
    ('salir-de-deudas-l4', 4, 'Con una propuesta que puedas cumplir, según tu presupuesto, negocias con cifras reales y evitas volver a incumplir.'),

    ('intro-bolsa-l4', 1, 'Una acción es una parte de la propiedad de la empresa. El préstamo corresponde a un bono.'),
    ('intro-bolsa-l4', 2, 'Un bono es un préstamo que le haces a una empresa o al gobierno, que te paga intereses.'),
    ('intro-bolsa-l4', 3, 'Un fondo colectivo reúne dinero de muchas personas y lo diversifica con gestión profesional. No garantiza ganancias y sí cobra comisión.'),
    ('intro-bolsa-l4', 4, 'En Colombia las acciones se compran a través de una sociedad comisionista de bolsa, vigilada por la Superintendencia Financiera.'),

    ('intro-criptomonedas-l4', 1, 'Una rentabilidad fija y garantizada es bandera roja: ninguna inversión seria la asegura, y suele ser señal de estafa.'),
    ('intro-criptomonedas-l4', 2, 'Una blockchain es un registro compartido de transacciones muy difícil de alterar. No es una cuenta bancaria ni una moneda oficial.'),
    ('intro-criptomonedas-l4', 3, 'Sin la frase de recuperación nadie puede devolverte el acceso, ni siquiera el soporte, y puedes perder tus monedas para siempre.'),
    ('intro-criptomonedas-l4', 4, 'Pon solo una parte pequeña que puedas perder sin afectar tus metas, porque el precio es muy volátil.'),

    ('gestion-portafolio-l4', 1, 'Rebalancear es volver a ajustar los pesos de cada inversión a los porcentajes objetivo.'),
    ('gestion-portafolio-l4', 2, 'Las acciones subieron y pesan 72 %. Vendes 12 puntos y compras bonos para volver a 60/40.'),
    ('gestion-portafolio-l4', 3, 'Con un horizonte corto no hay tiempo de recuperarte de una caída; un perfil conservador tiene menos volatilidad.'),
    ('gestion-portafolio-l4', 4, 'La rentabilidad mide cuánto ganó o perdió el portafolio frente a lo invertido.')
) AS e("slug", "orden", "texto")
JOIN "educacion"."leccion" l ON l."slug" = e."slug"
WHERE q."id_leccion" = l."id_leccion"
  AND q."orden" = e."orden"
  AND q."explicacion" = '';
