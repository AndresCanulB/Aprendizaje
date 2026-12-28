-- Se pueden crear consultas independientes
SELECT
    'Azur' AS nombre;

SELECT
    (
        SELECT
            COUNT(*)
        FROM
            employees
    ) AS total,
    (
        SELECT
            SUM(salary)
        FROM
            employees
    ) AS salarios;

-- Seleccionar la fecha, h, m, s, ms de la base de datos: 2026-12-17 17:50:37.067137+00
SELECT
    NOW();

-- Seleccionar la fecha actual de la base de datos: 2026-12-17
SELECT
    CURRENT_DATE;

-- Seleccionar la hora, minutos, segundos y milesimas de segundos de la bd: 
SELECT
    CURRENT_TIME;

-- Seleccionar el usuario que esta usando la bd:
SELECT
    CURRENT_USER;

-- Extraer un dato de la fecha de una columna:
SELECT -- Cambiar NOW() por el nombre de la columna
    DATE_PART('hours', NOW()) AS "hours",
    DATE_PART('minutes', NOW()) AS "minutes",
    DATE_PART('seconds', NOW()) AS "seconds",
    DATE_PART('days', NOW()) AS "day",
    DATE_PART('months', NOW()) AS "month",
    DATE_PART('years', NOW()) AS "year";

-- Consultar fechas en columnas:
SELECT
    *
FROM
    employees
WHERE
    hire_date > date ('1998-02-05')
ORDER BY
    hire_date DESC;

-- Funciones agregadas en fechas:
SELECT
    MIN(hire_date) AS "Primer_Empleado",
    MAX(hire_date) AS "Empleado_Reciente"
FROM
    employees;

-- Between en fechas
SELECT
    *
FROM
    employees
WHERE
    hire_date BETWEEN '1999-01-01' AND '2000-01-01'
ORDER BY
    hire_date DESC;

-- Intervals:
SELECT
    MAX(hire_date),
    MAX(hire_date) + INTERVAL '1 days' AS days,
    MAX(hire_date) + INTERVAL '1 month' AS months,
    MAX(hire_date) + INTERVAL '1 year' AS years,
    MAX(hire_date) + INTERVAL '1.1 year' AS "year+month"
FROM
    employees;

-- Mezclar intervalos:
SELECT
    MAX(hire_date) + INTERVAL '1.1 year' + INTERVAL '1 days' AS "year+month+day"
FROM
    employees;

-- Make Interval:
SELECT
    MAX(hire_date) + MAKE_INTERVAL(YEARS := 23),
    MAKE_INTERVAL(
        YEARS := DATE_PART('year', NOW())::INTEGER -- Se debe castear el valor para que sea numerico
    )
FROM
    employees;

-- Extraer datos mediante EXTRACT:
SELECT
    hire_date,
    MAKE_INTERVAL( -- Obtener los años trabajados de forma manual
        YEARS := 2026 - EXTRACT(
            YEARS
            FROM
                hire_date
        )::INTEGER
    ) AS "manual",
    MAKE_INTERVAL( -- Obtener los años trabajados de forma dinamica
        YEARS := DATE_PART(
            'years',
            CURRENT_DATE
        )::INTEGER - EXTRACT(
            YEARS
            FROM
                hire_date
        )::INTEGER
    ) AS "computed"
FROM
    employees
ORDER BY
    hire_date ASC;

-- Tarea: Actualizar el hire_date sumandole el año actual
SELECT
    hire_date,
    hire_date + INTERVAL '26 years'
FROM
    employees;

UPDATE employees
SET
    hire_date = hire_date + INTERVAL '26 years';

-- Case, When, Then, End en consultas de fechas
SELECT
    first_name,
    last_name,
    hire_date,
    CASE
        WHEN hire_date > NOW() - INTERVAL '1 year' THEN '1 año o menos'
        WHEN hire_date > NOW() - INTERVAL '3 year' THEN '1 a 3 años'
        WHEN hire_date > NOW() - INTERVAL '6 year' THEN '3 a 6 años'
        ELSE 'Mas de 6 años'
    END AS rango_antiguedad
FROM
    employees;