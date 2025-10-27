DECLARE
    nome tb_funcionarios.nome%TYPE;
    salario tb_funcionarios.salario%type;
    fone tb_funcionarios.fone%type;
    cargo tb_funcionarios.fone%type;
    porcentagem FLOAT;
    salario_novo NUMBER;
    
BEGIN
    
    select nome, fone, cargo, salario 
    into nome, fone, cargo, salario 
    from tb_funcionarios
    where id = '&id';
    
     if cargo = 'gerente' then
        porcentagem := 0.05;
        salario_novo := salario + (salario * porcentagem);
        DBMS_OUTPUT.PUT_LINE(nome || ' Seu bonûs salarial terá um aumento de 5%, seu novo salário é R$' || salario_novo);
            elsif cargo = 'supervisor' then
                porcentagem := 0.08;
                salario_novo := salario + (salario * porcentagem);
                DBMS_OUTPUT.PUT_LINE(nome || ' Seu bonûs salarial terá um aumento de 8%, seu novo salário é R$' || salario_novo);
                else
                    porcentagem := 0.1;
                    salario_novo := salario + (salario * porcentagem);
                    DBMS_OUTPUT.PUT_LINE(nome || ' Seu bonûs salarial terá um aumento de 10%, seu novo salário é R$' || salario_novo);
    End if;
 
END;