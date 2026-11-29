-- Permisos del panel de administracion y que permisos tiene cada rol.
-- No borra nada y se puede correr varias veces: crea las tablas si no existen
-- y agrega solo los permisos que falten.
-- Ejecutar: psql -d financeup -f 05_permisos.sql

-- auth.permiso: una accion de un modulo del panel (usuarios.ver, cursos.crear, ...)
CREATE TABLE IF NOT EXISTS "auth"."permiso" (
    "id_permiso"          SERIAL PRIMARY KEY,
    "modulo"              VARCHAR(30) NOT NULL,
    "nombre_modulo"       VARCHAR(50) NOT NULL,
    "accion"              VARCHAR(30) NOT NULL,
    "etiqueta"            VARCHAR(50) NOT NULL,
    "orden"               INT         NOT NULL DEFAULT 0,
    "activo"              BOOLEAN     NOT NULL DEFAULT true,
    "fecha_creacion"      TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE("modulo", "accion")
);

CREATE OR REPLACE TRIGGER trg_permiso_mod
    BEFORE UPDATE ON "auth"."permiso"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();

-- auth.rol_permiso: que permisos tiene cada rol (activo = false es quitarlo)
CREATE TABLE IF NOT EXISTS "auth"."rol_permiso" (
    "id_rol_permiso"      SERIAL PRIMARY KEY,
    "id_rol"              INT       NOT NULL
                              REFERENCES "auth"."rol"("id_rol") ON DELETE RESTRICT,
    "id_permiso"          INT       NOT NULL
                              REFERENCES "auth"."permiso"("id_permiso") ON DELETE RESTRICT,
    "activo"              BOOLEAN   NOT NULL DEFAULT true,
    "fecha_creacion"      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE("id_rol", "id_permiso")
);

CREATE OR REPLACE TRIGGER trg_rol_permiso_mod
    BEFORE UPDATE ON "auth"."rol_permiso"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();

-- Permisos del panel
INSERT INTO "auth"."permiso" ("modulo", "nombre_modulo", "accion", "etiqueta", "orden") VALUES
('usuarios', 'Usuarios', 'ver',         'Ver',         1),
('usuarios', 'Usuarios', 'crear',       'Crear',       2),
('usuarios', 'Usuarios', 'editar',      'Editar',      3),
('usuarios', 'Usuarios', 'eliminar',    'Eliminar',    4),
('usuarios', 'Usuarios', 'bloquear',    'Bloquear',    5),
('finanzas', 'Finanzas', 'ver',         'Ver',         6),
('finanzas', 'Finanzas', 'editar',      'Editar',      7),
('finanzas', 'Finanzas', 'administrar', 'Administrar', 8),
('cursos',   'Cursos',   'ver',         'Ver',         9),
('cursos',   'Cursos',   'crear',       'Crear',       10),
('cursos',   'Cursos',   'editar',      'Editar',      11),
('cursos',   'Cursos',   'eliminar',    'Eliminar',    12),
('pqr',      'PQR',      'ver',         'Ver',         13),
('pqr',      'PQR',      'responder',   'Responder',   14),
('pqr',      'PQR',      'cerrar',      'Cerrar',      15),
('alianzas', 'Alianzas', 'ver',         'Ver',         16),
('alianzas', 'Alianzas', 'crear',       'Crear',       17),
('alianzas', 'Alianzas', 'editar',      'Editar',      18),
('alianzas', 'Alianzas', 'aprobar',     'Aprobar',     19),
('reportes', 'Reportes', 'ver',         'Ver',         20),
('reportes', 'Reportes', 'exportar',    'Exportar',    21)
ON CONFLICT ("modulo", "accion") DO NOTHING;

-- Permisos iniciales de cada rol (solo si el rol todavia no tiene ninguno)
INSERT INTO "auth"."rol_permiso" ("id_rol", "id_permiso")
SELECT r."id_rol", p."id_permiso"
  FROM "auth"."rol" r
  JOIN "auth"."permiso" p ON
       r."nombre_rol" = 'Administrador'
    OR (r."nombre_rol" = 'Asesor'  AND p."modulo" || '.' || p."accion" IN
           ('usuarios.ver', 'cursos.ver', 'pqr.ver', 'pqr.responder', 'alianzas.ver', 'alianzas.editar'))
    OR (r."nombre_rol" = 'Gerente' AND p."modulo" || '.' || p."accion" IN
           ('usuarios.ver', 'finanzas.ver', 'finanzas.editar', 'pqr.ver', 'alianzas.ver',
            'alianzas.aprobar', 'reportes.ver', 'reportes.exportar'))
 WHERE NOT EXISTS (SELECT 1 FROM "auth"."rol_permiso" rp WHERE rp."id_rol" = r."id_rol")
ON CONFLICT ("id_rol", "id_permiso") DO NOTHING;
