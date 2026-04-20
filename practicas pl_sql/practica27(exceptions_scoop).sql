DECLARE
    reg_max  EXCEPTION;
    regn NUMBER;
    regt VARCHAR2(200);
begin
    regn:=105;
    regt:='ASIA';
    BEGIN
        IF regn > 100 THEN
            RAISE reg_max;
        ELSE
            INSERT INTO regions values (regn,regt);
            commit;
        END IF;
    EXCEPTION
    WHEN reg_max THEN
        DBMS_OUTPUT.put_line('la region no puede ser mayor de 100');
    END;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error indefinido');
END;
/