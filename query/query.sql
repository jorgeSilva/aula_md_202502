select * from cliente;
select * from produto;
select * from funcionario;
select * from recibo;

select nome, estado_civil, data_nascimento from cliente;
select nome, preco, validade  from produto;
select nome, salario, carga_horaria from funcionario;

SELECT 
    c.nome AS cliente,
    p.nome AS produto,
    r.quantia,
    r.valor_total,
    r.entrega
FROM recibo r
INNER JOIN cliente c ON r.rg_cliente = c.rg
INNER JOIN produto p ON r.produto = p.id_produto;