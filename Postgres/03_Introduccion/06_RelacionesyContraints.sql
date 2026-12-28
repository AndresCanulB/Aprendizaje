SELECT
    *
FROM
    country
WHERE
    code = 'NLD';

DELETE FROM country
WHERE
    code2 = 'NA';

-- Añadir primary key a una tabla creada
ALTER TABLE country
ADD PRIMARY KEY (code);

-- Verificar que una columna cumpla con requerimientos especificos
ALTER TABLE country
ADD CHECK (surfacearea >= 0);

-- Check multiple
ALTER TABLE country
ADD CHECK (
    continent = 'Asia' -- En algunos editores SQL se escribe ('Asia'::text)
    OR continent = 'South America'
    OR continent = 'North America'
    OR continent = 'Central America'
    OR continent = 'Oceania'
    OR continent = 'Antarctica'
    OR continent = 'Africa'
    OR continent = 'Europe'
);

-- Eliminar un constraint
ALTER TABLE country
DROP CONSTRAINT country_continent_check;

-- Saber el nombre de los contraints de las tablas
SELECT
    conname
FROM
    pg_constraint -- Nombre de restriccion predeterminado de PG
WHERE
    conrelid = 'country'::regclass -- Nombre de la tabla en ''
    -- Filtra las restricciones CHECK
    AND contype = 'c';

-- Cambiar datos mediante Update
UPDATE country
SET
    continent = 'Central America'
WHERE
    region = 'Central America';

INSERT INTO
    country
VALUES
    (
        'AFG',
        'Afghanistan',
        'Asia',
        'Southern Asia',
        652860,
        1919,
        40000000,
        62,
        69000000,
        NULL,
        'Afghanistan',
        'Totalitarian',
        NULL,
        NULL,
        'AF'
    );

-- Relaciones
ALTER TABLE city
ADD CONSTRAINT "fk_country_code" FOREIGN KEY (countrycode) REFERENCES country (code);

ALTER TABLE countrylanguage
ADD CONSTRAINT "fk_country_code" FOREIGN KEY (countrycode) REFERENCES country (code);

-- Cascade:
-- Modifica o elimina en secuencia los registros de tablas relacionadas
DELETE FROM country
WHERE
    code = 'AFG';

SELECT
    *
FROM
    country
WHERE
    code = 'AFG';

SELECT
    *
FROM
    city
WHERE
    countrycode = 'AFG';

SELECT
    *
FROM
    countrylanguage
WHERE
    countrycode = 'AFG';