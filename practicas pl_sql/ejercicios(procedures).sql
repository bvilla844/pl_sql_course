/*
Crear un procedimiento llamado “visualizar” que visualice el nombre y
salario de todos los empleados.
*/
CREATE OR REPLACE PROCEDURE visualizar
IS
BEGIN
    FOR EMPL IN (SELECT FIRST_NAME, LAST_NAME FROM EMPLOYEES) LOOP
        DBMS_OUTPUT.PUT_LINE(EMPL.FIRST_NAME || ' ' || EMPL.LAST_NAME);
    END LOOP;
END;
/
BEGIN
    visualizar;
END;
/
/*
Modificar el programa anterior para incluir un parámetro que pase el
número de departamento para que visualice solo los empleados de ese
departamento
*/
CREATE OR REPLACE PROCEDURE visualizar_by_dept(
    ID_DEPT DEPARTMENTS.DEPARTMENT_ID%TYPE    
)
IS
BEGIN
    FOR EMPL IN (SELECT FIRST_NAME, LAST_NAME FROM EMPLOYEES WHERE EMPLOYEES.DEPARTMENT_ID = ID_DEPT) LOOP
        DBMS_OUTPUT.PUT_LINE(EMPL.FIRST_NAME || ' ' || EMPL.LAST_NAME);
    END LOOP;
END;
/
BEGIN
    visualizar_by_dept(90);
END;
/
/*
Crear un bloque por el cual se de formato a un número de cuenta
suministrado por completo, por ejmplo: 11111111111111111111
• Formateado a: 1111-1111-11-1111111111
• Debemos usar un parámetro de tipo IN-OUT
*/
CREATE OR REPLACE PROCEDURE formatting(
    CON_NUMBER IN OUT VARCHAR2
)
IS
BEGIN
    CON_NUMBER :=
              SUBSTR(CON_NUMBER, 1, 4) || '-' ||
              SUBSTR(CON_NUMBER, 5, 4) || '-' ||
              SUBSTR(CON_NUMBER, 9, 4) || '-' ||
              SUBSTR(CON_NUMBER, 13, 4);
END;
/
DECLARE
    NUMERO VARCHAR2(25) := '11111111111111111111';
BEGIN
    formatting(NUMERO);
    DBMS_OUTPUT.PUT_LINE(NUMERO);
END;
/






