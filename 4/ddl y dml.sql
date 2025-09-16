CREATE DATABASE segurosApp;
USE segurosApp;

DELIMITER //

-- 1. Clientes
CREATE PROCEDURE crear_tabla_clientes()
BEGIN
  CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    direccion TEXT NOT NULL
  );
END //

-- 2. Tipos de Seguro
CREATE PROCEDURE crear_tabla_tipos_seguros()
BEGIN
  CREATE TABLE IF NOT EXISTS tipos_seguros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT
  );
END //

-- 3. Agentes
CREATE PROCEDURE crear_tabla_agentes()
BEGIN
  CREATE TABLE IF NOT EXISTS agentes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE,
    telefono VARCHAR(20)
  );
END //

-- 4. Tabla Pivote: Agentes - Clientes
CREATE PROCEDURE crear_tabla_agentes_clientes()
BEGIN
  CREATE TABLE IF NOT EXISTS agentes_clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    agente_id INT NOT NULL,
    cliente_id INT NOT NULL,
    fecha_asignacion DATE NOT NULL,
    FOREIGN KEY (agente_id) REFERENCES agentes(id),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    UNIQUE (agente_id, cliente_id)
  );
END //

-- 5. Pólizas
CREATE PROCEDURE crear_tabla_polizas()
BEGIN
  CREATE TABLE IF NOT EXISTS polizas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    tipo_seguro_id INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    monto DECIMAL(10,2) NOT NULL CHECK (monto > 0),
    estado ENUM('Activa', 'Vencida', 'Cancelada') DEFAULT 'Activa',
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (tipo_seguro_id) REFERENCES tipos_seguros(id)
  );
END //

-- 6. Reclamos
CREATE PROCEDURE crear_tabla_reclamos()
BEGIN
  CREATE TABLE IF NOT EXISTS reclamos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    poliza_id INT NOT NULL,
    fecha_reclamo DATE NOT NULL,
    descripcion TEXT NOT NULL,
    estado ENUM('Pendiente', 'Aprobado', 'Rechazado') DEFAULT 'Pendiente',
    FOREIGN KEY (poliza_id) REFERENCES polizas(id)
  );
END //

-- 7. Pagos (Tabla adicional para control financiero)
CREATE PROCEDURE crear_tabla_pagos()
BEGIN
  CREATE TABLE IF NOT EXISTS pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    poliza_id INT NOT NULL,
    fecha_pago DATE NOT NULL,
    monto_pagado DECIMAL(10,2) NOT NULL CHECK (monto_pagado > 0),
    FOREIGN KEY (poliza_id) REFERENCES polizas(id)
  );
END //

DELIMITER ;

CALL crear_tabla_clientes();
CALL crear_tabla_tipos_seguros();
CALL crear_tabla_agentes();
CALL crear_tabla_agentes_clientes();
CALL crear_tabla_polizas();
CALL crear_tabla_reclamos();
CALL crear_tabla_pagos();

DELIMITER //

-- Clientes
CREATE PROCEDURE insertar_clientes()
BEGIN
  INSERT INTO clientes (nombre, correo, telefono, direccion) VALUES
  ('Ana López', 'ana1@mail.com', '1234567890', 'Calle 1'),
  ('Luis Ramos', 'luis2@mail.com', '0987654321', 'Calle 2'),
  ('Marta Silva', 'marta3@mail.com', '3216549870', 'Calle 3'),
  ('Pedro Lara', 'pedro4@mail.com', '1112223333', 'Calle 4'),
  ('Laura Méndez', 'laura5@mail.com', '4445556666', 'Calle 5'),
  ('Carlos Vega', 'carlos6@mail.com', '7778889999', 'Calle 6'),
  ('Sofía Ríos', 'sofia7@mail.com', '1011121314', 'Calle 7'),
  ('Jorge Díaz', 'jorge8@mail.com', '1516171819', 'Calle 8'),
  ('Clara Ruiz', 'clara9@mail.com', '2021222324', 'Calle 9'),
  ('Fernando Paz', 'fernando10@mail.com', '2526272829', 'Calle 10');
END //

-- Tipos de seguros
CREATE PROCEDURE insertar_tipos_seguros()
BEGIN
  INSERT INTO tipos_seguros (nombre, descripcion) VALUES
  ('Seguro de Vida', 'Cobertura por fallecimiento'),
  ('Seguro de Auto', 'Cobertura de accidentes'),
  ('Seguro de Salud', 'Cobertura médica general'),
  ('Seguro de Hogar', 'Cobertura por daños en vivienda'),
  ('Seguro de Viajes', 'Cobertura internacional'),
  ('Seguro Dental', 'Cobertura odontológica'),
  ('Seguro contra Incendio', 'Protección por incendios'),
  ('Seguro de Mascotas', 'Gastos veterinarios'),
  ('Seguro de Tecnología', 'Cobertura de gadgets'),
  ('Seguro de Responsabilidad Civil', 'Cobertura por daños a terceros');
END //

-- Agentes
CREATE PROCEDURE insertar_agentes()
BEGIN
  INSERT INTO agentes (nombre, correo, telefono) VALUES
  ('Agente 1', 'agente1@mail.com', '1111111111'),
  ('Agente 2', 'agente2@mail.com', '2222222222'),
  ('Agente 3', 'agente3@mail.com', '3333333333'),
  ('Agente 4', 'agente4@mail.com', '4444444444'),
  ('Agente 5', 'agente5@mail.com', '5555555555'),
  ('Agente 6', 'agente6@mail.com', '6666666666'),
  ('Agente 7', 'agente7@mail.com', '7777777777'),
  ('Agente 8', 'agente8@mail.com', '8888888888'),
  ('Agente 9', 'agente9@mail.com', '9999999999'),
  ('Agente 10', 'agente10@mail.com', '0000000000');
END //

-- Relación agente-cliente
CREATE PROCEDURE insertar_agentes_clientes()
BEGIN
  INSERT INTO agentes_clientes (agente_id, cliente_id, fecha_asignacion) VALUES
  (1,1,CURDATE()), (2,2,CURDATE()), (3,3,CURDATE()), (4,4,CURDATE()), (5,5,CURDATE()),
  (6,6,CURDATE()), (7,7,CURDATE()), (8,8,CURDATE()), (9,9,CURDATE()), (10,10,CURDATE());
END //

-- Pólizas
CREATE PROCEDURE insertar_polizas()
BEGIN
  INSERT INTO polizas (cliente_id, tipo_seguro_id, fecha_inicio, fecha_fin, monto, estado) VALUES
  (1,1,'2024-01-01','2025-01-01',500.00,'Activa'),
  (2,2,'2024-02-01','2025-02-01',300.00,'Activa'),
  (3,3,'2024-03-01','2025-03-01',700.00,'Cancelada'),
  (4,4,'2024-04-01','2025-04-01',400.00,'Vencida'),
  (5,5,'2024-05-01','2025-05-01',200.00,'Activa'),
  (6,6,'2024-06-01','2025-06-01',650.00,'Activa'),
  (7,7,'2024-07-01','2025-07-01',550.00,'Activa'),
  (8,8,'2024-08-
END //

-- Reclamos
CREATE PROCEDURE insertar_reclamos()
BEGIN
  INSERT INTO reclamos (poliza_id, fecha_reclamo, descripcion, estado) VALUES
  (1,'2024-03-01','Reclamo por accidente','Pendiente'),
  (2,'2024-03-10','Reclamo por daños','Aprobado'),
  (3,'2024-04-01','Reclamo médico','Rechazado'),
  (4,'2024-05-01','Reclamo por robo','Pendiente'),
  (5,'2024-06-01','Reclamo de viaje','Aprobado'),
  (6,'2024-07-01','Reclamo dental','Pendiente'),
  (7,'2024-08-01','Reclamo incendio','Pendiente'),
  (8,'2024-09-01','Reclamo por mascota','Rechazado'),
  (9,'2024-10-01','Reclamo celular','Pendiente'),
  (10,'2024-11-01','Reclamo de salud','Aprobado');
END //

-- Pagos
CREATE PROCEDURE insertar_pagos()
BEGIN
  INSERT INTO pagos (poliza_id, fecha_pago, monto_pagado) VALUES
  (1,'2024-01-05',500.00),
  (2,'2024-02-05',300.00),
  (3,'2024-03-05',700.00),
  (4,'2024-04-05',400.00),
  (5,'2024-05-05',200.00),
  (6,'2024-06-05',650.00),
  (7,'2024-07-05',550.00),
  (8,'2024-08-05',850.00),
  (9,'2024-09-05',950.00),
  (10,'2024-10-05',300.00);
END //

DELIMITER ;

CALL insertar_clientes();
CALL insertar_tipos_seguros();
CALL insertar_agentes();
CALL insertar_agentes_clientes();
CALL insertar_polizas();
CALL insertar_reclamos();
CALL insertar_pagos();

