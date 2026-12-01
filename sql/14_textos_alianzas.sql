-- Textos de las paginas de Alianzas que el Admin puede editar.
-- Por que: la banda de la vitrina, las notas de la ficha y los pasos de la
-- solicitud estaban escritos en el cliente; ahora salen de esta tabla.
-- El cliente guarda una copia de cada texto por si la consulta falla.
-- Los datos que cambian (nombre del aliado, correo, tiempo de respuesta) van
-- como marcadores {aliado}, {correo} y {aprobacion} y el cliente los reemplaza.
-- El consentimiento legal y los rotulos de botones y campos no estan aqui.
-- No borra datos y se puede correr varias veces: solo agrega las claves que falten
-- (si el Admin ya cambio un texto, se respeta).
-- Ejecutar: psql -d financeup -f 14_textos_alianzas.sql

CREATE TABLE IF NOT EXISTS "negocio"."texto_pagina" (
    "id_texto"            SERIAL PRIMARY KEY,
    "clave"               VARCHAR(80)  UNIQUE NOT NULL,
    "valor"               TEXT         NOT NULL,
    "descripcion"         VARCHAR(255),
    "fecha_creacion"      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fecha_modificacion"  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE TRIGGER trg_texto_pagina_mod
    BEFORE UPDATE ON "negocio"."texto_pagina"
    FOR EACH ROW EXECUTE FUNCTION fn_update_fecha_modificacion();

INSERT INTO "negocio"."texto_pagina" ("clave", "valor", "descripcion") VALUES
    ('banda_titulo', 'Antes de solicitar,', 'Vitrina: primera parte del titulo de la banda'),
    ('banda_acento', 'compara.', 'Vitrina: palabra resaltada del titulo de la banda'),
    ('banda_texto', 'Reunimos los créditos, tarjetas y cuentas de los aliados de FinanceUp con sus condiciones completas: tasa, plazo, tarifas y requisitos. Sin letra menuda.', 'Vitrina: texto bajo el titulo de la banda'),
    ('ficha_nota_tarifas', 'Las tarifas las define {aliado} y pueden cambiar con previo aviso.', 'Ficha: nota bajo la tabla de tarifas'),
    ('ficha_nota_simulador', 'Cálculo con la tasa mínima del producto. La tasa final depende del estudio.', 'Ficha: nota del simulador de cuota'),
    ('ficha_sin_tasa', 'El aliado aún no ha publicado una tasa para calcular la cuota.', 'Ficha: aviso cuando el producto no tiene tasa'),
    ('ficha_sin_cuotas', 'Este producto no tiene cuotas periódicas.', 'Ficha: aviso cuando el producto no tiene monto ni plazo'),
    ('ficha_letra_menuda_titulo', 'Lo que dice la letra menuda', 'Ficha: titulo del recuadro de letra menuda'),
    ('ficha_letra_menuda_1', 'El estudio de crédito lo hace {aliado}, no FinanceUp.', 'Ficha: primera linea de la letra menuda'),
    ('ficha_letra_menuda_2', 'Radicar la solicitud no te compromete a aceptar el producto.', 'Ficha: segunda linea de la letra menuda'),
    ('ficha_letra_menuda_3', 'Te avisamos por correo cada vez que cambie el estado.', 'Ficha: tercera linea de la letra menuda'),
    ('solicitud_titulo', 'Solicita tu producto', 'Solicitud: titulo de la banda'),
    ('solicitud_paso_1', 'Tus datos', 'Solicitud: nombre del paso 1'),
    ('solicitud_paso_2', 'Condiciones', 'Solicitud: nombre del paso 2'),
    ('solicitud_paso_3', 'Confirmación', 'Solicitud: nombre del paso 3'),
    ('solicitud_ayuda_ingresos', 'Antes de descuentos, incluye ingresos adicionales fijos.', 'Solicitud: instruccion bajo el ingreso mensual'),
    ('solicitud_carga_alta', 'Por encima del 40% suele haber negativa; considera bajar el monto o alargar el plazo.', 'Solicitud: aviso cuando la cuota pasa del 40% del ingreso'),
    ('solicitud_carga_normal', 'Está dentro del rango que suelen aprobar los aliados.', 'Solicitud: aviso cuando la cuota no pasa del 40% del ingreso'),
    ('solicitud_confirmacion_titulo', 'Quedó en estudio con {aliado}', 'Confirmacion: titulo despues de radicar'),
    ('solicitud_confirmacion_texto', 'Guarda este número. Con él puedes preguntar por el estado de tu solicitud en cualquier canal de atención.', 'Confirmacion: texto bajo el titulo'),
    ('solicitud_sigue_titulo', 'Qué sigue', 'Proximos pasos: titulo'),
    ('solicitud_sigue_1', 'Recibimos tu solicitud', 'Proximos pasos: primer paso'),
    ('solicitud_sigue_2', '{aliado} estudia tu perfil', 'Proximos pasos: segundo paso'),
    ('solicitud_sigue_2_detalle', 'Consulta en centrales de riesgo y verificación de ingresos', 'Proximos pasos: detalle del segundo paso'),
    ('solicitud_sigue_3', 'Te avisamos por correo', 'Proximos pasos: tercer paso'),
    ('solicitud_sigue_3_con_plazo', 'Respuesta en {aprobacion} a {correo}', 'Proximos pasos: detalle del tercer paso si el producto tiene tiempo de respuesta'),
    ('solicitud_sigue_3_sin_plazo', 'Llega a {correo}', 'Proximos pasos: detalle del tercer paso sin tiempo de respuesta')
ON CONFLICT ("clave") DO NOTHING;
