-- Foto de cada producto de los aliados.
-- Por que: la vitrina tenia las fotos fijas en el cliente (por slug); ahora
-- el Admin elige la foto de cada producto y el cliente la lee de la base.
-- Agrega la columna url_imagen (puede quedar vacia) y le pone su foto a los
-- seis productos de prueba (por slug). Los productos creados desde el Admin
-- no se tocan. No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 11_foto_productos.sql

ALTER TABLE "negocio"."producto_crediticio"
    ADD COLUMN IF NOT EXISTS "url_imagen" VARCHAR(500);

UPDATE "negocio"."producto_crediticio" AS p
SET "url_imagen" = f."ruta",
    "fecha_modificacion" = CURRENT_TIMESTAMP
FROM (VALUES
    ('banco-andino',    '/assets/img/alianzas/libre-inversion.webp'),
    ('fintech-luz',     '/assets/img/alianzas/tarjeta-digital.webp'),
    ('microcredito-ya', '/assets/img/alianzas/microcredito.webp'),
    ('banco-verde',     '/assets/img/alianzas/hipotecario.webp'),
    ('tienda-mas',      '/assets/img/alianzas/compra-ahora.webp'),
    ('ahorro-plus',     '/assets/img/alianzas/ahorro.webp')
) AS f("slug", "ruta")
WHERE p."slug" = f."slug"
  AND (p."url_imagen" IS NULL OR p."url_imagen" = '');
