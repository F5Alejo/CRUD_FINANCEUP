-- Textos editables de la pagina de Educacion y del certificado.
-- El panel admin solo cambia el campo valor: las claves no se crean ni se
-- borran desde la pantalla. Si un texto lleva datos que cambian (nombre,
-- curso...), se escriben como {marcador} y el cliente los reemplaza.
-- Si la tabla no responde, el cliente muestra el mismo texto que trae aqui.
-- No borra datos y se puede correr varias veces (no pisa textos ya editados).
-- Ejecutar: psql -d financeup -f 13_textos_educacion.sql

CREATE TABLE IF NOT EXISTS "educacion"."texto_pagina" (
    "id_texto"            SERIAL PRIMARY KEY,
    "clave"               VARCHAR(100) NOT NULL UNIQUE,
    "valor"               TEXT         NOT NULL,
    "descripcion"         VARCHAR(300),
    "fecha_modificacion"  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE TRIGGER trg_texto_pagina_mod
    BEFORE UPDATE ON "educacion"."texto_pagina"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();

INSERT INTO "educacion"."texto_pagina" ("clave", "valor", "descripcion") VALUES
    ('educacion.banda.titulo',
     'Aprende a',
     'Inicio del título grande de la página de cursos, antes de la palabra que rota.'),
    ('educacion.banda.palabras',
     E'ahorrar.\ninvertir.\npresupuestar.',
     'Palabras que rotan después del título. Una por línea; se queda en la última.'),
    ('educacion.banda.palabras_lectura',
     'ahorrar, invertir y presupuestar.',
     'Lo que oye un lector de pantalla en lugar de las palabras que rotan.'),
    ('educacion.banda.texto',
     'Cursos cortos agrupados por escuela, que avanzas a tu ritmo y terminas con certificado.',
     'Frase bajo el título de la página de cursos.'),
    ('certificado.banda.texto',
     'Completaste el curso. Tu certificado queda asociado a tu cuenta.',
     'Frase bajo el nombre del curso en la página del certificado. Puedes usar {curso} y {estudiante}.'),
    ('certificado.diploma.encabezado',
     'FinanceUp certifica que',
     'Línea del diploma antes del nombre del estudiante. Puedes usar {curso}.'),
    ('certificado.diploma.cuerpo',
     'completó satisfactoriamente el curso',
     'Línea del diploma entre el nombre del estudiante y el nombre del curso. Puedes usar {estudiante}.')
ON CONFLICT ("clave") DO NOTHING;
