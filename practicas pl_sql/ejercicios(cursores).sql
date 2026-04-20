/*
1-Hacer un programa que tenga un cursor que vaya visualizando los salarios de
los empleados. Si en el cursor aparece el jefe (Steven King) se debe generar un
RAISE_APPLICATION_ERROR indicando que el sueldo del jefe no se puede
ver.
*/
DECLARE
    CURSOR C1 IS SELECT * FROM  EMPLOYEES;
    EMP EMPLOYEES%ROWTYPE;
    EXCEP EXCEPTION;
BEGIN
    OPEN C1;
    LOOP
        FETCH C1 INTO EMP;
        IF EMP.FIRST_NAME = 'Steven' AND EMP.LAST_NAME = 'King' THEN
            RAISE EXCEP;
        END IF;
        DBMS_OUTPUT.PUT_LINE(EMP.FIRST_NAME || ' ' || EMP.LAST_NAME || '-' || EMP.SALARY);
    END LOOP;
EXCEPTION
    WHEN EXCEP THEN
    DBMS_OUTPUT.PUT_LINE('EL SUELDO DEL JEFE NO SE PUEDE VER');
END;
/
/*
2- Vamos averiguar cuales son los JEFES (MANAGER_ID) de cada
departamento. En la tabla DEPARTMENTS figura el MANAGER_ID de cada
departamento, que a su vez es también un empleado. Hacemos un bloque con
dos cursores. (Esto se puede hacer fácilmente con una sola SELECT pero vamos
a hacerlo de esta manera para probar parámetros en cursores).
    o El primero de todos los empleados
    o El segundo de departamentos, buscando el MANAGER_ID con el parámetro que se le pasa.
    o Por cada fila del primero, abrimos el segundo cursor pasando el EMPLOYEE_ID
    o Si el empleado es MANAGER_ID en algún departamento debemos pintar el Nombre del departamento y el nombre del MANAGER_ID diciendo que es el jefe.
    o Si el empleado no es MANAGER de ningún departamento debemos poner “No es jefe de nada”
*/
DECLARE
    CURSOR C1 IS SELECT * FROM EMPLOYEES;
    CURSOR C2 IS SELECT * FROM DEPARTMENTS;
    
    ES_JEFE BOOLEAN;
BEGIN
        FOR EMP IN C1 LOOP
            ES_JEFE := FALSE;
            
            FOR DEPT IN C2 LOOP
                IF EMP.DEPARTMENT_ID = DEPT.DEPARTMENT_ID THEN

                    IF EMP.MANAGER_ID = DEPT.MANAGER_ID THEN
                        DBMS_OUTPUT.PUT_LINE(EMP.FIRST_NAME || 
                        ' ES JEFE DEL DEPARTAMENTO: ' || DEPT.DEPARTMENT_NAME);
    
                        ES_JEFE := TRUE;
                    END IF;
                END IF;
            END LOOP;
            
            IF NOT ES_JEFE THEN 
                    DBMS_OUTPUT.PUT_LINE(EMP.FIRST_NAME || ' NO ES JEFE');
            END IF;
        END LOOP;
END;
/
/*
3-Crear un cursor con parámetros que pasando el número de departamento
visualice el número de empleados de ese departamento
*/
DECLARE
    DEP_NUM NUMBER :=100;
    CURSOR C1(DEP_NUM NUMBER) IS SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID=DEP_NUM;
    EMPL EMPLOYEES%ROWTYPE;
BEGIN
    OPEN C1(DEP_NUM);
    
    LOOP 
        FETCH C1 INTO EMPL;
        EXIT WHEN C1%NOTFOUND;
    END LOOP;
        DBMS_OUTPUT.PUT_LINE('EL NUMERO DE EMPLEADOS PERTENECIENTES A EL DEPT ' || DEP_NUM || ' ES ' ||C1%ROWCOUNT);
    CLOSE C1;
END;
/

/*
4-Crear un bucle FOR donde declaramos una subconsulta que nos devuelva el
nombre de los empleados que sean ST_CLERK. Es decir, no declaramos el
cursor sino que lo indicamos directamente en el FOR
*/
BEGIN
 FOR EMPLE IN(SELECT * FROM EMPLOYEES WHERE
JOB_ID='ST_CLERK') LOOP
 DBMS_OUTPUT.PUT_LINE(EMPLE.FIRST_NAME);
 END LOOP;
END;

/*
5-Creamos un bloque que tenga un cursor para empleados. Debemos crearlo con
FOR UPDATE.
    o Por cada fila recuperada, si el salario es mayor de 8000 incrementamos el
        salario un 2%
    o Si es menor de 8000 lo hacemos en un 3%
    o Debemos modificarlo con la cláusula CURRENT OF
    o Comprobar que los salarios se han modificado correctamente.
*/
DECLARE
    empl employees%rowtype;
    CURSOR cur IS SELECT * FROM EMPLOYEES FOR UPDATE;
BEGIN
    OPEN cur;
    LOOP
        FETCH cur INTO empl;
        EXIT WHEN cur%NOTFOUND;
        
        IF EMPL.SALARY > 8000 THEN
            UPDATE EMPLOYEES
            SET SALARY=SALARY + (SALARY*0.02)
            WHERE CURRENT OF CUR;
            
        ELSIF EMPL.SALARY < 8000 THEN
            UPDATE EMPLOYEES
            SET SALARY=SALARY + (SALARY*0.03)
            WHERE CURRENT OF CUR;
        END IF;
    END LOOP;
    CLOSE CUR;
    COMMIT;
END;
/









