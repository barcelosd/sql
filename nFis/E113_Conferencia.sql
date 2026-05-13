select

i.SEQINFADIC,
i.NUMERONF,
i.CODIGOPRODUTO,
lsp.BASECALCULOICMS,
lsp.VALORICMS,
i.VALORAJUSTE,
lec.VALORCOMPL,
(i.VALORAJUSTE - lec.VALORCOMPL) DIFERENCA

from
lctofissai le
left join
INFADICAPURACAOICMSSC I
on
i.CODIGOEMPRESA = le.CODIGOEMPRESA
and
i.CODIGOPESSOA = le.codigopessoa 
and
i.CHAVENFE = le.CHAVENFESAI
and
i.NUMERONF = le.NUMERONF
left join
lctofissaicompl lec
on
le.codigoempresa = lec.codigoempresa
and
le.codigoestab = lec.codigoestab
and
le.chavelctofissai = lec.chavelctofissai
and
lec.CODIGOPRODUTO = i.CODIGOPRODUTO
and 
lec.CODIGOOPERACAOFIS = 15066
left join
lctofissaiproduto lsp
on
lsp.codigoempresa = le.codigoempresa
and
lsp.codigoestab = le.codigoestab
and
lsp.CHAVELCTOFISSAI = le.CHAVELCTOFISSAI
and
lsp.CODIGOPRODUTO = lec.CODIGOPRODUTO


where le.codigoempresa = :codigoempresa 
and le.codigoestab = :codigoestab and le.DATALCTOFIS between :DataInicial.d and :DataFinal.d
and  i.numeronf is not null and i.VALORAJUSTE <> lec.VALORCOMPL     
