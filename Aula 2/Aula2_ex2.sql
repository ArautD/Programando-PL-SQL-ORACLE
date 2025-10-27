
/* Exemplo 02 - bloco PL/SQL para exibir nomes e salários dos empregados */
DECLARE
  cursor c_emp IS
    SELECT id, nome, salario FROM EMPREGADOS;
    v_id empregados.ID%TYPE;
    v_nome empregados.nome%TYPE;
    v_salario empregados.salario%TYPE;
BEGIN
  OPEN c_emp;
  LOOP
    FETCH c_emp INTO v_id, v_nome, v_salario; /*Fletch faz a busca linha por linha do cursor */
    EXIT WHEN c_emp%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE( 'ID: '|| v_id || ' Nome: ' || v_nome || ' - Salário: ' || v_salario);
  END LOOP;
  CLOSE c_emp; /*Sempre lembrar de fechar o Loop, trabalhar com cursores consome muita memória */
END;
