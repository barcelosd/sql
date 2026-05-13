DELETE FROM LCTOFISENTcfop WHERE  codigoempresa = :codigoempresa and codigoestab = :codigoestab
  and datalctofis between :DataInicial and :DataFinal

insert into LCTOFISENTCFOP (CODIGOEMPRESA , CHAVELCTOFISENT , CODIGOCFOP ,
TIPOIMPOSTO , ALIQIMPOSTO , DATALCTOFIS , CODIGOESTAB ,
VALORCONTABILIMPOSTO , BASECALCULOIMPOSTO , VALORIMPOSTO , ISENTASIMPOSTO ,
OUTRASIMPOSTO , VALOREXVALORADICIONAL , CODIGOTABCTBFIS)
select CODIGOEMPRESA,
       CHAVELCTOFISENT,
       CODIGOCFOP,
       1 as TIPOIMPOSTO,
       ALIQICMS as ALIQIMPOSTO,
       DATALCTOFIS,
       CODIGOESTAB,
       Sum(VALORTOTAL) + SUM(VALORIPI)+ SUM(VALORSUBTRIBUT) -
SUM(VALORDESCONTO) + SUM(VALORDESPESA )as VALORCONTABILIMPOSTO,
                                                                          
            Sum(BASECALCULOICMS) as BASECALCULOIMPOSTO,
                                                                          
            Sum(VALORICMS) as VALORIMPOSTO,
                                                                          
            Sum(ISENTASICMS) as ISENTASIMPOSTO,
                                                                          
            Sum(OUTRASICMS) as OUTRASIMPOSTO,
                                                                          
            0 as VALOREXVALORADICIONAL,
                                                                          
            null as CODIGOTABCTBFIS
from LCTOFISENTPRODUTO
where codigoempresa = :codigoempresa and codigoestab = :codigoestab
  and datalctofis between :DataInicial and :DataFinal
group by CODIGOEMPRESA,
         CHAVELCTOFISENT,
         CODIGOCFOP,
         TIPOIMPOSTO,
         ALIQIMPOSTO,
         DATALCTOFIS,
         CODIGOESTAB,
         VALOREXVALORADICIONAL,
         CODIGOTABCTBFIS