select 
'ENTRADAS' as TipoMovimento, 
count (LE.chavelctofisent) as Quantidade, 
case ORIGEMDADO
when 1 then 'INTEGRACAO'
when 2 then 'DIGITADO'
when 3 then 'IMPORTADO'
Else 0
End FORMA,
U.NOMEUSUARIO
 
from lctofisent LE inner join usuario U on LE.CODIGOUSUARIO = U.CODIGOUSUARIO 
where LE.DATAHORALCTOFIS between
'01.03.2021 00:00:01' and '01.03.2021 12:00:00'


GROUP BY  TipoMovimento, ORIGEMDADO , NOMEUSUARIO 

union
select 
'SAIDAS' as TipoMovimento, 
count (LE.chavelctofissai) as Quantidade, 
case ORIGEMDADO
when 1 then 'INTEGRACAO'
when 2 then 'DIGITADO'
when 3 then 'IMPORTADO'
Else 0
End FORMA,
U.NOMEUSUARIO
 
from lctofisSAI LE inner join usuario U on LE.CODIGOUSUARIO = U.CODIGOUSUARIO 
where LE.DATAHORALCTOFIS between
'01.03.2021 00:00:01' and '01.03.2021 12:00:00'


GROUP BY  TipoMovimento, ORIGEMDADO , NOMEUSUARIO 

union
select 
'CONTABIL' as TipoMovimento, 
count (LE.chavelctoctb) as Quantidade, 
case ORIGEMDADO
when 1 then 'INTEGRACAO'
when 2 then 'DIGITADO'
when 3 then 'IMPORTADO'
Else 0
End FORMA,
U.NOMEUSUARIO
 
from lctoctb LE inner join usuario U on LE.CODIGOUSUARIO = U.CODIGOUSUARIO 
where LE.DATAHORALCTOctb between
'01.03.2021 00:00:01' and '01.03.2021 12:00:00'


GROUP BY  TipoMovimento, ORIGEMDADO , NOMEUSUARIO 
