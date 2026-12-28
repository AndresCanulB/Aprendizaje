-- DROP TABLE language;
-- DROP SEQUENCE language_code_seq;
-- Tarea con countryLanguage
-- Crear la tabla de language
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS language_code_seq;

-- Table Definition
CREATE TABLE "public"."language" (
    "code" int4 NOT NULL DEFAULT NEXTVAL(
        'language_code_seq'::regclass
    ),
    "name" TEXT NOT NULL,
    PRIMARY KEY ("code")
);

-- Crear una columna en countrylanguage
ALTER TABLE countrylanguage
ADD COLUMN languagecode VARCHAR(3);

-- Insertar los registros en la tabla language
INSERT INTO
    language (name)
SELECT DISTINCT
    (language)
FROM
    countrylanguage;

-- Empezar con el select para confirmar lo que vamos a actualizar
SELECT
    cl.countrycode,
    cl.language,
    (
        SELECT
            "name"
        FROM
            language l
        WHERE
            l.name = cl.language
    ),
    cl.languagecode,
    (
        SELECT
            "code"
        FROM
            language l
        WHERE
            l.name = cl.language
    )
FROM
    countrylanguage cl;

-- Actualizar todos los registros
UPDATE countrylanguage cl
SET
    languagecode = (
        SELECT
            "code"
        FROM
            language l
        WHERE
            l.name = cl.language
    );

-- Cambiar tipo de dato en countrylanguage - languagecode por int4
ALTER TABLE countrylanguage
ALTER COLUMN languagecode type int4 USING languagecode::INTEGER;

-- Crear el foreign key y constraints de no nulo el language_code
ALTER TABLE countrylanguage
ADD CONSTRAINT "fk_countrylanguage_language" FOREIGN KEY (languagecode) REFERENCES language (code);

ALTER TABLE countrylanguage
ALTER COLUMN languagecode
SET NOT NULL;