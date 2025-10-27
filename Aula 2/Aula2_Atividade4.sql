-- Cria a sequence (execute uma vez, fora do bloco)
CREATE SEQUENCE seq_empregados
  START WITH 1
  INCREMENT BY 1
  NOCACHE;
/

-- Agora o bloco PL/SQL
DECLARE 
    CURSOR c_emp IS
        SELECT nome FROM empregados;
        
    v_nome_cursor empregados.nome%TYPE;
    v_nome empregados.nome%TYPE := 'Paulo Lima';
    v_nome_igual BOOLEAN := FALSE;
BEGIN
    OPEN c_emp;
    LOOP
        FETCH c_emp INTO v_nome_cursor;
        EXIT WHEN c_emp%NOTFOUND;

        IF v_nome = v_nome_cursor THEN
            v_nome_igual := TRUE;
            EXIT;
        END IF;
    END LOOP;
    CLOSE c_emp;

    IF NOT v_nome_igual THEN
        INSERT INTO empregados (id, nome)
        VALUES (seq_empregados.NEXTVAL, v_nome);
        DBMS_OUTPUT.PUT_LINE('Empregado inserido: ' || v_nome);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Empregado já existe: ' || v_nome);
    END IF;

    COMMIT;
END;
/

-- Para verificar o resultado
SELECT * FROM empregados;
