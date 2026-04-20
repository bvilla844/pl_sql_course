DECLARE
    reg_max EXCEPTION;
    regn NUMBER;
    regt VARCHAR2(200);
BEGIN
    regn:=90;
    regt:='ASIA';
    IF regn > 100 THEN
        RAISE reg_max;
    ELSE 
        insert into regions VALUES (regn,regt);
        commit;
        END IF;
EXCEPTION
    WHEN reg_max THEN
        DBMS_OUTPUT.PUT_LINE('LA REGION NO PUEDER SER MAYOR DE 100');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR INDEFINIDO');
END;
/