CREATE TABLE relatorio_diario AS

WITH tb_diario AS (
    SELECT  substr(dtcriacao,1,10) AS dtdia,
    count(distinct idtransacao) AS qtdtransacao
    
    FROM transacoes
    GROUP BY dtdia
    ORDER BY dtdia
),

tb_acum AS (
    SELECT *,
         sum(qtdtransacao) OVER (ORDER BY dtdia) AS qtdtransacaoacum
    FROM tb_diario
)

SELECT *
FROM tb_acum;