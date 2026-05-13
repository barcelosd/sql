insert into SPEDFIS0460
     (  CODIGOEMPRESA
     , CODIGOOBS
     , DESCROBS )

select  b.CODIGOEMPRESA, a.CODIGOOBS, a.DESCROBS from SPEDFIS0460 a
join
empresa b
on b.codigoempresa = :empresa_origem
where a.codigoempresa = :empresa_destino and a.CODIGOOBS in ( select distinct (CODIGOOBS0460) from CFOPCOMPLREGRA  where 
codigoempresa = 505 and CODIGOOBS0460 <> '')