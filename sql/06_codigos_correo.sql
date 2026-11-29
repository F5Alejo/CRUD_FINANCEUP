-- Codigos por correo al crear la cuenta, iniciar sesion y cambiar la contrasena.
-- No borra datos: agrega una columna y amplia los propositos permitidos del codigo.
-- Ejecutar una vez: psql -d financeup -f 06_codigos_correo.sql

-- Quien ya tenia cuenta queda con el correo confirmado; las cuentas nuevas
-- del registro empiezan sin confirmar hasta que escriban el codigo.
ALTER TABLE "auth"."usuario"
    ADD COLUMN IF NOT EXISTS "email_verificado" BOOLEAN NOT NULL DEFAULT true;

ALTER TABLE "auth"."codigo_verificacion"
    DROP CONSTRAINT IF EXISTS "codigo_verificacion_proposito_check";
ALTER TABLE "auth"."codigo_verificacion"
    ADD CONSTRAINT "codigo_verificacion_proposito_check"
    CHECK (proposito IN ('login_2fa','recuperar_contrasena','verificar_registro','cambiar_contrasena'));
