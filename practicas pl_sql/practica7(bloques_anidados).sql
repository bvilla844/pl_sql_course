SET SERVEROUTPUT ON

BEGIN
    dbms_output.put_line('EN EL PRIMER BLOQUE');
    dbms_output.put_line(x);
    DECLARE
        x NUMBER := 10;
    BEGIN
        dbms_output.put_line(x);
    END;
END;

SET SERVEROUTPUT ON

DECLARE
    x NUMBER := 20; -- GLOBAL
    z NUMBER := 30;
BEGIN
    dbms_output.put_line('X:= ' || x);
    DECLARE
        x NUMBER := 10; --LOCAL
    BEGIN
        dbms_output.put_line('X:= ' || x);
        dbms_output.put_line('Z:= ' || z);
    END;

END;