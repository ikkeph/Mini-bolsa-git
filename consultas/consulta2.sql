--- Volume financeiro e preço médio dos negócios de cada papel.
--- O volume é preço fechado vezes quantidade.
--- Ordena do maior volume para o menor.

SELECT
    a.ticker,
    COUNT(n.id_negocio) AS qtd_negocios,
    printf('R$ %.2f', SUM(n.preco_centavos * n.quantidade) / 100.0) AS volume,
    printf('R$ %.2f', AVG(n.preco_centavos) / 100.0) AS preco_medio
FROM negocio n
INNER JOIN ordem o ON o.id_ordem = n.id_ordem_compra
INNER JOIN ativo a ON a.ticker = o.ticker
GROUP BY a.ticker
ORDER BY SUM(n.preco_centavos * n.quantidade) DESC;
