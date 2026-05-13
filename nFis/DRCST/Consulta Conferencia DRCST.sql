select
a.codigoempresa,
a.codigoestab,
a.CODIGOPRODUTO,
c.DESCRPRODUTO,
SUM(B.QUANTIDADE) as QUANTIDADE_ENTRADA,
SUM(B.BASECALCULOSUBTRIBUT) as BC_ST_ENTRADA,
SUM(B.VALORSUBTRIBUT) as ST_ENTRADA,
SUM(A.QUANTIDADE) AS QUANTIDADE_SAIDAS,
SUM(A.BASECALCULOSUBTRIBUT) as BC_ST_SAIDAS,
SUM(A.VALORSUBTRIBUT) as TOTAL_ST_SAIDAS,
(SUM(B.QUANTIDADE) - SUM(a.QUANTIDADE)) as SALDO_FINAL
FROM LCTOFISSAIPRODUTO A inner JOIN LCTOFISENTPRODUTO B ON A.CODIGOEMPRESA=B.CODIGOEMPRESA AND A.CODIGOESTAB=B.CODIGOESTAB 
inner join produto c on a.codigoempresa=c.codigoempresa and a.codigoproduto=c.codigoproduto and a.CODIGOPRODUTO=b.codigoproduto 
where a.codigoempresa= :Empresa 
and a.datalctofis between:Datainicial.d and :Datafinal.d 
GROUP BY 
a.codigoempresa,
a.codigoestab,
a.CODIGOPRODUTO,
c.DESCRPRODUTO
having
(SUM(B.QUANTIDADE) - SUM(a.QUANTIDADE)) > 0