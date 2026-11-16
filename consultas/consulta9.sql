--- Quantas ações de papel suspenso cada corretora ainda guarda na custódia.
--- IN busca os tickers cuja situação é suspenso.

SELECT
    r.nome,
    SUM(k.quantidade) AS acoes_suspensas
FROM custodia k
INNER JOIN conta c ON c.id_conta = k.id_conta
INNER JOIN corretora r ON r.cnpj = c.cnpj_corretora
WHERE k.ticker IN (
    SELECT ticker
    FROM ativo
    WHERE situacao = 'suspenso'
)
GROUP BY r.nome
ORDER BY acoes_suspensas DESC;
