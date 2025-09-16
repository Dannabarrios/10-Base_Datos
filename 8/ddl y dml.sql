CREATE DATABASE juegosOnline;
USE juegosOnline;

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

-- 2. Juegos
CREATE PROCEDURE crear_tabla_juegos()
BEGIN
  CREATE TABLE IF NOT EXISTS juegos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    categoria VARCHAR(50) NOT NULL,
    fecha_lanzamiento DATE NOT NULL
  );
END //

-- 3. Partidas
CREATE PROCEDURE crear_tabla_partidas()
BEGIN
  CREATE TABLE IF NOT EXISTS partidas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    juego_id INT NOT NULL,
    fecha DATETIME NOT NULL,
    duracion_min INT NOT NULL CHECK (duracion_min > 0),
    FOREIGN KEY (juego_id) REFERENCES juegos(id)
  );
END //

-- 4. Jugadores en Partidas (Pivote)
CREATE PROCEDURE crear_tabla_jugadores_partida()
BEGIN
  CREATE TABLE IF NOT EXISTS jugadores_partida (
    id INT AUTO_INCREMENT PRIMARY KEY,
    partida_id INT NOT NULL,
    usuario_id INT NOT NULL,
    puntaje INT NOT NULL CHECK (puntaje >= 0),
    FOREIGN KEY (partida_id) REFERENCES partidas(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
  );
END //

-- 5. Logros
CREATE PROCEDURE crear_tabla_logros()
BEGIN
  CREATE TABLE IF NOT EXISTS logros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    juego_id INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (juego_id) REFERENCES juegos(id)
  );
END //

-- 6. Logros de Usuario (Pivote)
CREATE PROCEDURE crear_tabla_logros_usuario()
BEGIN
  CREATE TABLE IF NOT EXISTS logros_usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    logro_id INT NOT NULL,
    fecha_obtenido DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (logro_id) REFERENCES logros(id),
    UNIQUE (usuario_id, logro_id)
  );
END //

-- 7. Torneos
CREATE PROCEDURE crear_tabla_torneos()
BEGIN
  CREATE TABLE IF NOT EXISTS torneos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    juego_id INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    FOREIGN KEY (juego_id) REFERENCES juegos(id),
    CHECK (fecha_fin >= fecha_inicio)
  );
END //

DELIMITER ;

CALL crear_tabla_usuarios();
CALL crear_tabla_juegos();
CALL crear_tabla_partidas();
CALL crear_tabla_jugadores_partida();
CALL crear_tabla_logros();
CALL crear_tabla_logros_usuario();
CALL crear_tabla_torneos();

DELIMITER //

CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo, fecha_registro) VALUES
  ('Ana Torres', 'ana@juegos.com', '2023-01-01'),
  ('Luis Pérez', 'luis@juegos.com', '2023-01-05'),
  ('Carlos Vega', 'carlos@juegos.com', '2023-01-10'),
  ('Lucía Reyes', 'lucia@juegos.com', '2023-01-15'),
  ('Pedro Lara', 'pedro@juegos.com', '2023-01-20'),
  ('Laura Gómez', 'laura@juegos.com', '2023-01-25'),
  ('Sofía Castro', 'sofia@juegos.com', '2023-02-01'),
  ('Miguel Ríos', 'miguel@juegos.com', '2023-02-05'),
  ('Sandra Méndez', 'sandra@juegos.com', '2023-02-10'),
  ('Jorge León', 'jorge@juegos.com', '2023-02-15');
END //

CREATE PROCEDURE insertar_juegos()
BEGIN
  INSERT INTO juegos (nombre, descripcion, fecha_lanzamiento) VALUES
  ('Space Battle', 'Juego de batalla espacial', '2022-05-01'),
  ('Puzzle Master', 'Juego de rompecabezas desafiante', '2021-11-10'),
  ('Racing Pro', 'Carreras de autos realistas', '2023-02-20'),
  ('Fantasy Quest', 'Aventura y fantasía', '2020-08-15'),
  ('Soccer League', 'Fútbol multijugador', '2019-09-10'),
  ('Mystery Manor', 'Juego de misterio y exploración', '2022-12-01'),
  ('Zombie Attack', 'Supervivencia contra zombies', '2023-01-25'),
  ('Chess Online', 'Ajedrez multijugador online', '2018-04-05'),
  ('Battle Royale', 'Lucha por supervivencia', '2023-03-01'),
  ('Fishing Fun', 'Pesca relajante', '2021-07-20');
END //

CREATE PROCEDURE insertar_partidas()
BEGIN
  INSERT INTO partidas (juego_id, fecha_inicio, fecha_fin, resultado) VALUES
  (1, '2024-08-01 15:00:00', '2024-08-01 15:30:00', 'Victoria'),
  (2, '2024-08-02 16:00:00', '2024-08-02 16:45:00', 'Derrota'),
  (3, '2024-08-03 14:00:00', '2024-08-03 14:25:00', 'Empate'),
  (4, '2024-08-04 12:00:00', '2024-08-04 12:50:00', 'Victoria'),
  (5, '2024-08-05 13:00:00', '2024-08-05 13:40:00', 'Derrota'),
  (6, '2024-08-06 17:00:00', '2024-08-06 17:30:00', 'Victoria'),
  (7, '2024-08-07 18:00:00', '2024-08-07 18:55:00', 'Derrota'),
  (8, '2024-08-08 19:00:00', '2024-08-08 19:20:00', 'Empate'),
  (9, '2024-08-09 20:00:00', '2024-08-09 20:35:00', 'Victoria'),
  (10,'2024-08-10 21:00:00', '2024-08-10 21:50:00', 'Victoria');
END //

CREATE PROCEDURE insertar_jugadores_partidas()
BEGIN
  INSERT INTO jugadores_partidas (partida_id, usuario_id, puntaje, es_ganador) VALUES
  (1,1,1500, TRUE),
  (1,2,1200, FALSE),
  (2,3,800, FALSE),
  (2,4,900, TRUE),
  (3,5,700, FALSE),
  (3,6,700, TRUE),
  (4,7,1100, TRUE),
  (4,8,1000, FALSE),
  (5,9,650, FALSE),
  (5,10,700, TRUE);
END //

CREATE PROCEDURE insertar_rankings()
BEGIN
  INSERT INTO rankings (juego_id, usuario_id, puntos, posicion) VALUES
  (1,1,5000,1),
  (1,2,4000,2),
  (2,3,3000,1),
  (2,4,2500,2),
  (3,5,3500,1),
  (3,6,3000,2),
  (4,7,4500,1),
  (4,8,4200,2),
  (5,9,2800,1),
  (5,10,2600,2);
END //

CREATE PROCEDURE insertar_plataformas()
BEGIN
  INSERT INTO plataformas (nombre) VALUES
  ('PC'), ('Xbox'), ('PlayStation'), ('Nintendo Switch'), ('iOS'),
  ('Android'), ('Mac'), ('Linux'), ('Web'), ('VR');
END //

CREATE PROCEDURE insertar_juegos_plataformas()
BEGIN
  INSERT INTO juegos_plataformas (juego_id, plataforma_id) VALUES
  (1,1), (1,2), (2,1), (2,3), (3,4),
  (4,1), (5,2), (6,1), (7,5), (8,1),
  (9,1), (9,6), (10,7), (3,8), (4,9),
  (5,10), (6,4), (7,3), (8,2), (10,5);
END //

DELIMITER ;

CALL insertar_usuarios();
CALL insertar_juegos();
CALL insertar_partidas();
CALL insertar_jugadores_partidas();
CALL insertar_rankings();
CALL insertar_plataformas();
CALL insertar_juegos_plataformas();












