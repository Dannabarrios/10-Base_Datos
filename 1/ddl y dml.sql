
-- CREAR BASE DE DATOS
CREATE DATABASE empresa;
USE empresa;

//CREACION DE TABLAS MEDIANTE SP

-- Tabla empleados
DELIMITER //
CREATE PROCEDURE crear_tabla_empleados()
BEGIN
    CREATE TABLE IF NOT EXISTS empleados (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(50) NOT NULL,
        correo VARCHAR(100) UNIQUE NOT NULL,
        fecha_ingreso DATE NOT NULL
    );
END //
DELIMITER ;

-- Tabla departamentos
DELIMITER //
CREATE PROCEDURE crear_tabla_departamentos()
BEGIN
    CREATE TABLE IF NOT EXISTS departamentos (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(50) UNIQUE NOT NULL
    );
END //
DELIMITER ;

-- Tabla proyectos
DELIMITER //
CREATE PROCEDURE crear_tabla_proyectos()
BEGIN
    CREATE TABLE IF NOT EXISTS proyectos (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(100) UNIQUE NOT NULL,
        fecha_inicio DATE NOT NULL,
        fecha_fin DATE NOT NULL
    );
END //
DELIMITER ;

-- Tabla roles
DELIMITER //
CREATE PROCEDURE crear_tabla_roles()
BEGIN
    CREATE TABLE IF NOT EXISTS roles (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(50) UNIQUE NOT NULL
    );
END //
DELIMITER ;

-- Tabla pivote: empleado_proyecto
DELIMITER //
CREATE PROCEDURE crear_tabla_empleado_proyecto()
BEGIN
    CREATE TABLE IF NOT EXISTS empleado_proyecto (
        id INT AUTO_INCREMENT PRIMARY KEY,
        empleado_id INT,
        proyecto_id INT,
        FOREIGN KEY (empleado_id) REFERENCES empleados(id),
        FOREIGN KEY (proyecto_id) REFERENCES proyectos(id)
    );
END //
DELIMITER ;

-- Tabla pivote: empleado_rol
DELIMITER //
CREATE PROCEDURE crear_tabla_empleado_rol()
BEGIN
    CREATE TABLE IF NOT EXISTS empleado_rol (
        id INT AUTO_INCREMENT PRIMARY KEY,
        empleado_id INT,
        rol_id INT,
        FOREIGN KEY (empleado_id) REFERENCES empleados(id),
        FOREIGN KEY (rol_id) REFERENCES roles(id)
    );
END //
DELIMITER ;

-- Tabla asistencias
DELIMITER //
CREATE PROCEDURE crear_tabla_asistencias()
BEGIN
    CREATE TABLE IF NOT EXISTS asistencias (
        id INT AUTO_INCREMENT PRIMARY KEY,
        empleado_id INT,
        fecha DATE NOT NULL,
        presente BOOLEAN NOT NULL,
        FOREIGN KEY (empleado_id) REFERENCES empleados(id)
    );
END //
DELIMITER ;


-- LLAMADAS PARA CREAR TABLAS
CALL crear_tabla_empleados();
CALL crear_tabla_departamentos();
CALL crear_tabla_proyectos();
CALL crear_tabla_roles();
CALL crear_tabla_empleado_proyecto();
CALL crear_tabla_empleado_rol();
CALL crear_tabla_asistencias();


-- PROCEDIMIENTOS PARA INSERTAR DATOS (10 por tabla)
-- Empleados
DELIMITER //
CREATE PROCEDURE insertar_datos_empleados()
BEGIN
    INSERT IGNORE INTO empleados (nombre, correo, fecha_ingreso) VALUES 
    ('Juan Perez', 'juan1@empresa.com', '2022-01-01'),
    ('Ana Ruiz', 'ana2@empresa.com', '2022-01-02'),
    ('Carlos Díaz', 'carlos3@empresa.com', '2022-01-03'),
    ('Laura Gómez', 'laura4@empresa.com', '2022-01-04'),
    ('Pedro Torres', 'pedro5@empresa.com', '2022-01-05'),
    ('Sofía Méndez', 'sofia6@empresa.com', '2022-01-06'),
    ('Luis Rojas', 'luis7@empresa.com', '2022-01-07'),
    ('María Castro', 'maria8@empresa.com', '2022-01-08'),
    ('Jorge Silva', 'jorge9@empresa.com', '2022-01-09'),
    ('Valentina Pino', 'valentina10@empresa.com', '2022-01-10');
END //
DELIMITER ;

-- Departamentos
DELIMITER //
CREATE PROCEDURE insertar_datos_departamentos()
BEGIN
    INSERT IGNORE INTO departamentos (nombre) VALUES 
    ('Administración'),
    ('Finanzas'),
    ('RRHH'),
    ('IT'),
    ('Ventas'),
    ('Marketing'),
    ('Logística'),
    ('Compras'),
    ('Calidad'),
    ('Producción');
END //
DELIMITER ;

-- Proyectos
DELIMITER //
CREATE PROCEDURE insertar_datos_proyectos()
BEGIN
    INSERT IGNORE INTO proyectos (nombre, fecha_inicio, fecha_fin) VALUES 
    ('Sistema Contable', '2023-01-01', '2023-06-30'),
    ('Portal RRHH', '2023-01-02', '2023-07-30'),
    ('CRM Ventas', '2023-01-03', '2023-09-30'),
    ('App Clientes', '2023-01-04', '2023-12-31'),
    ('Intranet Corporativa', '2023-01-05', '2023-11-30'),
    ('Migración Servidores', '2023-01-06', '2023-12-15'),
    ('Automatización Informes', '2023-01-07', '2024-01-31'),
    ('Sistema de Tickets', '2023-01-08', '2024-02-28'),
    ('Dashboard Gerencial', '2023-01-09', '2024-03-31'),
    ('Gestión de Inventarios', '2023-01-10', '2024-04-30');
END //
DELIMITER ;

-- Roles
DELIMITER //
CREATE PROCEDURE insertar_datos_roles()
BEGIN
    INSERT IGNORE INTO roles (nombre) VALUES 
    ('Administrador'),
    ('Analista'),
    ('Desarrollador'),
    ('Tester'),
    ('Soporte'),
    ('Coordinador'),
    ('Líder Técnico'),
    ('Diseñador UI/UX'),
    ('Scrum Master'),
    ('Product Owner');
END //
DELIMITER ;

-- Empleado-Proyecto
DELIMITER //
CREATE PROCEDURE insertar_datos_empleado_proyecto()
BEGIN
    INSERT IGNORE INTO empleado_proyecto (empleado_id, proyecto_id) VALUES 
    (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8), (9,9), (10,10);
END //
DELIMITER ;

-- Empleado-Rol
DELIMITER //
CREATE PROCEDURE insertar_datos_empleado_rol()
BEGIN
    INSERT IGNORE INTO empleado_rol (empleado_id, rol_id) VALUES 
    (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8), (9,9), (10,10);
END //
DELIMITER ;

-- Asistencias
DELIMITER //
CREATE PROCEDURE insertar_datos_asistencias()
BEGIN
    INSERT IGNORE INTO asistencias (empleado_id, fecha, presente) VALUES 
    (1, '2024-09-01', TRUE),
    (2, '2024-09-01', TRUE),
    (3, '2024-09-01', FALSE),
    (4, '2024-09-01', TRUE),
    (5, '2024-09-01', TRUE),
    (6, '2024-09-01', FALSE),
    (7, '2024-09-01', TRUE),
    (8, '2024-09-01', FALSE),
    (9, '2024-09-01', TRUE),
    (10, '2024-09-01', TRUE);
END //
DELIMITER ;

-- EJECUTAR TODOS LOS INSERTS
CALL insertar_datos_empleados();
CALL insertar_datos_departamentos();
CALL insertar_datos_proyectos();
CALL insertar_datos_roles();
CALL insertar_datos_empleado_proyecto();
CALL insertar_datos_empleado_rol();
CALL insertar_datos_asistencias();
