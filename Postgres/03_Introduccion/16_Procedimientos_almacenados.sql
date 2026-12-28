-- Comienzo de la logica de la funcion
SELECT
    country_id,
    country_name,
    region_name
FROM
    countries
    INNER JOIN regions ON countries.region_id = regions.region_id;

-- Funcion que regresa una tabla
CREATE OR REPLACE FUNCTION country_region () RETURNS TABLE (
    id CHARACTER(2),
    name VARCHAR(40),
    region VARCHAR(25)
) AS $$

BEGIN
    RETURN query
        select country_id, country_name, region_name from countries
            inner join regions on countries.region_id = regions.region_id;
end;

$$ LANGUAGE plpgsql;

SELECT
    *
FROM
    country_region ();

-- Creacion de un procedimiento almacenado, insertar region
CREATE OR REPLACE PROCEDURE insert_region_proc (INT, VARCHAR) AS $$
BEGIN
    insert into regions( region_id, region_name )
    values( $1, $2 );

    RAISE notice 'Variable 1: %, %', $1, $2;

    -- ROLLBACK; -- Se puede implementar el rollback para revertir los cambios
    COMMIT;
END;
$$ LANGUAGE plpgsql;

-- El procedimiento almacenado se llama con CALL
CALL insert_region_proc (
    5,
    'Central America'
);

-- Testear resultados
SELECT
    *
FROM
    regions;

-- Logica del procedimiento de aumento salarial
SELECT
    current_date AS "date",
    salary,
    max_raise (employee_id),
    max_raise (employee_id) * 0.05 AS amount, -- 1/100
    -- salary + (max_raise (employee_id) * 0.01)
    5 AS percentage
FROM
    employees;

-- Creacion del procedimiento almacenado de aumento salarial
CREATE OR REPLACE PROCEDURE controlled_raise (percentage NUMERIC) AS $$
DECLARE
    real_percentage NUMERIC(8,2);
    total_employees int;

BEGIN
    real_percentage = percentage / 100; -- 5% = 0.05;

    -- Mantener el historico
    insert into raise_history( date, employee_id, base_salary, amount, percentage )
    select
        CURRENT_DATE as "date",
        employee_id,
        salary,
        max_raise( employee_id ) * real_percentage as amount,
        percentage
    from employees;

    -- Impactar la tabla de empleados
    update employees
        set salary = (max_raise( employee_id ) * real_percentage) + salary;

    COMMIT;

    select count(*) into total_employees from employees;

    raise notice 'Afectados % empleados', total_employees;
END;
$$ LANGUAGE plpgsql;

CALL controlled_raise (1);

SELECT
    *
FROM
    employees;

SELECT
    *
FROM
    raise_history;

SELECT
    24000.00 * 0.01,
    max_raise (100);