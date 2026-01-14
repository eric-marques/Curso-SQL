-- Cria a tabela apenas se não existir
CREATE TABLE IF NOT EXISTS clientes_d28 (
    idcliente TEXT PRIMARY KEY,
    qtdetransacoes INTEGER
);

-- Limpa os dados existentes
DELETE FROM clientes_d28;

-- Insere os dados atualizados (últimos 28 dias)
INSERT INTO clientes_d28
SELECT
    idcliente,
    COUNT(DISTINCT IdTransacao) AS qtdetransacoes
FROM transacoes
WHERE date(DtCriacao) >= date('now', '-28 days')
GROUP BY idcliente;

-- Consulta final
SELECT * FROM clientes_d28;
