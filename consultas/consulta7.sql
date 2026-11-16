--- Corretoras que intermediaram um volume de compras acima da média das quatro.
--- A subconsulta escalar devolve essa média, um número só.
--- O volume conta a ponta de compra, para o mesmo negócio não entrar duas vezes.

SELECT
    r.codigo,
    r.nome,
    printf('R$ %.2f', SUM(n.preco_centavos * n.quantidade) / 100.0) AS volume
FROM negocio n
INNER JOIN ordem o ON o.id_ordem = n.id_ordem_compra
INNER JOIN conta ct ON ct.id_conta = o.id_conta
INNER JOIN corretora r ON r.cnpj = ct.cnpj_corretora
GROUP BY r.codigo, r.nome
HAVING SUM(n.preco_centavos * n.quantidade) > (
    SELECT AVG(volume_corretora)
    FROM (
        SELECT SUM(n2.preco_centavos * n2.quantidade) AS volume_corretora
        FROM negocio n2
        INNER JOIN ordem o2 ON o2.id_ordem = n2.id_ordem_compra
        INNER JOIN conta ct2 ON ct2.id_conta = o2.id_conta
        GROUP BY ct2.cnpj_corretora
    )
)
ORDER BY SUM(n.preco_centavos * n.quantidade) DESC;
