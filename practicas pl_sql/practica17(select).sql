SET SERVEROUTPUT ON
DECLARE
    salario NUMBER;
    nombre EMPLOYEES.FIRST_NAME%TYPE;
BEGIN
    SELECT
        salary, first_name INTO salario, nombre
    FROM
        employees
    WHERE
        employee_id = 100;
    DBMS_OUTPUT.PUT_LINE(salario);
    DBMS_OUTPUT.PUT_LINE(nombre);
END;