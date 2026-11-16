--- Volume (em reais) negociado de cada companhia listada na bolsa
--- O COALESCE trata os nulls da empresa que tava suspensa 
--- e não tem nenhum negócio

SELECT
    c.razao_social,
    a.ticker,
    COUNT(n.id_negocio) AS qtd_negocios,
    printf(
        'R$ %.2f',
        COALESCE(SUM(n.preco_centavos * n.quantidade) / 100.0, 0)
    ) AS volume,
    COALESCE(MAX(n.instante), 'nenhum negocio') AS ultimo_negocio
FROM companhia c
LEFT JOIN ativo a ON a.cnpj_companhia = c.cnpj
LEFT JOIN ordem o
    ON o.ticker = a.ticker
    AND o.lado = 'compra'
    AND o.situacao = 'executada'
LEFT JOIN negocio n ON n.id_ordem_compra = o.id_ordem
GROUP BY c.razao_social, a.ticker
ORDER BY SUM(n.preco_centavos * n.quantidade) DESC;
