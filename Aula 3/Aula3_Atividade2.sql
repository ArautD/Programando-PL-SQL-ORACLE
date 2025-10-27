/* Crie uma function chamada situacao_cliente que receba o valor total de compras e retorne:
VIP se o valor > 5000
Regular caso contrário*/

CREATE OR REPLACE FUNCTION situacao_cliente (v_total_compras IN NUMBER)
RETURN VARCHAR2 IS v_situacao VARCHAR2(10);

BEGIN
    IF v_total_compras > 5000 THEN
    v_situacao := 'VIP';
    else
    v_situacao := 'Regular';
    END IF;
    RETURN v_situacao;
END;
/
/*Execuçao */
DECLARE
    v_resultado VARCHAR(10);
    valor_de_compra NUMBER := (10000);
BEGIN
    v_resultado := situacao_cliente(valor_de_compra);
    DBMS_OUTPUT.PUT_LINE('Situacao do cliente: '|| v_resultado);
END;
/ 

