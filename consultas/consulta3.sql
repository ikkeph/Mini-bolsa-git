--- Menor e maior preço em que cada papel fechou negócio.
--- Mostra a faixa em que o papel andou, em reais.

SELECT
    a.ticker,
    printf('R$ %.2f', MIN(n.preco_centavos) / 100.0) AS menor_preco,
    printf('R$ %.2f', MAX(n.preco_centavos) / 100.0) AS maior_preco
FROM negocio n
INNER JOIN ordem o ON o.id_ordem = n.id_ordem_compra
INNER JOIN ativo a ON a.ticker = o.ticker
GROUP BY a.ticker
ORDER BY a.ticker ASC;
