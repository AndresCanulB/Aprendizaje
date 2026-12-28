UPDATE users
SET
    first_name = SUBSTRING(name, 0, POSITION(' ' IN name)),
    last_name = SUBSTRING(name, POSITION(' ' IN name) + 1, LENGTH(name));

SELECT
    *
FROM
    users