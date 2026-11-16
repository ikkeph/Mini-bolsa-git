--- Corretoras com mais de 15 contas bloqueadas.
--- Conta a conta, não a ordem.

SELECT
    r.codigo,
    r.nome,
    COUNT(c.id_conta) AS contas_bloqueadas
FROM corretora r
INNER JOIN conta c ON c.cnpj_corretora = r.cnpj
WHERE c.situacao = 'bloqueada'
GROUP BY r.codigo, r.nome
HAVING COUNT(c.id_conta) > 15
ORDER BY contas_bloqueadas DESC;
