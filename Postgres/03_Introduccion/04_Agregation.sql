-- Cuando se trabaja con funciones de agregacion se debe usar Group By siempre
-- Agregate functions: Count, Sum, Max, Min, Group By, Having, Order By
-- Filtrado: Like, In, Is Null, Is Not Null, Where, And, Or, Between
-- Ordenar
SELECT
    first_name,
    last_name,
    followers
FROM
    users
WHERE
    -- followers >= 4600 AND followers <= 4700
    followers BETWEEN 4600 AND 4700
ORDER BY
    followers ASC;

-- Funciones agregadas
SELECT
    COUNT(*) AS 'Total_users',
    MIN(followers) AS 'Min_followers',
    MAX(followers) AS 'Max_followers',
    AVG(followers) AS "Avg_followers",
    ROUND(AVG(followers)) AS "AvgRound_followers",
    SUM(followers) / COUNT(*) AS "Manual_avg"
FROM
    users;

-- Agrupar
SELECT
    COUNT(*),
    followers
FROM
    users
WHERE
    followers = 4
    OR followers = 4999
GROUP BY
    followers
ORDER BY
    followers DESC;

-- Having
SELECT
    COUNT(*),
    country
FROM
    users
GROUP BY
    country
HAVING
    COUNT(*) > 5
ORDER BY
    COUNT(*) DESC;

-- Distinc
SELECT DISTINCT -- Evitar duplicados
    country
FROM
    users;

-- Tarea: Extraer dominios de correos
SELECT
    COUNT(*) AS "total",
    SUBSTRING(email, POSITION('@' IN email) + 1, LENGTH(email)) AS "domain"
FROM
    users
GROUP BY
    "domain"
HAVING
    COUNT(*) > 1
ORDER BY
    "domain" ASC;

-- Subquery
SELECT
    domain,
    total
FROM
    (
        SELECT
            COUNT(*) AS "total",
            SUBSTRING(email, POSITION('@' IN email) + 1) AS "domain",
            'Azur' AS "name",
            37 AS "age"
        FROM
            users
        GROUP BY
            "domain"
        HAVING
            COUNT(*) > 1
        ORDER BY
            "domain" ASC
    ) AS email_domains;