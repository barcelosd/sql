update LCTOFISENTPRODUTO set 
OUTRASIPI = VALORTOTAL-VALORDESCONTO,
CSTIPI=3
where CODIGOEMPRESA = :empresa
and CODIGOESTAB = :Filial
and DATALCTOFIS between :data_inicio and :data_fim
and CHAVELCTOFISENT in (select CHAVELCTOFISENT from lctofisent
where CODIGOEMPRESA = :empresa
and CODIGOESTAB = :Filial
and DATALCTOFIS between :data_inicio and :data_fim
and EMITENTENF = 'P' )
and CODIGOCFOP in (select CODIGOCFOP from cfop 
where CODIGOEMPRESA = :empresa
and CODIGOESTAB = :Filial
and DESCRCFOP like '%dev%'
or CODIGOEMPRESA = :empresa
and CODIGOESTAB = :Filial
and DESCRCFOP like '%Dev%'
or CODIGOEMPRESA = :empresa
and CODIGOESTAB = :Filial
and DESCRCFOP like '%DEV%')