--  CREACIÓN DE BASE DE DATOS

CREATE DATABASE sistemaRecomendaciones;
USE sistemaRecomendaciones;


--  PROCEDIMIENTOS PARA CREAR TABLAS
-- Tabla usuarios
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

-- Tabla categorias
DELIMITER //
CREATE PROCEDURE crear_tabla_categorias()
BEGIN
    CREATE TABLE IF NOT EXISTS categorias (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(50) NOT NULL UNIQUE
    );
END //
DELIMITER ;

-- Tabla productos
DELIMITER //
CREATE PROCEDURE crear_tabla_productos()
BEGIN
    CREATE TABLE IF NOT EXISTS productos (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL,
        categoria_id INT NOT NULL,
        precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
        FOREIGN KEY (categoria_id) REFERENCES categorias(id)
    );
END //
DELIMITER ;

-- Tabla interacciones (pivote)
DELIMITER //
CREATE PROCEDURE crear_tabla_interacciones()
BEGIN
    CREATE TABLE IF NOT EXISTS interacciones (
        id INT AUTO_INCREMENT PRIMARY KEY,
        usuario_id INT NOT NULL,
        producto_id INT NOT NULL,
        tipo VARCHAR(50) NOT NULL,
        fecha DATETIME NOT NULL,
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
        FOREIGN KEY (producto_id) REFERENCES productos(id)
    );
END //
DELIMITER ;

-- Tabla preferencias (pivote)
DELIMITER //
CREATE PROCEDURE crear_tabla_preferencias()
BEGIN
    CREATE TABLE IF NOT EXISTS preferencias (
        id INT AUTO_INCREMENT PRIMARY KEY,
        usuario_id INT NOT NULL,
        producto_id INT NOT NULL,
        puntuacion INT NOT NULL CHECK (puntuacion BETWEEN 1 AND 5),
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
        FOREIGN KEY (producto_id) REFERENCES productos(id)
    );
END //
DELIMITER ;

-- Tabla recomendaciones
DELIMITER //
CREATE PROCEDURE crear_tabla_recomendaciones()
BEGIN
    CREATE TABLE IF NOT EXISTS recomendaciones (
        id INT AUTO_INCREMENT PRIMARY KEY,
        usuario_id INT NOT NULL,
        producto_id INT NOT NULL,
        motivo VARCHAR(255) NOT NULL,
        fecha DATE NOT NULL,
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
        FOREIGN KEY (producto_id) REFERENCES productos(id)
    );
END //
DELIMITER ;

-- Tabla historial
DELIMITER //
CREATE PROCEDURE crear_tabla_historial()
BEGIN
    CREATE TABLE IF NOT EXISTS historial (
        id INT AUTO_INCREMENT PRIMARY KEY,
        usuario_id INT NOT NULL,
        producto_id INT NOT NULL,
        fecha DATETIME NOT NULL,
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
        FOREIGN KEY (producto_id) REFERENCES productos(id)
    );
END //
DELIMITER ;


-- LLAMAR PROCEDIMIENTOS PARA CREAR TABLAS

CALL crear_tabla_usuarios();
CALL crear_tabla_categorias();
CALL crear_tabla_productos();
CALL crear_tabla_interacciones();
CALL crear_tabla_preferencias();
CALL crear_tabla_recomendaciones();
CALL crear_tabla_historial();


--  PROCEDIMIENTOS PARA INSERTAR 10 REGISTROS

-- Usuarios
DELIMITER //
CREATE PROCEDURE insertar_usuarios()
BEGIN
    INSERT INTO usuarios (nombre, correo) VALUES
    ('Ana Torres', 'ana@correo.com'),
    ('Luis Méndez', 'luis@correo.com'),
    ('Carlos Gómez', 'carlos@correo.com'),
    ('María López', 'maria@correo.com'),
    ('Juan Pérez', 'juan@correo.com'),
    ('Lucía Ríos', 'lucia@correo.com'),
    ('Pedro Navarro', 'pedro@correo.com'),
    ('Sofía Díaz', 'sofia@correo.com'),
    ('Martín León', 'martin@correo.com'),
    ('Valentina Ruiz', 'valentina@correo.com');
END //
DELIMITER ;

-- Categorías
DELIMITER //
CREATE PROCEDURE insertar_categorias()
BEGIN
    INSERT INTO categorias (nombre) VALUES
    ('Tecnología'), ('Libros'), ('Cocina'), ('Salud'), ('Música'),
    ('Educación'), ('Juegos'), ('Películas'), ('Software'), ('Moda');
END //
DELIMITER ;

-- Productos
DELIMITER //
CREATE PROCEDURE insertar_productos()
BEGIN
    INSERT INTO productos (nombre, categoria_id, precio) VALUES
    ('Audífonos Bluetooth', 1, 45.00),
    ('Libro de Python', 2, 25.00),
    ('Licuadora ProMax', 3, 80.00),
    ('Vitaminas C', 4, 12.00),
    ('Guitarra Acústica', 5, 150.00),
    ('Curso SQL Online', 6, 50.00),
    ('Consola Retro', 7, 100.00),
    ('Película HD Digital', 8, 15.00),
    ('Licencia Windows', 9, 120.00),
    ('Zapatillas Running', 10, 60.00);
END //
DELIMITER ;

-- Interacciones
DELIMITER //
CREATE PROCEDURE insertar_interacciones()
BEGIN
    INSERT INTO interacciones (usuario_id, producto_id, tipo, fecha) VALUES
    (1,1,'click',NOW()), (2,2,'like',NOW()), (3,3,'click',NOW()),
    (4,4,'compra',NOW()), (5,5,'click',NOW()), (6,6,'like',NOW()),
    (7,7,'compra',NOW()), (8,8,'click',NOW()), (9,9,'like',NOW()),
    (10,10,'compra',NOW());
END //
DELIMITER ;

-- Preferencias
DELIMITER //
CREATE PROCEDURE insertar_preferencias()
BEGIN
    INSERT INTO preferencias (usuario_id, producto_id, puntuacion) VALUES
    (1,1,5), (2,2,4), (3,3,5), (4,4,3), (5,5,5),
    (6,6,4), (7,7,5), (8,8,3), (9,9,4), (10,10,5);
END //
DELIMITER ;

-- Recomendaciones
DELIMITER //
CREATE PROCEDURE insertar_recomendaciones()
BEGIN
    INSERT INTO recomendaciones (usuario_id, producto_id, motivo, fecha) VALUES
    (1,2,'Basado en tus preferencias',CURDATE()),
    (2,3,'Producto popular',CURDATE()),
    (3,4,'Relacionado con tus intereses',CURDATE()),
    (4,5,'Alta calificación por otros usuarios',CURDATE()),
    (5,6,'Contenido recomendado',CURDATE()),
    (6,7,'Producto en tendencia',CURDATE()),
    (7,8,'Relacionado a tus búsquedas',CURDATE()),
    (8,9,'Interacción previa con categoría similar',CURDATE()),
    (9,10,'Basado en historial',CURDATE()),
    (10,1,'Recomendado para ti',CURDATE());
END //
DELIMITER ;

-- Historial
DELIMITER //
CREATE PROCEDURE insertar_historial()
BEGIN
    INSERT INTO historial (usuario_id, producto_id, fecha) VALUES
    (1,1,NOW()), (2,2,NOW()), (3,3,NOW()), (4,4,NOW()), (5,5,NOW()),
    (6,6,NOW()), (7,7,NOW()), (8,8,NOW()), (9,9,NOW()), (10,10,NOW());
END //
DELIMITER ;


-- LLAMAR PROCEDIMIENTOS 

CALL insertar_usuarios();
CALL insertar_categorias();
CALL insertar_productos();
CALL insertar_interacciones();
CALL insertar_preferencias();
CALL insertar_recomendaciones();
CALL insertar_historial();
