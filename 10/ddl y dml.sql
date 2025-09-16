CREATE DATABASE IF NOT EXISTS appTransporte;
USE appTransporte;

DELIMITER //

-- 1. Usuarios
CREATE PROCEDURE crear_tabla_usuarios()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    fecha_registro DATE NOT NULL
  );
END //

-- 2. Roles
CREATE PROCEDURE crear_tabla_roles()
BEGIN
  CREATE TABLE IF NOT EXISTS roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- 3. Usuarios_Roles (pivote)
CREATE PROCEDURE crear_tabla_usuarios_roles()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios_roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    rol_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (rol_id) REFERENCES roles(id),
    UNIQUE (usuario_id, rol_id)
  );
END //

-- 4. Tipos de Vehículos
CREATE PROCEDURE crear_tabla_tipos_vehiculos()
BEGIN
  CREATE TABLE IF NOT EXISTS tipos_vehiculos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- 5. Vehículos
CREATE PROCEDURE crear_tabla_vehiculos()
BEGIN
  CREATE TABLE IF NOT EXISTS vehiculos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_id INT NOT NULL,
    placa VARCHAR(20) NOT NULL UNIQUE,
    modelo VARCHAR(50),
    conductor_id INT NOT NULL,
    estado ENUM('disponible', 'ocupado', 'fuera_servicio') DEFAULT 'disponible',
    FOREIGN KEY (tipo_id) REFERENCES tipos_vehiculos(id),
    FOREIGN KEY (conductor_id) REFERENCES usuarios(id)
  );
END //

-- 6. Solicitudes
CREATE PROCEDURE crear_tabla_solicitudes()
BEGIN
  CREATE TABLE IF NOT EXISTS solicitudes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    vehiculo_id INT,
    origen VARCHAR(200) NOT NULL,
    destino VARCHAR(200) NOT NULL,
    fecha_solicitud DATETIME NOT NULL,
    fecha_inicio DATETIME,
    fecha_fin DATETIME,
    estado ENUM('pendiente', 'en_curso', 'finalizado', 'cancelado') DEFAULT 'pendiente',
    FOREIGN KEY (cliente_id) REFERENCES usuarios(id),
    FOREIGN KEY (vehiculo_id) REFERENCES vehiculos(id)
  );
END //

-- 7. Pagos
CREATE PROCEDURE crear_tabla_pagos()
BEGIN
  CREATE TABLE IF NOT EXISTS pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    solicitud_id INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL CHECK (monto > 0),
    fecha_pago DATETIME NOT NULL,
    metodo_pago ENUM('tarjeta', 'efectivo', 'paypal', 'otro') NOT NULL,
    FOREIGN KEY (solicitud_id) REFERENCES solicitudes(id)
  );
END //

DELIMITER ;

CALL crear_tabla_usuarios();
CALL crear_tabla_roles();
CALL crear_tabla_usuarios_roles();
CALL crear_tabla_tipos_vehiculos();
CALL crear_tabla_vehiculos();
CALL crear_tabla_solicitudes();
CALL crear_tabla_pagos();

DELIMITER //

CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo, telefono, fecha_registro) VALUES
  ('Ana Torres', 'ana@transporte.com', '5551234567', '2024-01-01'),
  ('Luis Pérez', 'luis@transporte.com', '5551234568', '2024-01-02'),
  ('Carlos Vega', 'carlos@transporte.com', '5551234569', '2024-01-03'),
  ('Lucía Reyes', 'lucia@transporte.com', '5551234570', '2024-01-04'),
  ('Pedro Lara', 'pedro@transporte.com', '5551234571', '2024-01-05'),
  ('Laura Gómez', 'laura@transporte.com', '5551234572', '2024-01-06'),
  ('Sofía Castro', 'sofia@transporte.com', '5551234573', '2024-01-07'),
  ('Miguel Ríos', 'miguel@transporte.com', '5551234574', '2024-01-08'),
  ('Sandra Méndez', 'sandra@transporte.com', '5551234575', '2024-01-09'),
  ('Jorge León', 'jorge@transporte.com', '5551234576', '2024-01-10');
END //

CREATE PROCEDURE insertar_roles()
BEGIN
  INSERT INTO roles (nombre) VALUES
  ('Cliente'),
  ('Conductor'),
  ('Administrador'),
  ('Soporte'),
  ('Supervisor'),
  ('Auditor'),
  ('Mantenimiento'),
  ('Contador'),
  ('Marketing'),
  ('Desarrollador');
END //

CREATE PROCEDURE insertar_usuarios_roles()
BEGIN
  INSERT INTO usuarios_roles (usuario_id, rol_id) VALUES
  (1,1),(2,1),(3,2),(4,2),(5,1),
  (6,3),(7,1),(8,2),(9,1),(10,3);
END //

CREATE PROCEDURE insertar_tipos_vehiculos()
BEGIN
  INSERT INTO tipos_vehiculos (tipo) VALUES
  ('Taxi'),('Moto'),('Bicicleta'),('Auto ejecutivo'),('Camioneta'),
  ('Scooter'),('Patineta eléctrica'),('Camión'),('Limusina'),('Autobús');
END //

CREATE PROCEDURE insertar_vehiculos()
BEGIN
  INSERT INTO vehiculos (tipo_id, placa, modelo, conductor_id, estado) VALUES
  (1, 'ABC123', 'Toyota Prius', 3, 'disponible'),
  (2, 'MOTO456', 'Yamaha YZF', 4, 'disponible'),
  (3, 'BICI789', 'Specialized', 8, 'disponible'),
  (1, 'TAXI234', 'Nissan Altima', 8, 'ocupado'),
  (4, 'EXEC567', 'BMW Serie 5', 3, 'disponible'),
  (2, 'MOTO890', 'Honda CB', 4, 'disponible'),
  (3, 'BICI321', 'Giant', 8, 'fuera_servicio'),
  (5, 'CAMI654', 'Ford F-150', 3, 'disponible'),
  (1, 'TAXI987', 'Chevrolet Bolt', 4, 'disponible'),
  (6, 'SCOOT123', 'Segway Ninebot', 8, 'disponible');
END //

CREATE PROCEDURE insertar_solicitudes()
BEGIN
  INSERT INTO solicitudes (cliente_id, vehiculo_id, origen, destino, fecha_solicitud, fecha_inicio, fecha_fin, estado) VALUES
  (1, 1, 'Av. Central 123', 'Calle 45 #67', '2024-09-01 08:00:00', '2024-09-01 08:05:00', '2024-09-01 08:30:00', 'finalizado'),
  (2, NULL, 'Calle 50 #20', 'Av. Las Palmas', '2024-09-02 09:00:00', NULL, NULL, 'pendiente'),
  (5, 2, 'Av. Las Américas', 'Calle 12 #34', '2024-09-03 10:00:00', '2024-09-03 10:10:00', '2024-09-03 10:45:00', 'finalizado'),
  (7, 3, 'Calle 22 #18', 'Av. Central', '2024-09-04 11:00:00', '2024-09-04 11:05:00', NULL, 'en_curso'),
  (9, 4, 'Av. Las Palmas', 'Calle 33 #56', '2024-09-05 12:00:00', NULL, NULL, 'cancelado'),
  (1, 5, 'Calle 44 #77', 'Av. Central 123', '2024-09-06 13:00:00', '2024-09-06 13:05:00', '2024-09-06 13:40:00', 'finalizado'),
  (2, 6, 'Av. Las Américas', 'Calle 88 #99', '2024-09-07 14:00:00', NULL, NULL, 'pendiente'),
  (3, 7, 'Calle 55 #66', 'Av. Las Palmas', '2024-09-08 15:00:00', '2024-09-08 15:10:00', NULL, 'en_curso'),
  (4, 8, 'Av. Central 123', 'Calle 77 #88', '2024-09-09 16:00:00', '2024-09-09 16:05:00', '2024-09-09 16:30:00', 'finalizado'),
  (6, 9, 'Calle 99 #11', 'Av. Central', '2024-09-10 17:00:00', NULL, NULL, 'pendiente');
END //

CREATE PROCEDURE insertar_pagos()
BEGIN
  INSERT INTO pagos (solicitud_id, monto, fecha_pago, metodo_pago) VALUES
  (1, 15.00, '2024-09-01 08:45:00', 'tarjeta'),
  (3, 20.00, '2024-09-03 11:00:00', 'efectivo'),
  (6, 18.00, '2024-09-06 14:00:00', 'paypal'),
  (9, 12.00, '2024-09-09 17:00:00', 'tarjeta'),
  (4, 10.00, '2024-09-04 11:30:00', 'tarjeta'),
  (8, 8.00, '2024-09-08 16:00:00', 'efectivo'),
  (2, 0.00, '2024-09-02 10:00:00', 'otro'),
  (5, 0.00, '2024-09-05 12:30:00', 'otro'),
  (7, 0.00, '2024-09-07 15:00:00', 'tarjeta'),
  (10, 22.00, '2024-09-10 18:00:00', 'paypal');
END //

DELIMITER ;

CALL insertar_usuarios();
CALL insertar_roles();
CALL insertar_usuarios_roles();
CALL insertar_tipos_vehiculos();
CALL insertar_vehiculos();
CALL insertar_solicitudes();
CALL insertar_pagos();


