-- Extension para encriptar datos
CREATE EXTENSION pgcrypto;

-- Aunque tengan la misma contraseña, el resultado de la encriptacion sera diferente
INSERT INTO
    "user" (username, password)
VALUES
    (
        'blaze',
        crypt (
            '123456',
            gen_salt ('bf')
        )
    );

-- Desencriptar la contraseña
SELECT
    *
FROM
    "user"
WHERE
    username = 'azur'
    AND password = crypt ('123456', password);

-- Procedimiento almacenado user_login
CREATE OR REPLACE PROCEDURE user_login (
    user_name VARCHAR,
    user_password VARCHAR
) AS $$

DECLARE
    was_found BOOLEAN;

BEGIN
    select count(*) into was_found from "user"
        where username = user_name and
        password = crypt( user_password , password);
    
    if ( was_found = false ) THEN
        INSERT INTO session_failed (username, "when") VALUES (user_name, now());
        COMMIT; -- Se aprueban los cambios antes del rollback automatico
        raise EXCEPTION 'Usuario y contraseña no son correctos'; -- En las excepciones se realiza rollback
    end IF;

    update "user" set last_login = now() where username = user_name;

    COMMIT;
    raise notice 'Usuario encontrado %', was_found;
END;
$$ LANGUAGE plpgsql;

-- Testear el procedimiento user_login
CALL user_login ('azur', '123456');


-- Crear un trigger:
CREATE OR REPLACE TRIGGER create_session_trigger
AFTER UPDATE ON "user" FOR EACH ROW WHEN ( -- When especifica condiciones para activar el trigger
    OLD.last_login IS DISTINCT FROM NEW.last_login
)
EXECUTE FUNCTION create_session_log ();

CREATE OR REPLACE FUNCTION create_session_log () RETURNS TRIGGER AS $$

BEGIN
	insert into "session" (user_id, last_login) values ( NEW.id, now() );
	
	return NEW;
END;
$$ LANGUAGE plpgsql;