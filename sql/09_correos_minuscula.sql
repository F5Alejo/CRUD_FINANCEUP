-- Los correos se guardan en minuscula.
-- Por que: el MID pasa a minuscula el correo que escribe la persona antes de
-- buscarlo, y el CRUD lo compara exacto. Con 07_admin_correo_proyecto.sql el
-- admin quedo como "financeup.F4@gmail.com" y no podia iniciar sesion.
-- Gmail no distingue mayusculas, asi que los codigos siguen llegando.
-- No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 09_correos_minuscula.sql

UPDATE "auth"."usuario"
SET "email" = lower("email")
WHERE "email" <> lower("email")
  AND NOT EXISTS (
    SELECT 1 FROM "auth"."usuario" otro
    WHERE otro."email" = lower("auth"."usuario"."email")
      AND otro."id_usuario" <> "auth"."usuario"."id_usuario"
  );
