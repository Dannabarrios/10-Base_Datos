-- Solicitudes por estado
CREATE VIEW vista_solicitudes_estado AS
SELECT estado, COUNT(*) AS total_solicitudes
FROM solicitudes
GROUP BY estado;

-- Vehiculos disponibles
CREATE VIEW vista_vehiculos_disponibles AS
SELECT v.id, t.tipo, v.placa, v.modelo
FROM vehiculos v
JOIN tipos_vehiculos t ON v.tipo_id = t.id
WHERE v.estado = 'disponible';

-- Pagos Realizados por Metodos
CREATE VIEW vista_pagos_metodo AS
SELECT metodo_pago, COUNT(*) AS total_pagos, SUM(monto) AS monto_total
FROM pagos
GROUP BY metodo_pago;

--Solicitudes activas (pendientes y en curso)
CREATE VIEW vista_solicitudes_activas AS
SELECT *
FROM solicitudes
WHERE estado IN ('pendiente', 'en_curso');

-- Conductores con sus Vehiculos
CREATE VIEW vista_conductores_vehiculos AS
SELECT u.nombre AS conductor, v.placa, v.modelo, t.tipo
FROM vehiculos v
JOIN usuarios u ON v.conductor_id = u.id
JOIN tipos_vehiculos t ON v.tipo_id = t.id;

