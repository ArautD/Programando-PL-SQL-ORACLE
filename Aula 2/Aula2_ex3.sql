
/* Exemplo 03 - bloco PL/SQL para exibir dados dos funcionários do departamento 10 */
BEGIN
  FOR rec in (SELECT id, nome, salario from EMPREGADOS where DEPARTAMENTO_ID = 10) LOOP
    DBMS_OUTPUT.PUT_LINE(rec.id || ' - ' || rec.nome || ' - ' || rec.salario);
  END LOOP;
END;