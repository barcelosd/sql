insert into SERVICOMUNICIPAL
     (  ID
     , TIPO
     , CODIGO
     , DESCRICAO
     , SIGLAESTADO
     , CODIGOMUNIC )

select  (select max(id)+1 from servicomunicipal)

, TIPO, lpad (replace(CODIGO,'.',''),4,0)||'01' as CODIGO, DESCRICAO, SIGLAESTADO, CODIGOMUNIC 
from SERVICOMUNICIPAL 
where 

siglaestado is null  and CHAR_LENGTH(codigo) <> 2
order by codigo 

