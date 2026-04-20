/*
1. Visualizar iniciales de un nombre 
    • Crea un bloque PL/SQL con tres variables VARCHAR2:  
    o Nombre 
    o apellido1 
    o apellido2 
    • Debes visualizar las iniciales separadas por puntos.   
    • Además siempre en mayúscula 
    • Por ejemplo alberto pérez García  debería aparecer--> A.P.G
*/
SET SERVEROUTPUT ON;
DECLARE
    NAME VARCHAR2(50);
    LAST_NAME1 VARCHAR2(50);
    LAST_NAME2 VARCHAR2(50);
BEGIN
    NAME:='brayan';
    LAST_NAME1:='VILLA';
    LAST_NAME2:='arango';
    DBMS_OUTPUT.PUT_LINE(UPPER(SUBSTR(NAME,1,1)) || '.' || UPPER(SUBSTR(LAST_NAME1,1,1)) || '.' || UPPER(SUBSTR(LAST_NAME2,1,1)));
END;

-- 2. Averiguar el nombre del día que naciste, por ejemplo "Martes" 
DECLARE
    FEC_NAC DATE;
    DIA_SEMANA VARCHAR2(100);
BEGIN
    FEC_NAC := TO_DATE('02/06/1998','DD/MM/YYYY');
    DIA_SEMANA:=TO_CHAR(FEC_NAC, 'DAY');
    DBMS_OUTPUT.PUT_LINE(DIA_SEMANA);
END;


