CREATE DATABASE gestionDocumentos;
USE gestionDocumentos;

DELIMITER //

-- 1. Usuarios
CREATE PROCEDURE crear_tabla_usuarios()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE
  );
END //

-- 2. Tipos de Documento
CREATE PROCEDURE crear_tabla_tipos_documento()
BEGIN
  CREATE TABLE IF NOT EXISTS tipos_documento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- 3. Carpetas
CREATE PROCEDURE crear_tabla_carpetas()
BEGIN
  CREATE TABLE IF NOT EXISTS carpetas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
  );
END //

-- 4. Documentos
CREATE PROCEDURE crear_tabla_documentos()
BEGIN
  CREATE TABLE IF NOT EXISTS documentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo_id INT NOT NULL,
    carpeta_id INT NOT NULL,
    fecha_subida DATETIME NOT NULL,
    tamaño_kb DECIMAL(10,2) NOT NULL CHECK (tamaño_kb > 0),
    FOREIGN KEY (tipo_id) REFERENCES tipos_documento(id),
    FOREIGN KEY (carpeta_id) REFERENCES carpetas(id)
  );
END //

-- 5. Compartidos (Pivote: documentos - usuarios)
CREATE PROCEDURE crear_tabla_compartidos()
BEGIN
  CREATE TABLE IF NOT EXISTS compartidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    documento_id INT NOT NULL,
    usuario_id INT NOT NULL,
    permiso ENUM('lectura', 'edicion') NOT NULL,
    FOREIGN KEY (documento_id) REFERENCES documentos(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    UNIQUE (documento_id, usuario_id)
  );
END //

-- 6. Historial de Versiones
CREATE PROCEDURE crear_tabla_versiones()
BEGIN
  CREATE TABLE IF NOT EXISTS versiones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    documento_id INT NOT NULL,
    numero_version INT NOT NULL,
    fecha DATETIME NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (documento_id) REFERENCES documentos(id)
  );
END //

-- 7. Etiquetas (Pivote: documento - etiquetas)
CREATE PROCEDURE crear_tabla_etiquetas()
BEGIN
  CREATE TABLE IF NOT EXISTS etiquetas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- Tabla pivote: documentos - etiquetas
CREATE PROCEDURE crear_tabla_documentos_etiquetas()
BEGIN
  CREATE TABLE IF NOT EXISTS documentos_etiquetas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    documento_id INT NOT NULL,
    etiqueta_id INT NOT NULL,
    FOREIGN KEY (documento_id) REFERENCES documentos(id),
    FOREIGN KEY (etiqueta_id) REFERENCES etiquetas(id),
    UNIQUE (documento_id, etiqueta_id)
  );
END //

DELIMITER ;

CALL crear_tabla_usuarios();
CALL crear_tabla_tipos_documento();
CALL crear_tabla_carpetas();
CALL crear_tabla_documentos();
CALL crear_tabla_compartidos();
CALL crear_tabla_versiones();
CALL crear_tabla_etiquetas();
CALL crear_tabla_documentos_etiquetas();

DELIMITER //

-- Usuarios
CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo) VALUES
  ('Ana Torres', 'ana@docs.com'),
  ('Luis Pérez', 'luis@docs.com'),
  ('Carlos Vega', 'carlos@docs.com'),
  ('Lucía Reyes', 'lucia@docs.com'),
  ('Pedro Lara', 'pedro@docs.com'),
  ('Laura Gómez', 'laura@docs.com'),
  ('Sofía Castro', 'sofia@docs.com'),
  ('Miguel Ríos', 'miguel@docs.com'),
  ('Sandra Méndez', 'sandra@docs.com'),
  ('Jorge León', 'jorge@docs.com');
END //

-- Tipos de Documento
CREATE PROCEDURE insertar_tipos()
BEGIN
  INSERT INTO tipos_documento (nombre) VALUES
  ('PDF'), ('Word'), ('Excel'), ('Imagen'), ('Texto'),
  ('Audio'), ('Video'), ('Presentación'), ('Zip'), ('Código Fuente');
END //

-- Carpetas
CREATE PROCEDURE insertar_carpetas()
BEGIN
  INSERT INTO carpetas (nombre, usuario_id) VALUES
  ('Proyectos', 1), ('Finanzas', 2), ('Marketing', 3),
  ('Diseño', 4), ('Legal', 5), ('TI', 6),
  ('Personal', 7), ('Reportes', 8), ('Educación', 9), ('Otros', 10);
END //

-- Documentos
CREATE PROCEDURE insertar_documentos()
BEGIN
  INSERT INTO documentos (nombre, tipo_id, carpeta_id, fecha_subida, tamaño_kb) VALUES
  ('Plan de Marketing', 2, 3, '2025-09-01 10:00:00', 256.50),
  ('Presupuesto 2025', 3, 2, '2025-09-02 12:00:00', 180.00),
  ('Diseño Logo', 4, 4, '2025-09-03 09:00:00', 512.25),
  ('Contrato Cliente', 1, 5, '2025-09-04 11:30:00', 350.10),
  ('Manual Usuario', 2, 1, '2025-09-05 14:00:00', 1024.75),
  ('Balance Anual', 3, 2, '2025-09-06 15:00:00', 300.40),
  ('Presentación Q3', 8, 3, '2025-09-07 08:00:00', 204.80),
  ('Video Intro', 7, 6, '2025-09-08 17:00:00', 5000.00),
  ('Notas Personales', 5, 7, '2025-09-09 18:00:00', 150.30),
  ('Script Automatización', 10, 6, '2025-09-10 19:00:00', 75.00);
END //

-- Compartidos
CREATE PROCEDURE insertar_compartidos()
BEGIN
  INSERT INTO compartidos (documento_id, usuario_id, permiso) VALUES
  (1,2,'lectura'), (2,1,'edicion'), (3,5,'lectura'), (4,6,'edicion'),
  (5,7,'lectura'), (6,3,'lectura'), (7,4,'edicion'), (8,1,'lectura'),
  (9,8,'lectura'), (10,9,'edicion');
END //

-- Versiones
CREATE PROCEDURE insertar_versiones()
BEGIN
  INSERT INTO versiones (documento_id, numero_version, fecha, descripcion) VALUES
  (1,1,'2025-09-01 10:00:00','Versión inicial'),
  (1,2,'2025-09-03 10:00:00','Se agregaron gráficos'),
  (2,1,'2025-09-02 12:00:00','Versión inicial'),
  (3,1,'2025-09-03 09:00:00','Diseño preliminar'),
  (3,2,'2025-09-04 10:00:00','Diseño finalizado'),
  (4,1,'2025-09-04 11:30:00','Contrato base'),
  (5,1,'2025-09-05 14:00:00','Versión v1.0'),
  (6,1,'2025-09-06 15:00:00','Datos contables iniciales'),
  (7,1,'2025-09-07 08:00:00','Presentación interna'),
  (8,1,'2025-09-08 17:00:00','Video sin edición');
END //

-- Etiquetas
CREATE PROCEDURE insertar_etiquetas()
BEGIN
  INSERT INTO etiquetas (nombre) VALUES
  ('Importante'), ('Urgente'), ('Confidencial'), ('Revisar'),
  ('Aprobado'), ('Borrador'), ('Final'), ('Proyecto'), ('Compartido'), ('TI');
END //

-- Documento - Etiqueta
CREATE PROCEDURE insertar_doc_etiquetas()
BEGIN
  INSERT INTO documentos_etiquetas (documento_id, etiqueta_id) VALUES
  (1,1), (1,4), (2,2), (3,3), (4,5),
  (5,6), (6,7), (7,8), (8,9), (10,10);
END //

DELIMITER ;

CALL insertar_usuarios();
CALL insertar_tipos();
CALL insertar_carpetas();
CALL insertar_documentos();
CALL insertar_compartidos();
CALL insertar_versiones();
CALL insertar_etiquetas();
CALL insertar_doc_etiquetas();











