delete from jobconfiguracaodetparam where codigojobcfg in (
select codigojobcfg from jobconfiguracao where logusuario containing 'desativado');
delete from jobconfiguracaodet where codigojobcfg in (
select codigojobcfg from jobconfiguracao where logusuario containing 'desativado');
delete from jobbuild where codigojobcfg in (
select codigojobcfg from jobconfiguracao where logusuario containing 'desativado');
delete from jobconfiguracao where codigojobcfg in (
select codigojobcfg from jobconfiguracao where logusuario containing 'desativado');



delete from jobconfiguracaodetparam where codigojobcfg in (
select list (codigojobcfg) from JOBBUILD where CONTEUDOLOG containing 
'Requisitante não é Contabilista do CNPJ/CPF');
delete from jobconfiguracaodet where codigojobcfg in (
select list (codigojobcfg) from JOBBUILD where CONTEUDOLOG containing 
'Requisitante não é Contabilista do CNPJ/CPF');
delete from jobbuild where codigojobcfg in (
select list (codigojobcfg) from JOBBUILD where CONTEUDOLOG containing 
'Requisitante não é Contabilista do CNPJ/CPF');
delete from jobconfiguracao where codigojobcfg in (
select list (codigojobcfg) from JOBBUILD where CONTEUDOLOG containing 
'Requisitante não é Contabilista do CNPJ/CPF');








