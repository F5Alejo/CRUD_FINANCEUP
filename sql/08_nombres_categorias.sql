-- Nombres de categorias iguales a los del Libro mayor de la pagina.
-- La pagina guarda los movimientos con el nombre de la categoria y el MID
-- la busca por ese nombre: "Vivienda" y "Alimentación" no existian en la
-- base (se llamaban "Arriendo" y "Alimentacion") y esos movimientos
-- quedaban sin categoria.
-- No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 08_nombres_categorias.sql

SET client_encoding = 'UTF8';

UPDATE "finanzas"."categoria" SET "nombre" = 'Vivienda'     WHERE "nombre" = 'Arriendo';
UPDATE "finanzas"."categoria" SET "nombre" = 'Alimentación' WHERE "nombre" = 'Alimentacion';
