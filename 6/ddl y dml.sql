CREATE DATABASE musicaStreaming;
USE musicaStreaming;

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

-- 2. Artistas
CREATE PROCEDURE crear_tabla_artistas()
BEGIN
  CREATE TABLE IF NOT EXISTS artistas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    pais_origen VARCHAR(50)
  );
END //

-- 3. Álbumes
CREATE PROCEDURE crear_tabla_albumes()
BEGIN
  CREATE TABLE IF NOT EXISTS albumes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    artista_id INT NOT NULL,
    anio INT CHECK (anio >= 1900 AND anio <= YEAR(CURDATE())),
    FOREIGN KEY (artista_id) REFERENCES artistas(id)
  );
END //

-- 4. Géneros
CREATE PROCEDURE crear_tabla_generos()
BEGIN
  CREATE TABLE IF NOT EXISTS generos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- 5. Canciones
CREATE PROCEDURE crear_tabla_canciones()
BEGIN
  CREATE TABLE IF NOT EXISTS canciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    album_id INT NOT NULL,
    genero_id INT NOT NULL,
    duracion TIME NOT NULL,
    FOREIGN KEY (album_id) REFERENCES albumes(id),
    FOREIGN KEY (genero_id) REFERENCES generos(id)
  );
END //

-- 6. Lista de reproducción (Pivote: usuarios-canciones)
CREATE PROCEDURE crear_tabla_listas_reproduccion()
BEGIN
  CREATE TABLE IF NOT EXISTS listas_reproduccion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    cancion_id INT NOT NULL,
    fecha_agregado DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(id),
    UNIQUE (usuario_id, cancion_id)
  );
END //

-- 7. Reproducciones (historial)
CREATE PROCEDURE crear_tabla_reproducciones()
BEGIN
  CREATE TABLE IF NOT EXISTS reproducciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    cancion_id INT NOT NULL,
    fecha DATETIME NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(id)
  );
END //

DELIMITER ;

CALL crear_tabla_usuarios();
CALL crear_tabla_artistas();
CALL crear_tabla_albumes();
CALL crear_tabla_generos();
CALL crear_tabla_canciones();
CALL crear_tabla_listas_reproduccion();
CALL crear_tabla_reproducciones();

¡Perfecto! Vamos a desarrollar una **base de datos para una Aplicación de Streaming de Música**, cumpliendo con los mismos requerimientos:

---

## 🎵 Aplicación de Streaming de Música

**Descripción**:
Sistema para gestionar usuarios, canciones, artistas, álbumes, géneros, listas de reproducción y la reproducción de música en tiempo real.

---

## ✅ Requisitos Cubiertos

| Requisito                                    | Estado |
| -------------------------------------------- | ------ |
| 7 tablas (2 pivote)                          | ✅      |
| Procedimientos almacenados para crear tablas | ✅      |
| Validaciones (restricciones, claves, tipos)  | ✅      |
| 10 registros por tabla                       | ✅      |
| 5 vistas (reportes)                          | ✅      |

---

## 🧱 1. Crear Base de Datos

```sql
CREATE DATABASE IF NOT EXISTS musicaStreaming;
USE musicaStreaming;
```

---

## 🏗️ 2. Procedimientos para Crear Tablas (con Validaciones)

```sql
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

-- 2. Artistas
CREATE PROCEDURE crear_tabla_artistas()
BEGIN
  CREATE TABLE IF NOT EXISTS artistas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    pais_origen VARCHAR(50)
  );
END //

-- 3. Álbumes
CREATE PROCEDURE crear_tabla_albumes()
BEGIN
  CREATE TABLE IF NOT EXISTS albumes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    artista_id INT NOT NULL,
    anio INT CHECK (anio >= 1900 AND anio <= YEAR(CURDATE())),
    FOREIGN KEY (artista_id) REFERENCES artistas(id)
  );
END //

-- 4. Géneros
CREATE PROCEDURE crear_tabla_generos()
BEGIN
  CREATE TABLE IF NOT EXISTS generos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
  );
END //

-- 5. Canciones
CREATE PROCEDURE crear_tabla_canciones()
BEGIN
  CREATE TABLE IF NOT EXISTS canciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    album_id INT NOT NULL,
    genero_id INT NOT NULL,
    duracion TIME NOT NULL,
    FOREIGN KEY (album_id) REFERENCES albumes(id),
    FOREIGN KEY (genero_id) REFERENCES generos(id)
  );
END //

-- 6. Lista de reproducción (Pivote: usuarios-canciones)
CREATE PROCEDURE crear_tabla_listas_reproduccion()
BEGIN
  CREATE TABLE IF NOT EXISTS listas_reproduccion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    cancion_id INT NOT NULL,
    fecha_agregado DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(id),
    UNIQUE (usuario_id, cancion_id)
  );
END //

-- 7. Reproducciones (historial)
CREATE PROCEDURE crear_tabla_reproducciones()
BEGIN
  CREATE TABLE IF NOT EXISTS reproducciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    cancion_id INT NOT NULL,
    fecha DATETIME NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (cancion_id) REFERENCES canciones(id)
  );
END //

DELIMITER ;
```

---

## ▶️ 3. Crear las Tablas

```sql
CALL crear_tabla_usuarios();
CALL crear_tabla_artistas();
CALL crear_tabla_albumes();
CALL crear_tabla_generos();
CALL crear_tabla_canciones();
CALL crear_tabla_listas_reproduccion();
CALL crear_tabla_reproducciones();
```

---

## 🎼 4. Procedimientos para Insertar Registros

```sql
DELIMITER //

-- Usuarios
CREATE PROCEDURE insertar_usuarios()
BEGIN
  INSERT INTO usuarios (nombre, correo, fecha_registro) VALUES
  ('Ana Torres', 'ana@music.com', '2024-01-01'),
  ('Luis Pérez', 'luis@music.com', '2024-01-02'),
  ('Carla López', 'carla@music.com', '2024-01-03'),
  ('José Díaz', 'jose@music.com', '2024-01-04'),
  ('Laura Gómez', 'laura@music.com', '2024-01-05'),
  ('Miguel Ríos', 'miguel@music.com', '2024-01-06'),
  ('Sofía Castillo', 'sofia@music.com', '2024-01-07'),
  ('Pedro León', 'pedro@music.com', '2024-01-08'),
  ('Lucía Méndez', 'lucia@music.com', '2024-01-09'),
  ('Juan García', 'juan@music.com', '2024-01-10');
END //

-- Artistas
CREATE PROCEDURE insertar_artistas()
BEGIN
  INSERT INTO artistas (nombre, pais_origen) VALUES
  ('Coldplay', 'Reino Unido'),
  ('Shakira', 'Colombia'),
  ('Adele', 'Reino Unido'),
  ('Bad Bunny', 'Puerto Rico'),
  ('Dua Lipa', 'Reino Unido'),
  ('J Balvin', 'Colombia'),
  ('Taylor Swift', 'EEUU'),
  ('BTS', 'Corea del Sur'),
  ('Rosalía', 'España'),
  ('The Weeknd', 'Canadá');
END //

-- Álbumes
CREATE PROCEDURE insertar_albumes()
BEGIN
  INSERT INTO albumes (titulo, artista_id, anio) VALUES
  ('Parachutes', 1, 2000),
  ('Laundry Service', 2, 2001),
  ('25', 3, 2015),
  ('YHLQMDLG', 4, 2020),
  ('Future Nostalgia', 5, 2020),
  ('Colores', 6, 2020),
  ('1989', 7, 2014),
  ('BE', 8, 2020),
  ('Motomami', 9, 2022),
  ('After Hours', 10, 2020);
END //

-- Géneros
CREATE PROCEDURE insertar_generos()
BEGIN
  INSERT INTO generos (nombre) VALUES
  ('Pop'), ('Rock'), ('Reguetón'), ('K-pop'), ('R&B'),
  ('Electrónica'), ('Latino'), ('Indie'), ('Trap'), ('Balada');
END //

-- Canciones
CREATE PROCEDURE insertar_canciones()
BEGIN
  INSERT INTO canciones (titulo, album_id, genero_id, duracion) VALUES
  ('Yellow', 1, 2, '00:04:29'),
  ('Whenever Wherever', 2, 7, '00:03:18'),
  ('Hello', 3, 10, '00:04:55'),
  ('Safaera', 4, 3, '00:04:55'),
  ('Levitating', 5, 1, '00:03:23'),
  ('Blanco', 6, 3, '00:02:45'),
  ('Blank Space', 7, 1, '00:03:51'),
  ('Life Goes On', 8, 4, '00:03:27'),
  ('Saoko', 9, 9, '00:02:17'),
  ('Blinding Lights', 10, 5, '00:03:20');
END //

-- Listas de reproducción (usuarios-canciones)
CREATE PROCEDURE insertar_listas()
BEGIN
  INSERT INTO listas_reproduccion (usuario_id, cancion_id, fecha_agregado) VALUES
  (1,1,'2024-02-01'), (2,2,'2024-02-01'), (3,3,'2024-02-01'),
  (4,4,'2024-02-01'), (5,5,'2024-02-01'), (6,6,'2024-02-01'),
  (7,7,'2024-02-01'), (8,8,'2024-02-01'), (9,9,'2024-02-01'), (10,10,'2024-02-01');
END //

-- Reproducciones
CREATE PROCEDURE insertar_reproducciones()
BEGIN
  INSERT INTO reproducciones (usuario_id, cancion_id, fecha) VALUES
  (1,1,'2024-03-01 08:00:00'),
  (2,2,'2024-03-01 09:00:00'),
  (3,3,'2024-03-01 10:00:00'),
  (4,4,'2024-03-01 11:00:00'),
  (5,5,'2024-03-01 12:00:00'),
  (6,6,'2024-03-01 13:00:00'),
  (7,7,'2024-03-01 14:00:00'),
  (8,8,'2024-03-01 15:00:00'),
  (9,9,'2024-03-01 16:00:00'),
  (10,10,'2024-03-01 17:00:00');
END //

DELIMITER ;

CALL insertar_usuarios();
CALL insertar_artistas();
CALL insertar_albumes();
CALL insertar_generos();
CALL insertar_canciones();
CALL insertar_listas();
CALL insertar_reproducciones();


