WITH tb_primeiro_dia AS (
    SELECT DISTINCT idCliente
    FROM transacoes
    WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
),

tb_dias_cursos AS (
    SELECT DISTINCT
           idCliente, 
           substr(DtCriacao, 1, 10) AS presentedia
    FROM transacoes
    WHERE DtCriacao >= '2025-08-25' 
      AND DtCriacao < '2025-08-30'
),

tb_cliente_dias AS (
    SELECT t1.idCliente,
           count(DISTINCT t2.presentedia) AS qtdedias
    FROM tb_primeiro_dia AS t1
    LEFT JOIN tb_dias_cursos AS t2
      ON t1.idCliente = t2.idCliente
    GROUP BY t1.idCliente
)

SELECT 
    avg(qtdedias) AS media_dias, 
    max(qtdedias) AS max_dias,   
    min(qtdedias) AS min_dias
FROM tb_cliente_dias;