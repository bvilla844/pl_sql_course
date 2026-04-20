SET SERVEROUTPUT ON
-- 1-determine que bloques son correctos
/*
d. 
DECLARE
 X INTEGER(10);
 BEGIN
 DBMS_OUTPUT.PUT_LINE(x);
 END;
*/

--2-Crear dos variables de tipo numérico y visualizar su suma
DECLARE
    X NUMBER:= 100;
    Z NUMBER:= 22;
BEGIN
    DBMS_OUTPUT.PUT_LINE(X + Z); --resultado 122
END;

--3-Modificar el ejemplo anterior y ponemos null como valor de una de las variables. ¿Qué resultado arroja? Volvemos a ponerla un valor numérico
DECLARE
    X NUMBER:= 100;
    Z NUMBER:= NULL;
BEGIN
    DBMS_OUTPUT.PUT_LINE(X + Z); --resultado null 
END;

--4-Añadir una constante al ejercicio. Sumamos las 2 variables y la constantes. Intentar modificar la constante. ¿Es posible?
DECLARE
    X NUMBER:= 100;
    Z NUMBER:= 30;
    Y CONSTANT NUMBER:= 15;
BEGIN
    DBMS_OUTPUT.PUT_LINE(X + Z + Y); --resultado 145
END;

--5-Crear un bloque anónimo que tenga una variable de tipo VARCHAR2 con nuestro nombre, otra numérica con la edad y una tercera con la fecha de nacimiento. Visualizarlas por separado y luego intentar concatenarlas. ¿es posible?
DECLARE 
    NAME VARCHAR2(50) := 'ANDRES';
    AGE NUMBER := 28;
   DATE_OF_BIRTH DATE := TO_DATE('02-06-1998','DD-MM-YYYY');
BEGIN
    DBMS_OUTPUT.PUT_LINE(NAME);
    DBMS_OUTPUT.PUT_LINE(AGE);
    DBMS_OUTPUT.PUT_LINE(DATE_OF_BIRTH);
    DBMS_OUTPUT.PUT_LINE('NAME: ' || NAME || ',AGE: ' || AGE || ',DATE OF BIRTH: ' || DATE_OF_BIRTH); -- si es posible
END;













