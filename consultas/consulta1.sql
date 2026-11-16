--- Quantas ordens cada papel recebeu, e qual companhia emitiu esse papel.
--- Junta ordem, ativo e companhia.
--- Agrupa por duas colunas e ordena o ticker de A a Z.

SELECT
    a.ticker,
    c.razao_social,
    COUNT(o.id_ordem) AS qtd_ordens
FROM ordem o
INNER JOIN ativo a ON a.ticker = o.ticker
INNER JOIN companhia c ON c.cnpj = a.cnpj_companhia
GROUP BY a.ticker, c.razao_social
ORDER BY qtd_ordens desc;
