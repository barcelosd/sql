delete from lctofisent le where
le.codigoempresa = :CODIGOEMRPESA
and
le.CODIGOESTAB = :CODIGOESTAB
and
le.DATALCTOFIS between :DataInicial and :DataFinal 
and
le.CHAVELCTOFISENT in (
select le1.chavelctofisent from lctofisent le1
left join lctofisentcfop lec
on
le1.codigoempresa = lec.codigoempresa
and
le1.codigoestab = lec.codigoestab
and
le1.CHAVELCTOFISENT = lec.CHAVELCTOFISENT
where
le1.codigoempresa = le.codigoempresa
and
le1.CODIGOESTAB = le.codigoestab
and
le1.CHAVELCTOFISENT = le.CHAVELCTOFISENT
and
lec.CHAVELCTOFISENT is null)


--delete from lctofisentcfop where codigoempresa = 102 and chavelctofisent = 6155