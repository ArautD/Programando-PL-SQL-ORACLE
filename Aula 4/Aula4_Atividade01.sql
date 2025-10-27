/* Exercício 1 – Trigger de auditoria
Crie uma trigger que registre em uma tabela log_salarios toda vez que um salário for
alterado, armazenando:
● id_emp
● salario_antigo
● salario_novo
● data_alteracao
💡 Dica: use :OLD.salario e :NEW.salario.
*/

/*Criacao da trigger que vai inserir no log_emp*/
Create or Replace TRIGGER trg_log_auditoria
after update of salario on empregados
for each ROW
BEGIN
    insert into log_emp (
        id_emp,
        salario_antigo,
        salario_novo,
        DATA_ACAO
    )

    VALUES (
        :old.id,
        :old.salario,
        :NEW.salario,
        SYSDATE
    );
End;
/

/*Execucao*/
Update empregados set salario = salario * 1.1 where id = 1;
select * from empregados;
Select * from log_emp where id_emp = 1;
