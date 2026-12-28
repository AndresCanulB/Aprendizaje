-- Agrupar por un campo de fecha determinada
SELECT
    DATE_TRUNC('year', created_at) AS "Years",
    created_at
FROM
    posts
ORDER BY
    created_at DESC;

-- Contar cantidad de posts por año
SELECT
    DATE_TRUNC('year', created_at) AS "Year",
    COUNT(*) AS "Posts"
FROM
    posts
GROUP BY
    "Year"
ORDER BY
    "Year" DESC;

-- Contar cantidad de posts y claps por semana
SELECT
    DATE_TRUNC(
        'week',
        p.created_at
    ) AS "Week",
    COUNT(
        DISTINCT (cl.post_id)
    ) AS "Posts",
    SUM(cl.counter) AS "Claps"
FROM
    posts p
    INNER JOIN claps cl ON cl.post_id = p.post_id
GROUP BY
    "Week"
ORDER BY
    "Week" DESC;

-- Crear una vista
-- No usar create or replace porque cuesta modificar vistas, mejor usar un drop antes del create
CREATE VIEW posts_per_week AS
SELECT
    DATE_TRUNC(
        'week',
        p.created_at
    ) AS "Week",
    COUNT(
        DISTINCT (cl.post_id)
    ) AS "Posts",
    SUM(cl.counter) AS "Claps"
FROM
    posts p
    INNER JOIN claps cl ON cl.post_id = p.post_id
GROUP BY
    "Week"
ORDER BY
    "Week" DESC;

-- Llamar a la vista
SELECT
    *
FROM
    posts_per_week;

-- Vista normal: Le agrega un alias a una consulta para poder llamarla
-- Vista materializada: Guarda la consulta en memoria para poder visualizarla despues
-- Advertencia: La vista materializada no tiene los datos actualizados porque no llama directamente a las tablas
-- Crear una vista materializada:
CREATE MATERIALIZED VIEW posts_per_week_mat AS
SELECT
    DATE_TRUNC(
        'week',
        p.created_at
    ) AS "Week",
    COUNT(
        DISTINCT (cl.post_id)
    ) AS "Posts",
    SUM(cl.counter) AS "Claps"
FROM
    posts p
    INNER JOIN claps cl ON cl.post_id = p.post_id
GROUP BY
    "Week"
ORDER BY
    "Week" DESC;

-- Comparacion de velocidad: La Vista materializada es mas rapida
SELECT
    *
FROM
    posts_per_week;

SELECT
    *
FROM
    posts_per_week_mat;

-- Actualizar los datos de una vista materializada en memoria
REFRESH MATERIALIZED VIEW posts_per_week_mat;

-- Cambiar nombre de la vista normal
ALTER VIEW posts_per_week
RENAME TO posts_per_week_view;

-- Cambiar nombre de la vista materializada
ALTER MATERIALIZED VIEW posts_per_week_mat
RENAME TO posts_per_week_mv;

-- CTE: Common table expresions
-- Sirven para agregar mas filtros a las consultas o vistas complejas creadas
WITH
    posts_week_2024 AS ( -- Se agrega la vista o consulta principal dentro del parentesis
        SELECT
            DATE_TRUNC(
                'week',
                p.created_at
            ) AS "Week",
            COUNT(
                DISTINCT (cl.post_id)
            ) AS "Posts",
            SUM(cl.counter) AS "Claps"
        FROM
            posts p
            INNER JOIN claps cl ON cl.post_id = p.post_id
        GROUP BY
            "Week"
        ORDER BY
            "Week" DESC
    ) -- Despues de los parentesis agregar los filtros que se necesitan
SELECT
    *
FROM
    posts_week_2024
WHERE
    "Week" BETWEEN '2024-01-01' AND '2024-12-31'
    AND "Claps" >= 600;

-- Multiples CTEs
WITH
    claps_per_post AS (
        SELECT -- Todos los claps que se han hecho por post
            post_id,
            SUM(counter)
        FROM
            claps
        GROUP BY
            post_id
    ), -- Se agregan mas consultas principales por coma y ()
    posts_from_2023 AS (
        SELECT -- Todos los posts del 2023
            *
        FROM
            posts
        WHERE
            created_at BETWEEN '2023-01-01' AND '2023-12-31'
    ) -- Al finalizar se pueden agregar condiciones a todas las consultas principales
SELECT -- Todos los claps de los posts de 2023
    *
FROM
    claps_per_post
WHERE
    claps_per_post.post_id IN ( -- Se pueden agregar joins y subqueries de las consultas principales
        SELECT
            post_id
        FROM
            posts_from_2023
    );

-- Querys recursivos: Se usa CTE para recorrer una estructura jerarquica
-- El with es comienzo del nombre de la tabla en memoria
-- Se especifican los campos que vamos a tener
WITH RECURSIVE
    countdown (val) AS (
        -- Inicializacion => El primer nivel, o valores iniciales
        SELECT
            5 AS val -- Se inicializa en el valor 5
        UNION
        -- Condicion recursiva (Query recursivo)
        SELECT
            val - 1 -- Calculo para llegar al caso base
        FROM
            countdown
        WHERE
            val > 1 -- Caso base
    )
    -- Consulta de los campos del query responsivo
SELECT
    *
FROM
    countdown;

-- Tarea: Query recursivo, el valor se inicializa en 1 hasta 10
WITH RECURSIVE
    counter (val) AS (
        SELECT
            1 AS val
        UNION
        SELECT
            val + 1
        FROM
            counter
        WHERE
            val < 10
    )
SELECT
    *
FROM
    counter;

-- Tabla de multiplicar
WITH RECURSIVE
    multiplication_table (base, val, result) AS (
        -- Inicializacion
        VALUES
            (5, 1, 5)
        UNION
        -- Condicion recursiva
        SELECT
            5 AS base,
            val + 1,
            (val + 1) * base
        FROM
            multiplication_table
        WHERE
            val < 10 -- Caso base
    )
SELECT
    *
FROM
    multiplication_table;

-- Mismo resultado, diferente sintaxis
WITH RECURSIVE
    multiplication_table AS (
        -- Inicializacion
        SELECT
            5 AS base,
            1 AS val,
            5 AS result
        UNION
        -- Condicion recursiva
        SELECT
            5 AS base,
            val + 1,
            (val + 1) * base
        FROM
            multiplication_table
        WHERE
            val < 10 -- Caso base
    )
SELECT
    *
FROM
    multiplication_table;

-- CTE Recursivo - Estructura organizacional
WITH RECURSIVE
    bosses AS (
        -- Init
        SELECT
            id,
            name,
            reports_to
        FROM
            employees e
        WHERE
            id = 7
        UNION
        -- Recursive
        SELECT
            e.id,
            e.name,
            e.reports_to
        FROM
            employees e
            INNER JOIN bosses b ON b.id = e.reports_to
    )
SELECT
    *
FROM
    bosses;

-- CTE Recursivo - Estructura organizacional con limite de niveles de profuncidad
WITH RECURSIVE
    bosses AS (
        -- Init
        SELECT
            id,
            name,
            reports_to,
            1 AS depth
        FROM
            employees e
        WHERE
            id = 1
        UNION
        -- Recursive
        SELECT
            e.id,
            e.name,
            e.reports_to,
            depth + 1
        FROM
            employees e
            INNER JOIN bosses b ON b.id = e.reports_to
        WHERE
            depth < 4
    )
SELECT
    *
FROM
    bosses;

-- CTE Recursivo - Estructura organizacional con el nombre de la jefe a reportar
WITH RECURSIVE
    bosses AS (
        -- Init
        SELECT
            id,
            name,
            reports_to,
            ' '::TEXT AS "boss_name",
            1 AS depth
        FROM
            employees e
        WHERE
            id = 1
        UNION
        -- Recursive
        SELECT
            e.id,
            e.name,
            e.reports_to,
            b.name::TEXT AS "boss_name",
            depth + 1
        FROM
            employees e
            INNER JOIN bosses b ON b.id = e.reports_to
        WHERE
            depth < 10
    )
SELECT
    *
FROM
    bosses;

-- CTE Recursivo - Estructura organizacional - Junta directiva
WITH RECURSIVE
    bosses AS (
        -- Init
        SELECT
            id,
            name,
            reports_to,
            ' '::TEXT AS "boss_name",
            1 AS depth
        FROM
            employees e
        WHERE
            reports_to IS NULL
        UNION
        -- Recursive
        SELECT
            e.id,
            e.name,
            e.reports_to,
            b.name::TEXT AS "boss_name",
            depth + 1
        FROM
            employees e
            INNER JOIN bosses b ON b.id = e.reports_to
        WHERE
            depth < 2
    )
SELECT
    *
FROM
    bosses;

-- Doble inner join a la misma tabla
SELECT
    f.leader_id,
    l.name,
    f.follower_id,
    u.name
FROM
    followers f
    INNER JOIN "user" u ON u.id = f.follower_id
    INNER JOIN "user" l ON l.id = f.leader_id;

-- Buscar seguidores de forma jerarquica sin usar recursividad:
SELECT
    *
FROM
    followers
WHERE
    leader_id IN (
        SELECT
            follower_id
        FROM
            followers
        WHERE
            leader_id = 1
    );