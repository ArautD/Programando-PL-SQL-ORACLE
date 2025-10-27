DECLARE
    vNome tb_alunos.nome%type;
    vEmail tb_alunos.email%type;
BEGIN
    select nome, email into vNome, vEmail from tb_alunos where id = 9;
    DBMS_OUTPUT.PUT_LINE(vNome||' - '|| vEmail);
    
END;