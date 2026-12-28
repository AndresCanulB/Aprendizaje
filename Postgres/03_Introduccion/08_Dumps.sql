DROP TABLE city;

DROP TABLE countrylanguage;

DROP TABLE country;

-- Se puede mezclar el insert con un select
INSERT INTO
    continent (name)
SELECT DISTINCT
    (continent)
FROM
    country
ORDER BY
    continent ASC;

-- Creacion de una nueva tabla temporal para volcado de datos
CREATE TABLE "public"."country_backup" (
    "code" bpchar (3) NOT NULL,
    "name" TEXT NOT NULL,
    "continent" TEXT NOT NULL,
    "region" TEXT NOT NULL,
    "surfacearea" float4 NOT NULL,
    "indepyear" int2,
    "population" int4 NOT NULL,
    "lifeexpectancy" float4,
    "gnp" NUMERIC(10, 2),
    "gnpold" NUMERIC(10, 2),
    "localname" TEXT NOT NULL,
    "governmentform" TEXT NOT NULL,
    "headofstate" TEXT,
    "capital" int4,
    "code2" bpchar (2) NOT NULL,
    PRIMARY KEY ("code")
);

ALTER TABLE "public"."country_backup"
ADD CONSTRAINT "country_continent_check" CHECK (
    (
        (
            continent = 'Asia'::TEXT
        )
        OR (
            continent = 'South America'::TEXT
        )
        OR (
            continent = 'North America'::TEXT
        )
        OR (
            continent = 'Oceania'::TEXT
        )
        OR (
            continent = 'Antarctica'::TEXT
        )
        OR (
            continent = 'Africa'::TEXT
        )
        OR (
            continent = 'Europe'::TEXT
        )
        OR (
            continent = 'Central America'::TEXT
        )
    )
);

ALTER TABLE "public"."country_backup"
ADD CONSTRAINT "country_surfacearea_check" CHECK (
    (
        surfacearea >= (0)::DOUBLE PRECISION
    )
);

-- Volcado de datos a tabla temporal
INSERT INTO -- Es posible no declarar los atributos de la tabla
    country_backup
SELECT
    *
FROM
    country;

ALTER TABLE country
DROP CONSTRAINT "country_continent_check";

-- Convertir atributos en foreign keys mediante subqueries
SELECT -- Este subquery se parece a un inner join
    t.name,
    t.continent,
    (
        SELECT
            "code"
        FROM
            continent c
        WHERE
            c.name = t.continent
    )
FROM
    country t;

-- Se puede actualizar campos mediante subqueries
UPDATE country t
SET
    continent = (
        SELECT
            "code"
        FROM
            continent c
        WHERE
            c.name = t.continent
    );

-- Modificar el tipo de dato de una columna de una tabla
ALTER TABLE country
ALTER COLUMN continent type int4 USING continent::INTEGER;