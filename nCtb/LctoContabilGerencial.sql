select 
'8',
CAST
(EXTRACT(YEAR FROM a.DATALCTOCTB)||
LPAD(EXTRACT(MONTH  FROM a.DATALCTOCTB), 2, '0')|| 
LPAD(EXTRACT(DAY FROM a.DATALCTOCTB), 2, '0')
AS VARCHAR(8)) 
AS YYYYMMDD,
b.CLASSIFCONTA,
a.CONTACTBDEB,
c.CODIGOCENTROCUSTO,
'1',
case 
   when c.VALORLCTOGER >0  then c.VALORLCTOGER
   when c.VALORLCTOGER IS NULL  then a.VALORLCTOCTB
    else
       0
  end as VALOR,
       (left(D.DESCRHISTCTB, POSITION('[', D.DESCRHISTCTB)-1)) ||' '|| replace((A.COMPLHIST),'|',' ') as COMPLEMENTO
 from lctoctb a inner join planoespec b 
 on 
a.CODIGOEMPRESA=b.codigoempresa and a.CONTACTBDEB= b.CONTACTB 
left join lctoger c on a.codigoempresa = c.CODIGOEMPRESA and a.CHAVELCTOCTB= c.CHAVELCTOCTB and c.CONTACTB = a.CONTACTBDEB
inner join historicoctb d on a.CODIGOHISTCTB= d.CODIGOHISTCTB
where a.codigoempresa = 9999 and a.DATALCTOCTB >= '01.01.2020'
union 
select 
'8',
CAST
(EXTRACT(YEAR FROM a.DATALCTOCTB)||
LPAD(EXTRACT(MONTH  FROM a.DATALCTOCTB), 2, '0')|| 
LPAD(EXTRACT(DAY FROM a.DATALCTOCTB), 2, '0')
AS VARCHAR(8)) 
AS YYYYMMDD,
b.CLASSIFCONTA,
a.CONTACTBCRED,
c.CODIGOCENTROCUSTO,
'2',
case 
   when c.VALORLCTOGER >0  then c.VALORLCTOGER
   when c.VALORLCTOGER IS NULL  then a.VALORLCTOCTB
    else
       0
  end as VALOR
,
       (left(D.DESCRHISTCTB, POSITION('[', D.DESCRHISTCTB)-1)) ||' '|| replace((A.COMPLHIST),'|',' ') as COMPLEMENTO
 from lctoctb a inner join planoespec b 
 on 
a.CODIGOEMPRESA=b.codigoempresa and a.CONTACTBCRED= b.CONTACTB 
left join lctoger c on a.codigoempresa = c.CODIGOEMPRESA and a.CHAVELCTOCTB= c.CHAVELCTOCTB and c.CONTACTB = a.CONTACTBCRED
inner join historicoctb d on a.CODIGOHISTCTB= d.CODIGOHISTCTB
where a.codigoempresa = 9999 and a.DATALCTOCTB >= '01.01.2020'
