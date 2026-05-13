delete from lctoctb;
delete from lctoctbexcluido;
delete from planoespecidioma;
delete from lctoinv;
delete from patbem;
delete from efdajustepiscofinsdet;
delete from implsaldoctb;
delete from concbancdefcompl;
delete from ecfconfiguracao;
update patrimonioobjctb set CODIGOPATRIMONIOOBJCTBORI = null;
delete from patrimonioobjctb;
delete from patrimonioobj;
DELETE FROM SALDOCTBSOCIETARIOMENSAL;
DELETE FROM SALDOCTBSOCIETARIO;
DELETE FROM NOTAEXPLICAPERIODO;
DELETE FROM NOTAEXPLICA;
delete from TABELACTBPAT;
delete from bancocontasaldo;
delete from bancoconta;
delete from PLANOGRUPOEMPRELACESPEC;
Delete from PLANOESPECPLANOREFER;
delete from planoespec;
delete from relacplanopadraorefer;
delete from PLPADINDICESEQ;
delete from PLPADINDICE;
delete from DEFPLANOPADRAO;
delete from PLPADRECEITASEQ;
delete from PLPADRECEITA;
delete from PLANOPADRAOIDIOMA;
delete from PLPADGRHISTCTB;
delete from PLANOGRUPOEMPRELACPADRAO;
delete from planopadrao;
delete from opcaoecf;
delete from opcaoefd;
delete from opcaospedctbdet;
delete from opcaospedctb;
delete from PLESPRECEITA;
delete from PLESPINDICE;
delete from cfgplanoespec;
delete from CFGEMPRESACTB;
delete from efdsaldoretidoinicial;
delete from efdsaldoretidoestab;
delete from efddeducoesdiversas;
delete from totalcontpatronalatividade;
update outraemppgto set chavelctofisent = null;
delete from efdf100demaisdoc;
delete from lctofisentspedc113;
delete from lctofissaispedc113;
delete from lctofissai;
delete from lctofisent;
delete from totalcfop;
delete from totalipi;
delete from totalefdmov;
delete from totalecf;
delete from ecfregrafis;
delete from totallucropresumido;
delete from totalissqn;
delete from totalssimplesfederal;
DELETE FROM TOTALLUCROREALDET;
DELETE FROM LCTOFISENTRETIDO;
DELETE FROM EFDESCRITF550PISCOFINS;
DELETE FROM LUCROPRESCFGGERAPISCOFINS;
delete from cfop;
DELETE FROM OPCAOCIAP;
DELETE FROM LUCROREALAJUSTEPISCOFINS;
DELETE FROM TOTALLUCROREALCREDSPED;
DELETE FROM LUCROREALCREDPRESESTOQABERT;
DELETE FROM TOTALLUCROREALSALDO;
DELETE FROM TOTALLUCROREALCRED;
DELETE FROM TOTALLUCROREALPROD;
DELETE FROM DUPLICATAENT;
DELETE FROM DUPLICATASAI;
DELETE FROM TOTALICMSCE;
DELETE FROM OPCAOICMSCE;
delete from opcaoicmspr;
delete from totalefdisentas;
delete from totalefdajustedetestab;
delete from totalefdajusteestab;
delete from totalefdajustedet;
delete from totalefdajuste;
delete from efdtabelactbfisopefis;
delete from ecfregractb;
delete from cfgimpcte;
delete from cfgimpnfe;
delete from totalefdoperacaofis;
delete from cfgimpspedfis;
delete from CFGIMPSPEDFIS;
delete from totalefdisentasestab;
delete from totalefdestab;
delete from efdajustepiscofins;
delete from totaldifalfcp;
delete from EFDTABELACTBFISOPEFISESTAB;
delete from OUTRAOPERACAOECF;
delete from EFDEXCBCPISCOFINS;
delete from EQUIPAMENTOSAT;
delete from TOTALICMSSP;
delete from OUTRAOPERACAOICMSSP;
delete from OPCAOICMSSP;
delete from LUCROPRESAJUSTEPISCOFINS;
delete from TOTALSUBTRIBUT;
delete from OUTRAOPERACAOSUBTRIBUT;
delete from lctobem;
delete from OPCAOISSQN;
delete from OPCAOIPI;
delete from TABELACTBFISLCTOCTBconta;
delete from TABELACTBFISLCTOCTB;
delete from SUBTRIBUTINSCRESTAD;
delete from OUTRAOPERACAOFIS;
delete from gnrestadual;
delete from totalicmssc;
delete from opcaoicmssc;
delete from OUTRAOPERACAOICMSSC;
delete from totalicmspr;
delete from OUTRAOPERACAOICMSPR;
delete from opcaoicmspr;
delete from OUTRAOPERACAOSSIMPLES;
delete from TOTALEFDCREDESTAB;
delete from EFDSALDOCOMPCREDESTAB;
delete from EFDRECEITAcst;
delete from CFGIMPSPEDFIS;
delete from EFDTABELACTBFISESTAB;
delete from ECFLCTOPARTEA;
delete from ECFLCTOPARTEBSEMREFLEXO;
delete from ECFMOVCONTAPARTEB;
delete from ECFSALDOCONTAPARTEB;
delete from ECFIDENTCONTAPARTEB;
delete from CONTPATRONALAJUSTE;
delete from AIDF;
delete from TOTALLUCROPRESRETIDO;
DELETE FROM TOTALICMSOUTROS;
DELETE FROM OPCAOICMSOUTROS;
DELETE FROM TOTALICMSMG;
DELETE FROM OPCAOICMSMG;
delete from cfgestabfis;
delete from PROCESREFERENC;
delete from SPEDFIS0460;
delete from SPEDFIS0450;
delete from TABELACTBFISOPEFIS;
delete from tabelactbfis;
delete from OPCAOLUCROPRESUMIDO;
delete from OPCAOSSIMPLESFEDERAL;
delete from EFDRECEITACSTEMP;
delete from TOTALEFDCRED;
delete from EFDSALDOCOMPCRED;
delete from opcaospedpiscofins;
delete from totallucroreal;
delete from opcaolucroreal;
DELETE FROM EFDTABELACTBFIS;
DELETE FROM EFDSALDORETIDO;
DELETE FROM TOTALCONTPATRONALSALDO;
DELETE FROM TOTALCONTPATRONAL;
DELETE FROM OPCAOCONTPATRONAL;
delete from totalssimplesfederalresumo;
delete from totalssimplesfederal;
delete from cfgempresafis;
delete from PATPERIODOCONTABILIZADO;
DELETE FROM TOTALEFD;
DELETE FROM PATGRUPO;
DELETE FROM PATCFGGRUPO;
DELETE FROM LOCALFISICO;
DELETE FROM CFGLOCALFISICO;
delete from cfgempresapat;
delete from cfgempresactr;
delete from cfgestabctr;
delete from creditofederal;
delete from creditoestadual;
delete from debitofgts;
delete from debitogps;
delete from debitoestadual;
delete from debitofederal;
delete from debitofolha;
delete from usuariogrupousu;
delete from GRUPOUSUARIODIREITO where CODIGOGRUPOUSUARIO <> 0;
delete from GRUPOUSUARIO where CODIGOGRUPOUSUARIO <> 0;
delete from usuariohistorico where CODIGOUSUARIO > 0;
delete from LEANATIVIDADERESP WHERE CODIGOUSUARIO > 0;
delete from LEANGRUPOFUNCIONARIOS;
delete from LEANFLUXORESP ;
delete from LEANOCORRENCIARESP;
update historicoempresa set codigousuario = 0;
delete from EVENTOGRUPODUPLICARDET;
delete from EVENTOGRUPODUPLICAR;
delete from USUARIO WHERE CODIGOUSUARIO > 0;
delete from QUIUPUBLICACAOOCORRENCIA;
delete from QUIUPUBLICACAOATRIBUTO;
delete from QUIUPUBLICACAOARQUIVO;
delete from quiupublicacao;
update usuario set emailusuario = null, EDOCAUTH = null;


delete from organograma where codigoempresa <> :Empresa
DELETE FROM TABCTBEMP where codigoempresa <> :Empresa
DELETE FROM LOCALCONTABIL where codigoempresa <> :Empresa 
DELETE FROM TABCTBLOCALCTB where codigoempresa <> :Empresa
delete from estab where codigoempresa <> :Empresa
delete from empresa where codigoempresa <> :Empresa


-- Deletar escalas

delete from escala   where codigoescala not in (
select distinct codigoescala from funcescala) and codigoescala not in (
select distinct codigoescala from escalaempresa)

-- Deletar horario

delete from horario where codigohorario not in (
select distinct codigohorario from escaladetalhe 
where codigoescala in (
 
select distinct codigoescala from funcescala
union all
select distinct codigoescala from escalaempresa)) 
 
and codigohorario not in (select distinct codigohorario from horarioempresa)

-- Deletar Sindicato

delete from sindferiasampliada where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);

delete from sindconvencao   where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);


delete from sindcontrib   where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);

delete from sindaviso   where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);

delete from sindicatoanuidade   where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);

delete from sindestabil   where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);


delete from sindicato   where CODIGOSIND not in (
select distinct CODIGOSIND from FUNCSINDICATO);

-- Deletar Evento

delete from evento where  codigoevento not in ( 
select distinct codigoevento from calculoevento
union all
select distinct codigoevento from feriasevento
union all
select distinct codigoevento from rescisaoevento
union all
select distinct codigoevento from tipoaula
union all
select distinct codigoevento from pensaojudev
union all
select distinct codigoevento from rescisaomovim
union all
select distinct codigoevento from tipovale
union all
select distinct codigoevento from eventovariavel
union all
select distinct codigoevento from calculoeventodif
union all
select distinct codigoeventobase from calculoeventodif
union all
select distinct codigoevento from eventoemp
union all
select distinct codigoevento from evafastprof
union all
select distinct codigoevento from feriasmovim
group by
1        )

-- Deletar cargo e terceiro

delete from cargo 
where codigocargo not in (
select distinct codigocargo from funccargo
union
select distinct codigocargo from terceiro
);

delete from terceiro where codigoterc not in (
select codigoterc from terceiropgto
union
select codigoterc from TERCOUTCONTRBC
union
select codigoterc from terceirobanco
);

-- Deletar E-Socail

DELETE FROM ESOCIALCFG;
DELETE FROM FASEAMENTOESOCIAL;
DELETE FROM ESOCIALDADOSS1000;
DELETE FROM ESOCIALDADOSS1005;
DELETE FROM ESOCIALDADOSS1010;
DELETE FROM ESOCIALDADOSS1020;
DELETE FROM ESOCIALDADOSS1030;
DELETE FROM ESOCIALDADOSS1035;
DELETE FROM ESOCIALDADOSS1040;
DELETE FROM ESOCIALDADOSS1050;
DELETE FROM ESOCIALDADOSS1060;
DELETE FROM ESOCIALDADOSS1070;
DELETE FROM ESOCIALDADOSS1080;
DELETE FROM ESOCIALDADOSS1200;
DELETE FROM ESOCIALDADOSS1202;
DELETE FROM ESOCIALDADOSS1207;
DELETE FROM ESOCIALDADOSS1210;
DELETE FROM ESOCIALDADOSS1250;
DELETE FROM ESOCIALDADOSS1260;
DELETE FROM ESOCIALDADOSS1270;
DELETE FROM ESOCIALDADOSS1280;
DELETE FROM ESOCIALDADOSS1295;
DELETE FROM ESOCIALDADOSS1298;
DELETE FROM ESOCIALDADOSS1299;
DELETE FROM ESOCIALDADOSS1300;
DELETE FROM ESOCIALDADOSS2190;
DELETE FROM ESOCIALDADOSS2200;
DELETE FROM ESOCIALDADOSS2205;
DELETE FROM ESOCIALDADOSS2206;
DELETE FROM ESOCIALDADOSS2210;
DELETE FROM ESOCIALDADOSS2220;
DELETE FROM ESOCIALDADOSS2230;
DELETE FROM ESOCIALDADOSS2240;
DELETE FROM ESOCIALDADOSS2250;
DELETE FROM ESOCIALDADOSS2260;
DELETE FROM ESOCIALDADOSS2298;
DELETE FROM ESOCIALDADOSS2299;
DELETE FROM ESOCIALDADOSS2300;
DELETE FROM ESOCIALDADOSS2306;
DELETE FROM ESOCIALDADOSS2399;
DELETE FROM ESOCIALDADOSS3000;

-- Deletar Funcpessoas

DELETE  from FUNCPESSOA WHERE CODIGOFUNCPESSOA NOT IN (

select distinct (CODIGOFUNCPESSOA) from FUNCCONTRATO) 