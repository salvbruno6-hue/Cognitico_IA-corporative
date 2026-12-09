# ELO — Leitura de planta e quantificação do percurso de cabos — M01

08/12/2026 — Forge de Orçamento. Candidato a aprendizado; não é norma de engenharia nem liberação de execução. Origem: croqui aud1.png e decisões do Analista. Não constitui nova autoridade de preços ou BOM. O arquivo visual não foi copiado ao repositório.

## Evidência e decisão

    {
      "fonte": "Croqui aud1.png fornecido pelo Analista nesta conversa, 08/12/2026; anotação vermelha identifica quadro e três pontos; arquivo visual não copiado ao repositório",
      "dimensoes_visiveis_mm": {
        "comprimento_interno": 5872,
        "largura_interna": 2312,
        "pe_direito": 2580,
        "comprimento_externo": 6000,
        "largura_externa": 2440
      },
      "decisoes_analista": {
        "altura_quadro_m": 1.3,
        "quantidade_tomadas": 3,
        "circuitos": 1,
        "cabos_total_adotado_m": 38.61,
        "dutopop_pecas": 2,
        "comprimento_peca_m": 2,
        "converter_preco_peca_por_comprimento": true
      },
      "referencias": [
        "Memória 141: registrar modelo de origem",
        "Memória 142: configuração elétrica candidata",
        "forge/orcamento/SO_256_26_INTERLIGACAO_25M_6MM_2026-12-05.md: multiplicar percurso por condutores conforme topologia; não importar escopo"
      ]
    }

## Método reutilizável

1. Identificar origem QDF, circuito e pontos explicitamente marcados; separar símbolos existentes e adicionais.
2. Ler cotas internas e altura; não usar dimensão externa ou escala do PDF sem calibrar.
3. Traçar rota física por segmentos em planta e elevação: subida, travessia transversal, percurso longitudinal, descidas, retornos e ramais; não confundir distância em linha reta com percurso.
4. Estimar coordenadas por escala da cota conhecida somente em imagem sem distorção; registrar tolerância/hipóteses; solicitar cota quando indispensável.
5. Determinar topologia e quantidade de condutores por segmento, compartilhando tronco somente se houver derivação admissível no projeto; não presumir que toda rota usa o mesmo número de condutores.
6. Somar Lc = soma(Ls * Ns,c); total por código/cor/bitola = soma dos segmentos; adicionar folga apenas autorizada e explicitar arredondamento.
7. Separar infraestrutura aparente adicional da rota integral: duto = segmentos que realmente requerem fornecimento, nunca assumir duto já existente sem evidência.
8. Converter unidade de fornecimento para consumo sem alterar preço mestre: preço por metro = preço por peça/comprimento; compra = ceil(metros/comprimento); arredondar extensão da linha a centavos.
9. Reconciliar com EXC, BOM e Lista-Mãe; evitar dupla contagem de circuito, insumo, serviço e material; validar projeto antes de liberar execução.

## Caso M01 — memória adotada pelo Analista

| Trecho | Metragem (m) | Natureza |
|---|---:|---|
| Subida QDF | 2,58 − 1,30 = 1,28 | altura QDF informada |
| Longitudinal até T1 | 2,30 | estimativa anterior |
| T1 → T2 | 1,25 | estimativa anterior |
| T2 → T3 | 1,20 | estimativa anterior |
| Três descidas | 3 × (2,58 − 0,30) = 6,84 | altura de tomada presumida |
| Percurso adotado | 12,87 | referência, não medição exata |
| Cabos totais | 12,87 × 3 = 38,61 | quantidade adotada no orçamento |

ELE052/ELE051/ELE053: 12,87 m cada, R$2,43/m, R$31,27 cada, total R$93,81 com arredondamento por linha. ELE005: R$19,11/peça de 2 m; consumo 4 m × (19,11/2) = R$38,22, compra de duas peças. Não criar unidade concorrente na Lista-Mãe. Orçamento adotado R$363,25, sem folga, sem BDI. Não confundir 38,61 m de condutores com 4 m de duto adicional.

## GAPs e condições de reaplicação

- Croqui mostra ligação no lado curto do módulo até lateral oposta; travessia transversal de referência 2,312 m não foi explicitada na soma anterior. Se integralmente adicional à mesma rota, 12,87+2,312=15,182 m por condutor e 45,546 m total, apenas teste de sensibilidade, não novo quantitativo autorizado.
- Altura 0,30 m e posições longitudinais são hipóteses; imagem em planta não prova altura/rota superior ou junções.
- Descidas comuns por ramais presumem derivação em pontos acessíveis; se passagem em série pelas caixas, medir subidas/retornos efetivos.
- 4 m de Dutopop são quantidade adicional solicitada; demais 8,87 m do percurso adotado não têm infraestrutura comprovada; verificar método, proteção e capacidade, não presumir que a instalação é integralmente atendida.
- Dimensionamento da proteção, bitola, topologia 127 V e cores, capacidade do QDF, DR e demais proteções condicionais ao projeto; sem aprovação de engenharia.
- Não criar EXC automaticamente nem alterar BOM; orçamento R$363,25 é caso de referência, não preço universal.

## Testes de cálculo

- referência M01: (1.28+2.30+1.25+1.20+3*2.28)*3 = 38.61
- duto: 4*(19.11/2) = 38.22
- travessia não incluída: (12.87+2.312)*3 = 45.546
- alimentador precedente cinco condutores: 25*5 = 125
- segmentos com condutores variáveis: 5*3+2*2 = 19

## Governança

Persistência em public.elo_orcamento_memoria, conceito LEITURA_PLANTA_PERCURSO_CABOS_M01_R01. Reutilização como candidato de metodologia, não como metragem fixa ou conhecimento validado do Core. Consultar Lista-Mãe a cada orçamento. Validação em novos casos e Evolution Gate antes de promover. Preservar BOM e EXCs vigentes.

## Evolução R02 — EXC parametrizado como base, não multiplicador cego

Decisão do Analista em 09/12/2026: para orçar múltiplos pontos, o EXC unitário pode ser usado como **referência inicial de composição e produtividade**, mas a multiplicação direta pelo número de pontos só é válida quando o escopo unitário se repete integralmente sem compartilhamento de circuito, infraestrutura ou percurso.

### Regra de decisão

| Parcela | Tratamento |
|---|---|
| Tomada, caixa, espelho | multiplicar pela quantidade de pontos |
| Disjuntor/proteção | quantificar por circuito/projeto, não por tomada |
| Cabos | medir percurso e multiplicar pelos condutores de cada trecho |
| Dutopop/canaleta | medir somente a infraestrutura efetivamente nova/necessária |
| Mão de obra | usar produtividade do EXC como referência e ajustar por complexidade/escopo |
| Itens compartilhados | lançar uma vez; evitar multiplicação e dupla contagem |

### Teste no caso M01

EXC-011 cadastrado: R$95,65/un. Multiplicação simples: 3 × 95,65 = **R$286,95**. Orçamento analítico adotado: **R$363,25**. Diferença: **R$76,30**, equivalente a 21,00% abaixo do analítico.

A causa é estrutural: 3 × EXC-011 pressupõe apenas 11,70 m de cabos (3 pontos × 1,30 m × 3 condutores), enquanto o caso adotou 38,61 m; por outro lado, multiplicaria o Dutopop para 6 m, quando o orçamento adotou 4 m; e não inclui o disjuntor do novo circuito. Portanto, a composição parametrizada deve ser **decomposta em parcelas fixas, variáveis por ponto, variáveis por metragem e compartilhadas por circuito**.

### GAP do EXC-011

O valor cadastrado do EXC-011 é R$95,65 e a memória validada 45 preserva materiais R$44,48 + M.O. R$51,17. Porém, as linhas atualmente detalhadas do EXC-011 totalizam R$42,98 em materiais + R$51,17 de M.O. = R$94,15. Há diferença de R$1,50 a reconciliar antes de tratar o EXC como composição fechada canônica. Isso não invalida seu uso como referência de estrutura e produtividade.

### Fórmula de orçamento híbrido

**Custo = custos fixos por circuito + Σ custos por ponto + Σ (metragem × custo unitário) + mão de obra ajustada − parcelas compartilhadas duplicadas.**

Critério ELO: primeiro procurar EXC existente; depois decompor a composição; substituir quantitativos sensíveis ao projeto por leitura do desenho/memória; preservar preços da Lista-Mãe; reconciliar diferenças; somente então fechar o custo. Multiplicação direta permanece permitida apenas quando a equivalência integral do escopo for comprovada.
