-- La cuenta de administrador de prueba pasa a usar el correo del proyecto.
-- Por que: el admin entra con codigo al correo (CODIGOS_POR_CORREO=true) y el
-- correo anterior (harold.arciniegas@email.com) no existe, asi que nadie podia
-- leer el codigo. financeup.F4@gmail.com es la bandeja que comparte el equipo.
-- En los correos y en la app el admin aparece como "Administrador".
-- No borra datos y se puede correr varias veces (si ya se cambio, no hace nada).
-- Ejecutar una vez: psql -d financeup -f 07_admin_correo_proyecto.sql

UPDATE "auth"."usuario"
SET "nombre"   = 'Administrador',
    "apellido" = 'FinanceUp',
    "email"    = 'financeup.F4@gmail.com'
WHERE "email" = 'harold.arciniegas@email.com'
  AND NOT EXISTS (SELECT 1 FROM "auth"."usuario" WHERE "email" = 'financeup.F4@gmail.com');
