-- El UNION permite unir dos o mas consultas
-- Deben tener el mismo numero y tipo de columnas
-- Se puede usar para generar reportes
SELECT
    code,
    name,
    '123'
FROM
    continent
WHERE
    code IN (3, 5)
UNION
SELECT
    code,
    name,
    'otra cosa'
FROM
    continent
WHERE
    name LIKE '%America%'
ORDER BY
    name ASC;

-- MALA PRACTICA: Utilizar WHERE para combinar tablas
SELECT
    a.name AS country,
    b.name AS continent
FROM
    country a,
    continent b
WHERE -- NO USAR para unir tablas
    a.continent = b.code
ORDER BY
    a.name ASC;

-----------------------------------------------------
-- Inner Join: Obtiene los resultados que comparten las tablas
SELECT
    cr.name AS "country",
    co.name AS "continent"
FROM
    country cr
    INNER JOIN continent co ON co.code = cr.continent
ORDER BY
    "country" ASC;

-- Solucionar la ennumeracion de secuencia
ALTER SEQUENCE "continent_code_seq" RESTART
WITH
    9;

-- Full outer join: Obtiene todos los resultados de todas las tablas incluyendos nulos
SELECT
    cr.name AS "country",
    cr.continent AS "code",
    co.name AS "continent"
FROM
    country cr
    FULL OUTER JOIN continent co ON cr.continent = co.code
ORDER BY
    "country" DESC;

-- Right join con exclusion: Excluye todos los registros de la primera tabla
SELECT
    cr.name AS "country",
    cr.continent AS "code",
    co.name AS "continent"
FROM
    country cr
    RIGHT JOIN continent co ON cr.continent = co.code
WHERE
    cr.continent IS NULL
ORDER BY
    "country" DESC;

-- Funciones de agregacion + uniones
SELECT
    COUNT(*) AS "paises",
    co.name AS "continente"
FROM
    country cr
    INNER JOIN continent co ON co.code = cr.continent
GROUP BY
    co.name
ORDER BY
    "paises" ASC;

-- Unir joins mediante union
(
    SELECT
        COUNT(*) AS "paises",
        b.name AS "continente"
    FROM
        country a
        INNER JOIN continent b ON a.continent = b.code
    GROUP BY
        b.name
)
UNION
(
    SELECT
        0 AS "paises",
        b.name
    FROM
        country a
        RIGHT JOIN continent b ON a.continent = b.code
    WHERE
        a.continent IS NULL
    GROUP BY
        b.name
)
ORDER BY -- Añadir el ORDER BY al nivel del UNION
    "paises";

-- Tarea: Inner Join
-- Case: Para modificar datos de registros que cumplan ciertos criterios
-- Mi solucion:
SELECT
    COUNT(*) AS "Total",
    CASE
        WHEN co.name LIKE '%America%' THEN 'America'
        WHEN co.name LIKE '%Asia%' THEN 'Asia'
        ELSE co.name
    END AS "Continent"
FROM
    country cr
    INNER JOIN continent co ON co.code = cr.continent
GROUP BY
    "Continent"
ORDER BY
    "Total" ASC;

-- Solucion del profesor:
(
    SELECT
        COUNT(*) AS Total,
        b.name
    FROM
        country a
        INNER JOIN continent b ON a.continent = b.code
    WHERE
        b.name NOT LIKE '%America%'
    GROUP BY
        b.name
)
UNION
(
    SELECT
        COUNT(*) AS total,
        'America' -- Esto no es una columna, pasaria a estar dentro de los registros
    FROM
        country a
        INNER JOIN continent b ON a.continent = b.code
    WHERE
        b."name" LIKE '%America%'
)
ORDER BY
    total ASC;

-- Tarea pais con mas ciudades
SELECT
    COUNT(*) AS "cities",
    cr.name AS "country"
FROM
    city ci
    INNER JOIN country cr ON cr.code = ci.countrycode
GROUP BY
    "country"
ORDER BY
    "cities" DESC
LIMIT -- El LIMIT establece la cantidad de registros a mostrar
    1;

-- ¿Quiero saber los idiomas oficiales que se hablan por continente?
SELECT
    *
FROM
    countrylanguage
WHERE
    isofficial = TRUE;

SELECT
    *
FROM
    country;

SELECT
    *
FROM
    continent;

SELECT DISTINCT
    a."language",
    c."name" AS continent
FROM
    countrylanguage a
    INNER JOIN country b ON a.countrycode = b.code
    INNER JOIN continent c ON b.continent = c.code
WHERE
    a.isofficial = TRUE;

-- ¿Cuantos idiomas oficiales se hablan por continente?
SELECT
    COUNT(*),
    continent
FROM
    (
        SELECT DISTINCT
            a."language",
            c."name" AS continent
        FROM
            countrylanguage a
            INNER JOIN country b ON a.countrycode = b.code
            INNER JOIN continent c ON b.continent = c.code
        WHERE
            a.isofficial = TRUE
    ) AS totales
GROUP BY
    continent;

-- Resolver los mismos ejercicios añadiendo la relacion con language
-- 1. Saber los idiomas oficiales que se hablan por continente
SELECT
    l.name,
    co.name AS "continent"
FROM
    countrylanguage cl
    INNER JOIN language l ON l.code = cl.languagecode
    INNER JOIN country cr ON cl.countrycode = cr.code
    INNER JOIN continent co ON cr.continent = co.code
WHERE
    cl.isofficial = TRUE;

-- 2. Idiomas oficiales que se hablan por continente
SELECT
    COUNT(*) AS "idiomas",
    "continente"
FROM
    (
        SELECT
            l.name AS "idiomas",
            co.name AS "continente"
        FROM
            countrylanguage cl
            INNER JOIN language l ON l.code = cl.languagecode
            INNER JOIN country cr ON cl.countrycode = cr.code
            INNER JOIN continent co ON cr.continent = co.code
        WHERE
            cl.isofficial = TRUE
    ) AS totales
GROUP BY
    "continente"
ORDER BY
    "idiomas" DESC;

-- ¿Cuál es el idioma (y código del idioma) oficial más hablado por diferentes países en Europa?
SELECT
    l.name AS "Idioma",
    l.code AS "Codigo",
    COUNT(l.code) AS "Total"
FROM
    country cr
    INNER JOIN continent co ON co.code = cr.continent
    INNER JOIN countrylanguage cl ON cl.countrycode = cr.code
    INNER JOIN language l ON cl.languagecode = l.code
WHERE
    co.name LIKE '%Europe%'
    AND cl.isofficial IS TRUE
GROUP BY
    "Idioma",
    "Codigo"
ORDER BY
    "Total" DESC
LIMIT
    1;

-- Listado de todos los países cuyo idioma oficial es el más hablado de Europa
-- (no hacer subquery, tomar el código anterior)
SELECT
    *
FROM
    country cr
    INNER JOIN continent co ON co.code = cr.continent
    INNER JOIN countrylanguage cl ON cl.countrycode = cr.code
    INNER JOIN language l ON cl.languagecode = l.code
WHERE
    co.name LIKE '%Europe%'
    AND cl.isofficial IS TRUE
    AND l.code = 135;
