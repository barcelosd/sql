-- update no postgre

update CFOP SET CODIGOTABCTBFISVLRCONTABIL = -- remover apelido C1, o postgre não permite adicionar apelidos na tabela que será alterada 
(
SELECT 
C3.CODIGOTABCTBFISVLRCONTABIL
FROM 
(

select
c.codigoempresa,
c.codigoestab,
left (c.codigocfop::text, 4) codigocfop, -- converter CODIGOCFOP para texto para usar a função LEFT()
c.CODIGOTABCTBFISVLRCONTABIL
from
cfop c  where 

c.CODIGOCFOP::text like '%002' and c.CODIGOTABCTBFISVLRCONTABIL > 0 -- converter CODIGOCFOP para texto para usar a função LIKE
) C3 WHERE CFOP.CODIGOEMPRESA = C3.CODIGOEMPRESA AND CFOP.CODIGOESTAB = C3.CODIGOESTAB AND CFOP.CODIGOCFOP = C3.CODIGOCFOP::int -- substituir apelido C1 para o nome da tabela CFOP e, converter CODIGOCFOP C3 da subseleção em inteiro 
)