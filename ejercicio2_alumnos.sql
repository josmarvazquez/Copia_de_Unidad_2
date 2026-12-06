-- Ejercicio 2 — Escuela (tabla alumnos)
-- Una escuela quiere registrar la información básica de sus alumnos.
-- Gestor: SQLite 3 (ejecutado en Google Colab)

DROP TABLE IF EXISTS alumnos;

-- CREATE
CREATE TABLE alumnos (
    id_alumno INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre    VARCHAR(50)  NOT NULL,
    grado     VARCHAR(10),
    edad      INT          NOT NULL,
    promedio  DECIMAL(4,2) DEFAULT 0.0
);

-- INSERT
INSERT INTO alumnos (nombre, grado, edad, promedio) VALUES
    ('Ana Martínez',   '3ro A',  8, 9.50),
    ('Diego Ramírez',  '3ro A',  9, 8.20),
    ('Valeria Gómez',  '5to B', 10, 9.80),
    ('Mateo Hernández','5to B', 11, 7.60);

-- Alumno de nuevo ingreso: se omite "promedio" (toma 0.0 por defecto)
INSERT INTO alumnos (nombre, grado, edad) VALUES
    ('Camila Sánchez', '1ro C',  6);

SELECT * FROM alumnos;

-- UPDATE: Registrar el primer promedio de la alumna de nuevo ingreso
UPDATE alumnos
SET promedio = 9.10
WHERE nombre = 'Camila Sánchez';

-- UPDATE: Cambiar de grupo a Diego Ramírez
UPDATE alumnos
SET grado = '3ro B'
WHERE id_alumno = 2;

SELECT * FROM alumnos;

-- DELETE: Dar de baja a Mateo Hernández
DELETE FROM alumnos
WHERE id_alumno = 4;

SELECT * FROM alumnos;
