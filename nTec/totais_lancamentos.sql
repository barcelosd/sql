Select 
codigoempresa,
ORIGEMDADO,
count(chavelctoctb) as TotalLancamentos,
extract(month from DATAHORALCTOCTB) as mes,
extract(year from DATAHORALCTOCTB) as ano
from lctoctb where codigoempresa = 1
group by
codigoempresa,
ORIGEMDADO,
extract(month from DATAHORALCTOCTB),
extract(year from DATAHORALCTOCTB)
order by CODIGOEMPRESA, ORIGEMDADO, extract(year from
DATAHORALCTOCTB),extract(month from DATAHORALCTOCTB)
       