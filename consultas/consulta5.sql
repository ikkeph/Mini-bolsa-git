--- Papéis com mais de 60 ordens canceladas.

SELECT
    a.ticker,
    c.razao_social,
    COUNT(o.id_ordem) AS canceladas
FROM ordem o
INNER JOIN ativo a ON a.ticker = o.ticker
INNER JOIN companhia c ON c.cnpj = a.cnpj_companhia
WHERE o.situacao = 'cancelada'
GROUP BY a.ticker, c.razao_social
HAVING COUNT(o.id_ordem) > 60
ORDER BY canceladas DESC;
