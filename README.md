# João Pessoa em alta: o que mudou na cidade?

João Pessoa virou um dos destinos mais comentados do Brasil. Este projeto usa dados públicos para responder: **O turismo acelerou um crescimento que já existia?**

![Crescimento das aberturas de empresas](imagens/1_empresas_comparacao.png)

## O que descobri

- **Empresas:** a cidade abre 3 vezes mais empresas por ano do que em 2015. O crescimento foi de 209%, contra 153% no Brasil.
- **Turismo:** o aeroporto recebeu 54% mais passageiros entre 2022 e 2025.
- **População:** foi a capital do Nordeste onde a população mais cresceu em 2026.
- **Moradia:** o preço dos imóveis subiu 76% entre 2021 e 2025, contra 35% na média do país.
- **Renda:** cresceu 48% acima da inflação entre 2022 e 2025, mas segue abaixo da média das metrópoles.

**Resposta:** João Pessoa já crescia mais que o Brasil antes de virar destino da moda. O turismo pode ter ajudado, mas estes dados não provam que ele foi a causa.

## Previsões até 2030

![Previsão de empresas até 2030](imagens/10_previsao_empresas.png)

| Indicador | Previsão para 2030 | Faixa | Erro médio no teste |
|---|---|---|---|
| Empresas abertas no ano | 33 mil | 28 mil a 38 mil | 10% |
| PIB (sem descontar a inflação) | 42 bilhões de reais | 33 a 52 bilhões | 7% |

Usei regressão linear. No PIB, ela foi aplicada ao logaritmo dos valores, porque ele cresce em porcentagem. Para testar, escondi os três últimos anos de cada série e comparei a previsão com o que aconteceu.

## Um problema que encontrei nos dados

O total de CNPJs novos "pulava" a cada 4 anos. O motivo: **candidatos a eleição também recebem CNPJ**. Em 2004, eles eram cerca de 41% dos registros novos do país. Por isso, contei só entidades empresariais. A consulta está em [`sql/04_investigacao_candidatos.sql`](sql/04_investigacao_candidatos.sql).

## Ferramentas

SQL (BigQuery), Python, pandas, matplotlib e scikit-learn.

## Organização

```text
├── joao_pessoa_em_alta.ipynb   análise completa
├── dados/                      arquivos usados no notebook
├── sql/                        consultas feitas no BigQuery
└── imagens/                    gráficos
```

## Limitações

- Boa parte das empresas novas é MEI, e as duas coisas não foram separadas.
- Aluguel e imóveis são preços de anúncios, não de contratos.
- Passageiros incluem moradores, não só turistas.
- Não há previsão para o turismo, porque existem poucos anos de dados.
- Os valores do PIB de 2022 e 2023 ainda podem ser revisados pelo IBGE.

## Fontes

- **Empresas:** Receita Federal, via [Base dos Dados](https://basedosdados.org), cadastro de 11/01/2026
- **Aeroporto:** Aena Brasil, em [Mercado & Eventos](https://www.mercadoeeventos.com.br/?p=676521), [A União](https://auniao.pb.gov.br/noticias/caderno_paraiba/obra-no-castro-pinto-e-concluida) e [Paraíba Business](https://paraibabusiness.com.br/ocupacao-hoteleira-em-joao-pessoa-cai-de-88-para-55-fora-do-verao/)
- **População:** IBGE, em [Jornal da Paraíba](https://jornaldaparaiba.com.br/_/220523) e [Paraíba Business](https://paraibabusiness.com.br/populacao-de-joao-pessoa-cresce-e-estudo-aponta-o-turista-que-fica/)
- **Aluguel:** FipeZAP, em [Jornal da Paraíba](https://jornaldaparaiba.com.br/_/177782), [A União](https://www.auniao.pb.gov.br/noticias/economia/alugueis-valorizam-acima-da-inflacao-em-joao-pessoa) e [Paraíba Business](https://paraibabusiness.com.br/joao-pessoa-aluguel-sobe-1033-em-12-meses-e-supera-preco-de-venda-651/)
- **Imóveis:** FipeZAP, em [Jornal da Paraíba (até 2023)](https://jornaldaparaiba.com.br/_/175988), [Jornal da Paraíba (2024)](https://jornaldaparaiba.com.br/_/177623), [FipeZAP (2025)](https://downloads.fipe.org.br/indices/fipezap/fipezap-202512-residencial-venda-pub.pdf) e [B3 (média do Brasil)](https://borainvestir.b3.com.br/noticias/preco-de-imoveis-sobe-acima-da-inflacao-pelo-4o-ano-seguido-salvador-lidera-altas/)
- **Cesta básica:** [DIEESE e Conab](https://www.dieese.org.br/analisecestabasica/2026/202611cestabasica.pdf)
- **Renda e pobreza:** [Observatório das Metrópoles](https://www.observatoriodasmetropoles.net.br/wp-content/uploads/2026/06/boletim_n17_jun26.pdf)
- **PIB:** IBGE, via Base dos Dados (até 2021) e [Jornal da Paraíba (2022 e 2023)](https://jornaldaparaiba.com.br/_/215149)

---

Projeto feito para fins de estudo, com dados públicos. Sugestões e críticas são bem-vindas, e visitas a João Pessoa também!
