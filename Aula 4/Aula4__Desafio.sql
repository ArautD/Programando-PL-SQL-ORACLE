/*Criar uma trigger na tabela itens_pedido
para verificar o estoque ao inserir um item, após inserir
, criar uma trigger para atualizar o estoque*/

CREATE OR REPLACE trigger trg_verifica_estoque
BEFORE insert on itens_pedido
for each row
Declare
    v_em_estoque NUMBER;
begin
    Select QUANTIDADE into v_em_estoque
    from estoque
    where nome_Produto = :NEW.Produto;

    IF v_em_estoque < :NEW.quantidade then
        RAISE_APPLICATION_ERROR(-2000, 'Estoque insuficiente para o produto: ' || :NEW.produto);
    END IF;
END;
/
DESC itens_pedido;
DESC estoque;

CREATE OR REPLACE trigger trg_atualiza_estoque
AFTER insert on itens_pedido
for each row
begin
    UPDATE ESTOQUE
    SET quantidade = quantidade - :NEW.quantidade
    WHERE NOME_PRODUTO = :NEW.produto;
END;
/
insert into itens_pedido(
id_item,
id_pedido,
produto,
quantidade,
preco_unitario
)VALUES (
  2,              -- Novo ID do item
  2,              -- ID do pedido
  'smartphone',  -- Nome do produto
  2,              -- Quantidade
  2000             -- Preço unitário
);


select * from itens_pedido;
select * from estoque;