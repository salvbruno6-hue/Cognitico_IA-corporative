# ELO APRENDER — SO 260.26 | ILHA PURA

**Data-fonte:** 2026-12-09. **Natureza:** experiência orçamentária específica; PRECEDENTE, não regra geral promovida ao Core.  
**Fonte:** conversa do projeto Análise de Solicitações, PTS Técnico e PTS POS elaborados na mesma SO.  
**Registro quantitativo:** Supabase Elo-forge, `elo_orcamentos.orcamento_id = 'SO 260.26'`; `elo_orcamento_calculo_varreduras.learning_id = 'ELO-APRENDER-SO-260.26-20261209'`; 13 memórias na `elo_orcamento_memoria` e 13 cálculos na `elo_orcamento_calculos_aprendidos`. Identificadores numéricos são controlados pelo BD.

## 1. Mapa cognitivo do orçamento

| Parâmetro | Identificado | Decisão adotada | Motivo / limite |
|---|---|---|---|
| Cliente | ILHA PURA, Centro/RJ | Locação de módulos por 12 meses | SO 260.26 |
| Demanda | Aproximadamente 400 trabalhadores, 370 homens e 30 mulheres; estimativa de turno único | Separar feminino e masculino | Dimensionamento completo depende de validação NR-24 e área de vestiário |
| Modelos sanitários | MLT.M05, MLT.M09, MLT.M14 | 1 M05, 3 M09, 4 M14 | Composição de orçamento definida pelo orçamentista |
| Vestiário | MLT.M01 — módulo amplo | 8 M01, um M01 para cada módulo sanitário | Premissa **da SO**, não equivalência normativa universal |
| Feminino | 30 mulheres | 1 M05 e 1 M01 vestiário | M05: 3 vasos, 4 chuveiros, 3 lavatórios; segregação física |
| Masculino | 370 homens | 3 M09 + 4 M14 e 7 M01 | Quantitativo sujeito a aferição de mictórios, lavatórios e área efetiva |
| Interligação | Uma interligação a cada par | 8 interligações | 16 módulos = 8 pares; não duplicar serviço |
| Adequação | Todo conjunto deve ter básculas | Substituir janelas dos 8 M01 por básculas | Quantidade de esquadrias e materiais ainda não detalhados |
| Mão de obra | Encarregado, profissional, ajudante | Classificar como **mão de obra de adequação** | Não é serviço genérico de instalação |
| Elétrica M05/M09 | Alimentação trifásica; quadro IP65 com DR e DPS | 5.500 W por chuveiro; M05=4, M09=7 | Revisão final do usuário prevalece sobre teste intermediário 4.500 W |
| Comercial | Valor unitário dos 16 módulos não informado | Pendente do departamento Comercial | Total informado não é total integral da locação |
| BDI | 65% para locação | Aplicado a serviços e MDO | Alerta de diferença de R$0,01 entre agregação por linha e global |

## 2. Composição e cálculos

**Separação das camadas:** os parâmetros, fórmulas, subcálculos e resultados numéricos estão em **Supabase**, não duplicados neste Markdown. Recuperar por `origem_so='SO 260.26'` ou `learning_id='ELO-APRENDER-SO-260.26-20261209'`.

Cadeias de raciocínio cadastradas:

1. Modelo sanitário selecionado → quantidade de módulos de cada categoria → soma dos módulos.
2. Número de sanitários → regra interna da SO de um M01 por sanitário → pares de acoplamento → número de interligações.
3. Interligações → quantidade × valor unitário informado → subtotal → BDI.
4. Equipe de adequação → dias × colaboradores × custo unitário → custo por função → subtotal → BDI aplicado linha a linha.
5. Soma de serviços e mão de obra com BDI → total **parcial** (não inclui locação mensal dos módulos).
6. Chuveiros por modelo × potência unitária de 5.500 W → carga nominal dos chuveiros (não projeto elétrico).

**Fechamento informado no PTS POS:** interligações 8 × R$ 1.200,00, subtotal R$ 9.600,00, com BDI R$ 15.840,00. MDO sem BDI R$ 1.027,96, com BDI R$ 1.696,14. Parcial com BDI R$ 17.536,14; preços dos módulos ainda em aberto.

**Alerta aritmético:** BDI global de 65% sobre R$ 10.627,96 dá R$ 6.908,17, e somado ao subtotal resulta em R$ 17.536,13. A soma **das linhas já arredondadas** produz R$ 17.536,14. Preservar o critério da planilha e explicar a diferença de R$ 0,01; não inventar conciliação.

## 3. Inteligência reutilizável (em avaliação)

| Conhecimento | Método condicional | Limite de reutilização |
|---|---|---|
| Sanitário + módulo amplo | Verificar a necessidade funcional de vestiário; quando a solução exigir um módulo complementar por sanitário, dimensionar o par e as interligações | Não converter 1:1 em regra geral sem projeto/área NR-24 |
| Padrão × adaptação | Conferir o modelo de origem; módulos M05/M09/M14 possuem básculas; M01 possui janelas e recebeu decisão de substituição | Não aplicar o serviço de substituição a modelos que já atendem |
| Composição de MDO | Multiplicar tempo, equipe e custo por função; somar parcelas; preservar arredondamento | Dias/equipe não são produtividade universal |
| Comercial separado da composição | Exibir parcial de serviços/MDO quando preço dos módulos for fornecido depois | Nunca declarar parcial como locação final |
| Capacidade NR-24 | Separar necessidade de vasos+lavatorio, chuveiros, mictórios e vestiário; calcular por turno e sexo | A conformidade não está homologada para o layout desta SO |
| Elétrica como evidência versionada | Corrigir atributos técnicos quando a última informação explícita substitui a anterior, mantendo rastreabilidade | 5.500 W por chuveiro, trifásico, IP65, DR e DPS são dados do produto referenciados pelo usuário, não certificado de conformidade |

**REGRA-MÃE EM OBSERVAÇÃO:** requisito → identificar produto padrão e lacunas → definir solução modular → separar complementação/adaptação → verificar quantitativos → reconstruir serviços/MDO/BDI por fonte → tratar preço comercial como variável distinta → checar conformidade NR-24 e engenharia → validar e governar antes de reutilizar.

## 4. Histórico e pendências

- Configuração física: M05 = 3 vasos, 4 chuveiros, 3 lavatórios; M09 = 7 chuveiros; M14 = 7 vasos (correção de erro material na ficha). Os três têm referência de 7 boxes e composição própria registrada em Supabase.
- O M01 deve ser classificado como vestiário **na experiência da SO**; ele não substitui o M14 sanitário.
- O layout precisa comprovar os mictórios equivalentes, a acessibilidade/segregação por sexo e a área de vestiários para o maior turno.
- A quantidade e o custo de básculas de substituição, remoção, materiais e eventuais reforços ainda não estão detalhados.
- Interligação 8 unidades e R$1.200 por unidade foram informadas pelo orçamentista; verificar sua abrangência no escopo contratado.
- BDI corrigido por referência de abrangência de célula; divergência centesimal do arredondamento preservada como observação.
- Os valores de locação dos módulos aguardam o Comercial, logo o orçamento não está fechado.
- **Status de aprendizado:** experiência documentada; memórias quantitativas persistidas; regras generalizáveis não promovidas ao Core; validação técnica/precificação permanecem pendentes. Laboratório Virtual não acionado.
