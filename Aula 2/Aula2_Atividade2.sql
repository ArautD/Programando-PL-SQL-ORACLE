/*Atividade 2 Exiba um relatório de funcionarios com nome, cargo e salaário de todos os empregados do departamento 10*/
DECLARE 
    CURSOR c_emp IS
        SELECT Nome, CARGO, Salario, DEPARTAMENTO_ID FROM Empregados WHERE DEPARTAMENTO_ID = 10;
        
    v_nome Empregados.Nome%TYPE;
    v_salario Empregados.Salario%TYPE;
    v_cargo empregados.CARGO%TYPE;
    v_departamento empregados.DEPARTAMENTO_ID%TYPE;
    output varchar(100);

BEGIN
    OPEN c_emp;
    LOOP
        FETCH c_emp INTO v_nome, v_cargo, v_salario, v_departamento;
        EXIT WHEN c_emp%NOTFOUND;
        
        output := ('Nome: ' || v_nome || ' - Cargo: ' || v_cargo || ' - Salário: ' || v_salario || ' - Departamento: ' || v_departamento);
        DBMS_OUTPUT.PUT_LINE(output);

    END LOOP;
    CLOSE c_emp;
    
End;
