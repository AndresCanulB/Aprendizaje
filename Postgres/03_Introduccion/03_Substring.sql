SELECT
    name,
    SUBSTRING(name, 0, 5) AS "Substring", -- Crea un string en base al recorte de otro string
    POSITION(' ' IN name) AS "Position", -- Averigua la posicion de la letra en la variable
    SUBSTRING(name, 0, POSITION(' ' IN name)) AS "First_name",
    SUBSTRING(name, POSITION(' ' IN name) + 1, LENGTH(name)) AS "Last_name",
    TRIM(
        SUBSTRING(name, POSITION(' ' IN name), LENGTH(name))
    ) AS "Trim" -- Cuidado al usar porque trim añade mas procesamiento
FROM
    users
