/*Crie uma procedure contar_pedidos que recebe o id do cliente e retorne (via parametro OUT)
o numero de pedidos do cliente*/
CREATE TABLE pedidos (
  id_pedido NUMBER PRIMARY KEY,
  cliente_id NUMBER,
  valor NUMBER(10,2),
  data_pedido DATE
);

CREATE OR REPLACE PROCEDURE contar_pedidos_cliente (id_cli IN NUMBER, total_pedidos OUT NUMBER)IS
BEGIN
    SELECT COUNT (*) INTO id_cliente FROM clientes;    
END contar_pedidos_cliente;
/

/*Execução */
DECLARE
    n_total_pedidos Number := 10;
BEGIN
    contar_pedidos_cliente(n_total_pedidos);
    DBMS_OUTPUT.PUT_LINE('Total de pedidos: '|| n_total_pedidos);
END;
SELECt * FROM clientes

/* Resolver depois */
