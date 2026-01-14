SELECT 
       T2.DescCategoriaProduto,
       COUNT(DISTINCT T1.IdProduto)
FROM transacao_produto AS T1

LEFT JOIN produtos AS T2
ON T1.IdProduto = T2.IdProduto 
 
GROUP by t2.DescCategoriaProduto 
