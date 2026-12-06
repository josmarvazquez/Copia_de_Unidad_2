-- Ejercicio 3 — Tiendita escolar (tabla productos)
-- La tiendita de la escuela necesita llevar el control de los productos que vende.
-- Gestor: SQLite 3 (ejecutado en Google Colab)

DROP TABLE IF EXISTS productos;

-- CREATE
CREATE TABLE productos (
    id_producto INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre      VARCHAR(50)  NOT NULL,
    tipo        VARCHAR(30),
    precio      DECIMAL(6,2) NOT NULL,
    existencia  INT          DEFAULT 0
);

-- INSERT
INSERT INTO productos (nombre, tipo, precio, existencia) VALUES
    ('Papas fritas',          'snack',      18.50,  40),
    ('Refresco 600 ml',       'bebida',     22.00,  30),
    ('Paleta de caramelo',    'dulce',       5.00, 100),
    ('Galletas de avena',     'snack',      15.00,  25);

-- Producto recién dado de alta: se omite "existencia" (toma 0)
INSERT INTO productos (nombre, tipo, precio) VALUES
    ('Cuaderno profesional',  'papelería',  35.00);

SELECT * FROM productos;

-- UPDATE: Registrar la venta de 3 bolsas de papas
UPDATE productos
SET existencia = existencia - 3
WHERE id_producto = 1;

-- UPDATE: Surtir 20 cuadernos
UPDATE productos
SET existencia = existencia + 20
WHERE nombre = 'Cuaderno profesional';

SELECT * FROM productos;

-- DELETE: Dejar de vender los dulces
DELETE FROM productos
WHERE tipo = 'dulce';

SELECT * FROM productos;
