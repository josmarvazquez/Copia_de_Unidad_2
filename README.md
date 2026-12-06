# Taller de Bases de Datos — Tarea de la Unidad 2 (DML)

**Instituto Tecnológico Superior de Misantla** · Ingeniería en Sistemas Computacionales
**Alumno:** Modesto Josmar Vázquez Modesto (212T0236)
**Docente:** Irahan Otoniel José Guzmán

Ejercicios de creación de tablas y manipulación de datos (CREATE, INSERT, UPDATE y DELETE) con SQLite, ejecutados en Google Colab.

## Contenido

| Archivo | Descripción |
|---|---|
| `Tarea_Unidad2_DML.ipynb` | Notebook de Google Colab con los tres ejercicios y sus resultados |
| `ejercicio1_comida.sql` | Restaurante: tabla `comida` |
| `ejercicio2_alumnos.sql` | Escuela: tabla `alumnos` |
| `ejercicio3_productos.sql` | Tiendita escolar: tabla `productos` |

## Ejercicios

1. **Restaurante (`comida`)**: menú de platillos con precio y disponibilidad (`BOOLEAN DEFAULT TRUE`).
2. **Escuela (`alumnos`)**: datos básicos de los alumnos con promedio por defecto de 0.0.
3. **Tiendita escolar (`productos`)**: control de productos y existencias (`DEFAULT 0`).

En cada uno se aplican la llave primaria autoincremental, `NOT NULL` y `DEFAULT`, y se comprueba que el gestor rechaza un registro con un campo obligatorio vacío.

## Cómo ejecutarlo

- **Colab:** abrir `Tarea_Unidad2_DML.ipynb` en [Google Colab](https://colab.research.google.com/) y elegir *Entorno de ejecución → Ejecutar todas*.
- **Scripts .sql:** se pueden ejecutar en cualquier cliente de SQLite, por ejemplo `sqlite3 tarea.db < ejercicio1_comida.sql`.

Enlace al notebook en Colab: https://colab.research.google.com/drive/1Xew0_dAIO4csrR4jDZpwdzWLaNH7jXCD#scrollTo=PKaiqurtEqDy
