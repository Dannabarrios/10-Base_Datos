-- Documentos por Tipo
CREATE VIEW vista_documentos_por_tipo AS
SELECT t.nombre AS tipo, COUNT(d.id) AS cantidad
FROM documentos d
JOIN tipos_documento t ON d.tipo_id = t.id
GROUP BY t.nombre;

-- Documentos compartidos y sus persimos
CREATE VIEW vista_documentos_compartidos AS
SELECT u.nombre AS usuario, d.nombre AS documento, c.permiso
FROM compartidos c
JOIN documentos d ON c.documento_id = d.id
JOIN usuarios u ON c.usuario_id = u.id;

-- Documentos con Etiquetas
CREATE VIEW vista_documentos_etiquetas AS
SELECT d.nombre AS documento, e.nombre AS etiqueta
FROM documentos_etiquetas de
JOIN documentos d ON de.documento_id = d.id
JOIN etiquetas e ON de.etiqueta_id = e.id;

-- Historial de Versiones por Documento
CREATE VIEW vista_historial_versiones AS
SELECT d.nombre AS documento, v.numero_version, v.fecha, v.descripcion
FROM versiones v
JOIN documentos d ON v.documento_id = d.id;

-- Documentos por carpeta y usuario dueño
CREATE VIEW vista_documentos_por_carpeta AS
SELECT u.nombre AS usuario, c.nombre AS carpeta, d.nombre AS documento
FROM documentos d
JOIN carpetas c ON d.carpeta_id = c.id
JOIN usuarios u ON c.usuario_id = u.id;











