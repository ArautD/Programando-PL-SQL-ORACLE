/*Atividade 3 - excluir todos os empregados com salario abaixo de 1000 e exibir total excluido*/
DECLARE 
    CURSOR emp_cursor IS
        SELECT Nome, CARGO, Salario FROM Empregados WHere Salario < 1000;
        
    v_nome Empregados.Nome%TYPE;
    v_salario Empregados.Salario%TYPE;
    v_cargo empregados.CARGO%TYPE;

    nomes_excluidos varchar(100);
    contador_excluidos number := 0;
    n_excluidos varchar(100);

BEGIN 

    OPEN emp_cursor;
    LOOP
        FETCH emp_cursor INTO v_nome, v_cargo, v_salario;
        EXIT WHEN emp_cursor%NOTFOUND;


            contador_excluidos := contador_excluidos + 1;            


    END LOOP;
    CLOSE emp_cursor;

    DELETE FROM Empregados where salario < 1000;

    n_excluidos := ('Total de empregados excluídos: ' || contador_excluidos);
    DBMS_OUTPUT.PUT_LINE(n_excluidos);

End;