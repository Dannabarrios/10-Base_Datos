-- Dispositivos por Habitacion
CREATE VIEW vista_dispositivos_por_habitacion AS
SELECT h.nombre AS habitacion, d.nombre AS dispositivo, d.tipo
FROM habitaciones h
JOIN habitaciones_dispositivos hd ON h.id = hd.habitacion_id
JOIN dispositivos d ON hd.dispositivo_id = d.id;

-- Eventos Recientes
CREATE VIEW vista_eventos_recientes AS
SELECT d.nombre AS dispositivo, e.tipo_evento, e.fecha, e.descripcion
FROM eventos e
JOIN dispositivos d ON e.dispositivo_id = d.id
WHERE e.fecha >= NOW() - INTERVAL 1 DAY;

--Configuraciones por Dispositivo
CREATE VIEW vista_configuraciones_por_dispositivo AS
SELECT d.nombre AS dispositivo, c.parametro, c.valor, c.fecha_configuracion
FROM configuraciones c
JOIN dispositivos d ON c.dispositivo_id = d.id;

-- Usuarios y sus Habitaciones
CREATE VIEW vista_usuarios_habitaciones AS
SELECT u.nombre AS usuario, h.nombre AS habitacion
FROM usuarios u
JOIN usuarios_habitaciones uh ON u.id = uh.usuario_id
JOIN habitaciones h ON uh.habitacion_id = h.id;

-- Eventos de Alerta
CREATE VIEW vista_eventos_alerta AS
SELECT d.nombre AS dispositivo, e.fecha, e.descripcion
FROM eventos e
JOIN dispositivos d ON e.dispositivo_id = d.id
WHERE e.tipo_evento = 'Alerta';

