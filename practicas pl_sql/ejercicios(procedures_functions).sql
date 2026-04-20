/*
1. Crear una función que tenga como parámetro un número de
departamento y que devuelve la suma de los salarios de dicho
departamento. La imprimimos por pantalla.
• Si el departamento no existe debemos generar una excepción
con dicho mensaje
• Si el departamento existe, pero no hay empleados dentro,
también debemos generar una excepción para indicarlo
*/
CREATE OR REPLACE FUNCTION SUM_SALARY_DEPT (
    ID_DEPT DEPARTMENTS.DEPARTMENT_ID%TYPE
)
RETURN NUMBER
IS
    TOTAL_SUM_SALARY NUMBER;
    V_EXISTS NUMBER;
BEGIN
    -- VALIDAR SO EL DEPT EXISTE
    SELECT COUNT(*)
    INTO V_EXISTS
    FROM DEPARTMENTS
    WHERE DEPARTMENT_ID = ID_DEPT;

    IF V_EXISTS = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El departamento no existe');
    END IF;
    
    --CALCULAR LA SUMA
    SELECT SUM(SALARY) INTO total_sum_salary FROM EMPLOYEES WHERE EMPLOYEES.DEPARTMENT_ID = ID_DEPT;
    
    
     IF TOTAL_SUM_SALARY IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'El departamento no tiene empleados');
    END IF;
    
    RETURN total_sum_salary;
END;
/

DECLARE
    ID_DEPT NUMBER := 220;
    TOTAL NUMBER;
BEGIN
    TOTAL := SUM_SALARY_DEPT(ID_DEPT);
    DBMS_OUTPUT.PUT_LINE('Total salarios: ' || TOTAL);
END;

/*
2. Modificar el programa anterior para incluir un parámetro de tipo OUT por
el que vaya el número de empleados afectados por la query. Debe ser
visualizada en el programa que llama a la función. De esta forma vemos
que se puede usar este tipo de parámetros también en una función
*/
CREATE OR REPLACE FUNCTION SUM_SALARY_DEPT (
    ID_DEPT DEPARTMENTS.DEPARTMENT_ID%TYPE,
    n_empleados OUT NUMBER
)
RETURN NUMBER
IS
    TOTAL_SUM_SALARY NUMBER;
    V_EXISTS NUMBER;
BEGIN
    -- VALIDAR SO EL DEPT EXISTE
    SELECT COUNT(*)
    INTO V_EXISTS
    FROM DEPARTMENTS
    WHERE DEPARTMENT_ID = ID_DEPT;

    IF V_EXISTS = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El departamento no existe');
    END IF;
    
    --CALCULAR LA SUMA
    SELECT SUM(SALARY), count(*)
    INTO total_sum_salary, n_empleados
    FROM EMPLOYEES 
    WHERE EMPLOYEES.DEPARTMENT_ID = ID_DEPT;
    
    -- VALIDAR SI NO HAY EMPLEADOS
    IF n_empleados = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'El departamento no tiene empleados');
    END IF;
    
    RETURN total_sum_salary;
END;
/
DECLARE
    TOTAL NUMBER;
    CANT_EMP NUMBER;
BEGIN
    TOTAL := SUM_SALARY_DEPT(10, CANT_EMP);
    
    DBMS_OUTPUT.PUT_LINE('Total salarios: ' || TOTAL);
    DBMS_OUTPUT.PUT_LINE('Cantidad empleados: ' || CANT_EMP);
END;

/*
3. Crear una función llamada CREAR_REGION,
• A la función se le debe pasar como parámetro un nombre de
región y debe devolver un número, que es el código de región
que calculamos dentro de la función
• Se debe crear una nueva fila con el nombre de esa REGION
• El código de la región se debe calcular de forma automática.
Para ello se debe averiguar cual es el código de región más
alto que tenemos en la tabla en ese momento, le sumamos 1 y
el resultado lo ponemos como el código para la nueva región
que estamos creando.
• Si tenemos algún problema debemos generar un error
• La función debe devolver el número que ha asignado a la región
*/
CREATE OR REPLACE FUNCTION CREAR_REGION (
    NAME_REGION REGIONS.REGION_NAME%TYPE
)
RETURN NUMBER
IS
    NEW_ID REGIONS.REGION_ID%TYPE;
BEGIN
    -- Generar nuevo ID
    SELECT NVL(MAX(REGION_ID),0) + 1
    INTO NEW_ID
    FROM REGIONS;

    -- Insertar región
    INSERT INTO REGIONS (REGION_ID, REGION_NAME)
    VALUES (NEW_ID, NAME_REGION);

    RETURN NEW_ID;

EXCEPTION
    -- Error de valor duplicado (constraint UNIQUE)
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20003, 'La región ya existe');

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20004, 'Error inesperado: ' || SQLERRM);
END;
/
DECLARE
    NEW_ID NUMBER;
BEGIN
    NEW_ID := CREAR_REGION('EUROPA');
    DBMS_OUTPUT.PUT_LINE('Nueva región ID: ' || NEW_ID);
END;



