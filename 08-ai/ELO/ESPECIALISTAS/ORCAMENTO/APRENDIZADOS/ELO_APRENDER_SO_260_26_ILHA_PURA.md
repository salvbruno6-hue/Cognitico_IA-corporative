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


## 5. Aprendizado aprofundado — COMO a solução modular foi pensada para NR-24 (complemento 2026-12-09)

**Demanda expressa do analista:** registrar a lógica de concepção e de adequação dos modelos para servir de método em novas SOs, e não copiar o número final de módulos. **Situação:** precedente governado, sem certificação de conformidade.

### 5.1 Árvore de raciocínio: requisito → equipamento → produto → complemento → validação

1. **Identificar a população dimensionadora e seu contexto:** SO informa cerca de 400 colaboradores, cerca de 30 mulheres; o maior turno real não foi documentado. O Analista adotou, para o cenário orçamentário conservador, 370 homens e 30 mulheres em um mesmo turno. Essa hipótese não é regra da NR-24.
2. **Classificar os ambientes por função:** (a) sanitários: bacias **e** lavatórios, mictórios masculinos; (b) banho: chuveiros quando a atividade se enquadrar na NR-24 24.3.5; (c) vestiário: troca de roupas, armários, assentos e **área útil**. Um equipamento atender a seu quociente não significa que o complexo inteiro esteja conforme.
3. **Calcular a necessidade por sexo e por equipamento, separadamente**, antes de selecionar módulos. Na hipótese 1/20: mulheres `ceil(30/20)=2` instalações sanitárias e 2 chuveiros; homens `ceil(370/20)=19` instalações sanitárias e 19 chuveiros. Para homens, mictórios conforme condição de data `ceil(100/20)+ceil(270/50)=11` equivalentes. Quantidades normativas e condicionantes constam na NR-24; dados matemáticos deste caso estão nas memórias Supabase `NR24_*`.
4. **Consultar composição interna real por código**, sem presumir pelo título: M05=3 vasos+3 lavatórios+4 chuveiros+1 calha de mictório; M09=7 chuveiros+3 lavatórios+1 calha; M14=7 vasos+3 lavatórios+1 calha; M01=ambiente amplo destinado ao vestiário nesta SO, sem computar como instalação sanitária. Quadro físico não substitui análise geométrica dos pontos e equipamentos.
5. **Setor feminino: aproveitar multifunção antes de duplicar módulos.** O M05 tem 3 conjuntos possíveis vaso+lavatório para 2 instalações exigidas e 4 chuveiros para 2, na hipótese 1/20; portanto é suficiente **quantitativamente** para as 30 mulheres, sem exigir M14 nem M09 adicionais no feminino. O M01 feminino tem função distinta: armários e troca.
6. **Setor masculino: especializar por função e conferir o componente limitante.** Três M14 fornecem 21 vasos, e três M09 fornecem 21 chuveiros; mas estes **seis módulos** oferecem somente 18 lavatórios (3 por módulo), abaixo das 19 instalações sanitárias por 20 homens. Um **quarto M14** foi adotado no orçamento: quatro M14 + três M09 = 28 vasos, 21 chuveiros e 21 lavatórios, cobrindo as necessidades quantitativas consideradas, mesmo com excedente de vasos. **Aprendizado:** não usar 7 vasos ×20 para dar capacidade normativa automática a cada M14; o cálculo deve considerar lavatórios do conjunto e sua disposição/acesso.
7. **Mictórios são uma verificação independente:** as sete calhas masculinas de 1,20 m NÃO provam, sozinhas, 11 posições equivalentes. Com anteparos, 0,60 m por posição → até 14 equivalentes se medidas livres forem comprovadas; sem anteparos, 0,80 m por posição → 7 equivalentes. Verificar desenho, anteparos, critérios normativos e data de construção antes de homologar.
8. **Associar vestiário com função própria:** Analista decidiu acrescentar 1 M01 junto a cada um dos 8 sanitários (1 M05 +3 M09+4 M14) → 8 M01 e 16 módulos; esta é **decisão de arranjo/acoplamento**, não exigência de que a NR-24 mande '1 vestiário por sanitário'.
9. **GATE DE ÁREA / CONFORTO:** conferir número de usuários que realmente necessitam de troca e respectivos turnos; norma 24.4.2 para até 750 exige `A_unit = 1,5-N/1000` m²/usuário. Se todos os 370 homens e 30 mulheres forem usuários em grupos separados, a área derivada é 418,10 m² (masculino) +44,10 m² (feminino)=462,20 m². A área útil dos M01 **não foi validada**; 8 M01 NÃO podem ser declarados suficientes. A área 13,63 m² foi informada para os módulos sanitários, não comprovada para M01. **Portanto, escolha 1:1 permanece preliminar e exige revisão de solução antes da conformidade.**
10. **Adequação versus equipamento incorporado:** M05/M09/M14 já possuem básculas; o M01 tem janelas e o Analista determinou substituí-las por básculas para o arranjo. Verificar número de esquadrias, vãos, reforços e custos, sem duplicar adaptação nos sanitários.
11. **Separar engenharia, quantidade e preço:** 8 pares sanitário+M01 motivaram 8 serviços de interligação na planilha; equipe de adequação é contabilizada separadamente. Potência elétrica de chuveiros é 5.500 W/unidade no M05/M09, com alimentação trifásica, quadro IP65, DR e DPS como dados de referência, não projeto homologado. BDI locação 65% e preços dos 16 módulos dependem do orçamento Comercial.
12. **Validar transição normativa:** a versão oficial NR-24 com alterações de 2026 e Anexo IV (módulos pré-fabricados) deve ser consultada quanto a vigência e transição; NR-24 e NR-18 podem ter exigências simultâneas, mas uma norma não deve ser inventada como substituta da outra.

### 5.2 Distinção central aprendida

**Três perguntas diferentes, três resultados diferentes:**

- **Consegue atender pela contagem de equipamentos?** Comparar demanda normativa × equipamentos acessíveis por sexo. **Neste cenário:** análise preliminar positiva para bacias/lavatórios/chuveiros, condicionada ao enquadramento de 1/20 e layout.
- **Consegue operar no pico real?** Validar fluxos, simultaneidade, acesso, privacidade, água, efluentes e elétrica. **Situação:** pendente.
- **É conforme a NR-24 como vestiário completo?** Validar área, assentos, armários, conforto, Anexo IV e aplicabilidade do texto vigente. **Situação:** NÃO comprovada; área de vestiário é GAP crítico.

### 5.3 Regra de decisão para novas SOs — CANDIDATA, não promovida ao Core

`SO + turno de maior contingente + população por sexo + risco/atividade`
→ `matriz de necessidades por equipamento e área`
→ `catálogo de módulos por componentes reais`
→ `combinação funcional e componente limitante`
→ `verificação de mictórios, vestiários, acesso e capacidade dos sistemas`
→ `seleção/acoplamento de módulos; diferença padrão/adaptação`
→ `memória de cálculo, MDO, serviços, BDI, preço comercial separado`
→ `engenharia valida → Evolution Gate → liberar uso`.

**Anti-padrões proibidos:** (i) '7 vasos = 140 pessoas' sem lavatórios; (ii) somar chuveiros e vasos como se fossem um mesmo tipo de capacidade; (iii) '8 M01 = vestiário NR-24 aprovado'; (iv) repetir 1:1 como solução genérica; (v) chamar preço parcial de total global definitivo; (vi) promover o resultado de Forge à inteligência normativa Core.

### 5.4 Fontes e persistência

- **Origem documental específica:** `260_LHA PURA_D.pdf`, `PTS_TEC_SO_260_26_ILHA_PURA.docx`, fichas M05/M09/M14 e tabela PTS POS compartilhadas no diálogo em 09/12/2026.
- **Norma de autoridade externa:** Ministério do Trabalho e Emprego, NR-24 atualizada com Portarias MTE 1.590 e 1.591/2026, incluindo Anexo IV e respectivas transições.
- **Git:** este registro de precedente no diretório canônico `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/APRENDIZADOS/`.
- **Supabase:** memórias de cálculo adicionais `NR24_*` vinculadas a `SO 260.26` e à varredura `ELO-APRENDER-SO-260.26-20261209`. Os IDs numéricos são gerados pela base e não são inventados.
- **Gate:** aprendizado da lógica e memórias registrados; a **solução comercial de 16 módulos não obteve homologação NR-24**. Mantêm-se GAPs de área M01, mictórios equivalentes, enquadramento de chuveiro, acessibilidade, planta e materiais de esquadria.


## 6. Atualização de estado do orçamento — confirmação do elaborador em 09/12/2026

**Marco operacional confirmado pelo usuário:** o orçamento **JÁ FOI REALIZADO / ELABORADO**, na revisão 0 da PTS POS da **SO 260.26 — ILHA PURA**. Portanto, não o descrever como ainda não iniciado ou não elaborado.

**Distinção de estados a preservar:**

| Dimensão | Estado correto | Evidência |
|---|---|---|
| Orçamento / planilha de composição | **ELABORADO — revisão 0, 09/12/2026** | Tabela da planilha de orçamento fornecida pelo elaborador |
| Quantitativo | **DEFINIDO na planilha** | 1 M05 + 8 M01 + 3 M09 + 4 M14 = 16 módulos |
| Serviços e mão de obra de adequação | **COMPOSTOS / PRECIFICADOS** | 8 interligações, MDO interna; subtotal com BDI por linha R$ 17.536,14 |
| Preços de locação dos módulos | **PENDENTES DE INSERÇÃO PELO COMERCIAL** | Declaração explícita do elaborador; não substituir ausência por zero real |
| Aprovação/homologação NR-24 | **PENDENTE DE VALIDAÇÃO TÉCNICA** | Área dos vestiários M01, equivalência dos mictórios, configuração física e enquadramento aplicável |
| Orçamento integral final / aprovação comercial | **NÃO COMPROVADO** | Não foram fornecidos os preços unitários de locação dos 16 módulos |

**Interpretação canônica:** **orçamento elaborado** não significa **orçamento completamente precificado, aprovado ou homologado**. O trabalho do orçamentista já foi realizado e não deve ser reapresentado como tarefa a executar. O que resta é complementação de preços pelo Comercial e validações aplicáveis.

Este marco complementa as seções anteriores. Referências a "orçamento em aberto", "não fechado" ou "parcial" devem ser lidas exclusivamente como **pendência de precificação comercial dos módulos**, jamais como ausência do orçamento elaborado.

**Ação de governança:** manter o registro cognitivo como experiência/precedente da SO; não promover o status de elaboração a conformidade normativa ou conclusão de contrato.

## 7. Estado operacional da SO — atualização solicitada em 09/12/2026

**Status operacional vigente: EM ANDAMENTO.** O elaborador determinou manter a SO 260.26 em andamento, ainda que a planilha de orçamento (revisão 0) já tenha sido elaborada.

- **Orçamento:** ELABORADO, sem retroceder o marco concluído.
- **SO / fluxo operacional:** EM ANDAMENTO.
- **Preços de locação dos módulos:** PENDENTE DO COMERCIAL.
- **Validação NR-24 / engenharia:** PENDENTE.
- **Conclusão administrativa/comercial da SO:** não declarada.

O estado operacional é independente do marco de elaboração do orçamento. A mudança foi registrada no Supabase em `public.elo_orcamentos.status='EM_ANDAMENTO'`, preservando `contexto.orcamento_elaborado=true` e o histórico anterior.


## 8. Aprendizado por equipamento — vínculo normativo e catálogo

O elaborador solicitou que o ELO **sempre aprenda quantos trabalhadores cada conjunto de equipamentos realmente atende**, vinculando NR-24 aos códigos de módulo existentes, nunca atribuindo capacidade fixa pelo nome do módulo.

Cadeia cognitiva: população por sexo e turno → atividade/exposição → requisito de vaso/lavatório/chuveiro/mictório independente → ficha real de cada produto → quantidade de cada equipamento instalada → déficit por equipamento → reavaliação do arranjo e validação de engenharia.

- MLT.M05: sanitário coletivo misto; conferir vasos, lavatórios, chuveiros e calha.
- MLT.M09: sanitário de chuveiros sem vasos; possui lavatórios e calha.
- MLT.M14: sanitário de vasos sem chuveiros; possui lavatórios e calha.
- M01: módulo amplo usado como vestiário; sua área/armários/circulação são validados conforme 24.4, e não converte automaticamente em equipamento sanitário.

NR-24 24.2.2.1 pode elevar necessidade de lavatórios para 1/10 em certas exposições, ainda que vasos sigam 1/20. NR-24 24.3.5 pode exigir 1 chuveiro por 10 ou por 20, conforme exposição. Portanto, uma planilha que confere apenas vasos e chuveiros é insuficiente; lavatórios e mictórios têm aferição independente.

Ver a seção especializada no ROUTING_RULE_ELO_APRENDER.md neste mesmo diretório. Memória quantitativa vinculada no Supabase, SO 260.26, com conceito NR24_MODEL_EQUIP_* e cenários condicionais. Nenhuma reprecificação ou alteração automática da revisão 0 decorre desse aprendizado.


## 9. EXC-060 — Lavatório triplo em fibra: composição e classificação em PRFV (10/12/2026)

**Decisão de classificação solicitada:** toda peça fabricada com matéria-prima PRFV / fibra de vidro deve ser recuperável pela classe de MATERIAL **FIBRA DE VIDRO / PRFV**, separando a **aplicação funcional** (cobertura, cuba sanitária, lavatório) da matéria de fabricação. O EXC-033 (telha) e EXC-015 (cuba box) foram reclassificados em `excedentes.tipo_instalacao` para esta família, com suas aplicações históricas mantidas em `excedentes.observacao`; não modificados custos nem composições desses precedentes.

**Novo excedente candidato:** `EXC-060`, `excedentes.ativo=false`, descrição *LAVATÓRIO TRIPLO DE FIBRA — FABRICAÇÃO E INSTALAÇÃO*, unidade UN. O vínculo de memória de cálculo encontra-se em `excedentes.memoria_calculo_id`, apontando para `elo_orcamento_memoria.conceito_key='EXC060_LAVATORIO_TRIPLO_FIBRA'` da SO 260.26. As nove parcelas materiais/acessórios e duas funções de mão de obra estão detalhadas nas tabelas canônicas `excedente_itens` e `excedente_mao_obra`. **Fonte:** composição fornecida pelo usuário com data 02/09/2026, complementada com acessórios no chat de 10/12/2026.

**Custo histórico-fonte informado:** fabricação R$ 301,69, acessórios hidráulicos R$ 106,95 e MDO de instalação R$ 55,16 = **R$ 463,80 por conjunto, sem BDI**. A soma dos valores arredondados das parcelas de fabricação é R$ 301,68, gerando total alternativo R$ 463,79. O banco EXC-060 preserva R$ 463,80 como resultado histórico-fonte, sem esconder a divergência de R$ 0,01. Outro GAP: cera desmoldante 15 g × R$ 0,05/g dá R$ 0,75, porém a parcela da fonte registra R$ 0,74. O cálculo de quatro conjuntos representa apenas cenário para 10 lavatórios faltantes, supondo três posições de uso por conjunto: R$ 1.855,20 sem BDI; não entra automaticamente na Rev.0.

**Regra crucial do trigger de EXC:** quando os insumos de PRFV foram vinculados diretamente com `cod_produt` da Lista-Mãe, o banco automaticamente substituiu preços-fonte e unidades, criando custo artificial de R$ 716,86. O vínculo foi **retirado em EXC-060 apenas**, os códigos de referência FRP008, FRP010, FRP003, FRP004 e FRP007 preservados nas observações de cada linha para governança; preços-fonte e custo unitário de R$ 463,80 restaurados e verificados. Não usar ligação direta a um insumo mestre com unidade diferente sem conversão, homologação e validação do resultado. Não inventar códigos para rabicho, sifão, bica ou registro.

**GAP de conformidade:** apenas **1 bica de acionamento automático** integra a composição recebida; portanto as supostas três posições independentes não estão comprovadas. Faltam especificação final, compatibilidade das peças, hidráulica/esgoto, fixação, eventuais bicas adicionais, produtividade e análise de viabilidade de instalação. Estado **PENDENTE_VALIDAÇÃO / NÃO ATIVO** até aprovação do especialista. Não promover ao Core ou a catálogo de preços definitivo sem Evolution Gate.

**Distinção conceitual:** categoria por *material* é PRFV, função da telha = COBERTURA e função do lavatório = HIDROSSANITÁRIO. Metodologia cognitiva candidata do Forge: procurar composição já existente por material de fabricação → reutilizar insumos por equivalência técnica validada → registrar memória de cálculo por produto manufaturado → preservar referências às fontes e unidades → conferir geração do custo por trigger → só ativar com validação.

**Retificação de quantidade, 10/12/2026 — EXC-060:** por solicitação do elaborador, o consumo do **GEL NORPOL COLTE** foi alterado de **3,00 L para 2,00 L**, com preço-fonte mantido em R$ 31,46/L, subtotal corrigido para R$ 62,92. **Catalisador M50 permanece 0,055 L**, sem alteração. A redução é R$ 31,46 por conjunto. O custo histórico atualizado do EXC-060 passou de R$ 463,80 para **R$ 432,34 por conjunto, sem BDI**; na hipótese de quatro conjuntos, R$ 1.729,36 sem BDI. As divergências anteriores de centavos e as validações hidráulicas continuam registradas. Valores de memória, itens e cabeçalho conferidos em Supabase; EXC-060 continua **inativo**, sem alteração da Rev. 0.

**Revisão de custo por Lista-Mãe (10/12/2026):** para o EXC-060, confirmou-se equivalência de unidade **FRP010 RESINA POLIÉSTER PARA LAMINAÇÃO**, 5 KG, preço corrente cadastrado **R$ 16,50/KG**, total R$ 82,50 (ante R$ 90,75). A alteração foi feita diretamente na linha de material e seu vínculo ao código FRP010; gatilho do Supabase recalculou o EXC para **R$ 424,09 sem BDI** (menos R$ 8,25), preservando quantidade de gel NORPOL de **2 L**. Quatro conjuntos como cenário: **R$ 1.696,36 sem BDI**. Os demais materiais continuam com preço histórico da composição pois os cadastros existentes usam unidades/embalagens sem fator de conversão validado (FRP008 RL vs KG, FRP003 PÇ vs L, FRP004 LT vs G e FRP007 BL vs L). Sifão HID060 e torneira HID059 são similares, mas equivalência técnica do componente não foi confirmada; não substituir por mera semelhança. **GAP: preço total é misto (Lista-Mãe + composição histórica), não valor integralmente atualizado pela Lista-Mãe.** Estado do EXC-060 continua INATIVO/PENDENTE; a Rev.0 permanece inalterada.


## 10. ELO APRENDER — Rev. 0 de 10/12/2026: 44 módulos, 3 lavatórios triplos e auditoria de fechamento

**Documento-fonte:** PLANILHA DE ORÇAMENTO LOCAÇÃO, SO 260.26 ILHA PURA, Rio de Janeiro Centro, Rev. 0 de 10/12/2026, elaborador Bruno Salvador, revisor Tiago Taboza. **Não modificar a planilha comercial sem nova revisão aprovada.** A presente seção reconstrói a decisão, não declara projeto conforme nem preço fechado. Liga aos aprendizados existentes de NR-24 / M01 / EXC-060, evitando regra cognitiva paralela.

### 10.1 Premissas e decisão comercial observada

- População do cenário: **370 homens e 30 mulheres**. Equipamentos simulados separadamente por sexo e natureza: vaso **1/20**, chuveiro **1/10**, lavatório **1/10**. Os parâmetros de 1/10 são **condicionais** à classificação da atividade/exposição NR-24; não foram homologados para este empreendimento. NR-24 vigente à data da SO, inclusive alterações 2026 e Anexo IV, exige conferência de vigência por subitem. Documento `Normas_NR24_Refeitorios.docx` trata de refeitórios e não dimensiona vestiários.
- Modelos comerciais: **1 MLT.M05** (feminino); **34 MLT.M01**, distribuídos em 30 masculino + 4 feminino; **5 MLT.M09** (masculino, 7 chuveiros + 3 lavatórios cada); **4 MLT.M14** (masculino, 7 vasos + 3 lavatórios cada). Total **44 módulos**, **39 masculinos e 5 femininos**. Equipamentos do M05: 3 vasos, 4 chuveiros, 3 lavatórios. M01 não contém equipamentos sanitários cadastrais.
- Equipamentos masculinos físicos: **28 vasos**, **35 chuveiros**, **27 lavatórios**; exigidos condicionalmente 19 vasos, 37 chuveiros, 37 lavatórios. **GAP de 2 chuveiros** e **10 lavatórios antes da adaptação**. Feminino M05: 3 vasos para 2, 4 chuveiros para 3, 3 lavatórios para 3 (cenário).
- Vestiário M01 com área útil cadastral **13,62 m²/un**. Masculino **30 × 13,62 = 408,60 m²**, mínimo teórico **370 × (1,5 − 370/1000) = 418,10 m²**, déficit **9,50 m²**, mínimo 31 M01. Feminino **4 × 13,62 = 54,48 m²**, mínimo **30 × (1,5 − 30/1000) = 44,10 m²**, suficiente em área nominal. Setores separados, não compensar déficits. Área total não equivale a circulação livre; conferir armários, bancos, portas e layout.

### 10.2 Adaptação EXC-060 incluída na Rev.0

- Linha **2.2.2**: **3 conjuntos de lavatório triplo** × **R$ 424,09** = **R$ 1.272,27** sem BDI, **R$ 2.099,25** com BDI 65%, utilizando referência do EXC-060. Na memória EXC-060 o gel NORPOL permanece 2 L e a resina 5 kg × R$ 16,50/kg da Lista-Mãe; demais insumos com GAPS de equivalência/unidade, estado **inativo**.
- Três conjuntos de *três posições teóricas* equivalem a 9 lavatórios: **27 + 9 = 36**, contra **37** exigidos no cenário masculino 1/10. **Déficit remanescente de uma posição**. A fonte menciona **uma bica por conjunto**; sem comprovar três torneiras/posições normativamente válidas, nem essas nove posições podem ser dadas por atendidas. O cálculo matemático necessário seria teto(10/3)=**4 conjuntos**, mas esta Rev.0 inclui **3**, decisão comercial preservada para auditoria; nenhuma substituição silenciosa.
- Incluir fabricação+acessórios+instalação do EXC-060 **uma única vez**; não duplicar MDO incluída no EXC com MDO geral da SO. A MDO interna de quatro dias deve ser examinada pelo escopo distinto.

### 10.3 Composição financeira e duplicidade apurada

| Componente | Sem BDI informado (R$) | Com BDI 65%, planilha (R$) |
| --- | ---: | ---: |
| 22 interligações × 1.200 | 26.400,00 | 43.560,00 |
| 2 kits de portas × 900 | 1.800,00 | 2.970,00 |
| 3 EXC-060 × 424,09 | 1.272,27 | 2.099,25 |
| MDO interna, subtotal declarado | 4.111,84 | 6.784,54 |
| **Soma das linhas** | **33.584,11** | **55.413,79** |
| **Subtotal geral publicado Rev.0** | **59.984,11** | **98.973,79** |
| **Duplicação das interligações** | **26.400,00** | **43.560,00** |

- O subtotal publicado inclui exatamente **uma segunda vez** o valor das interligações (sem BDI e com BDI). O BDI agregado de R$ 38.989,67 reflete o subtotal base errado de R$ 59.984,11. Não denominar **R$ 98.973,79** de total validado.
- A soma dos valores *com BDI* já arredondados da planilha resulta em **R$ 55.413,79**; aplicar 65% ao agregado *sem BDI declarado* **R$ 33.584,11** e arredondar uma única vez dá **R$ 55.413,78**. **GAP de R$ 0,01 por método de arredondamento**, a definir na planilha. MDO declarada sem BDI R$ 4.111,84, mas soma das três parcelas lançadas R$ 4.111,85. Corrigir fórmulas/critério antes da próxima revisão.
- Quantidade de interligações **22 = 44/2** é premissa aritmética do orçamento, não validação do arranjo físico; verificar pares, interfaces e setor masculino/feminino. São **39 módulos masculinos e 5 femininos**, ambos grupos ímpares.
- Os **44 módulos de locação têm preço unitário em branco e R$ 0,00 no comercial**; administração local não quantificada. Logo o orçamento não possui fechamento comercial integral, mesmo corrigindo o subtotal financeiro.
- Não misturar orçamento contratual (versão Rev.0) com custo corrigido da auditoria; exigir revisão formal antes de mudar condições/linhas e validar engenharia/NR-24/EXC-060.

### 10.4 Rastreabilidade e regras candidatas

Registros quantitativos persistentes em `public.elo_orcamento_memoria`:
- `SO26026_REV0_DIMENSIONAMENTO_44_MODULOS` (ID Supabase **210**).
- `SO26026_REV0_LAVATORIOS_TRIPLOS_TRES` (ID **211**).
- `SO26026_REV0_FECHAMENTO_BDI_DUPLICIDADE` (ID **212**).

Cálculos com memória vinculada em `public.elo_orcamento_calculos_aprendidos`: IDs **182**, **183** e **184**, respectivamente. Esses IDs foram retornados pelo banco, não fabricados.

**Fluxo cognitivo reutilizável restrito ao Forge/Orçamento:** população por sexo e turno → parametrização condicional por equipamento → ficha real de cada modelo → demanda mínima independente por vasos, chuveiros, lavatórios, mictórios → vestiário/área/circulação/armários → seleção quantitativa por modelo → adaptações compostas com precedentes EXC, verificando posições funcionais e evitando dupla contagem de MDO → interligações reais por layout → soma linha a linha sem e com BDI → verificação de arredondamento, duplicidades e preços comerciais → GAP + evolução governada. **Cenário matemático não equivale a compliance ou fechamento financeiro.** Aplicações futuras precisam de validação da nova SO; promoção ao Core depende de generalização, testes e Evolution Gate.

### 10.5 Aceite comercial dos 30 M01 masculinos com ressalva técnica (10/12/2026)

**Decisão expressa do elaborador:** para o dimensionamento comercial da **SO 260.26 Rev. 0**, a área de **30 M01 masculinos = 408,60 m²** é **ACEITA COMO ATENDIMENTO**, embora a estimativa pela fórmula de vestiário para 370 usuários apresente **418,10 m²**, diferença negativa de **9,50 m²**. O usuário confirmou que esse desvio quantitativo é aceitável para o fechamento comercial e que não deve resultar automaticamente em 31 M01.

**Duas verdades separadas:** (i) quantidade comercial aceita: **30 M01 masculinos**, preservando total de **34 M01** (30 masculinos, 4 femininos) e **44 módulos gerais**; (ii) observação normativa/técnica ainda **não homologada**, com 9,50 m² abaixo da referência teórica. O aceite não demonstra cumprimento NR-24, não elimina o registro de GAP de área e não dispensa análise de área útil efetiva, circulação, armários, acessos, instalações pré-fabricadas e responsável técnico. Não reaplicar o aceite a outras SOs ou promover como regra normativa ao Core.

**Rastreabilidade:** memória Supabase `SO26026_REV0_DIMENSIONAMENTO_44_MODULOS` ID 210 e cálculo vinculado ID 182 receberam campo `aceite_comercial_m01_masculino` e nota explícita; demais cálculos e preços da SO não mudaram. O orçamento Rev.0 permanece como documento-fonte, sem edição automática.
