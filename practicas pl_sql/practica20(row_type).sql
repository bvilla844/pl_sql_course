SET SERVEROUTPUT ON
DECLARE
    empleado EMPLOYEES%ROWTYPE;
BEGIN
    SELECT
        * INTO empleado
    FROM
        employees
    WHERE
        employee_id = 100;
    DBMS_OUTPUT.PUT_LINE(empleado.salary);
    DBMS_OUTPUT.PUT_LINE(empleado.first_name);
END;