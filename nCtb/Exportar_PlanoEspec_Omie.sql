select 
CLASSIFCONTA,
CONTACTB,
DESCRCONTA,
iif (NATURSALDO=1,'D','C') as NATURSALDO,
iif (TIPOCONTA=1,'S','A') as TIPOCONTA
from planoespec where codigoempresa = 9999
order by CLASSIFCONTA 