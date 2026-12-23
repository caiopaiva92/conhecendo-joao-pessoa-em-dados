-- Empresas abertas em João Pessoa por ano e setor (2000 a 2025)
-- 2507507 é o código do município no IBGE.
WITH dados AS (
  SELECT
    EXTRACT(YEAR FROM est.data_inicio_atividade) AS ano,
    SAFE_CAST(SUBSTR(LPAD(est.cnae_fiscal_principal, 7, '0'), 1, 2) AS INT64) AS cnae
  FROM `basedosdados.br_me_cnpj.estabelecimentos` AS est
  JOIN `basedosdados.br_me_cnpj.empresas` AS emp
    ON est.cnpj_basico = emp.cnpj_basico
    AND emp.data = '2026-01-11'
  WHERE est.data = '2026-01-11'
    AND est.id_municipio = '2507507'
    AND est.identificador_matriz_filial = '1'
    AND emp.natureza_juridica LIKE '2%'
    AND est.data_inicio_atividade BETWEEN '2000-01-01' AND '2025-12-31'
)
SELECT
  ano,
  CASE
    WHEN cnae BETWEEN 1 AND 3 THEN 'Agropecuária'
    WHEN cnae BETWEEN 5 AND 9 THEN 'Extração mineral'
    WHEN cnae BETWEEN 10 AND 33 THEN 'Indústria'
    WHEN cnae BETWEEN 35 AND 39 THEN 'Energia, água e resíduos'
    WHEN cnae BETWEEN 41 AND 43 THEN 'Construção'
    WHEN cnae BETWEEN 45 AND 47 THEN 'Comércio'
    WHEN cnae BETWEEN 49 AND 53 THEN 'Transporte e entregas'
    WHEN cnae BETWEEN 55 AND 56 THEN 'Hotéis e alimentação'
    WHEN cnae BETWEEN 58 AND 63 THEN 'Tecnologia e comunicação'
    WHEN cnae BETWEEN 64 AND 66 THEN 'Finanças e seguros'
    WHEN cnae = 68 THEN 'Imobiliário'
    WHEN cnae BETWEEN 69 AND 75 THEN 'Serviços profissionais'
    WHEN cnae BETWEEN 77 AND 82 THEN 'Serviços administrativos'
    WHEN cnae = 85 THEN 'Educação'
    WHEN cnae BETWEEN 86 AND 88 THEN 'Saúde'
    WHEN cnae BETWEEN 90 AND 93 THEN 'Cultura, esporte e lazer'
    WHEN cnae BETWEEN 94 AND 96 THEN 'Beleza, consertos e outros'
    ELSE 'Não classificado'
  END AS setor,
  COUNT(*) AS empresas
FROM dados
GROUP BY ano, setor
ORDER BY ano, setor
