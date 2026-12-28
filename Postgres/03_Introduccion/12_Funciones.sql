-- Creacion de la funcion
CREATE OR REPLACE FUNCTION sayHello (user_name VARCHAR) RETURNS VARCHAR AS $$
BEGIN
RETURN 'Hola ' || user_name;
END;
$$ LANGUAGE plpgsql;

-- Llamar a la funcion
SELECT
    sayHello ();

-- Llamar a la funcion por la cantidad de datos de una columna
SELECT
    sayHello (),
    comments.*
FROM
    comments;

-- Llamar a la funcion con registros dentro de los parametros
SELECT
    sayHello (u.username)
FROM
    users u;

------------------------------------------------------------------
CREATE OR REPLACE FUNCTION comment_replies (id INTEGER) RETURNS JSON AS $$
DECLARE result json;

BEGIN
    SELECT    
        JSON_AGG( 
            JSON_BUILD_OBJECT(
                'user',
                co.user_id,
                'comment',
                co.content
            )
        ) INTO result
    FROM
        comments co
    WHERE
        comment_parent_id = id;
    
    RETURN result;
END;
$$ LANGUAGE plpgsql;

-- Testear la funcion comment_replies
SELECT
    comment_replies (4);

-- Solucion simplificada de la tarea
SELECT
    co.*,
    comment_replies (co.comment_id) AS "replies"
FROM
    comments co
WHERE
    co.comment_parent_id IS NULL;