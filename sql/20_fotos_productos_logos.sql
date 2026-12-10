-- Fotos que faltaban en los productos y logos de los aliados.
-- Por que: cinco productos (personal, hipotecario, microcredito, vehiculo y
-- tarjeta del Pacifico) no tenian foto, y ningun banco tenia logo. Los logos
-- son monogramas SVG propios (no marcas reales) en public/assets/img/aliados.
-- Solo rellena lo que esta vacio: no pisa lo que el Admin haya elegido.
-- No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 20_fotos_productos_logos.sql

UPDATE "negocio"."producto_crediticio" AS p
SET "url_imagen" = f."ruta",
    "fecha_modificacion" = CURRENT_TIMESTAMP
FROM (VALUES
    ('credito-personal',    '/assets/img/alianzas/credito-personal.webp'),
    ('credito-hipotecario', '/assets/img/alianzas/vivienda.webp'),
    ('microcredito',        '/assets/img/alianzas/negocio.webp'),
    ('credito-vehiculo',    '/assets/img/alianzas/vehiculo.webp'),
    ('tarjeta-pacifico',    '/assets/img/alianzas/tarjeta-clasica.webp')
) AS f("slug", "ruta")
WHERE p."slug" = f."slug"
  AND (p."url_imagen" IS NULL OR p."url_imagen" = '');

UPDATE "negocio"."banco" AS b
SET "url_logo" = f."ruta",
    "fecha_modificacion" = CURRENT_TIMESTAMP
FROM (VALUES
    ('BC', '/assets/img/aliados/banco-colombiano.svg'),
    ('BM', '/assets/img/aliados/banco-metropolitano.svg'),
    ('BO', '/assets/img/aliados/banco-del-oriente.svg'),
    ('BP', '/assets/img/aliados/banco-pacifico.svg'),
    ('BA', '/assets/img/aliados/banco-andino.svg'),
    ('FL', '/assets/img/aliados/fintech-luz.svg'),
    ('MC', '/assets/img/aliados/microcredito-ya.svg'),
    ('BV', '/assets/img/aliados/banco-verde.svg'),
    ('TM', '/assets/img/aliados/tienda-mas.svg'),
    ('AP', '/assets/img/aliados/ahorro-plus.svg')
) AS f("sigla", "ruta")
WHERE b."logo_texto" = f."sigla"
  AND (b."url_logo" IS NULL OR b."url_logo" = '');
