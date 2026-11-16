--- Companhias que fecharam pelo menos um negócio em outubro de 2026.
--- EXISTS só responde se existe. O LIKE aceita qualquer dia do mês.

SELECT
    c.razao_social
FROM companhia c
WHERE EXISTS (
    SELECT 1
    FROM ativo a
    INNER JOIN ordem o ON o.ticker = a.ticker
    WHERE a.cnpj_companhia = c.cnpj
      AND o.situacao = 'executada'
      AND o.data_pregao LIKE '2026-10-%'
)
ORDER BY c.razao_social ASC;
