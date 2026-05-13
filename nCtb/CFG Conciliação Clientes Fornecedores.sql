insert into CFGCONCILHISTCOMPL
     (  CLIENTEFORNECEDOR
     , CODIGOHISTCTB
     , ORDEMCOMPLEM )
select 1 as CLIENTEFORNECEDOR
     , CODIGOHISTCTB
     , 1 as ORDEMCOMPLEM from lctoctb 
where CONTACTBDEB in ( 
 select CONTACTB from planoespec 
  where
    CLASSIFCONTA in (select CLASSIFCLIENTE from cfgplanoespec where CODIGOEMPRESA = :empresa) )
or CONTACTBCRED in ( 
 select CONTACTB from planoespec 
  where
    CLASSIFCONTA in (select CLASSIFCLIENTE from cfgplanoespec where CODIGOEMPRESA = :empresa) )
group by CODIGOHISTCTB
union
select 2 as CLIENTEFORNECEDOR
     , CODIGOHISTCTB
     , 1 as ORDEMCOMPLEM from lctoctb 
where CONTACTBDEB in ( 
 select CONTACTB from planoespec 
  where
    CLASSIFCONTA in (select CLASSIFFORNEC from cfgplanoespec where CODIGOEMPRESA = :empresa) )
or CONTACTBCRED in ( 
 select CONTACTB from planoespec 
  where
    CLASSIFCONTA in (select CLASSIFFORNEC from cfgplanoespec where CODIGOEMPRESA = :empresa) )
group by CODIGOHISTCTB  