SELECT idcliente,
        qtdepontos,
        CASE
            WHEN qtdepontos >= 20000 THEN 'Ouro'
            WHEN qtdepontos >= 10000 THEN 'Prata'
            WHEN qtdepontos >= 5000 THEN 'Bronze'
            ELSE 'Comum'
        END AS categoria,

        CASE
            WHEN qtdepontos >= 5000 THEN 1
            ELSE 0
        END AS elegivel_para_premio    

FROM clientes

ORDER BY qtdepontos DESC;

