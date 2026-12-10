-- Videos propios de las lecciones de video (reemplazan el video de ejemplo de MDN).
-- Por que: cada leccion explica su tema con un video corto de texto animado.
-- No borra datos y se puede correr varias veces. Solo cambia url_video.
-- Ejecutar: psql -d financeup -f 24_videos_lecciones.sql

UPDATE "educacion"."leccion" AS l
SET url_video = v.ruta
FROM (VALUES
    (5,  'assets/videos/leccion-05.mp4'),
    (6,  'assets/videos/leccion-06.mp4'),
    (8,  'assets/videos/leccion-08.mp4'),
    (10, 'assets/videos/leccion-10.mp4'),
    (11, 'assets/videos/leccion-11.mp4'),
    (13, 'assets/videos/leccion-13.mp4'),
    (15, 'assets/videos/leccion-15.mp4'),
    (16, 'assets/videos/leccion-16.mp4'),
    (18, 'assets/videos/leccion-18.mp4'),
    (24, 'assets/videos/leccion-24.mp4'),
    (25, 'assets/videos/leccion-25.mp4'),
    (28, 'assets/videos/leccion-28.mp4'),
    (29, 'assets/videos/leccion-29.mp4'),
    (33, 'assets/videos/leccion-33.mp4')
) AS v(id_leccion, ruta)
WHERE l.id_leccion = v.id_leccion;
