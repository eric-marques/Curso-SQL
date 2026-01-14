-- SELECT * 
-- FROM Clientes
-- ORDER BY QtdePontos DESC
-- LIMIT 10;

SELECT *

FROM clientes

WHERE flTwitch = 1 

ORDER BY dtcriacao ASC, qtdePontos DESC 

LIMIT 10;