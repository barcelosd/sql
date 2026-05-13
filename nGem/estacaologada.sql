select pe.pid,
       pe.datahora,
       p.hostname,
       pe.descricao,
       pe.codigousuario,
       u.nomeusuario,
       p.ip
from perestacaologada pe
join perestacao p on p.codigoperestacao = pe.codigoperestacao
join usuario u on pe.codigousuario = u.codigousuario

select distinct
       p.hostname,
       pe.codigousuario,
       u.nomeusuario,
       p.ip,
       count(*)
from perestacaologada pe
join perestacao p on p.codigoperestacao = pe.codigoperestacao
join usuario u on pe.codigousuario = u.codigousuario
group by 1,2,3,4
order by pe.codigousuario
