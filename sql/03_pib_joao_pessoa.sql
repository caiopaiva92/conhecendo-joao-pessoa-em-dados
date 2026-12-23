-- PIB de João Pessoa por ano, em reais, sem descontar a inflação
SELECT ano, pib
FROM `basedosdados.br_ibge_pib.municipio`
WHERE id_municipio = '2507507'
  AND ano >= 2010
ORDER BY ano
