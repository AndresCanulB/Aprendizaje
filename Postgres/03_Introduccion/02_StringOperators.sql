SELECT
    id,
    UPPER(name) AS Upper_name,
    LOWER(name) AS Lower_name,
    LENGTH(name) AS LENGHT,
    (20 * 2) AS Constante,
    CONCAT('*', id, '-', name, '*') AS Concatenacion,
    '*' || id || '-' || name || '*' AS Barcode,
    name
FROM
    users