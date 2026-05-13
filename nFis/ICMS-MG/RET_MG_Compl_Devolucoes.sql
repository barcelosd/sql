update lctofisentcompl lec
set lec.CODIGOPRODUTO =
  (select lep.codigoproduto
   from lctofisentproduto lep
   where lep.codigoempresa = lec.codigoempresa
     and lep.CODIGOESTAB = lec.codigoestab
     and lep.CHAVELCTOFISENT = lec.chavelctofisent
     and lep.BASECALCULOICMS = lec.BASECALCULOCOMPL
     and (lep.seq*2 = lec.seq
          or (lep.seq*2)-1 = lec.seq))
where lec.codigoempresa = :CODIGOEMPRESA
  and lec.codigoestab = :CODIGOESTAB
  and lec.datalctofis between :DataInicial and :DataFinal
  and lec.CODIGOOPERACAOFIS in (28248,28247)