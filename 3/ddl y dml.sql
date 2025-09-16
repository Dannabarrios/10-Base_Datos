--  BASE DE DATOS
CREATE DATABASE farmaciaInventario;
USE farmaciaInventario;

-- PROCEDIMIENTOS PARA CREAR TABLAS

-- Usuarios
DELIMITER //
CREATE PROCEDURE crear_tabla_usuarios()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE
  );
END //
DELIMITER ;

-- Categorías
DELIMITER //
CREATE PROCEDURE crear_tabla_categorias()
BEGIN
  CREATE TABLE IF NOT EXISTS categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //
DELIMITER ;

-- Medicamentos
DELIMITER //
CREATE PROCEDURE crear_tabla_medicamentos()
BEGIN
  CREATE TABLE IF NOT EXISTS medicamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria_id INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
  );
END //
DELIMITER ;

-- Proveedores
DELIMITER //
CREATE PROCEDURE crear_tabla_proveedores()
BEGIN
  CREATE TABLE IF NOT EXISTS proveedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100) NOT NULL
  );
END //
DELIMITER ;

-- Inventario
DELIMITER //
CREATE PROCEDURE crear_tabla_inventario()
BEGIN
  CREATE TABLE IF NOT EXISTS inventario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    medicamento_id INT NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),
    fecha_caducidad DATE NOT NULL,
    FOREIGN KEY (medicamento_id) REFERENCES medicamentos(id)
  );
END //
DELIMITER ;

-- Ingresos (medicamentos comprados)
DELIMITER //
CREATE PROCEDURE crear_tabla_ingresos()
BEGIN
  CREATE TABLE IF NOT EXISTS ingresos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    proveedor_id INT NOT NULL,
    medicamento_id INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    fecha DATE NOT NULL,
    FOREIGN KEY (proveedor_id) REFERENCES proveedores(id),
    FOREIGN KEY (medicamento_id) REFERENCES medicamentos(id)
  );
END //
DELIMITER ;

-- Ventas
DELIMITER //
CREATE PROCEDURE crear_tabla_ventas()
BEGIN
  CREATE TABLE IF NOT EXISTS ventas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    medicamento_id INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    fecha DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (medicamento_id) REFERENCES medicamentos(id)
  );
END //
DELIMITER ;

-- LLAMAR PROCEDIMIENTOS PARA CREAR TABLAS
CALL crear_tabla_usuarios();
CALL crear_tabla_categorias();
CALL crear_tabla_medicamentos();
CALL crear_tabla_proveedores();
CALL crear_tabla_inventario();
CALL crear_tabla_ingresos();
CALL crear_tabla_ventas();


-- SP PARA INSERTAR REGISTROS
-- Usuarios
DELIMITER //
CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo) VALUES
  ('Carlos Ruiz', 'carlos@farmacia.com'),
  ('María Soto', 'maria@farmacia.com'),
  ('Luis Pérez', 'luis@farmacia.com'),
  ('Ana Torres', 'ana@farmacia.com'),
  ('Pedro Díaz', 'pedro@farmacia.com'),
  ('Laura Gómez', 'laura@farmacia.com'),
  ('Jorge León', 'jorge@farmacia.com'),
  ('Lucía Reyes', 'lucia@farmacia.com'),
  ('Andrés Ríos', 'andres@farmacia.com'),
  ('Sofía Castro', 'sofia@farmacia.com');
END //
DELIMITER ;

-- Categorías
DELIMITER //
CREATE PROCEDURE insertar_categorias()
BEGIN
  INSERT INTO categorias (nombre) VALUES
  ('Analgésicos'), ('Antibióticos'), ('Vitaminas'), 
  ('Digestivos'), ('Antialérgicos'), ('Cardiovasculares'),
  ('Antigripales'), ('Oftálmicos'), ('Antiinflamatorios'), ('Dermatológicos');
END //
DELIMITER ;

-- Medicamentos
DELIMITER //
CREATE PROCEDURE insertar_medicamentos()
BEGIN
  INSERT INTO medicamentos (nombre, categoria_id, precio) VALUES
  ('Paracetamol 500mg', 1, 5.00),
  ('Amoxicilina 500mg', 2, 12.00),
  ('Vitamina C 1000mg', 3, 6.50),
  ('Lansoprazol 30mg', 4, 8.00),
  ('Loratadina 10mg', 5, 4.20),
  ('Aspirina Cardio', 6, 7.50),
  ('Antigripal Forte', 7, 6.80),
  ('Gotas Oculares', 8, 10.00),
  ('Ibuprofeno 400mg', 9, 5.50),
  ('Crema Antifúngica', 10, 9.00);
END //
DELIMITER ;

-- Proveedores
DELIMITER //
CREATE PROCEDURE insertar_proveedores()
BEGIN
  INSERT INTO proveedores (nombre, contacto) VALUES
  ('PharmaDistribuidora SA', 'contacto@pharma.com'),
  ('MediCorp Ltda', 'ventas@medicorp.com'),
  ('SaludVital SAS', 'info@saludvital.com'),
  ('BioMedic SRL', 'clientes@biomedic.com'),
  ('FarmaGlobal Inc', 'soporte@farmaglobal.com'),
  ('Laboratorios Alfa', 'ventas@alfa.com'),
  ('Medix Express', 'pedidos@medix.com'),
  ('Distribuidora Rápida', 'servicio@dr.com'),
  ('SaludExpress', 'contacto@saludexpress.com'),
  ('FarmaUnion', 'info@farmaunion.com');
END //
DELIMITER ;

-- Inventario
DELIMITER //
CREATE PROCEDURE insertar_inventario()
BEGIN
  INSERT INTO inventario (medicamento_id, stock, fecha_caducidad) VALUES
  (1, 50, '2025-12-01'), (2, 30, '2024-11-20'),
  (3, 60, '2026-01-15'), (4, 40, '2024-10-10'),
  (5, 25, '2025-08-18'), (6, 35, '2026-05-22'),
  (7, 20, '2024-09-30'), (8, 15, '2025-03-05'),
  (9, 45, '2025-12-30'), (10, 50, '2026-06-01');
END //
DELIMITER ;

-- Ingresos
DELIMITER //
CREATE PROCEDURE insertar_ingresos()
BEGIN
  INSERT INTO ingresos (proveedor_id, medicamento_id, cantidad, fecha) VALUES
  (1,1,100,'2024-01-10'), (2,2,80,'2024-02-15'), 
  (3,3,150,'2024-03-01'), (4,4,60,'2024-04-05'),
  (5,5,90,'2024-05-20'), (6,6,70,'2024-06-18'),
  (7,7,60,'2024-07-22'), (8,8,50,'2024-08-10'),
  (9,9,85,'2024-09-01'), (10,10,100,'2024-09-10');
END //
DELIMITER ;

-- Ventas
DELIMITER //
CREATE PROCEDURE insertar_ventas()
BEGIN
  INSERT INTO ventas (usuario_id, medicamento_id, cantidad, fecha) VALUES
  (1,1,10,'2024-06-01'), (2,2,5,'2024-06-02'),
  (3,3,15,'2024-06-03'), (4,4,7,'2024-06-04'),
  (5,5,9,'2024-06-05'), (6,6,6,'2024-06-06'),
  (7,7,4,'2024-06-07'), (8,8,3,'2024-06-08'),
  (9,9,12,'2024-06-09'), (10,10,8,'2024-06-10');
END //
DELIMITER ;

-- LLAMAR INSERCIÓN
CALL insertar_usuarios();
CALL insertar_categorias();
CALL insertar_medicamentos();
CALL insertar_proveedores();
CALL insertar_inventario();
CALL insertar_ingresos();
CALL insertar_ventas();