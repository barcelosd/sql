insert into LCTOFISSAISPEDD500
     (  CODIGOEMPRESA
     , CHAVELCTOFISSAI
     , CODIGOESTAB
     , DATALCTOFIS
     , VALORTERCEIRO
     , TIPOSERVICO
     , CODIGOCONSUMO
     , TIPOASSINANTE
     , FINALIDADEEMISSAO
     , TIPOFATURAMENTO
     , DEDUCOES
     , FORMAPAGAMENTO )


select b.CODIGOEMPRESA
     , b.CHAVELCTOFISSAI
     , b.CODIGOESTAB
     , b.DATALCTOFIS
     , 0 VALORTERCEIRO
     , null TIPOSERVICO
     , null CODIGOCONSUMO
     , 3 TIPOASSINANTE
     , null FINALIDADEEMISSAO
     , null TIPOFATURAMENTO
     , 0 DEDUCOES
     , null FORMAPAGAMENTO
      from lctofissai b
  left join  LCTOFISSAISPEDD500 a

  on a.codigoempresa = b.codigoempresa
  and a.codigoestab = b.codigoestab
  and a.chavelctofissai = b.chavelctofissai
 where b.CODIGOEMPRESA = :CODIGOEMPRESA
   and b.CODIGOESTAB = :CODIGOESTAB
   and b.datalctofis between :DataInicial and :DataFinal
   and b.CDMODELO = '21'
   and a.CHAVELCTOFISSAI is null