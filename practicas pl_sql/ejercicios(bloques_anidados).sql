-- Indicar que valores visualiza X en los 3 casos de DBMS_OUTPUT.PUT_LINE(x) en este ejemplo
SET SERVEROUTPUT ON
DECLARE 
    X NUMBER:=10;
BEGIN
    DBMS_OUTPUT.PUT_LINE(X); -- X=10
    DECLARE
        X NUMBER:=20;
    BEGIN
        DBMS_OUTPUT.PUT_LINE(X); -- X=20
    END;
    DBMS_OUTPUT.PUT_LINE(X); -- X=10
END;
/*
2. ¿Es este bloque correcto? Si no es así ¿por qué falla? 
BEGIN 
    DBMS_OUTPUT.PUT_LINE(X);  -- falla por que no esta declarada como variable global
    DECLARE 
       X NUMBER:=20; 
    BEGIN 
       DBMS_OUTPUT.PUT_LINE(X); 
    END; 
    DBMS_OUTPUT.PUT_LINE(X);  -- falla por que no esta declarada como variable global
END; 
/ 
*/
--3. ¿Es este bloque correcto? Si es así ¿qué valores visualiza X? 
SET SERVEROUTPUT ON
DECLARE
    X NUMBER:=10;
BEGIN
    DBMS_OUTPUT.PUT_LINE(X); -- X=10
    
    BEGIN
    DBMS_OUTPUT.PUT_LINE(X); -- X=10
    END;
    DBMS_OUTPUT.PUT_LINE(X); -- X=10
END;











