-- Resultados totales por encuesta y opcion
CREATE VIEW vista_resultados_encuesta AS
SELECT e.titulo AS encuesta, o.texto_opcion AS opcion, r.votos
FROM resultados r
JOIN encuestas e ON r.encuesta_id = e.id
JOIN opciones o ON r.opcion_id = o.id
ORDER BY e.titulo, r.votos DESC;

-- Votos por usuario
CREATE VIEW vista_votos_usuario AS
SELECT v.usuario_id, e.titulo AS encuesta, o.texto_opcion, v.fecha_voto
FROM votos v
JOIN opciones o ON v.opcion_id = o.id
JOIN encuestas e ON o.encuesta_id = e.id
ORDER BY v.usuario_id, v.fecha_voto;

-- Encuestas Activas
CREATE VIEW vista_encuestas_activas AS
SELECT *
FROM encuestas
WHERE CURDATE() BETWEEN fecha_creacion AND fecha_cierre;

-- Numero de Votos por Encuesta
CREATE VIEW vista_total_votos_encuesta AS
SELECT e.titulo AS encuesta, COUNT(v.id) AS total_votos
FROM votos v
JOIN opciones o ON v.opcion_id = o.id
JOIN encuestas e ON o.encuesta_id = e.id
GROUP BY e.titulo;

-- Usuarios con roles Asignados
CREATE VIEW vista_usuarios_roles AS
SELECT u.nombre AS usuario, r.nombre AS rol
FROM usuarios_roles ur
JOIN usuarios u ON ur.usuario_id = u.id
JOIN roles r ON ur.rol_id = r.id
ORDER BY u.nombre;
