-- Los indices hacen que las consultas sean mas rapidas
CREATE UNIQUE INDEX "unique_country_name" ON country (name);

SELECT
    *
FROM
    country
WHERE
    continent = 'Africa';

CREATE INDEX "country_continent" ON country (continent);

SELECT
    *
FROM
    city
WHERE
    name = 'Jinzhou'
    AND countrycode = 'CHN'
    AND district = 'Liaoning';

CREATE UNIQUE INDEX "unique_name_countrycode_district" ON city (
    name,
    countrycode,
    district
);

CREATE INDEX "district_index" ON city (district)