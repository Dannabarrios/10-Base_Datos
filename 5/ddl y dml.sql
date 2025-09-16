CREATE DATABASE domoticaApp;
USE domoticaApp;

DELIMITER //

-- 1. Usuarios (dueños de casas)
CREATE PROCEDURE crear_tabla_usuarios()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL
  );
END //

-- 2. Dispositivos
CREATE PROCEDURE crear_tabla_dispositivos()
BEGIN
  CREATE TABLE IF NOT EXISTS dispositivos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo ENUM('Cámara','Luz','Termostato','Sensor Movimiento','Puerta Inteligente') NOT NULL,
    marca VARCHAR(50),
    modelo VARCHAR(50)
  );
END //

-- 3. Habitaciones
CREATE PROCEDURE crear_tabla_habitaciones()
BEGIN
  CREATE TABLE IF NOT EXISTS habitaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
  );
END //

-- 4. Tabla Pivote: Usuarios - Habitaciones
CREATE PROCEDURE crear_tabla_usuarios_habitaciones()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios_habitaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    habitacion_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (habitacion_id) REFERENCES habitaciones(id),
    UNIQUE (usuario_id, habitacion_id)
  );
END //

-- 5. Tabla Pivote: Habitaciones - Dispositivos
CREATE PROCEDURE crear_tabla_habitaciones_dispositivos()
BEGIN
  CREATE TABLE IF NOT EXISTS habitaciones_dispositivos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    habitacion_id INT NOT NULL,
    dispositivo_id INT NOT NULL,
    FOREIGN KEY (habitacion_id) REFERENCES habitaciones(id),
    FOREIGN KEY (dispositivo_id) REFERENCES dispositivos(id),
    UNIQUE (habitacion_id, dispositivo_id)
  );
END //

-- 6. Eventos (registro de actividad)
CREATE PROCEDURE crear_tabla_eventos()
BEGIN
  CREATE TABLE IF NOT EXISTS eventos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dispositivo_id INT NOT NULL,
    tipo_evento ENUM('Encendido','Apagado','Alerta','Temperatura Cambiada','Movimiento Detectado') NOT NULL,
    fecha DATETIME NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (dispositivo_id) REFERENCES dispositivos(id)
  );
END //

-- 7. Configuraciones por dispositivo
CREATE PROCEDURE crear_tabla_configuraciones()
BEGIN
  CREATE TABLE IF NOT EXISTS configuraciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dispositivo_id INT NOT NULL,
    parametro VARCHAR(50) NOT NULL,
    valor VARCHAR(100) NOT NULL,
    fecha_configuracion DATETIME NOT NULL,
    FOREIGN KEY (dispositivo_id) REFERENCES dispositivos(id)
  );
END //

DELIMITER ;

CALL crear_tabla_usuarios();
CALL crear_tabla_dispositivos();
CALL crear_tabla_habitaciones();
CALL crear_tabla_usuarios_habitaciones();
CALL crear_tabla_habitaciones_dispositivos();
CALL crear_tabla_eventos();
CALL crear_tabla_configuraciones();

DELIMITER //

-- Usuarios
CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo, telefono) VALUES
  ('Ana López', 'ana@domotica.com', '1234567890'),
  ('Luis Ramos', 'luis@domotica.com', '2345678901'),
  ('Marta Silva', 'marta@domotica.com', '3456789012'),
  ('Pedro Lara', 'pedro@domotica.com', '4567890123'),
  ('Laura Méndez', 'laura@domotica.com', '5678901234'),
  ('Carlos Vega', 'carlos@domotica.com', '6789012345'),
  ('Sofía Ríos', 'sofia@domotica.com', '7890123456'),
  ('Jorge Díaz', 'jorge@domotica.com', '8901234567'),
  ('Clara Ruiz', 'clara@domotica.com', '9012345678'),
  ('Fernando Paz', 'fernando@domotica.com', '0123456789');
END //

-- Dispositivos
CREATE PROCEDURE insertar_dispositivos()
BEGIN
  INSERT INTO dispositivos (nombre, tipo, marca, modelo) VALUES
  ('Cámara Sala', 'Cámara', 'Nest', 'NC1104'),
  ('Luz Comedor', 'Luz', 'Philips', 'Hue123'),
  ('Termostato Central', 'Termostato', 'Ecobee', 'Eco4'),
  ('Sensor Entrada', 'Sensor Movimiento', 'Xiaomi', 'Sm01'),
  ('Puerta Principal', 'Puerta Inteligente', 'August', 'AUG-SL'),
  ('Cámara Patio', 'Cámara', 'Arlo', 'Pro3'),
  ('Luz Dormitorio', 'Luz', 'LIFX', 'Z-Strip'),
  ('Sensor Garage', 'Sensor Movimiento', 'TP-Link', 'TPM1'),
  ('Termostato Piso', 'Termostato', 'Honeywell', 'HW-T9'),
  ('Puerta Trasera', 'Puerta Inteligente', 'Yale', 'Assure');
END //

-- Habitaciones
CREATE PROCEDURE insertar_habitaciones()
BEGIN
  INSERT INTO habitaciones (nombre) VALUES
  ('Sala'), ('Comedor'), ('Dormitorio Principal'), ('Cocina'), ('Baño'),
  ('Garage'), ('Patio'), ('Habitación de Niños'), ('Entrada'), ('Pasillo');
END //

-- Usuarios-Habitaciones (asignar usuarios a espacios)
CREATE PROCEDURE insertar_usuarios_habitaciones()
BEGIN
  INSERT INTO usuarios_habitaciones (usuario_id, habitacion_id) VALUES
  (1,1), (2,2), (3,3), (4,4), (5,5),
  (6,6), (7,7), (8,8), (9,9), (10,10);
END //

-- Habitaciones-Dispositivos
CREATE PROCEDURE insertar_habitaciones_dispositivos()
BEGIN
  INSERT INTO habitaciones_dispositivos (habitacion_id, dispositivo_id) VALUES
  (1,1), (2,2), (3,3), (9,4), (10,5),
  (7,6), (3,7), (6,8), (5,9), (4,10);
END //

-- Eventos
CREATE PROCEDURE insertar_eventos()
BEGIN
  INSERT INTO eventos (dispositivo_id, tipo_evento, fecha, descripcion) VALUES
  (1,'Encendido','2025-09-15 08:00:00','Cámara encendida'),
  (2,'Encendido','2025-09-15 18:00:00','Luz activada automáticamente'),
  (3,'Temperatura Cambiada','2025-09-15 07:30:00','Ajuste a 22°C'),
  (4,'Movimiento Detectado','2025-09-15 22:15:00','Sensor activado en entrada'),
  (5,'Alerta','2025-09-15 02:00:00','Puerta forzada'),
  (6,'Encendido','2025-09-15 09:00:00','Cámara patio activada'),
  (7,'Apagado','2025-09-15 23:00:00','Luz apagada por voz'),
  (8,'Movimiento Detectado','2025-09-15 20:30:00','Garage detectó presencia'),
  (9,'Temperatura Cambiada','2025-09-15 06:00:00','Cambió a 20°C'),
  (10,'Alerta','2025-09-15 04:00:00','Puerta trasera abierta sin permiso');
END //

-- Configuraciones
CREATE PROCEDURE insertar_configuraciones()
BEGIN
  INSERT INTO configuraciones (dispositivo_id, parametro, valor, fecha_configuracion) VALUES
  (1,'Resolución','1080p','2025-09-14 12:00:00'),
  (2,'Brillo','70%','2025-09-14 18:30:00'),
  (3,'Temp. Objetivo','22','2025-09-14 07:00:00'),
  (4,'Sensibilidad','Alta','2025-09-14 21:00:00'),
  (5,'Bloqueo Automático','Activado','2025-09-14 23:00:00'),
  (6,'Grabación Continua','Sí','2025-09-14 10:00:00'),
  (7,'Color','Cálido','2025-09-14 20:00:00'),
  (8,'Zona Detección','Frontal','2025-09-14 16:00:00'),
  (9,'Modo Eco','Activado','2025-09-14 06:30:00'),
  (10,'Autocierre','5 seg','2025-09-14 05:00:00');
END //

DELIMITER ;

CALL insertar_usuarios();
CALL insertar_dispositivos();
CALL insertar_habitaciones();
CALL insertar_usuarios_habitaciones();
CALL insertar_habitaciones_dispositivos();
CALL insertar_eventos();
CALL insertar_configuraciones();
