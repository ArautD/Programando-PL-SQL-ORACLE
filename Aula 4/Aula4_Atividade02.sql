/*Exercício 2 – Impedir exclusão de gerentes
Crie uma trigger que bloqueie exclusões de empregados com cargo 'GERENTE'.
💡 Dica: utilize BEFORE DELETE e RAISE_APPLICATION_ERROR. */

Create or replace trigger trg_bloq_delete_cargo
before delete on empregados
for each row
begin
    IF :OLD.cargo = 'GERENTE' then
    RAISE_APPLICATION_ERROR(-2001, 'O usuário não tem acesso para excluir gerente!'
    ,SYSDATE);
    END IF;
end;
/


/*Trigger que impede a exclusão de gerente */
CREATE OR REPLACE TRIGGER trg_no_delete_gerente
BEFORE DELETE ON empregados
FOR EACH ROW
BEGIN
    IF UPPER(:OLD.cargo) = 'GERENTE' THEN
    RAISE_APPLICATION_ERROR(-20001, 'Não é permitido excluir um
    gerente!');
    END IF;
END;
/ 

/*Teste de Delete */

DELETE 
FROM empregados 
WHERE CARGO = 'gerente';