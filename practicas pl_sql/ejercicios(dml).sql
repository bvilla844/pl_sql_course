/*
1- Crear un bloque que inserte un nuevo departamento en la tabla
DEPARTMENTS. Para saber el DEPARTMENT_ID que debemos asignar al
nuevo departamento primero debemos averiguar el valor mayor que hay en la
tabla DEPARTMENTS y sumarle uno para la nueva clave.
• Location_id debe ser 1000
• Manager_id debe ser 100
• Department_name debe ser “INFORMATICA”
• NOTA: en PL/SQL debemos usar COMMIT y ROLLBACK de la misma
forma que lo hacemos en SQL. Po
*/
DECLARE
    id_number departments.department_id%TYPE;
    dept      departments%rowtype;
BEGIN
    select
    max ( department_id ) + 1
    into
    id_number
    from
    departments;
    insert
    into
    departments ( department_id,
    location_id,
    manager_id,
    department_name ) VALUES(
    ID_NUMBER,
    1000,
    100,
    'INFORMATICA'
    );
    COMMIT;
END;
/
/*
2- Crear un bloque PL/SQL que modifique la LOCATION_ID del nuevo
departamento a 1700. En este caso usemos el COMMIT dentro del bloque
PL/SQL
*/
DECLARE
    id_loc departments.location_id%TYPE;
BEGIN
    id_loc := 1700;
    UPDATE departments
    SET
        location_id = id_loc
    WHERE
        department_name = 'INFORMATICA';
    COMMIT;
END;
/*
3- Por último, hacer otro bloque PL/SQL que elimine ese departamento nuevo.
*/
DECLARE
ID_DEPA DEPARTMENTS.department_id%type;
BEGIN
ID_DEPA:=271;
DELETE FROM DEPARTMENTS WHERE DEPARTMENT_ID=ID_DEPA;
COMMIT;
END;

