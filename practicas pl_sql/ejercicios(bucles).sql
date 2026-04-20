/*
Práctica 1
• Vamos a crear la tabla de multiplicar del 1 al 10, con los tres tipos de
bucles: LOOP, WHILE y FOR
*/
--LOOP
SET SERVEROUTPUT ON
DECLARE
    X NUMBER;
    Z NUMBER:=0;
    Y NUMBER;
BEGIN
    X:=0;
    LOOP 
        X:=X+1;
        Z:=0;
        DBMS_OUTPUT.PUT_LINE(X);
        EXIT WHEN X=11;
            LOOP
                Z:=Z+1;
                Y:=X*Z;
                DBMS_OUTPUT.PUT_LINE(X || '*' || Z || '=' || Y);
                EXIT WHEN Z=10;
            END LOOP;
    END LOOP;
END;

--FOR
DECLARE
    Z NUMBER;
BEGIN
    FOR I IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(I);
         EXIT WHEN I=11;
            FOR J IN 1..10 LOOP
                Z:=I*J;
                DBMS_OUTPUT.PUT_LINE(I || '*' || J || '=' || Z);
                EXIT WHEN J=10;
            END LOOP;
    END LOOP;
END;

--WHILE
DECLARE
    X NUMBER:=0;
    Z NUMBER;
    Y NUMBER;
BEGIN
    WHILE X < 10 LOOP
        X := X+1;
        Z := 0;
        WHILE Z < 10 LOOP
            Z := Z + 1;
            Y := X * Z;
            
            DBMS_OUTPUT.PUT_LINE(X || '*' || Z || '=' || Y);
        END LOOP;
    END LOOP;
END;

/*
2. Práctica 2-
• Crear una variable llamada TEXTO de tipo VARCHAR2(100).
• Poner alguna frase
• Mediante un bucle, escribir la frase al revés, Usamos el bucle WHILE
*/

DECLARE
TEXTO VARCHAR2(100):='HELLO WORLD';
NUMBER_CHAR NUMBER:=LENGTH(TEXTO);
BEGIN
    WHILE NUMBER_CHAR > 0 LOOP
        DBMS_OUTPUT.PUT_LINE(SUBSTR(TEXTO,NUMBER_CHAR,1));
        NUMBER_CHAR := NUMBER_CHAR - 1;
    END LOOP;
END;

/*
3. Práctica 3
• Usando la práctica anterior, si en el texto aparece el carácter "x" debe
salir del bucle. Es igual en mayúsculas o minúsculas.
• Debemos usar la cláusula EXIT.
*/
DECLARE
TEXTO VARCHAR2(100):='HELLOXWORLD';
NUMBER_CHAR NUMBER:=LENGTH(TEXTO);
LETTER CHAR(1);
BEGIN
    WHILE NUMBER_CHAR > 0 LOOP
        LETTER := SUBSTR(TEXTO,NUMBER_CHAR,1);
        DBMS_OUTPUT.PUT_LINE(SUBSTR(TEXTO,NUMBER_CHAR,1));
        NUMBER_CHAR := NUMBER_CHAR - 1;
        EXIT WHEN LETTER = 'X';
    END LOOP;
END;

/*
4. Práctica 4
• Debemos crear una variable llamada NOMBRE
• Debemos pintar tantos asteriscos como letras tenga el nombre.
Usamos un bucle FOR
• Por ejemplo Alberto → *******
• O por ejemplo Pedro → *****
*/
DECLARE
    NOMBRE VARCHAR2(50) := 'ANDRES';
    RESULTADO VARCHAR2(100) := '';
BEGIN
    FOR I IN 1..LENGTH(NOMBRE) LOOP
        RESULTADO := RESULTADO || '*';
    END LOOP;

    DBMS_OUTPUT.PUT_LINE(NOMBRE || ' → ' || RESULTADO);
END;
/






