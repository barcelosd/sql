insert into SPEDFIS0460
     (  CODIGOEMPRESA
     , CODIGOOBS
     , DESCROBS )

select  b.CODIGOEMPRESA, a.CODIGOOBS, a.DESCROBS from SPEDFIS0460 a
join
empresa b
on b.codigoempresa = :empresa_destino
where a.codigoempresa = :empresa_origem and a.CODIGOOBS = :cod_obs