-- SELECT IdProduto,
--        count(*)

-- FROM transacao_produto

-- GROUP BY IdProduto

SELECT 
    idCliente,
    SUM(qtdePontos) AS total_pontos,
    COUNT(IdTransacao) AS total_transacoes
FROM 
    transacoes
WHERE 
    dtcriacao >= '2025-07-01' 
    AND dtcriacao < '2025-08-01'
GROUP BY 
    idCliente
HAVING 
    SUM(qtdePontos) > 4000 
ORDER BY 
    total_pontos DESC
LIMIT 10;