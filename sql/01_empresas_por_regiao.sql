-- Empresas abertas por ano e região (2000 a 2025)
-- Só matrizes e só entidades empresariais (natureza jurídica que começa com 2).
-- Isso exclui candidatos a eleição, associações e produtores rurais pessoa física.
SELECT
  EXTRACT(YEAR FROM est.data_inicio_atividade) AS ano,
  CASE
    WHEN est.sigla_uf IN ('AC','AP','AM','PA','RO','RR','TO') THEN 'Norte'
    WHEN est.sigla_uf IN ('AL','BA','CE','MA','PB','PE','PI','RN','SE') THEN 'Nordeste'
    WHEN est.sigla_uf IN ('DF','GO','MT','MS') THEN 'Centro-Oeste'
    WHEN est.sigla_uf IN ('ES','MG','RJ','SP') THEN 'Sudeste'
    WHEN est.sigla_uf IN ('PR','RS','SC') THEN 'Sul'
    ELSE 'Outros'
  END AS regiao,
  COUNT(*) AS empresas
FROM `basedosdados.br_me_cnpj.estabelecimentos` AS est
JOIN `basedosdados.br_me_cnpj.empresas` AS emp
  ON est.cnpj_basico = emp.cnpj_basico
  AND emp.data = '2026-01-11'
WHERE est.data = '2026-01-11'
  AND est.identificador_matriz_filial = '1'
  AND emp.natureza_juridica LIKE '2%'
  AND est.data_inicio_atividade BETWEEN '2000-01-01' AND '2025-12-31'
GROUP BY ano, regiao
ORDER BY ano, regiao
