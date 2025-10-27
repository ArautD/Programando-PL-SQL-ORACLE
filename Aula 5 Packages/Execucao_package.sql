/* Execução */

/*TESTE de Adição de funcionario */
BEGIN
  pkg_gestao_func.inserir_funcionario('Lariane Lima', 3800, 'IT');
END;

BEGIN
  pkg_gestao_func.inserir_funcionario('João Barato', 1200, 'Vendas');
END;

DELETE FROM funcionarios_final WHERE id_func = 1; /*2-TI, 1-Vendas */

/*TESTE de calcular tempo de casa */
DECLARE
  v_tempo NUMBER;
BEGIN
  v_tempo := pkg_gestao_func.tempo_de_casa(2);
  DBMS_OUTPUT.PUT_LINE('Tempo de casa: ' || v_tempo || ' anos');
END;

/*TESTE de aumento de salario */
BEGIN
  pkg_gestao_func.aumentar_salario(4, 10);
END;

/*TESTE de Listagem dos funcionarios */
BEGIN
  pkg_gestao_func.listar_funcionarios_departamento('TI');

END;


/* Verificacao */
SELECT /*l = log_auditoria e f = funcionarios_final */
    l.acao,
    l.data_log,
    f.id_func,
    f.nome,
    f.departamento,
    f.salario
FROM
    log_auditoria_final l
LEFT JOIN
    funcionarios_final f ON l.id_func = f.id_func
ORDER BY
    l.data_log DESC;


Select * from funcionarios_final;
