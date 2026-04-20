-- bloques anidados
-- procedures
-- functions
-- paquetes
-- trigers

/*
 1. crear el codigo
    -codigo fuente
    -codigo pseaudo-compilado
2.invocarlo
*/

CREATE PROCEDURE P
IS
    X NUMBER :=10;
BEGIN
DBMS_OUTPUT.PUT_LINE(X);
END;
/

SET SERVEROUTPUT ON
BEGIN
    P;
END;
/
EXECUTE P;
