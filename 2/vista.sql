
--  VISTAS / REPORTES
-- 1. Productos más recomendados
CREATE OR REPLACE VIEW vista_productos_mas_recomendados AS
SELECT 
    p.nombre AS producto,
    COUNT(r.id) AS total_recomendaciones
FROM recomendaciones r
JOIN productos p ON r.producto_id = p.id
GROUP BY r.producto_id
ORDER BY total_recomendaciones DESC;

-- 2. Preferencias de usuarios (puntuaciones altas)
CREATE OR REPLACE VIEW vista_preferencias_altas AS
SELECT 
    u.nombre AS usuario,
    p.nombre AS producto,
    pr.puntuacion
FROM preferencias pr
JOIN usuarios u ON pr.usuario_id = u.id
JOIN productos p ON pr.producto_id = p.id
WHERE pr.puntuacion >= 4;

-- 3. Interacciones recientes
CREATE OR REPLACE VIEW vista_interacciones_recientes AS
SELECT 
    u.nombre AS usuario,
    p.nombre AS producto,
    i.tipo,
    i.fecha
FROM interacciones i
JOIN usuarios u ON u.id = i.usuario_id
JOIN productos p ON p.id = i.producto_id
ORDER BY i.fecha DESC;

-- 4. Historial de consumo por usuario
CREATE OR REPLACE VIEW vista_historial_usuarios AS
SELECT 
    u.nombre AS usuario,
    p.nombre AS producto,
    h.fecha
FROM historial h
JOIN usuarios u ON u.id = h.usuario_id
JOIN productos p ON p.id = h.producto_id;

-- 5. Recomendaciones personalizadas
CREATE OR REPLACE VIEW vista_recomendaciones_personalizadas AS
SELECT 
    u.nombre AS usuario,
    p.nombre AS producto,
    r.motivo,
    r.fecha
FROM recomendaciones r
JOIN usuarios u ON u.id = r.usuario_id
JOIN productos p ON p.id = r.producto_id;