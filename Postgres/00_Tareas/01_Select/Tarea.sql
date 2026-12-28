-- 1. Ver todos los registros
SELECT
    *
FROM
    users;

-- 2. Ver el registro cuyo id sea igual a 10
SELECT
    (id, name)
FROM
    users
WHERE
    id = 10;

-- 3. Quiero todos los registros que cuyo primer nombre sea Jim (engañosa)
SELECT
    *
FROM
    users
WHERE
    name LIKE 'Jim %';

-- 4. Todos los registros cuyo segundo nombre es Alexander
SELECT
    *
FROM
    users
WHERE
    name LIKE '% Alexander';

-- 5. Cambiar el nombre del registro con id = 1, por tu nombre Ej:'Fernando Herrera'
UPDATE users
SET
    name = 'Azur Ocean'
WHERE
    id = 1;

-- 6. Borrar el último registro de la tabla
-- Solucion del profe:
DELETE FROM users
WHERE
    id = (
        SELECT
            (MAX(id))
        FROM
            users
    );

-- Mi solucion:
DELETE FROM users
WHERE
    id = (
        SELECT
            (id)
        FROM
            users
        ORDER BY
            id DESC
        LIMIT
            1
    );