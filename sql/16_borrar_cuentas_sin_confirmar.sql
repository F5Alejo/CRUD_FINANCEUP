-- Borra las cuentas que se crearon con el registro viejo y NUNCA confirmaron su correo
-- (auth.usuario con email_verificado = false). Con el registro nuevo
-- (15_registro_pendiente.sql) ya no se crean cuentas sin confirmar.
-- Tambien borra lo que depende de esas cuentas en auth: codigos, clave, roles,
-- intentos de ingreso (auditoria) y cuentas de Google vinculadas.
--
-- OJO: BORRA DATOS Y NO SE PUEDE DESHACER. Por eso NO lo corre el script de inicio:
-- se ejecuta a mano, una vez:  psql -d financeup -f 16_borrar_cuentas_sin_confirmar.sql
--
-- Va dentro de una transaccion (BEGIN ... COMMIT): si alguna de esas cuentas tiene
-- datos en otra parte (movimientos, metas, cursos...), PostgreSQL no deja borrarla
-- (ON DELETE RESTRICT), sale un error y NO se borra nada.

BEGIN;

-- 1. Las cuentas a borrar
CREATE TEMP TABLE cuentas_sin_confirmar AS
    SELECT id_usuario, email FROM "auth"."usuario" WHERE email_verificado = false;

-- Muestra cuales se van a borrar
SELECT id_usuario, email FROM cuentas_sin_confirmar;

-- 2. Primero lo que depende de la cuenta (la base no deja borrar el usuario antes)
DELETE FROM "auth"."codigo_verificacion" WHERE id_usuario IN (SELECT id_usuario FROM cuentas_sin_confirmar);
DELETE FROM "auth"."credencial"          WHERE id_usuario IN (SELECT id_usuario FROM cuentas_sin_confirmar);
DELETE FROM "auth"."usuario_rol"         WHERE id_usuario IN (SELECT id_usuario FROM cuentas_sin_confirmar);
DELETE FROM "auth"."auditoria_login"     WHERE id_usuario IN (SELECT id_usuario FROM cuentas_sin_confirmar);
DELETE FROM "auth"."cuenta_social"       WHERE id_usuario IN (SELECT id_usuario FROM cuentas_sin_confirmar);

-- 3. Las cuentas
DELETE FROM "auth"."usuario" WHERE id_usuario IN (SELECT id_usuario FROM cuentas_sin_confirmar);

COMMIT;
