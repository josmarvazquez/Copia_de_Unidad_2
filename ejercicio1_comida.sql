-- Ejercicio 1 — Restaurante (tabla comida)
-- Una cadena de restaurantes necesita registrar en su base de datos el menú de platillos que ofrece.
-- Gestor: SQLite 3 (ejecutado en Google Colab)

DROP TABLE IF EXISTS comida;

-- CREATE
CREATE TABLE comida (
    id_platillo INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre      VARCHAR(50)  NOT NULL,
    categoria   VARCHAR(30),
    precio      DECIMAL(6,2) NOT NULL,
    disponible  BOOLEAN      DEFAULT TRUE
);

-- INSERT
INSERT INTO comida (nombre, categoria, precio, disponible) VALUES
    ('Sopa de tortilla',  'entrada',       65.00, TRUE),
    ('Enchiladas verdes', 'plato fuerte', 120.50, TRUE),
    ('Mole poblano',      'plato fuerte', 145.00, TRUE),
    ('Flan napolitano',   'postre',        45.00, TRUE);

-- Se omite "disponible" para comprobar el valor por defecto (TRUE)
INSERT INTO comida (nombre, categoria, precio) VALUES
    ('Agua de horchata',  'bebida',        30.00);

SELECT * FROM comida;

-- UPDATE: Aumentar 10 % el precio de las bebidas
UPDATE comida
SET precio = ROUND(precio * 1.10, 2)
WHERE categoria = 'bebida';

-- UPDATE: Marcar el mole poblano como no disponible
UPDATE comida
SET disponible = FALSE
WHERE nombre = 'Mole poblano';

SELECT * FROM comida;

-- DELETE: Eliminar el flan napolitano del menú
DELETE FROM comida
WHERE id_platillo = 4;

SELECT * FROM comida;
