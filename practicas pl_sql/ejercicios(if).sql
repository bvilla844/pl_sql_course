/*
1. PRÁCTICA 1
• Debemos hacer un bloque PL/SQL anónimo, donde declaramos una variable
NUMBER y la ponemos algún valor.
• Debe indicar si el número es PAR o IMPAR. Es decir debemos usar IF..... ELSE
para hacer el ejercicio
*/
SET SERVEROUTPUT ON;
DECLARE
    NUM NUMBER:=21;
BEGIN
    IF MOD(NUM,2)=0
    THEN
        DBMS_OUTPUT.PUT_LINE('EL NUMERO ES PAR');
    ELSE
        DBMS_OUTPUT.PUT_LINE('EL NUMERO ES IMPAR');
    END IF;
END;

/*
2. PRÁCTICA 2
• Crear una variable CHAR(1) denominada TIPO_PRODUCTO.
• Poner un valor entre "A" Y "E"
• Visualizar el siguiente resultado según el tipo de producto
o 'A' --> Electronica
o 'B' --> Informática
o 'C' --> Ropa
o 'D' --> Música
o 'E' --> Libros
o Cualquier otro valor debe visualizar "El código es incorrecto"
*/
DECLARE
TIPO_PRODUCTO CHAR(1):='D';
BEGIN
    IF TIPO_PRODUCTO='A' THEN
        DBMS_OUTPUT.PUT_LINE('ELECTRONICA');
    ELSIF TIPO_PRODUCTO='B' THEN
        DBMS_OUTPUT.PUT_LINE('INFORMATICA');
    ELSIF TIPO_PRODUCTO='C' THEN
        DBMS_OUTPUT.PUT_LINE('ROPA');
    ELSIF TIPO_PRODUCTO='D' THEN
        DBMS_OUTPUT.PUT_LINE('MUSICA');
    ELSIF TIPO_PRODUCTO='E' THEN
        DBMS_OUTPUT.PUT_LINE('LIBROS');
    ELSE
        DBMS_OUTPUT.PUT_LINE('El código es incorrect');
    END IF;
END;





