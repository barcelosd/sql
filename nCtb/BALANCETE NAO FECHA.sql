select 
distinct
a.CONTACTBDEB,
b.DESCRCONTA

from
lctoctb a
left join 
planoespec b
on a.CODIGOEMPRESA = b.CODIGOEMPRESA
and a.CONTACTBDEB = b.contactb
where
a.CODIGOEMPRESA = 41 
and
a.DATALCTOCTB  = '30.09.2021'
and
a.CODIGOORIGLCTOCTB = 'IP'
and
a.CONTACTBDEB > 0 
and
b.DESCRCONTA is null


union

select 
distinct
a.CONTACTBCRED,
b.DESCRCONTA

from
lctoctb a
left join 
planoespec b
on a.CODIGOEMPRESA = b.CODIGOEMPRESA
and a.CONTACTBCRED = b.contactb
where
a.CODIGOEMPRESA = 41 
and
a.DATALCTOCTB  = '30.09.2021'
and
a.CODIGOORIGLCTOCTB = 'IP'
and
a.CONTACTBCRED > 0 
and
b.DESCRCONTA is null   