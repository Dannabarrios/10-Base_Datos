--Reporte de Ventas Detalladas
CREATE VIEW vista_reporte_ventas_detalladas AS
SELECT
  v.id AS venta_id,
  u.nombre AS usuario,
  m.nombre AS medicamento,
  v.cantidad,
  m.precio,
  (v.cantidad * m.precio) AS total_venta,
  v.fecha
FROM ventas v
JOIN usuarios u ON v.usuario_id = u.id
JOIN medicamentos m ON v.medicamento_id = m.id;

--Reporte de Stock de Medicamentos 
CREATE VIEW vista_stock_medicamentos AS
SELECT
  i.id AS inventario_id,
  m.nombre AS medicamento,
  c.nombre AS categoria,
  i.stock,
  i.fecha_caducidad
FROM inventario i
JOIN medicamentos m ON i.medicamento_id = m.id
JOIN categorias c ON m.categoria_id = c.id;

--Reporte de Ingresos de Medicamentos
CREATE VIEW vista_reporte_ingresos AS
SELECT
  ing.id AS ingreso_id,
  p.nombre AS proveedor,
  m.nombre AS medicamento,
  ing.cantidad,
  ing.fecha
FROM ingresos ing
JOIN proveedores p ON ing.proveedor_id = p.id
JOIN medicamentos m ON ing.medicamento_id = m.id;

--Repprte de Medicamentos por Categoria 
CREATE VIEW vista_medicamentos_por_categoria AS
SELECT
  c.nombre AS categoria,
  m.nombre AS medicamento,
  m.precio
FROM medicamentos m
JOIN categorias c ON m.categoria_id = c.id
ORDER BY c.nombre, m.nombre;

-- Reporte de Ventas Totales por Medicamento 
CREATE VIEW vista_ventas_totales_por_medicamento AS
SELECT
  m.nombre AS medicamento,
  SUM(v.cantidad) AS total_unidades_vendidas,
  SUM(v.cantidad * m.precio) AS total_ingresos
FROM ventas v
JOIN medicamentos m ON v.medicamento_id = m.id
GROUP BY m.id, m.nombre;


//SELECT * FROM vista_reporte_ventas_detalladas;
SELECT * FROM vista_stock_medicamentos;
SELECT * FROM vista_reporte_ingresos;
SELECT * FROM vista_medicamentos_por_categoria;
SELECT * FROM vista_ventas_totales_por_medicamento;
//