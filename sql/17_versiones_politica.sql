-- Versiones de la politica de tratamiento de datos.
-- Por que: antes la version vigente ("1.0") estaba escrita fija en el codigo del MID
-- y del cliente. Ahora vive aqui: para publicar una version nueva basta con
-- agregar una fila y marcarla como vigente, sin tocar el codigo.
-- Cada usuario guarda en auth.usuario.version_politica la version que acepto;
-- si no es la vigente, el MID le pide aceptarla otra vez en su siguiente ingreso.
-- No borra datos y se puede correr varias veces.
-- Ejecutar: psql -d financeup -f 17_versiones_politica.sql

CREATE TABLE IF NOT EXISTS "auth"."version_politica" (
    "id_version_politica" SERIAL PRIMARY KEY,
    "version"             VARCHAR(10)  UNIQUE NOT NULL,       -- "1.0", "1.1"... (mismo largo que usuario.version_politica)
    "fecha_vigencia"      DATE         NOT NULL,              -- desde cuando rige
    "resumen"             VARCHAR(300),                       -- que cambio (se muestra en el perfil)
    "vigente"             BOOLEAN      NOT NULL DEFAULT false, -- la que rige hoy (solo una)
    "activo"              BOOLEAN      NOT NULL DEFAULT true,
    "fecha_creacion"      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Solo UNA version puede estar vigente a la vez: el indice no deja dos filas con vigente = true
CREATE UNIQUE INDEX IF NOT EXISTS "uq_version_politica_vigente"
    ON "auth"."version_politica" ("vigente") WHERE "vigente";

DROP TRIGGER IF EXISTS trg_version_politica_mod ON "auth"."version_politica";
CREATE TRIGGER trg_version_politica_mod
    BEFORE UPDATE ON "auth"."version_politica"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();

-- La version que ya existe en la pagina
INSERT INTO "auth"."version_politica" ("version", "fecha_vigencia", "resumen", "vigente")
VALUES ('1.0', '2026-11-27', 'Primera version de la politica de tratamiento de datos de FinanceUp.', true)
ON CONFLICT ("version") DO NOTHING;

-- ------------------------------------------------------------
-- Como publicar una version nueva (ejemplo 1.1). Se hace en una transaccion
-- para que nunca queden dos vigentes ni ninguna:
--
-- BEGIN;
-- UPDATE "auth"."version_politica" SET "vigente" = false WHERE "vigente";
-- INSERT INTO "auth"."version_politica" ("version", "fecha_vigencia", "resumen", "vigente")
-- VALUES ('1.1', CURRENT_DATE, 'Que cambio, en una frase', true);
-- COMMIT;
--
-- Tambien hay que actualizar el texto de la pagina (soporte/politica-datos).
-- ------------------------------------------------------------
