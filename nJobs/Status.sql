select 
status,
case
status
when 3 then 'Verificar'
when 4 then 'Sucesso'
when 6 then 'Agendado'
when 10 then 'Processando'
else 'Nao identificado'
end
, count (*) from jobbuild where 
DATAHORAEXECUCAO CONTAINING CURRENT_DATE
group by 1,2


select distinct
       jc.CODIGOEMPRESA
     , jc.CODIGOESTAB
     , cast (upper(e.NOMEESTAB) as char (100)) NOMEESTAB
     , cast (jo.DESCRICAOOBJETO as char (30)) DESCRICAOOBJETO
     , jb.DATAHORAEXECUCAO
     , jc.CODIGOJOBAGENDA
     , jc.CODIGOJOBCFG
     , jc.STATUS
     , jb.CODIGOBUILD
  from 
  JOBCONFIGURACAO  JC
  left join 
  JOBBUILD JB
  on
  jc.CODIGOJOBCFG = jb.CODIGOJOBCFG
  and
  jc.CODIGOJOB = jb.CODIGOJOB
  join
  estab e
  on
  jc.CODIGOEMPRESA = e.CODIGOEMPRESA
  and
  jc.CODIGOESTAB = e.codigoestab
  join
  JOBOBJETO JO
  on
  JO.CODIGOJOBOBJETO = jb.CODIGOJOBOBJETO
  and
  jo.CODIGOJOB = jb.CODIGOJOB
  
  
  where 
  jb.status =2
 
  order by 5, 1 ,2 
  



update jobbuild set status = 4 
where
status = 3
and
( 
CONTEUDOLOG CONTAINING 
'Bloqueado porque já retornou todos os documentos existentes na base de dados'
or
CONTEUDOLOG CONTAINING
'insert into LctoFisEntSPEDC113'
or
CONTEUDOLOG CONTAINING
'insert into LctoFisSaiSPEDC113'
or
CONTEUDOLOG CONTAINING
'insert into LctoFisSaiSPEDC114'
or
CONTEUDOLOG CONTAINING
'PKRELACPRODUTOFORNEC'
)
