/*Atividade 1 Crie um bloco PL/SQL que: Percorra a tabela Empregados usando um cursos, aumente o salário em 5% para salários menores que 2000 e Exiba uma mensagem com o nome e novo salário*/
DECLARE 
    CURSOR emp_cursor IS
        SELECT Nome, Salario FROM Empregados WHERE Salario < 2000;
        
    v_nome Empregados.Nome%TYPE;
    v_salario Empregados.Salario%TYPE;
    v_novo_salario Empregados.Salario%Type;
    output varchar(100);

BEGIN
    OPEN emp_cursor;
    LOOP
        FETCH emp_cursor INTO v_nome, v_salario;
        EXIT WHEN emp_cursor%NOTFOUND;
        
        v_novo_salario := v_salario * 1.05;
        
        UPDATE Empregados
        SET Salario = v_novo_salario
        WHERE Nome = v_nome;
        
        output := ('Nome: ' || v_nome || ' Novo Salário: ' || v_novo_salario);
        DBMS_OUTPUT.PUT_LINE(output);

    END LOOP;
    CLOSE emp_cursor;
    
End;