update CFOP C1 SET C1.CODIGOTABCTBFISVLRCONTABIL = 
(
SELECT 
C3.CODIGOTABCTBFISVLRCONTABIL
FROM 
(

select
c.codigoempresa,
c.codigoestab,
left (c.codigocfop,4) codigocfop,
c.CODIGOTABCTBFISVLRCONTABIL
from
cfop c  where 

c.CODIGOCFOP like '%002' and c.CODIGOTABCTBFISVLRCONTABIL > 0
) C3 WHERE C1.CODIGOEMPRESA = C3.CODIGOEMPRESA AND C1.CODIGOESTAB = C3.CODIGOESTAB AND C1.CODIGOCFOP = C3.CODIGOCFOP
) where char_length(trim(codigocfop)) = 4 


--POSTGRES

UPDATE cfop c1
SET codigotabctbvlrcontabil = c3.codigotabctbvlrcontabil
FROM (
    SELECT
        c.codigoempresa,
        c.codigoestab,
        LEFT(c.codigocfop, 4) AS codigocfop,
        c.codigotabctbvlrcontabil
    FROM
        cfop c
    WHERE
        c.codigocfop LIKE '%002'
        AND c.codigotabctbvlrcontabil > 0
) AS c3
WHERE
    c1.codigoempresa = c3.codigoempresa
    AND c1.codigoestab = c3.codigoestab
    AND c1.codigocfop = c3.codigocfop
    AND CHAR_LENGTH(TRIM(c1.codigocfop)) = 4;