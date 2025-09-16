-- Partidas por Juego
CREATE VIEW vista_partidas_por_juego AS
SELECT j.nombre AS juego, COUNT(p.id) AS total_partidas
FROM partidas p
JOIN juegos j ON p.juego_id = j.id
GROUP BY j.nombre;

-- Ranking top 5 usuarios por juego
CREATE VIEW vista_top5_rankings AS
SELECT r.juego_id, j.nombre AS juego, u.nombre AS usuario, r.puntos, r.posicion
FROM rankings r
JOIN juegos j ON r.juego_id = j.id
JOIN usuarios u ON r.usuario_id = u.id
WHERE r.posicion <= 5
ORDER BY r.juego_id, r.posicion;

-- Partidas Multijugadores y ganadores
CREATE VIEW vista_partidas_multijugador AS
SELECT p.id AS partida_id, j.nombre AS juego, COUNT(jp.usuario_id) AS jugadores, 
       GROUP_CONCAT(u.nombre SEPARATOR ', ') AS jugadores_nombres,
       MAX(CASE WHEN jp.es_ganador THEN u.nombre ELSE NULL END) AS ganador
FROM partidas p
JOIN juegos j ON p.juego_id = j.id
JOIN jugadores_partidas jp ON p.id = jp.partida_id
JOIN usuarios u ON jp.usuario_id = u.id
GROUP BY p.id, j.nombre
HAVING jugadores > 1;

-- Juegos y Plataformas Donde estan Disponibles
CREATE VIEW vista_juegos_plataformas AS
SELECT j.nombre AS juego, GROUP_CONCAT(pl.nombre SEPARATOR ', ') AS plataformas
FROM juegos j
JOIN juegos_plataformas jp ON j.id = jp.juego_id
JOIN plataformas pl ON jp.plataforma_id = pl.id
GROUP BY j.nombre;

-- Puntajes promedio por usuario 
CREATE VIEW vista_puntajes_promedio_usuario AS
SELECT u.nombre AS usuario, AVG(jp.puntaje) AS puntaje_promedio
FROM jugadores_partidas jp
JOIN usuarios u ON jp.usuario_id = u.id
GROUP BY u.nombre
ORDER BY puntaje_promedio DESC;














