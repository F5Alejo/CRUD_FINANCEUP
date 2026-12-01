-- Fotos de los cursos: cada curso apunta a su foto WebP del cliente
-- (cliente_financeup/frontend_proyecto/public/assets/img/educacion/, fotos CC0).
-- Por que: los cursos 1 a 4 guardaban direcciones de prueba (example.com) que
-- salian rotas, y los 5 a 11 un icono SVG provisional.
-- Solo cambia url_thumbnail de esos cursos (por slug); los cursos creados desde
-- el Admin no se tocan. No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 10_imagenes_cursos.sql

UPDATE "educacion"."modulo_educativo" AS m
SET "url_thumbnail" = f."ruta",
    "fecha_modificacion" = CURRENT_TIMESTAMP
FROM (VALUES
    ('introduccion-finanzas-personales', '/assets/img/educacion/introduccion.webp'),
    ('creditos-y-deudas',                '/assets/img/educacion/creditos-deudas.webp'),
    ('inversiones-avanzadas',            '/assets/img/educacion/inversiones-avanzadas.webp'),
    ('ahorro-e-inversion',               '/assets/img/educacion/ahorro-inversion.webp'),
    ('presupuesto-50-30-20',             '/assets/img/educacion/presupuesto.webp'),
    ('tarjetas-responsable',             '/assets/img/educacion/tarjeta-credito.webp'),
    ('historial-desde-cero',             '/assets/img/educacion/puntaje-credito.webp'),
    ('salir-de-deudas',                  '/assets/img/educacion/deudas.webp'),
    ('intro-bolsa',                      '/assets/img/educacion/bolsa.webp'),
    ('intro-criptomonedas',              '/assets/img/educacion/criptomonedas.webp'),
    ('gestion-portafolio',               '/assets/img/educacion/portafolio.webp')
) AS f("slug", "ruta")
WHERE m."slug" = f."slug"
  AND m."url_thumbnail" IS DISTINCT FROM f."ruta";
