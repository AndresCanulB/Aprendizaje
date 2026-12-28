-- Funciones
SELECT -- Buscar el valor mas grande
    GREATEST(1, 2, 30, 5);

SELECT -- Buscar el valor que no sea null
    COALESCE(
        NULL,
        'Hola Mundo',
        NULL
    );

-- Crear una funcion personalizada
CREATE OR REPLACE FUNCTION greet_employee (
    employee_name VARCHAR -- Parametros
) RETURNS VARCHAR AS $$ -- Comienzo del scope
-- DECLARE: Declaracion de variables

BEGIN -- Comienzo de la logica
    RETURN 'Hola ' || employee_name;

END -- Fin de la logica
$$
-- Terminamos declarando el lenguaje
LANGUAGE plpgsql;

-- Llamamos a la funcion
SELECT
    greet_employee ('Azur');

-- Llamando la funcion con datos de una tabla
SELECT
    first_name,
    greet_employee (first_name)
FROM
    employees;

-- Determinar un posible aumento
SELECT
    employee_id,
    first_name,
    salary,
    max_salary,
    max_salary - salary AS possible_raise
FROM
    employees
    INNER JOIN jobs ON jobs.job_id = employees.job_id;

-- Determinar un posible aumento con funciones
CREATE OR REPLACE FUNCTION max_raise (empl_id INT) RETURNS NUMERIC(8, 2) AS $$
DECLARE
    -- salary NUMERIC(8,2);
    -- max_salary NUMERIC(8,2);
    possible_raise NUMERIC(8,2);
BEGIN
    SELECT
        max_salary - salary INTO possible_raise
    FROM
        employees
        INNER JOIN jobs ON jobs.job_id = employees.job_id
        WHERE employee_id = empl_id;

    RETURN possible_raise;
END;
$$ LANGUAGE plpgsql;

-- Llamar a la funcion
SELECT
    max_raise (206);

-- Determinar un posible aumento facilmente
SELECT
    employee_id,
    first_name,
    max_raise (employee_id)
FROM
    employees;

-- Hacer el procedimiento paso a paso
CREATE OR REPLACE FUNCTION max_raise_2 (empl_id INT) RETURNS NUMERIC(8, 2) AS $$
DECLARE
    employee_job_id int;
    current_salary NUMERIC(8,2);

    job_max_salary NUMERIC(8,2);
    possible_raise NUMERIC(8,2);
BEGIN
    -- Tomar el puesto de trabajo y el salario
    select
        job_id, salary
        into employee_job_id, current_salary -- Solo hay un solo into, se agregan los valores asi
    from employees where employee_id = empl_id;

    -- Tomar el max salary, acorde a su job
    SELECT max_salary into job_max_salary from jobs where job_id = employee_job_id;

    -- Calculos
    possible_raise = job_max_salary - current_salary;

    -- Se pueden agregar condicionales con esta sintaxis:
    IF ( possible_raise < 0 ) THEN
        -- Se pueden agregar excepciones
        RAISE EXCEPTION 'Persona con salario mayor max_salary: %', empl_id; -- Se sustituye el valor con el %
        -- possible_raise = 0;
    END IF;

    return possible_raise;
END;
$$ LANGUAGE plpgsql;

-- Utilizar rowtypes para cambiar las variables en las declaraciones:
CREATE OR REPLACE FUNCTION max_raise_3 (empl_id INT) RETURNS NUMERIC(8, 2) AS $$
DECLARE
    selected_employee employees%rowtype;
    selected_job jobs%rowtype;

    possible_raise NUMERIC(8,2);
BEGIN
    -- Tomar el puesto de trabajo y el salario
    select * from employees into selected_employee
    where employee_id = empl_id;

    -- Tomar el max salary, acorde a su job
    select * from jobs into selected_job
    where job_id = selected_employee.job_id;

    -- Calculos
    possible_raise = selected_job.max_salary - selected_employee.salary;

    -- Se pueden agregar condicionales con esta sintaxis:
    IF ( possible_raise < 0 ) THEN
        -- Se pueden agregar excepciones
        RAISE EXCEPTION 'Persona con salario mayor max_salary: id:%, %', selected_employee.employee_id, selected_employee.first_name; -- Se sustituye el valor con el %
        -- possible_raise = 0;
    END IF;

    return possible_raise;
END;
$$ LANGUAGE plpgsql;