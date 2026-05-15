insert into OUTRAOPERACAOICMSSC (CODIGOEMPRESA, CODIGOESTAB,
CODIGOOPERACAOFIS, DATALCTOFIS, SEQ, VALOROUTRAOPERACAOFIS,
ORIGEMOPERACAOFIS, OBSERVOUTRAOPERACAOFIS, NUMERODOCUMENTO, NUMEROPROCESSO,
ORIGEMPROCESSO, DESCRPROCESSO, COMPLEMENTO, ORIGEMDADO, CODIGOTABCTBFIS,
OBRIGACAOESPECIAL, CODIGOOPERACAOFISSPED)
select le.codigoempresa,
       le.codigoestab,
       lec.CODIGOOPERACAOFIS,
       cast(:DataFinal as date) DATALCTOFIS,
       99 SEQ,
       SUM(LEC.VALORCOMPL) VALOROUTRAOPERACAOFIS,
       null ORIGEMOPERACAOFIS,
            null OBSERVOUTRAOPERACAOFIS,
                 null NUMERODOCUMENTO,
                      null NUMEROPROCESSO,
                           null ORIGEMPROCESSO,
                                null DESCRPROCESSO,
                                     null COMPLEMENTO,
                                          2 ORIGEMDADO,
                                          null CODIGOTABCTBFIS,
                                               null OBRIGACAOESPECIAL,
                                                    null
CODIGOOPERACAOFISSPED
from lctofisent le
join lctofisentcompl lec on le.codigoempresa = lec.codigoempresa
and le.CODIGOESTAB = lec.codigoestab
and le.chavelctofisent = lec.chavelctofisent
where le.codigoempresa = :codigoempresa
  and le.codigoestab = :codigoestab
  and le.datalctofis between :DataInicial and :DataFinal
  and lec.CODIGOOPERACAOFIS = 100156
group by 1,
         2,
         3,
         4,
         5
insert into INFADICAPURACAOICMSSC (CODIGOEMPRESA, CODIGOESTAB,
CODIGOOPERACAOFIS, DATALCTOFIS, SEQ, SEQINFADIC, CODIGOPESSOA, CODIGOMODELO,
 SERIE, SUBSERIE, NUMERONF, DATADOCUMENTO, CODIGOPRODUTO, VALORAJUSTE,
CHAVENFE)
select le.codigoempresa,
       le.codigoestab,
       lec.CODIGOOPERACAOFIS,
       cast(:DataFinal as date) DATALCTOFIS,
       99 SEQ,
       null SEQINFADIC,
            le.CODIGOPESSOA,
            le.CDMODELO,
            le.SERIENF,
            le.SUBSERIENF,
            le.NUMERONF,
            le.DATAEMISSAO,
            lec.CODIGOPRODUTO,
            LEC.VALORCOMPL VALORAJUSTE,
            le.CHAVENFEENT
from lctofisent le
join lctofisentcompl lec on le.codigoempresa = lec.codigoempresa
and le.CODIGOESTAB = lec.codigoestab
and le.chavelctofisent = lec.chavelctofisent
where le.codigoempresa = :codigoempresa
  and le.codigoestab = :codigoestab
  and le.datalctofis between :DataInicial and :DataFinal
  and lec.CODIGOOPERACAOFIS = 100156