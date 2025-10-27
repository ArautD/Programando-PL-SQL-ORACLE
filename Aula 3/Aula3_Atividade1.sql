/*Crie uma procedure chamada aumentar_salario que receba o id do funciuonario e um percentual de aumento
e atualize o salario
-----Tabela utilizada foi a tb_funcionarios ----*/

CREATE OR REPLACE PROCEDURE aumentar_salario(
    id_funcionario in NUMBER,
    p_aumento in FLOAT
) IS
    v_nome TB_FUNCIONARIOS.NOME%TYPE;
BEGIN
    SELECT nome INTO v_nome /*Busca o nome do funcionário com o ID selecionado */
    FROM TB_FUNCIONARIOS 
    WHERE id = id_funcionario;

    UPDATE TB_Funcionarios /*Faz a atualização do valor na tabela */
    SET salario = salario * (1 + p_aumento) 
    WHERE id = id_funcionario;

    DBMS_OUTPUT.PUT_LINE('Salario atualizado com sucesso para o funcionario: '||v_nome ||' / ID: ' || id_funcionario);
    
    COMMIT;
END aumentar_salario;

/* Execução */


    CALL aumentar_salario(2, 0.15);
COMMIT;

select * from TB_FUNCIONARIOS WHERE id = 2;