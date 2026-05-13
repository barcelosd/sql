select
A.Y570||'|'||
A.INSCRFEDERAL||'|'||
A.NOMEPESSOA||'|'||
A.C1||'|'||
A.CODIGOIMPOSTO||'|'||
replace(A.BASECALCULO,'.',',')||'|'||
replace(A.C2,'.',',')||'|'||
replace(A.VALOR,'.',',')||'|'
from (
select
'Y570' Y570, 
replace(replace (replace(p.INSCRFEDERAL,'-',''),'.',''),'/','') INSCRFEDERAL,
upper (p.NOMEPESSOA) NOMEPESSOA,
'N' C1,
lsr.CODIGOIMPOSTOCSLL CODIGOIMPOSTO, 
sum(lsp.BASECALCULO) BASECALCULO,
'0' C2,
sum(lsp.VALOR) VALOR

from
lctofissai ls
join
lctofissairetido lsr
on
ls.CODIGOEMPRESA = lsr.CODIGOEMPRESA
and
ls.CHAVELCTOFISSAI = lsr.CHAVELCTOFISSAI
join
LCTOFISSAIRETIDOPAGAMENTO lsp
on
ls.CODIGOEMPRESA = lsp.CODIGOEMPRESA
and
ls.CHAVELCTOFISSAI = lsp.CHAVELCTOFISSAI
join
pessoa p
on
p.codigopessoa = ls.CODIGOPESSOA

where
ls.CODIGOEMPRESA = :CodigoEmpresa
and
lsp.TIPOIMPOSTO = 26
and
lsp.DATAPAGAMENTO between :DataInicial.d and :DataFinal.d

group by
1,2,3,4,5,7

UNION 

select
'Y570',
replace(replace (replace(p.INSCRFEDERAL,'-',''),'.',''),'/',''),
upper (p.NOMEPESSOA),
'N',
lsr.CODIGOIMPOSTOIRRF,
sum(lsp.BASECALCULO) BASECALCULO,
sum(lsp.VALOR)VALOR,
'0' 


from
lctofissai ls
join
lctofissairetido lsr
on
ls.CODIGOEMPRESA = lsr.CODIGOEMPRESA
and
ls.CHAVELCTOFISSAI = lsr.CHAVELCTOFISSAI
join
LCTOFISSAIRETIDOPAGAMENTO lsp
on
ls.CODIGOEMPRESA = lsp.CODIGOEMPRESA
and
ls.CHAVELCTOFISSAI = lsp.CHAVELCTOFISSAI
join
pessoa p
on
p.codigopessoa = ls.CODIGOPESSOA

where
ls.CODIGOEMPRESA = :CodigoEmpresa
and
lsp.TIPOIMPOSTO = 20
and
lsp.DATAPAGAMENTO between :DataInicial.d and :DataFinal.d

group by
1,2,3,4,5,8 ) as A
