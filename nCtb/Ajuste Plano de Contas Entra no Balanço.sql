update PLANOPADRAO set EMITIRBALANCO = TIPOCONTA where CODIGOPADRAO in (select CODIGOPADRAO from CFGEMPRESACTB where CODIGOEMPRESA = :Empresa);
update PLANOESPEC set EMITIRBALANCO = TIPOCONTA where CODIGOEMPRESA = :Empresa;

/*. obervação:
Antes de executar o comando 
Clicar na opção Iniciar uma nova transação a cada Conexão
deixar como sim as opções Executar Multiplos e Desconctar a cada Instrução 
Após executar o comando encerre a transação clicando no botão
Executar comando Commit na transação aberta Read Only.*/