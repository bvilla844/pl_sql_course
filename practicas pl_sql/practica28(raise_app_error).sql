DECLARE
    regn NUMBER;
    regt VARCHAR2(200);
BEGIN
    regn := 101;
    regt := 'ASIA';
    IF regn > 100 THEN
        RAISE_APPLICATION_ERROR(-20001,'LA ID NO PUEDE SER MAYOR DE 100');
    ELSE
        INSERT INTO REGIONS VALUES (regn, regt);
        COMMIT;
    END IF;
END;
/