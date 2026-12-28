CREATE TABLE users (name VARCHAR(10) UNIQUE);

-- En Postgres VALUES se deben usar comillas sencillas ''
INSERT INTO
    users (name)
VALUES
    ('Pepito'),
    ('Sebas'),
    ('Juan'),
    ('Mariana'),
    ('Alfonso'),
    ('Alvaro');

-- Usar Begin y Commit o Rollback para DDL como buena practica
BEGIN;

UPDATE users
SET
    name = 'Eduardo'
WHERE
    name = 'Alberto';

COMMIT;

-- All
SELECT
    *
FROM
    users
LIMIT
    2
OFFSET
    2;

-- Where
SELECT
    *
FROM
    users
WHERE
    name = 'Pepe';

-- El LIKE es como usar expresiones regulares
-- El LIKE no usa indices y pueden ser lentas
SELECT
    *
FROM
    users
WHERE
    -- Debe contener a en la palabra
    name LIKE '%a%';

-- Delete
DELETE FROM users
WHERE
    -- Debe empezar con A y % es para buscar lo que sigue despues
    name LIKE 'A%';

-- Borrar tabala con Drop
DROP TABLE users;

-- Eliminar todos los datos de una tabla
TRUNCATE TABLE users;