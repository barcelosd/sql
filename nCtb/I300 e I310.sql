select aa, bb, cc, dd, ee, ff from (
select
'I300' as aa,
lpad(EXTRACT(DAY FROM a.datasaldo),2,0) || lpad(EXTRACT(MONTH FROM
a.datasaldo),2,0) || lpad(EXTRACT(YEAR FROM a.datasaldo),4,0) AS bb,
' ' as cc,
' ' as dd,
' ' as ee,
' ' as ff,
a.DATASALDO as gg
from SALDOCTB a where codigoempresa = :empresa and a.datasaldo between :data_inicial and :data_final and (a.VALORDEB <> 0 or a.VALORCRED <> 0)
group by
'I300', 
' ',
' ',
' ',
' ',
' ',
' ',
a.DATASALDO
UNION all
select
'I310' as aa,
b.CLASSIFCONTA as bb,
a.CONTACTB as cc,
' ' as dd,
a.VALORDEB as ee,
a.VALORCRED as ff,
a.DATASALDO
from SALDOCTB a
left join PLANOESPEC b on 
a.CODIGOEMPRESA = b.CODIGOEMPRESA and a.CONTACTB = b.CONTACTB
where a.codigoempresa = :empresa 
and a.datasaldo between :data_inicial and :data_final 
and (VALORDEB <> 0 or VALORCRED <> 0) ) s1
order by gg
