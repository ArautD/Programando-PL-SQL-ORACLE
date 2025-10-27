BEGIN
-- código principal
EXCEPTION
WHEN NO_DATA_FOUND THEN
DBMS_OUTPUT.PUT_LINE('Nenhum registro encontrado.');
WHEN TOO_MANY_ROWS THEN
DBMS_OUTPUT.PUT_LINE('Mais de um registro retornado.');
WHEN ZERO_DIVIDE THEN
DBMS_OUTPUT.PUT_LINE('Erro: divisão por zero.');
WHEN OTHERS THEN
DBMS_OUTPUT.PUT_LINE('Erro inesperado: ' || SQLERRM);
END;
/
/*Atividade 3 */
Declare
v_id_empregado empregados.id%type;
v_nome empregados.nome%type;
v_contador Number;
Begin
    select Count (*) into v_contador
    from empregados
    where id = v_id_empregado;
    
    if v_contador = 0 then
        DBMS_OUTPUT.PUT_LINE('Empregado não encontrado');
    elsif v_contador > 1 then
        DBMS_OUTPUT.PUT_LINE('Mais de um resultado encontrado');
    else
        Select nome into v_nome
        from empregados
        where id = v_id_empregado;
        
        DBMS_OUTPUT.PUT_LINE('Empregado encontrado: ' || v_nome);
        end if;
End;
/

select * from empregados;

/*Atividade 04 */
DECLARE
v_numero NUMBER;
BEGIN
    v_numero := &numero;
    
    if v_numero <0 then
        RAISE_APPLICATION_ERROR(-20020, 'Número negativo ao permitido.');
    else
        DBMS_OUTPUT.PUT_LINE('Número válido: ' || v_numero);
    end if;
END;
/