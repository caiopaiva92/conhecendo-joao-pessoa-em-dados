-- Por que o total de CNPJs "pulava" a cada 4 anos?
-- Candidatos a eleição (natureza jurídica 409-0) também recebem CNPJ.
-- Em 2004, eles eram 399.005 dos 983.299 CNPJs novos (cerca de 41%).
SELECT
  EXTRACT(YEAR FROM est.data_inicio_atividade) AS ano,
  COUNT(*) AS total,
  COUNTIF(emp.natureza_juridica = '4090') AS candidatos,
  COUNTIF(emp.natureza_juridica LIKE '2%') AS empresas_reais,
  COUNTIF(emp.natureza_juridica LIKE '3%') AS sem_fins_lucrativos
FROM `basedosdados.br_me_cnpj.estabelecimentos` AS est
JOIN `basedosdados.br_me_cnpj.empresas` AS emp
  ON est.cnpj_basico = emp.cnpj_basico
  AND emp.data = '2026-01-11'
WHERE est.data = '2026-01-11'
  AND est.identificador_matriz_filial = '1'
  AND est.data_inicio_atividade BETWEEN '2000-01-01' AND '2025-12-31'
GROUP BY ano
ORDER BY ano
