-- Polizas Activas
CREATE VIEW vista_polizas_activas AS
SELECT c.nombre, ts.nombre AS tipo_seguro, p.monto, p.fecha_inicio, p.fecha_fin
FROM polizas p
JOIN clientes c ON p.cliente_id = c.id
JOIN tipos_seguros ts ON p.tipo_seguro_id = ts.id
WHERE p.estado = 'Activa';

-- Reclamos Pendientes 
CREATE VIEW vista_reclamos_pendientes AS
SELECT r.id, c.nombre, r.descripcion, r.fecha_reclamo
FROM reclamos r
JOIN polizas p ON r.poliza_id = p.id
JOIN clientes c ON p.cliente_id = c.id
WHERE r.estado = 'Pendiente';

-- Pagos por Cliente
CREATE VIEW vista_pagos_por_cliente AS
SELECT c.nombre, SUM(pg.monto_pagado) AS total_pagado
FROM pagos pg
JOIN polizas p ON pg.poliza_id = p.id
JOIN clientes c ON p.cliente_id = c.id
GROUP BY c.id;

-- Polizas por tipo de seguro
CREATE VIEW vista_polizas_por_tipo_seguro AS
SELECT ts.nombre AS tipo_seguro, COUNT(*) AS total_polizas, SUM(p.monto) AS total_monto
FROM polizas p
JOIN tipos_seguros ts ON p.tipo_seguro_id = ts.id
GROUP BY ts.id;

-- Clientes por Agente
CREATE VIEW vista_clientes_por_agente AS
SELECT a.nombre AS agente, c.nombre AS cliente, ac.fecha_asignacion
FROM agentes_clientes ac
JOIN agentes a ON ac.agente_id = a.id
JOIN clientes c ON ac.cliente_id = c.id;
