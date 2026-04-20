/*
1- Crear una Excepción personalizada denominada
CONTROL_REGIONES.
• Debe dispararse cuando al insertar o modificar una región
queramos poner una clave superior a 200. Por ejemplo usando una
variable con ese valor.
• En ese caso debe generar un texto indicando algo así como
“Codigo no permitido. Debe ser inferior a 200”
• Recordemos que las excepciones personalizadas deben
dispararse de forma manual con el RAISE
*/
DECLARE
CONTROL_REGIONES  EXCEPTION;
REG REGIONS%ROWTYPE;
ID_REGION REGIONS.region_id%type;
BEGIN
    ID_REGION:=150;
    REG.REGION_NAME:='AMERICA';
    IF ID_REGION > 200 THEN
        INSERT INTO REGIONS(region_id,region_name) VALUES (ID_REGION,REG.REGION_NAME);
            COMMIT;
    ELSE
        RAISE CONTROL_REGIONES;
    END IF;
EXCEPTION
    WHEN CONTROL_REGIONES THEN
    DBMS_OUTPUT.PUT_LINE('Codigo no permitido. Debe ser superior a 200');
END;
