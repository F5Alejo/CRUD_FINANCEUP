-- Registros pendientes: la cuenta NO se crea hasta que la persona confirme su correo.
-- Por que: antes el usuario se guardaba en auth.usuario y despues se enviaba el
-- codigo. Si nunca lo confirmaba, quedaba una cuenta basura y su correo ocupado.
-- Ahora los datos del formulario esperan aqui; cuando la persona escribe el
-- codigo correcto, el MID crea el usuario de verdad y borra esta fila.
-- No tiene id_usuario: el usuario todavia no existe.
-- No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 15_registro_pendiente.sql

CREATE TABLE IF NOT EXISTS "auth"."registro_pendiente" (
    "id_registro_pendiente" SERIAL PRIMARY KEY,
    "email"               VARCHAR(150) UNIQUE NOT NULL,       -- un solo registro pendiente por correo
    "nombre"              VARCHAR(100) NOT NULL,
    "apellido"            VARCHAR(100) NOT NULL,
    "fecha_nacimiento"    DATE,
    "version_politica"    VARCHAR(10),       -- politica de datos que acepto al registrarse
    "contrasena_hash"     VARCHAR(255) NOT NULL,              -- la clave YA cifrada (bcrypt), nunca en texto
    "codigo_hash"         VARCHAR(255) NOT NULL,              -- el codigo de 6 numeros cifrado
    "fecha_expiracion"    TIMESTAMP    NOT NULL,              -- el codigo vence a los 10 minutos
    "fecha_envio"         TIMESTAMP    NOT NULL,              -- ultimo envio: maximo un codigo por minuto
    "intentos"            INT          NOT NULL DEFAULT 0,    -- codigos equivocados (maximo 5)
    "fecha_creacion"      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Datos de contacto que tambien pide el registro (opcionales)
ALTER TABLE "auth"."registro_pendiente" ADD COLUMN IF NOT EXISTS "telefono"  VARCHAR(20);
ALTER TABLE "auth"."registro_pendiente" ADD COLUMN IF NOT EXISTS "ciudad"    VARCHAR(100);
ALTER TABLE "auth"."registro_pendiente" ADD COLUMN IF NOT EXISTS "direccion" VARCHAR(200);

DROP TRIGGER IF EXISTS trg_registro_pendiente_mod ON "auth"."registro_pendiente";
CREATE TRIGGER trg_registro_pendiente_mod
    BEFORE UPDATE ON "auth"."registro_pendiente"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();
