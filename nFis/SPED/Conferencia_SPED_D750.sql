
select CASE lsd.FORMAPAGAMENTO
           WHEN 0 THEN 'Pre-Pago'
           WHEN 1 THEN 'Pos-Pago'
       end FORMAPAGAMENTO, -- Total Acumulado
 sum(case
         when lsp.INDICADORSITTRIBUT = 0 then lsp.VALORTOTAL
         else 0
     end) + sum(case
                    when lsp.INDICADORSITTRIBUT = 1 then lsp.VALORTOTAL
                    else 0
                end) + SUM(lsd.VALORTERCEIRO) - Sum(lsd.DEDUCOES) as TOTAL_ACUMULADO,
 sum(lsp.VALORDESPESA) as VALORDESPESA, -- Total Tributado
 sum(case
         when lsp.INDICADORSITTRIBUT = 0 then lsp.VALORTOTAL
         else 0
     end) as TOTAL_TRIBUTADO,
 sum(lsp.BASECALCULOICMS) as BASECALCULOICMS, -- Total Não Tributado
 sum(case
         when lsp.INDICADORSITTRIBUT = 1 then lsp.VALORTOTAL
         else 0
     end) as TOTAL_NAO_TRIBUTADO,
 sum(lsp.VALORICMS) as VALORICMS,
 sum(lsd.VALORTERCEIRO) as VALORTERCEIRO,
 sum(lspc.VALORPIS) as VALORPIS,
 sum(lsp.VALORDESCONTO) as VALORDESCONTO,
 sum(lspc.VALORCOFINS) as VALORCOFINS,
 sum(lsd.DEDUCOES) as DEDUCOES
from lctofissai ls
join lctofissaiproduto lsp on ls.CODIGOEMPRESA = lsp.CODIGOEMPRESA
and ls.CODIGOESTAB = lsp.CODIGOESTAB
and ls.CHAVELCTOFISSAI = lsp.CHAVELCTOFISSAI
join lctofissaipiscofins lspc on ls.CODIGOEMPRESA = lspc.CODIGOEMPRESA
and ls.CODIGOESTAB = lspc.CODIGOESTAB
and ls.CHAVELCTOFISSAI = lspc.CHAVELCTOFISSAI
and lsp.SEQ = lspc.SEQ
join LCTOFISSAISPEDD500 lsd on ls.CODIGOEMPRESA = lsd.CODIGOEMPRESA
and ls.CODIGOESTAB = lsd.CODIGOESTAB
and ls.CHAVELCTOFISSAI = lsd.CHAVELCTOFISSAI
where ls.CODIGOEMPRESA = 117
  and ls.DATALCTOFIS = '13.11.2025'
group by lsd.FORMAPAGAMENTO
order by lsd.FORMAPAGAMENTO;