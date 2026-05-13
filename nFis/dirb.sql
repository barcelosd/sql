select
lsp.codigocfop,
bn.codigobeneficiodirbi,
sum(lsp.valortotal)

from
lctofissaiproduto lsp
join
cfop c
on
c.codigoempresa = lsp.codigoempresa
and
c.codigoestab = lsp.codigoestab
and
c.codigocfop = lsp.codigocfop 
and c.calculadirbi = 1
join
produto p
on
lsp.codigoempresa = p.codigoempresa
and
lsp.codigoproduto = p.codigoproduto
join
opcaodirbibeneficio op
on
op.codigoempresa = lsp.codigoempresa
join 
beneficiodirbiregracfg  b
on
op.codigobeneficiodirbi = b.codigobeneficiodirbi
join
beneficiodirbiregracfgncm bn
on
bn.codigobeneficiodirbi = b.codigobeneficiodirbi
and
bn.codigoncm  = p.codigoncm
                             
where lsp.codigoempresa = :codigoempresa and lsp.datalctofis between :DataInicial.d and :DataFinal.d
group by 1,2 


union

select
lsp.codigocfop,
bn.codigobeneficiodirbi,
sum(lsp.valortotal)

from
lctofisentproduto lsp
join
cfop c
on
c.codigoempresa = lsp.codigoempresa
and
c.codigoestab = lsp.codigoestab
and
c.codigocfop = lsp.codigocfop
and c.calculadirbi = 1
join
produto p
on
lsp.codigoempresa = p.codigoempresa
and
lsp.codigoproduto = p.codigoproduto
join
opcaodirbibeneficio op
on
op.codigoempresa = lsp.codigoempresa
join 
beneficiodirbiregracfg  b
on
op.codigobeneficiodirbi = b.codigobeneficiodirbi
join
beneficiodirbiregracfgncm bn
on
bn.codigobeneficiodirbi = b.codigobeneficiodirbi
and
bn.codigoncm  = p.codigoncm
                             
where lsp.codigoempresa = :codigoempresa and lsp.datalctofis between :DataInicial.d and :DataFinal.d
group by 1,2 

