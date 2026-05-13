with c as (
   select
      rdb$set_context('USER_TRANSACTION','SEQ',
        cast(coalesce(rdb$get_context('USER_TRANSACTION','SEQ'),0) as integer) + 1) s,
        cast(rdb$get_context('USER_TRANSACTION','SEQ') as integer) g
   from rdb$database
)

select
   (select c.g from c where c.s >= 0) seq
from funcpessoa fp



with c as (
   select
      rdb$set_context('USER_TRANSACTION','SEQ',
        cast(coalesce(rdb$get_context('USER_TRANSACTION','SEQ'),0) as integer) + 1) s,
        cast(rdb$get_context('USER_TRANSACTION','SEQ') as integer) g
   from rdb$database
)

select (select c.g from c where c.s >= 0) seq, codigoempresa, codigoesocialtransacao
from ( 
select codigoempresa, codigoesocialtransacao
from esocialtransacao
where codigoesocialtransacao < 12
union
select codigoempresa, codigoesocialtransacao
from esocialtransacao
where codigoesocialtransacao >= 12)