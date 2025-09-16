-- Canciones por genero
CREATE VIEW vista_canciones_por_genero AS
SELECT g.nombre AS genero, COUNT(c.id) AS total_canciones
FROM canciones c
JOIN generos g ON c.genero_id = g.id
GROUP BY g.nombre;

-- Reproducciones por Usuario
CREATE VIEW vista_reproducciones_usuario AS
SELECT u.nombre, COUNT(r.id) AS total_reproducciones
FROM reproducciones r
JOIN usuarios u ON r.usuario_id = u.id
GROUP BY u.id;

-- Canciones por Artista
CREATE VIEW vista_canciones_por_artista AS
SELECT a.nombre AS artista, COUNT(c.id) AS total_canciones
FROM canciones c
JOIN albumes al ON c.album_id = al.id
JOIN artistas a ON al.artista_id = a.id
GROUP BY a.id;

-- Lista de Reproduccion detalladas 
CREATE VIEW vista_listas_reproduccion_detalle AS
SELECT u.nombre AS usuario, c.titulo AS cancion, g.nombre AS genero
FROM listas_reproduccion l
JOIN usuarios u ON l.usuario_id = u.id
JOIN canciones c ON l.cancion_id = c.id
JOIN generos g ON c.genero_id = g.id;

-- Reproducciones Recientes 
CREATE VIEW vista_reproducciones_recientes AS
SELECT u.nombre AS usuario, c.titulo AS cancion, r.fecha
FROM reproducciones r
JOIN usuarios u ON r.usuario_id = u.id
JOIN canciones c ON r.cancion_id = c.id
WHERE r.fecha >= NOW() - INTERVAL 7 DAY;



