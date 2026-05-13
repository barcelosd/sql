update lctofisent LE set LE.cdsituacao = 8 where LE.codigoempresa = :pCODIGOEMPRESA and LE.chavelctofisent in
(
select 
le1.CHAVELCTOFISENT
from
lctofisent le1
join
pessoa p
on
le1.CODIGOPESSOA = p.CODIGOPESSOA
where
le1.codigoempresa = LE.CODIGOEMPRESA
and
le1.CODIGOESTAB = :pCODIGOESTAB
and  LE1.datalctofis between :pDataIncial and :pDataFinal
and
replace (replace(replace (p.INSCRFEDERAL,'.',''),'/',''),'-','') <>  
right (left (le.CHAVENFEENT,20 ),14)
and 
le.EMITENTENF = 'T'
)