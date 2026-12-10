-- Tipo de leccion video_lectura y nota minima por curso.
-- Por que: una leccion puede mostrar un video con su articulo debajo, y cada
-- curso define con que porcentaje se aprueba el quiz (antes fijo en 70).
-- No borra datos y se puede correr varias veces. Los cursos existentes quedan en 70.
-- Ejecutar: psql -d financeup -f 23_leccion_video_lectura.sql

ALTER TABLE "educacion"."leccion"
    DROP CONSTRAINT IF EXISTS "leccion_tipo_check";
ALTER TABLE "educacion"."leccion"
    ADD CONSTRAINT "leccion_tipo_check"
    CHECK (tipo IN ('video','lectura','video_lectura','quiz'));

ALTER TABLE "educacion"."modulo_educativo"
    ADD COLUMN IF NOT EXISTS "nota_minima" INT NOT NULL DEFAULT 70;

ALTER TABLE "educacion"."modulo_educativo"
    DROP CONSTRAINT IF EXISTS "modulo_educativo_nota_minima_check";
ALTER TABLE "educacion"."modulo_educativo"
    ADD CONSTRAINT "modulo_educativo_nota_minima_check"
    CHECK (nota_minima BETWEEN 1 AND 100);
