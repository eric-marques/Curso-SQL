SELECT 
    SUM(qtdePontos) AS saldo_total,
    SUM(CASE 
            WHEN qtdePontos > 0 THEN qtdePontos 
        END) AS total_pontos_positivos,

    SUM(CASE 
            WHEN qtdePontos < 0 THEN qtdePontos 
            ELSE 0 
        END) AS total_pontos_negativos,
        
    COUNT(CASE 
            WHEN qtdePontos < 0 THEN 1 
          END) AS qtd_transacoes_negativas

FROM transacoes

WHERE dtcriacao >= '2025-07-01'

  AND dtcriacao < '2025-08-01';