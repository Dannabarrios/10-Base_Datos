CREATE DATABASE IF NOT EXISTS plataformaVotacion;
USE plataformaVotacion;

DELIMITER //

-- 1. Usuarios
CREATE PROCEDURE crear_tabla_usuarios()
BEGIN
  CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    fecha_registro DATE NOT NULL
  );
END //

-- 2. Encuestas
CREATE PROCEDURE crear_tabla_encuestas()
BEGIN
  CREATE TABLE IF NOT EXISTS encuestas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT,
    fecha_creacion DATE NOT NULL,
    fecha_cierre DATE NOT NULL,
    CHECK (fecha_cierre > fecha_creacion)
  );
END //

-- 3. Opciones
CREATE PROCEDURE crear_tabla_opciones()
BEGIN
  CREATE TABLE IF NOT EXISTS opciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    encuesta_id INT NOT NULL,
    texto_opcion VARCHAR(150) NOT NULL,
    FOREIGN KEY (encuesta_id) REFERENCES encuestas(id),
    UNIQUE (encuesta_id, texto_opcion)
  );
END //

-- 4. Votos (pivote)
CREATE PROCEDURE crear_tabla_votos()
BEGIN
  CREATE TABLE IF NOT EXISTS votos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    opcion_id INT NOT NULL,
    fecha_voto DATETIME NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (opcion_id) REFERENCES opciones(id),
    UNIQUE (usuario_id, opcion_id) -- evita votos duplicados en la misma opción
  );
END //

-- 5. Roles
CREATE PROCEDURE crear_tabla_roles()
BEGIN
  CREATE TABLE IF NOT EXISTS roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- 6. Usuarios_Roles (pivote)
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

-- 7. Resultados (tabla para almacenar resultados resumen)
CREATE PROCEDURE crear_tabla_resultados()
BEGIN
  CREATE TABLE IF NOT EXISTS resultados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    encuesta_id INT NOT NULL,
    opcion_id INT NOT NULL,
    votos INT NOT NULL DEFAULT 0 CHECK (votos >= 0),
    FOREIGN KEY (encuesta_id) REFERENCES encuestas(id),
    FOREIGN KEY (opcion_id) REFERENCES opciones(id),
    UNIQUE (encuesta_id, opcion_id)
  );
END //

DELIMITER ;

CALL crear_tabla_usuarios();
CALL crear_tabla_encuestas();
CALL crear_tabla_opciones();
CALL crear_tabla_votos();
CALL crear_tabla_roles();
CALL crear_tabla_usuarios_roles();
CALL crear_tabla_resultados();

DELIMITER //

CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo, fecha_registro) VALUES
  ('Ana Torres', 'ana@votacion.com', '2023-01-01'),
  ('Luis Pérez', 'luis@votacion.com', '2023-01-05'),
  ('Carlos Vega', 'carlos@votacion.com', '2023-01-10'),
  ('Lucía Reyes', 'lucia@votacion.com', '2023-01-15'),
  ('Pedro Lara', 'pedro@votacion.com', '2023-01-20'),
  ('Laura Gómez', 'laura@votacion.com', '2023-01-25'),
  ('Sofía Castro', 'sofia@votacion.com', '2023-02-01'),
  ('Miguel Ríos', 'miguel@votacion.com', '2023-02-05'),
  ('Sandra Méndez', 'sandra@votacion.com', '2023-02-10'),
  ('Jorge León', 'jorge@votacion.com', '2023-02-15');
END //

CREATE PROCEDURE insertar_roles()
BEGIN
  INSERT INTO roles (nombre) VALUES
  ('Administrador'),
  ('Votante'),
  ('Moderador'),
  ('Invitado'),
  ('Analista'),
  ('Auditor'),
  ('Editor'),
  ('SuperUsuario'),
  ('Supervisor'),
  ('Usuario');
END //

CREATE PROCEDURE insertar_usuarios_roles()
BEGIN
  INSERT INTO usuarios_roles (usuario_id, rol_id) VALUES
  (1,1),(2,2),(3,2),(4,3),(5,2),
  (6,4),(7,2),(8,5),(9,6),(10,2);
END //

CREATE PROCEDURE insertar_encuestas()
BEGIN
  INSERT INTO encuestas (titulo, descripcion, fecha_creacion, fecha_cierre) VALUES
  ('Elección de representante estudiantil', 'Votación para representante', '2024-01-01', '2024-01-15'),
  ('Encuesta de satisfacción', 'Opinión sobre servicios', '2024-02-01', '2024-02-10'),
  ('Elección de mascota', 'Selecciona la mascota oficial', '2024-03-01', '2024-03-05'),
  ('Votación de proyectos', 'Selecciona proyectos a financiar', '2024-04-01', '2024-04-15'),
  ('Elección de junta directiva', 'Elige a los miembros', '2024-05-01', '2024-05-20'),
  ('Encuesta de alimentos', 'Preferencias alimenticias', '2024-06-01', '2024-06-07'),
  ('Votación de deportes', 'Deportes favoritos', '2024-07-01', '2024-07-10'),
  ('Encuesta cultural', 'Opinión sobre eventos culturales', '2024-08-01', '2024-08-05'),
  ('Elección de logo', 'Diseño del logo oficial', '2024-09-01', '2024-09-10'),
  ('Encuesta tecnológica', 'Uso de tecnologías', '2024-10-01', '2024-10-15');
END //

CREATE PROCEDURE insertar_opciones()
BEGIN
  INSERT INTO opciones (encuesta_id, texto_opcion) VALUES
  (1, 'Juan Pérez'),
  (1, 'María López'),
  (1, 'Carlos García'),
  (2, 'Muy satisfecho'),
  (2, 'Satisfecho'),
  (2, 'Insatisfecho'),
  (3, 'Perro'),
  (3, 'Gato'),
  (3, 'Loro'),
  (4, 'Proyecto A'),
  (4, 'Proyecto B');
END //

CREATE PROCEDURE insertar_votos()
BEGIN
  INSERT INTO votos (usuario_id, opcion_id, fecha_voto) VALUES
  (1,1,'2024-01-02 10:00:00'),
  (2,2,'2024-01-03 11:00:00'),
  (3,1,'2024-01-04 12:00:00'),
  (4,4,'2024-02-02 10:00:00'),
  (5,5,'2024-02-03 09:30:00'),
  (6,7,'2024-03-02 14:00:00'),
  (7,8,'2024-03-02 14:10:00'),
  (8,9,'2024-03-02 14:20:00'),
  (9,10,'2024-04-02 13:00:00'),
  (10,11,'2024-04-03 13:10:00');
END //

CREATE PROCEDURE insertar_resultados()
BEGIN
  INSERT INTO resultados (encuesta_id, opcion_id, votos) VALUES
  (1,1,5),
  (1,2,3),
  (1,3,2),
  (2,4,7),
  (2,5,2),
  (2,6,1),
  (3,7,6),
  (3,8,3),
  (3,9,1),
  (4,10,8);
END //

DELIMITER ;

CALL insertar_usuarios();
CALL insertar_roles();
CALL insertar_usuarios_roles();
CALL insertar_encuestas();
CALL insertar_opciones();
CALL insertar_votos();
CALL insertar_resultados();















