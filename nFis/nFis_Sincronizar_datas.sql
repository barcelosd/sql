update lctofisentproduto  lep set 
lep.datalctofis = (select le.datalctofis from lctofisent le where le.CODIGOEMPRESA = lep.codigoempresa and le.CHAVELCTOFISENT = lep.chavelctofisent)
where
lep.codigoempresa = :CODIGOEMPRESA
and
lep.chavelctofisent in (
select
le1.CHAVELCTOFISENT
from
lctofisent le1
left join 
lctofisentproduto lep1
on
le1.codigoempresa = lep1.codigoempresa
and
le1. chavelctofisent = lep1.chavelctofisent
where
le1.CODIGOEMPRESA = :CODIGOEMPRESA
AND
LE1.DATALCTOFIS BETWEEN :DATAINICIAL.d and :DATAFINAL.d
AND LE1.DATALCTOFIS <> LEP1.DATALCTOFIS); 


update lctofisentpiscofins  lep set 
lep.datalctofis = (select le.datalctofis from lctofisent le where le.CODIGOEMPRESA = lep.codigoempresa and le.CHAVELCTOFISENT = lep.chavelctofisent)
where
lep.codigoempresa = :CODIGOEMPRESA
and
lep.chavelctofisent in (
select
le1.CHAVELCTOFISENT
from
lctofisent le1
left join 
lctofisentpiscofins lep1
on
le1.codigoempresa = lep1.codigoempresa
and
le1. chavelctofisent = lep1.chavelctofisent
where
le1.CODIGOEMPRESA = :CODIGOEMPRESA
AND
LE1.DATALCTOFIS BETWEEN :DATAINICIAL.d and :DATAFINAL.d
AND LE1.DATALCTOFIS <> LEP1.DATALCTOFIS);