/*
1. PRÁCTICA 1
• Crear un bloque PL/SQL que devuelva al salario máximo del
departamento 100 y lo deje en una variable denominada salario_maximo
y la visualice
*/
DECLARE
    salario_maximo employees.salary%TYPE;
BEGIN
    SELECT
        MAX(salary)
    INTO salario_maximo
    FROM
        employees
    WHERE
        department_id = 100;

    dbms_output.put_line(salario_maximo);
END;
/*
2. PRÁCTICA2
• Visualizar el tipo de trabajo del empleado número 100
*/
DECLARE
    job_type jobs.job_title%TYPE;
BEGIN
    SELECT  job_title
    INTO job_type
    FROM
        jobs
    WHERE
        job_id = (
            SELECT job_id
            FROM employees
            WHERE employee_id =100
        );
    DBMS_OUTPUT.PUT_LINE(JOB_TYPE);
END;
/*
3. PRÁCTICA 3
• Crear una variable de tipo DEPARTMENT_ID y ponerla algún valor, por
ejemplo 10.
• Visualizar el nombre de ese departamento y el número de empleados
que tiene, poniendo. Crear dos variables para albergar los valores.
*/
DECLARE
    id_depart EMPLOYEES.department_id%TYPE := 50;
    depart DEPARTMENTS%ROWTYPE;
    num_employees  NUMBER;
BEGIN
    SELECT COUNT(*) 
    INTO num_employees
    FROM EMPLOYEES
    WHERE department_id = id_depart;
    
    SELECT * 
    INTO depart
    FROM departments
    WHERE department_id= id_depart;
    
    DBMS_OUTPUT.PUT_LINE('NAME: ' || depart.DEPARTMENT_NAME);
    DBMS_OUTPUT.PUT_LINE('EMPLOYEES: ' || num_employees);
END;

/*
4. PRÁCTICA 4
• Mediante dos consultas recuperar el salario máximo y el salario mínimo
de la empresa e indicar su diferencia
*/
DECLARE
    sal_min EMPLOYEES.SALARY%TYPE;
    sal_max EMPLOYEES.SALARY%TYPE;
BEGIN
    SELECT MAX(SALARY), MIN(SALARY) INTO sal_max , sal_min
    FROM EMPLOYEES;
    
    DBMS_OUTPUT.PUT_LINE('Salario minimo :' || sal_min);
    DBMS_OUTPUT.PUT_LINE('Salario maximo :' || sal_max);
END;


