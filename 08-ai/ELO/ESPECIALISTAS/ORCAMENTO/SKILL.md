# ELO — Skill de Orçamento

**Versão:** 1.4  
**Status:** Candidato canônico — sujeito ao Evolution Gate  
**Domínio:** Orçamento / BUDGETING  
**Setor:** Planejamento  
**Autoridade:** ELO/Governance  
**Executor especializado:** Especialista de Orçamento

## 1. Finalidade

Esta skill é uma camada de **orquestração operacional e aprendizado cognitivo** do domínio de orçamento. Ela organiza e conecta capacidades já existentes no ELO; não cria uma segunda metodologia, segundo cálculo, segundo Prompt, segundo contrato ou segunda autoridade de memória.

**Regra estrutural:** ELO orienta, aprende e audita; o Especialista de Orçamento executa a composição e a precificação.

### Fontes canônicas e precedência

A skill não reescreve regras existentes. Em caso de conflito, aplicar esta precedência:

1. documentação vigente da SO/projeto;
2. contratos e regras de Governança/Core vigentes;
3. `prompts/ELO_ORCAMENTO_EXECUTION_CONTRACT.yaml`;
4. `08-ai/ELO/DIRETRIZES/ELO_DIRETRIZ_MESTRA_ESPECIALISTA_ORCAMENTO.md`;
5. `04-knowledge-handbook/ELO_ESPECIALISTA_ORCAMENTO_METODOLOGIA_V2.md` e demais documentos especializados;
6. `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/PROMPT.md`;
7. esta Skill, somente como orquestração e checklist;
8. histórico/aprendizado, apenas como referência até validação.

Fontes canônicas relacionadas:
- `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/PROMPT.md`
- `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/APRENDIZADOS/ELO_APRENDER_CANONICO_MASTER_PROMPT.md`
- `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/APRENDIZADOS/ELO_CONHECIMENTO_MATURADO.md`
- `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/APRENDIZADOS/ELO_ORCAMENTISTA_APRENDIZADO_CONTINUO.md`
- `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/APRENDIZADOS/CATALOGO_SERVICOS_ITENS_RECORRENTES.md`
- `04-knowledge-handbook/ELO_ESPECIALISTA_ORCAMENTO_METODOLOGIA_V2.md`
- `08-ai/ELO/DIRETRIZES/ELO_DIRETRIZ_MESTRA_ESPECIALISTA_ORCAMENTO.md`
- `08-ai/ELO/DIRETRIZES/PTS/POS_ORCAMENTO.md`
- `prompts/ELO_ORCAMENTO_EXECUTION_CONTRACT.yaml`
- `docs/orcamento/ELO_ORCAMENTO_EXECUTION_ARCHITECTURE.md`
- `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/REQUISITOS/RF_SUBCONTRATACAO_PARCIAL_SERVICOS_EXTERNOS.md` — gate documental para subcontratação parcial
- `automation/ELO_CHAT_CODEX_BRIDGE.md`

## 2. Regra anti-duplicidade

Antes de criar qualquer nova regra, cálculo, classificação, tabela, memória, trigger, executor ou mecanismo de orçamento:

1. procurar capacidade equivalente no ELO;
2. identificar o proprietário canônico existente;
3. reutilizar quando houver equivalência;
4. reconciliar quando houver sobreposição parcial;
5. criar algo novo somente quando houver lacuna comprovada;
6. registrar a relação e a justificativa da não reutilização.

Esta Skill **não é proprietária** das regras detalhadas de composição, precificação, fabricação, PTS, memória persistente ou cálculo. Ela referencia e orquestra essas capacidades.

## 3. Capacidades orquestradas

A skill deve cobrir, de forma rastreável, usando as fontes canônicas existentes:

1. **Leitura e enquadramento** — objeto, escopo, local, regime, prazo e documentos vigentes.
2. **Análise técnica-orçamentária** — requisito → solução → quantitativo → composição.
3. **Modelo/base** — identificar produto padrão, excedente e customização.
4. **Quantitativos** — extrair e conferir unidade, dimensão, área, quantidade, produtividade e duração.
5. **Composição** — material, fabricação, mão de obra interna/externa, fornecedor, transporte, mobilização e demais custos necessários.
6. **Logística** — mobilização, desmobilização, transporte, hospedagem, alimentação, combustível e deslocamentos sustentados por evidência.
7. **Premissas** — classificar origem e impacto; nunca ocultar informação não confirmada.
8. **Questionamentos/vistoria** — preferir vistoria quando a lacuna puder ser resolvida em campo.
9. **Conferência** — PTS Técnica × Orçamento.
10. **PTS Pós-Orçamento** — identificar divergências, omissões, inclusões sem origem e responsabilidades indefinidas.
11. **Aprendizado** — extrair padrões somente após validação, preservando evidência e contexto.
12. **Memória de cálculo** — preservar fórmula, parâmetros, origem, resultado e evidência sem substituir o sistema persistente.
13. **Dependências de implementação** — identificar materiais/serviços que aparecem em consequência de uma decisão técnica e explicar a função de cada dependência.
14. **Raciocínio repetitivo** — reconhecer sequências recorrentes de decisão e cálculo sem copiar cegamente o resultado histórico.
15. **Explicabilidade** — reconstruir como a solicitação foi interpretada, como cada decisão relevante foi tomada e como os principais valores foram formados.
16. **Aprendizado contínuo** — consultar conhecimento armazenado antes de compor, confrontar o caso atual e produzir revisão de aprendizado ao final de cada solicitação.
17. **Varredura de recorrências** — reconhecer serviços/itens recorrentes e suas dependências em toda PTS Técnica e toda PTS Pós; recorrência gera verificação, nunca inclusão automática.
18. **Reconciliação composição × memória** — abrir a composição-base/EXC, classificar componentes por etapa executiva, localizar memórias específicas associadas e decidir se cada parcela está integrada, complementar, duplicada, conflitante ou pendente.
19. **Gate de subcontratação parcial** — quando houver serviços externos potencialmente terceirizáveis, verificar documentalmente permissão, limites, anuência, responsabilidade e prazo; sem evidência, bloquear a opção como executável e abrir GAP, conforme RF-ORC-SUB-001 a 010.

## 4. Encadeamento operacional canônico

```text
DOCUMENTAÇÃO VIGENTE
      ↓
ELO ANALISAR / ATIVA FORGE-BUDGETING-001
      ↓
CONSULTA CONHECIMENTO + MEMÓRIA EXISTENTE
      ↓
PTS TÉCNICA
      ↓
VARRER RECORRÊNCIAS
      ↓
CONFRONTAR COMPOSIÇÃO-BASE × MEMÓRIAS ESPECÍFICAS
      ↓
DIRECIONAMENTO / CHECKLIST
      ↓
CONTRATO DE EXECUÇÃO
      ↓
ESPECIALISTA DE ORÇAMENTO EXECUTA
      ↓
ORÇAMENTO + MEMÓRIAS DE CÁLCULO + RASTRO DE RACIOCÍNIO
      ↓
PTS PÓS-ORÇAMENTO
      ↓
VARRER RECORRÊNCIAS NOVAMENTE
      ↓
RECONCILIAR COMPOSIÇÃO × MEMÓRIAS NOVAMENTE
      ↓
RESOLUÇÃO DOS INDICADORES CANÔNICOS
      ↓
ELO CONFERE
   ├─ OK → fechamento
   └─ CONTESTAÇÃO → Especialista corrige → nova PTS Pós → nova varredura/reconciliação
      ↓
EXPLICAÇÃO DE COMO FOI ORÇADO
      ↓
REVISÃO DE APRENDIZADO DA SO (>= 10 QUESTÕES AO OWNER)
      ↓
APRENDIZADO CANDIDATO
      ↓
VALIDAÇÃO / GOVERNANÇA
      ↓
MEMÓRIA COGNITIVA E ESTRUTURAS PERSISTENTES CANÔNICAS
```

A Skill não executa composição/precificação em paralelo ao Especialista e não grava diretamente em memória canônica fora do fluxo autorizado.

## 4.1 Gate documental de terceirização na PTS Técnica e Pós

Antes de adotar subcontratação parcial como estratégia executável, aplicar `RF_SUBCONTRATACAO_PARCIAL_SERVICOS_EXTERNOS.md`. A experiência UEMG Passos não comprova autorização para subcontratar; a opção é apenas hipótese a verificar no instrumento da SO atual. Classificar `APTO`, `CONDICIONAL` ou `BLOQUEADO`, registrar a cláusula e o risco de prazo; não duplicar custos de serviços civis e instalações. Revalidar na PTS Pós e antes do compromisso comercial. A Skill somente orquestra: não cria autoridade contratual ou regra jurídica independente.

## 5. Regras de decisão

- Usar documentação vigente antes de histórico.
- Histórico serve para comparação e aprendizado, nunca substitui requisito atual.
- Não inventar preço, quantidade, dimensão, produtividade, prazo, responsabilidade ou condição de execução.
- Conflitos devem ser explicitados, não resolvidos silenciosamente.
- Produto padrão não deve ser tratado como item especial sem evidência de desvio.
- Excedente deve registrar requisito, padrão, alteração, quantidade, material, mão de obra, impacto e preço, conforme a regra canônica aplicável.
- Toda precificação relevante deve manter origem identificável.
- Premissa crítica deve gerar pendência/questionamento quando alterar materialmente custo ou atendimento.
- Resultado de uma única SO não vira regra geral sem validação.
- Dependência recorrente não deve ser incluída automaticamente: primeiro verificar se a condição técnica que a exige está presente.
- Conhecimento armazenado deve ser consultado antes de desenvolver solução nova, mas nunca aplicado sem teste de equivalência com a SO atual.
- Pergunta de aprendizado não equivale a permissão de promover ou alterar regra permanente.
- Texto-resumo de memória/EXC não pode, sozinho, provar que uma etapa está incluída quando a composição detalhada e/ou memória específica indicarem tratamento separado.
- Antes de incluir ou excluir instalação, montagem, acabamento, transporte ou outra etapa, confrontar composição-base e memórias específicas associadas.

## 6. Contrato de aprendizado

O aprendizado de orçamento deve separar:

`DADO → CÁLCULO → PREMISSA → EVIDÊNCIA → HIPÓTESE → PADRÃO → VALIDAÇÃO → REGRA`

Uma regra candidata deve conter:

`REGRA | CONTEXTO | APLICAÇÃO | EXCEÇÃO | EVIDÊNCIA | RISCO | STATUS`

Status permitidos:
- `OBSERVADO`
- `CANDIDATO`
- `VALIDADO`
- `REJEITADO`
- `SUPERADO`

Somente `VALIDADO` pode alimentar regra permanente, e ainda assim pelo mecanismo canônico de memória/governança.

## 7. Relação com a memória persistente

A skill não cria memória paralela. Os registros de orçamento devem utilizar as estruturas canônicas existentes, incluindo:

- `elo_orcamento_memoria`;
- `elo_orcamento_calculos_aprendidos`;
- `elo_orcamento_calculo_varreduras`;
- `elo_orcamento_calculo_evidencias`;
- `elo_orcamento_calculo_similaridades`;
- `elo_orcamento_decisoes`;
- `elo_orcamento_associacoes`.

O `ELO_MEMORIA_ORCAMENTOS.md` é camada textual de contexto/índice e não substitui a persistência estruturada nem cria uma nova autoridade.

## 8. Fail-closed

Bloquear ou marcar como não confirmado quando houver:

- evidência ausente para requisito crítico;
- cálculo sem parâmetros suficientes;
- origem de custo não demonstrável;
- conflito documental não resolvido;
- responsabilidade indefinida com impacto material;
- tentativa de transformar experiência isolada em regra;
- segredo/token/chave em evidência ou proveniência;
- tentativa de alterar memória canônica fora do fluxo autorizado;
- divergência entre PTS Técnica, orçamento e PTS Pós sem explicação/arbitragem;
- tentativa de tratar resposta do owner como promoção automática de conhecimento;
- PTS Técnica ou PTS Pós sem varredura de recorrências quando houver itens compostos/recorrentes;
- conflito entre texto-resumo, composição detalhada e memória específica sem reconciliação;
- decisão de somar ou excluir memória complementar sem demonstrar se a etapa está ou não explicitamente incluída na composição-base.

## 9. Critério de qualidade

A execução só é considerada rastreável quando cada custo relevante puder responder:

`POR QUE → DE ONDE → COMO → QUANTO → PREMISSA → RISCO → VALIDAÇÃO`

E o orçamento concluído deve conseguir responder:

`O QUE FOI PEDIDO → O QUE FOI ENTENDIDO → O QUE FOI ESCOLHIDO → POR QUE → COMO FOI CALCULADO → DE ONDE VEIO O PREÇO → COMO CHEGOU AO VALOR → O QUE A PTS PÓS REVELOU → O QUE FOI APRENDIDO`

Quando houver memórias associadas, também deve responder:

`QUAL PARCELA ESTÁ NA COMPOSIÇÃO-BASE → QUAL PARCELA TEM MEMÓRIA ESPECÍFICA → ESTÁ INTEGRADA OU SEPARADA? → HÁ DUPLICIDADE? → HÁ CONFLITO?`

## 10. Potencialização para o ELO

Esta skill transforma o domínio de orçamento em uma capacidade estruturada de raciocínio operacional **sem duplicar capacidades existentes**: conecta requisito, solução, composição, custo, evidência, decisão, resultado pós-orçamento e aprendizado, mantendo a autoridade nas estruturas canônicas já existentes.

## 11. Regra de manutenção

Se uma fonte canônica posterior incorporar uma regra atualmente descrita nesta Skill, remover a duplicação desta Skill e manter somente a referência/ponte operacional. A Skill deve permanecer fina, estável e orientada à coordenação do processo.

## 12. Gatilho cognitivo `ELO APRENDER`

Quando o usuário disser `ELO APRENDER` durante ou após um orçamento, esta Skill deve recuperar o contrato canônico de aprendizado e executar a varredura cognitiva do caso atual.

O objetivo não é memorizar o valor final. O objetivo é reconstruir e preservar:

```text
CONDIÇÃO / REQUISITO
→ INTERPRETAÇÃO
→ DECISÃO TÉCNICA
→ MODELO / SOLUÇÃO
→ QUANTITATIVO
→ DEPENDÊNCIAS DE IMPLEMENTAÇÃO
→ FÓRMULA / SUBCÁLCULO
→ PREÇO UNITÁRIO E ORIGEM
→ CUSTO
→ VALIDAÇÃO
→ APLICABILIDADE
→ EXCEÇÕES
→ PADRÃO CANDIDATO
```

Para cada etapa, registrar origem, unidade, premissa, evidência e confiança.

### 12.1 O que deve ser aprendido

O ELO deve procurar principalmente:

- decisões repetidas;
- cálculos repetidos;
- relações condicionais entre materiais;
- relações entre solução técnica e itens de instalação;
- critérios de escolha de produto/modelo;
- fatores de conversão;
- arredondamentos;
- perdas e sobras quando comprovadas;
- produtividade de mão de obra;
- sequência de execução que altera a composição;
- itens que sempre devem ser verificados quando determinada solução é adotada;
- diferenças que explicam por que dois casos semelhantes receberam composições diferentes;
- conflitos entre texto-resumo, composição efetiva e memórias específicas;
- situações em que uma parcela complementar foi omitida ou duplicada.

### 12.2 Não aprender somente o número

É proibido consolidar uma memória como apenas:

`CONTÊINER 20 PÉS = 19 PAINÉIS`

A forma correta é registrar a lógica que produziu o quantitativo, por exemplo:

`TIPO/GEOMETRIA DO CONTÊINER + SUPERFÍCIES A REVESTIR + DIMENSÃO ÚTIL DO PAINEL + ABERTURAS/RECORTES + REGRA DE ARREDONDAMENTO → PAINÉIS DE PAREDE + PAINÉIS DE TETO`

Se a fórmula geométrica não estiver evidenciada, preservar o quantitativo observado e abrir `GAP_FORMULA_QUANTITATIVO`.

## 13. Padrões condicionais e dependências

A Skill deve aprender relações do tipo:

`SE condição técnica X estiver presente → VERIFICAR componente/serviço Y`

Não transformar automaticamente em:

`SE X → INCLUIR Y`

A inclusão só ocorre depois de validar a condição no orçamento atual.

Exemplo já reconhecido pela memória do domínio:

`PAINEL PIR → VERIFICAR GUIA U / PERFIS DE FIXAÇÃO E ACABAMENTO`

A função, dimensão, metragem, preço e necessidade do perfil devem ser validadas no caso atual.

## 14. Exemplo operacional em aprendizado — contêiner 20 pés com PIR 32 mm

Experiência operacional fornecida pelo owner do processo em 2026-10-30:

```text
CONTÊINER 20 PÉS PADRÃO
+ FORRAÇÃO EM PAINEL PIR 32 MM
→ referência observada: 14 painéis de parede
→ referência observada: 5 painéis de teto
→ total observado: 19 painéis
```

Status inicial: `CANDIDATO`.

Esta referência **não é uma regra universal** enquanto não forem reconstruídos/confirmados os parâmetros que explicam o quantitativo, incluindo dimensões úteis dos painéis, geometria, recortes, aberturas, perdas e arredondamentos aplicáveis.

Ao encontrar novo orçamento equivalente, o ELO deve:

1. identificar se é realmente contêiner 20 pés e qual configuração;
2. validar se a forração é PIR 32 mm e quais superfícies serão revestidas;
3. recuperar casos/cálculos similares;
4. recomputar ou confrontar o quantitativo;
5. verificar dependências de instalação, incluindo guia U/perfis quando aplicáveis;
6. buscar preço unitário vigente na fonte autorizada;
7. calcular custo de material e mão de obra sem reutilizar preço histórico como preço atual;
8. comparar observado × calculado;
9. registrar divergência se houver;
10. elevar confiança apenas com recorrência/evidência.

## 15. Cognição lógica do Orçamentista

Para cada item relevante, a Skill deve produzir internamente o seguinte mapa:

| Etapa | Pergunta cognitiva |
|---|---|
| Requisito | O que foi pedido? |
| Padrão | Isso já existe no produto/modelo padrão? |
| Solução | Qual solução técnica atende? |
| Quantidade | Como o quantitativo foi obtido? |
| Dependências | O que essa solução exige para ser instalada/funcionar? |
| Origem | De onde veio cada parâmetro? |
| Custo | Qual preço unitário vigente e qual fórmula de custo? |
| Comparação | Existe caso anterior realmente equivalente? |
| Divergência | O que mudou e por quê? |
| Aprendizado | O que pode ser reutilizado como método, condição ou alerta? |

A saída cognitiva desejada é:

`REQUISITO → RACIOCÍNIO → DECISÃO → COMPOSIÇÃO → CUSTO → EVIDÊNCIA → APRENDIZADO`

## 16. Ativação automática no início da solicitação

Ao iniciar `ELO ANALISAR`, a Skill `FORGE-BUDGETING-001` deve ser ativada automaticamente e permanecer ativa até o fechamento da solicitação.

No início deve consultar:

`DOCUMENTO VIGENTE → CONHECIMENTO CANÔNICO NO GIT → MEMÓRIA ORÇAMENTÁRIA NO SUPABASE → PRECEDENTES/SIMILARIDADES → GAPS/CONFLITOS`

O objetivo é aprimorar continuamente a análise com conhecimento armazenado sem transformar memória histórica em origem do caso atual.

## 17. PTS Técnica + Orçamento + PTS Pós + indicadores

A Skill deve compreender a elaboração como uma cadeia única de explicação, preservando as funções distintas de cada artefato:

`PTS TÉCNICA → VARRER RECORRÊNCIAS → RECONCILIAR COMPOSIÇÕES/MEMÓRIAS → DECISÃO TÉCNICA → ORÇAMENTO → PTS PÓS-ORÇAMENTO → NOVA VARREDURA/RECONCILIAÇÃO → INDICADORES → VALIDAÇÃO → APRENDIZADO`

Na PTS Pós devem ser interpretados, quando aplicáveis, os indicadores canônicos:

- Conhecimento;
- Flexibilidade;
- Risco;
- Decisão.

A resolução desses indicadores deve responder **por que o orçamento ficou daquela forma**, quais elementos estavam sustentados por conhecimento, quais poderiam ser alterados, quais riscos condicionaram as escolhas e qual decisão foi tomada.

## 18. Explicação por fase e formação dos valores

No fechamento da solicitação, a Skill deve ser capaz de descrever:

1. como leu e interpretou o requisito;
2. quais alternativas foram consideradas;
3. qual solução/modelo foi adotado e por quê;
4. como cada quantitativo material foi obtido;
5. quais dependências surgiram da solução;
6. de onde veio cada preço unitário relevante;
7. como quantidade, preço, mão de obra, logística, indiretos e demais componentes formaram o valor;
8. o que a PTS Pós confirmou, contestou ou deixou pendente;
9. como os indicadores canônicos influenciaram a decisão;
10. o que pode ser aprendido e o que deve permanecer específico do caso;
11. quais memórias específicas foram confrontadas com cada composição relevante;
12. quais parcelas foram classificadas como integradas, complementares, duplicadas ou conflitantes.

## 19. Revisão de aprendizado obrigatória — 10 ou mais questões

Ao fim de **cada solicitação**, a Skill deve retornar ao owner um bloco `REVISÃO DE APRENDIZADO DA SO` com **no mínimo 10 questões específicas do caso**.

As perguntas devem buscar decidir o que merece ser integrado à Skill/conhecimento e devem trazer, para cada questão:

`ID | PERGUNTA | POR QUE IMPORTA | EVIDÊNCIA ATUAL | PROPOSTA DE INTEGRAÇÃO | STATUS`

O piso é 10 perguntas; se houver mais aprendizados materialmente relevantes, retornar todas as questões necessárias.

As respostas do owner devem ser confrontadas com evidência e classificadas como `CASE`, `PRECEDENT`, `LEARNING_CANDIDATE` ou `VALIDATED_LEARNING`, conforme governança. Nenhuma resposta promove conhecimento automaticamente ao Core.

O contrato detalhado desta etapa está em:

`08-ai/ELO/ESPECIALISTAS/ORCAMENTO/APRENDIZADOS/ELO_ORCAMENTISTA_APRENDIZADO_CONTINUO.md`

## 20. Confronto obrigatório composição × memória específica

Para cada EXC, composição ou item que possa possuir etapas separadas — fabricação, instalação, acabamento, transporte, montagem, campo ou manutenção — executar:

`ITEM/EXC → COMPOSIÇÃO-BASE → COMPONENTES → ETAPAS EXECUTIVAS → MEMÓRIAS ESPECÍFICAS ASSOCIADAS → CONFRONTO → DECISÃO`

### 20.1 Hierarquia de evidência

Para decidir se uma etapa está incluída:

1. componentes efetivamente precificados na composição;
2. memória específica da etapa;
3. vínculo EXC ↔ memória;
4. decisão explícita e validada do especialista/orçamentista;
5. texto-resumo genérico.

**Texto-resumo não prevalece sobre a estrutura da composição.**

Se existir memória específica de instalação e a composição-base não apresentar linha inequívoca dessa instalação, classificar como `COMPLEMENTAR_SEPARADO`. Um cargo genérico como `Soldador/Montador` não prova, por si só, que a instalação final já esteja incluída; o ELO deve identificar a função daquela mão de obra no processo.

### 20.2 Classificações

- `INTEGRADO_NA_COMPOSIÇÃO` — a etapa aparece explicitamente e está precificada na base;
- `COMPLEMENTAR_SEPARADO` — há memória própria e a etapa não está demonstrada na base;
- `DUPLICIDADE` — a mesma etapa aparece na base e está sendo somada novamente;
- `CONFLITO_DE_MEMÓRIA` — texto, componentes e memória específica divergem;
- `PENDENTE_DE_VALIDAÇÃO` — evidência insuficiente.

### 20.3 Caso de referência — porta metálica

- `MC-PORTA-EXTERNA-CORTEN-800X2100`: **R$ 600,22** → materiais + fabricação + acabamento;
- `MC-INSTALACAO-PORTA-METALICA`: **R$ 118,15** → instalação específica;
- conclusão: a instalação não deve ser presumida dentro dos R$ 600,22 com base em texto-resumo histórico.

Esse confronto é obrigatório na **PTS Técnica** e deve ser repetido na **PTS Pós**. Se houver conflito, a saída correta é questionar/reconciliar, não escolher silenciosamente.


### 20.3.1 Busca associada — EXC-018 com PIR e alternativa metálica sem PIR (28/12/2026)

**Índice de consulta existente, sem código EXC duplicado:** ao consultar `EXC-018`, `porta metálica`, `porta metálica 800×2100`, `porta Corten`, `porta sem PIR` ou `porta com PIR`, confrontar `public.excedentes.codigo_excedente='EXC-018'` com os registros de `public.elo_orcamento_memoria.conceito_key` **`MC-PORTA-EXTERNA-CORTEN-800X2100`** e **`MC-INSTALACAO-PORTA-METALICA`**. A ligação bidirecional consta em `excedentes.observacao` e `elo_orcamento_memoria.evidencias.vinculo_excedente`; não criar tabela, código EXC ou preço paralelo.

| Variante associada a EXC-018 | Fonte financeira | Valor referencial unitário | Abrangência |
|---|---|---:|---|
| **Com PIR 32 mm** | EXC-018 | **R$ 936,48** | Porta metálica R$ 600,22 + painel PIR R$ 336,26; observação da fonte registra guia U/horas não incluídas |
| **Sem PIR** | MC-PORTA-EXTERNA-CORTEN-800X2100 (`elo_orcamento_memoria.id=36`) | **R$ 600,22** | Materiais, fabricação e acabamento; **não inclui instalação de campo** |
| **Instalação da alternativa sem PIR, quando aplicável** | MC-INSTALACAO-PORTA-METALICA (`id=117`) | **R$ 118,15** | Mão de obra de instalação separada; `600,22 + 118,15 = R$ 718,37` |

**Seleção:** apresentar as **duas alternativas**, pedir/especificar `COM_PIR` ou `SEM_PIR` pelo projeto, sem somá-las; não substituir silenciosamente o valor da EXC-018 pelo valor sem PIR. Para a opção com PIR, a necessidade da instalação e outros componentes deve ser reconciliada separadamente; **não aplicar automaticamente R$ 118,15** sem verificar sobreposição. **Abertura de vão em chapa marítima e reforços estruturais são custos distintos**, não presumidos nesses valores. A experiência da SO 263.26 explica o caso de uso, mas não homologa a porta sem PIR para todas as instalações.

### 20.3.2 Separar M.O. já embutida no EXC-018 sem somar novamente (28/12/2026)

A consulta por **EXC-018 — porta metálica 800×2100 com PIR 32 mm** deve **sempre apresentar o valor da mão de obra de fabricação** de forma separada do restante do custo-base, sem alterar o valor do EXC nem realizar uma segunda cobrança. A consulta à tabela `public.vw_excedentes_memoria_completa` agora retorna `total_mao_obra = R$ 137,91`, `total_materiais = R$ 798,57` (este campo inclui **serviços agregados de corte, dobra e pintura**, não apenas materiais), `diferenca_custo_composicao = R$ 0,00`, custo-base `R$ 936,48`, status `COMPOSICAO_DETALHADA`. A composição registra **grupos de custos**, não uma nova Lista-Mãe nem novos preços.

| Parcela interna do EXC-018 | Valor já incluso | Fonte/escopo |
|---|---:|---|
| Material e consumíveis da porta | R$ 391,85 | Soma de componentes materiais na memória `MC-PORTA-EXTERNA-CORTEN-800X2100` (`elo_orcamento_memoria.id=36`) |
| Corte, dobra, primer e pintura | R$ 70,46 | Componentes classificados como serviço/acabamento; podem embutir trabalho não segregado |
| **Mão de obra DIRETA de fabricação** | **R$ 137,91** | **Soldador/montador 0,5 dia × R$ 275,82/dia**, memória `id=36` |
| Painel PIR 32 mm | R$ 336,26 | Componente declarado na observação original do EXC-018; não há discriminação interna deste valor |
| **TOTAL EXC-018** | **R$ 936,48** | `391,85 + 70,46 + 137,91 + 336,26` |

**Atenção às colunas:** consultar `excedente_mao_obra.valor_parcial`, **não** interpretar `valor_total` da linha como o parcial consumido, pois `valor_parcial` considera a fração de dia e `valor_total` do banco é gerado pela multiplicação quantidade × valor diário (sem tempo). Os valores de `excedente_itens` foram agregados em três linhas de consulta, com memória original detalhada preservada em `elo_orcamento_memoria.id=36`. **R$137,91 é apenas a M.O. diretamente identificada; os serviços de corte/dobra/pintura e o preço de painel PIR não comprovam exclusão de quaisquer outras parcelas de trabalho incorporadas.**

**Fora dos R$ 936,48:** `MC-INSTALACAO-PORTA-METALICA` (`id=117`) R$118,15 de mão de obra de instalação, **somente quando necessária e sem sobreposição**, resultando em referência condicional de `R$1.054,63` para porta com PIR + instalação. Guia U, 2 h projetista/2 h ajudante citadas no cadastro original e abertura do vão/reforço marítimo não estão incluídas no custo-base; **não inventar seus valores**. O item sem PIR permanece alternativa distinta vinculada (`R$600,22` incluindo M.O. de fabricação R$137,91; eventual instalação R$118,15); nunca somar opções COM_PIR + SEM_PIR.

## 21. Visualização e gates da cadência ORÇAR — RNF/RF

A Skill deve **orquestrar** o quadro de etapas `CAD-01..CAD-13` definido no `PROMPT.md`, §18, e detalhado em `03-process-library/ORCAR_ELO_GPT_ESPECIALISTA.md`, seção «Cadência RNF/RF do ORÇAR». **Não duplicar** as treze definições na Skill nem instaurar um motor concorrente.

A cada retomada: consultar fontes + estado persistente `public.elo_orcamentos.contexto.cadencia_orcar`; exibir na tela `ETAPA | ENTRADA | GATE | ESTADO | EVIDÊNCIA/GAP | PRÓXIMA AÇÃO`; acionar apenas etapa cujo pré-requisito foi comprovado, registrar resultado real, retornar para correção se necessário e manter `VALIDADA` apenas com gate satisfeito. Valores preliminares, modelos apenas citados, e-mails ausentes e fontes contraditórias não passam nos respectivos gates. Jira `Em andamento` não é orçamento fechado.

A apresentação **sempre ocorre primeiro na tela**. Exportar Excel somente sob pedido explícito do usuário. Estados da SO podem ser registrados em JSONB já existente, não em nova estrutura de domínio nem no Core. A governança/aprendizado permanece com o ELO e o Evolution Gate.

## 22. Subcapacidade: inferência geométrica de módulos físicos

**Owner:** `FORGE-BUDGETING-001` (Especialista de Orçamento / Forge). **Chave:** `budgeting.modular_geometry`. **Implementação:** `src/elo/application/use_cases/modular_geometry.py`. **Metadados de ativação, origem, entrada, saída e veto:** `forge/skill-packs/ELO_FORGE_BUDGETING_SPECIALIST_v1.yaml`, em `contextual_parameters.modular_geometry_capability`.

Quando a SO/TR informar dimensões de **ambientes**, executar a estimativa física de módulos **antes de declarar quantidades orçamentárias**. Reconhecer a diferença entre ambiente solicitado e módulo transportável, consultar `public.modelos` + `public.dimensoes` no Supabase, comparar orientação longitudinal e rotação 90º, calcular grids inteiros e preservar fórmula, unidade, modelo, revisão, fonte, número de ambientes e resultado de cada orientação.

A resposta obrigatória por ambiente é: `AMBiente → DIMENSÕES DO TR → CANDIDATO DO CATÁLOGO → ORIENTAÇÃO → N° DE MÓDULOS → DIMENSÕES RESULTANTES → DESVIOS/GAPS → STATUS → VALIDAÇÃO`. A contagem agregada será rotulada **condicional** enquanto o acoplamento e a compatibilidade técnica não forem aprovados.

Status: `ENCAIXE_GEOMETRICO_EXATO` apenas para coincidência nominal das três dimensões; `ADEQUACAO_DIMENSIONAL_PENDENTE` se houver excedente/diferença; `NAO_ENCAIXA` quando o limite de análise for excedido; `DADOS_INSUFICIENTES` se faltarem dados. Um encaixe geométrico não autoriza projeto, fabricação, preço, transporte ou atendimento contratual. A orientação e a dimensão física não substituem análise de carga, vãos/acoplamento, norma, disponibilidade, implantação e revisão da Engenharia.

**Teste de regressão contextual (não regra universal):** SO 249/2026 — duas salas de 7,20×6,00 m e laboratório de 9,60×6,00 m. Com módulo *hipotético* de 6,00×2,40×2,80 m, grid de 3/3/4 módulos = **10 módulos condicionais**. Catálogo MLT.M 20 pés consultado em 23/11/2026: 6,00×2,44×3,01 m, resultando em 7,32 m e 9,76 m de largura nominal, além da divergência de altura; **GAP de compatibilidade** a validar com Planejamento/Engenharia.

Esta habilidade reutiliza a Skill de orçamento existente e as dimensões persistentes existentes. Não cadastrar `budgeting.modular_geometry` em `public.elo_capabilities` (registro de autorizações), não criar tabela paralela e não promover exemplo de SO a regra canônica de modelo. Persistência contextual de execução, quando autorizada, segue os registros canônicos da SO; o cálculo metodológico pertence à aplicação/Forge.
