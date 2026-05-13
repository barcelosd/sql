merge into LCTOFISENTPRODUTO
   using (select lanc.codigoempresa empresa, lanc.chavelctofisent chave, lanc.datalctofis data, LCTOFISENTPRODUTO.DATALCTOFIS dataE
          from LCTOFISENTPRODUTO
          inner join LCTOFISENT lanc on LCTOFISENTPRODUTO.CODIGOEMPRESA = lanc.codigoempresa and
          LCTOFISENTPRODUTO.CHAVELCTOFISENT=lanc.chavelctofisent
          where LCTOFISENTPRODUTO.DATALCTOFIS<>lanc.datalctofis and LCTOFISENTPRODUTO.CODIGOEMPRESA=138 and LCTOFISENTPRODUTO.CODIGOESTAB=5
           and lanc.datalctofis between ('01.06.2019') and ('30.06.2019')
         ) src 
   on LCTOFISENTPRODUTO.CHAVELCTOFISENT = src.chave and LCTOFISENTPRODUTO.CODIGOEMPRESA=src.empresa
   when matched then 
       update set LCTOFISENTPRODUTO.DATALCTOFIS = src.data