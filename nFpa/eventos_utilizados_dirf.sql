select distinct
e.codigoevento,
e.descrevento,
e.INCIDESOCIALCP,
e.INCIDESOCIALFGTS,
e.INCIDESOCIALIRRF,
e.CODIGOEVENTOESOCIAL,
ee.natureza,
u.nomeusuario,
e.datahoralcto,
count(*)

from
calculoevento ce join evento e
on
e.codigoevento = ce.codigoevento
join
periodocalculo p
on
p.codigoempresa = ce.codigoempresa
and
p.codigopercalculo = ce.codigopercalculo
join
usuario u
on
u.codigousuario = e.codigousuario
join
esocialevento ee
on
ee.codigoeventoesocial = e.codigoeventoesocial

where 
:ce.codigoempresa.i.n
and
p.datainicialfolha between :DataInicial.d and :DataFinal.d
and ce.codigoevento < 5000

group by 1,2,3,4,5,6,7,8,9
order by 1
