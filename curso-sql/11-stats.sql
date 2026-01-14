SELECT round(avg(qtdePontos), 2),
       1. * sum(qtdePontos) / count(idCliente),
       min(qtdePontos),
       max(qtdePontos),
       sum(flTwitch), 
       sum(flEmail)

FROM clientes