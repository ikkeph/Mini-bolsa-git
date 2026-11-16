--- Os dez maiores saldos.
--- Depósito e recebimento entram. Retirada e pagamento saem.
--- A CTE separa esse sinal do SELECT de fora.

WITH movimento AS (
    SELECT
        id_conta,
        CASE
            WHEN tipo IN ('deposito', 'recebimento') THEN valor_centavos
            ELSE -valor_centavos
        END AS sinal
    FROM lancamento
)
SELECT
    i.nome,
    ct.id_conta,
    printf('R$ %.2f', SUM(m.sinal) / 100.0) AS saldo
FROM conta ct
INNER JOIN investidor i ON i.cpf = ct.cpf
INNER JOIN movimento m ON m.id_conta = ct.id_conta
GROUP BY ct.id_conta, i.nome
ORDER BY SUM(m.sinal) DESC
LIMIT 10;

--- Primeira transação. O SAVEPOINT marca o lugar.
--- O insert de teste é desfeito. O COMMIT guarda o banco como estava.

BEGIN;
SAVEPOINT antes_do_teste;
INSERT INTO investidor (cpf, nome, data_nascimento, contato)
VALUES ('00000000000', 'Teste', '2000-01-01', 'teste@email.com');
ROLLBACK TO antes_do_teste;
COMMIT;

--- Segunda transação. O insert entra e o ROLLBACK tira ele inteiro.

BEGIN;
INSERT INTO investidor (cpf, nome, data_nascimento, contato)
VALUES ('00000000001', 'Teste Dois', '2000-01-01', 'dois@email.com');
ROLLBACK;
