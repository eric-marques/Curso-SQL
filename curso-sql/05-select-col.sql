SELECT  IdCliente, 
      --QtdePontos, 
      --QtdePontos + 10,
      --QtdePontos * 2 AS PontosDobrados,
     DtCriacao,
     substr(DtCriacao, 1, 19) AS DtSubstring,
     datetime( substr(DtCriacao, 1, 19)) AS Dtsubstringnova,
     strftime('%w', datetime( substr(DtCriacao, 1, 19))) AS DiaSemana

FROM Clientes
LIMIT 10;