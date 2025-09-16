--Empleados con sus roles
CREATE OR REPLACE VIEW vista_empleados_roles AS
SELECT 
    e.id AS empleado_id,
    e.nombre AS empleado_nombre,
    r.nombre AS rol_nombre
FROM empleados e
JOIN empleado_rol er ON e.id = er.empleado_id
JOIN roles r ON r.id = er.rol_id;

--Empleados asignados a proyectos
CREATE OR REPLACE VIEW vista_empleados_proyectos AS
SELECT 
    e.id AS empleado_id,
    e.nombre AS empleado_nombre,
    p.nombre AS proyecto_nombre,
    p.fecha_inicio,
    p.fecha_fin
FROM empleados e
JOIN empleado_proyecto ep ON e.id = ep.empleado_id
JOIN proyectos p ON p.id = ep.proyecto_id;

--Total de asistencias por empleado 
CREATE OR REPLACE VIEW vista_asistencias_por_empleado AS
SELECT 
    e.id AS empleado_id,
    e.nombre AS empleado_nombre,
    COUNT(CASE WHEN a.presente = TRUE THEN 1 END) AS dias_presentes,
    COUNT(CASE WHEN a.presente = FALSE THEN 1 END) AS dias_ausentes,
    COUNT(*) AS total_registros
FROM empleados e
LEFT JOIN asistencias a ON e.id = a.empleado_id
GROUP BY e.id, e.nombre;

-- Proyectos activos
CREATE OR REPLACE VIEW vista_proyectos_activos AS
SELECT 
    p.id AS proyecto_id,
    p.nombre AS proyecto_nombre,
    p.fecha_inicio,
    p.fecha_fin
FROM proyectos p
WHERE CURDATE() BETWEEN p.fecha_inicio AND p.fecha_fin;

--Empleados sin asistencia registrada hoy CREATE OR REPLACE VIEW vista_empleados_sin_asistencia_hoy AS
SELECT 
    e.id AS empleado_id,
    e.nombre AS empleado_nombre
FROM empleados e
LEFT JOIN asistencias a ON e.id = a.empleado_id AND a.fecha = CURDATE()
WHERE a.id IS NULL;



