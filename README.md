# ELO — Inteligência Cognitiva Empresarial

> **Conectar informações, processos, conhecimento, especialistas e sistemas para apoiar decisões com contexto, evidências e governança.**

O **ELO** é uma plataforma de inteligência cognitiva empresarial em evolução. Seu objetivo é ajudar organizações a compreender situações complexas, relacionar informações dispersas, preservar experiências e transformar análises em recomendações rastreáveis — sem substituir a decisão humana.

O ELO **não é apenas um chatbot** e não pretende substituir ERP, CRM, MES ou qualquer sistema de registro. Ele organiza uma camada de inteligência, contexto e coordenação capaz de trabalhar com interfaces conversacionais, serviços, bancos de dados, especialistas e plataformas externas, conforme integrações e permissões disponíveis.

Este repositório é sua **fonte operacional canônica**: reúne arquitetura, código, testes, contratos e evolução versionada. **Código implementado, teste aprovado, serviço implantado e funcionalidade disponível em produção são estados distintos.**

**Origem intelectual e independência:** o ELO é apresentado como uma **iniciativa de criação intelectual própria e independente de seu idealizador**, concebida como arquitetura cognitiva de aplicação geral. O uso de cenários empresariais no desenvolvimento, na pesquisa ou na validação serve para testar e contextualizar os mecanismos do sistema; **não define a identidade, a autoria ou a autoridade canônica do ELO**. Neste documento, expressões como **organização usuária**, **ambiente de aplicação** e **contexto de validação** designam apenas possíveis situações de utilização, sem identificar uma empresa específica. O histórico de versões registra a evolução técnica; a comprovação jurídica de autoria ou titularidade exige documentação e análise próprias.

**Privacidade da apresentação pública:** exemplos e fluxos usam somente categorias genéricas de processos, produtos, atividades e custos. Não identificam clientes, empresas de aplicação, modelos comerciais, famílias de produtos, códigos internos, documentos particulares, quantidades ou condições comerciais reais. A documentação apresenta **a lógica do ELO**, não os dados de uma operação privada.

**Navegação:** [Propósito](#1-propósito) · [Capacidades](#2-capacidades-e-evidências) · [Comportamento](#3-como-o-elo-se-comporta) · [Dez fluxos](#4-dez-fluxos-do-sistema) · [ChatGPT](#5-chatgpt-e-outras-plataformas) · [Arquitetura](#6-arquitetura-canônica) · [RAG e experiências](#8-rag-e-experiências-empresariais) · [Governança](#10-segurança-e-autorização) · [Estado atual](#13-estado-atual-e-limitações)

## 1. Propósito

Em uma organização, o conhecimento está distribuído entre setores, documentos, sistemas e pessoas. Sem contexto e rastreabilidade, análises se repetem, experiências se perdem e decisões podem parecer seguras mesmo com evidências insuficientes.

O ELO busca **aproximar a informação da decisão**, combinando compreensão da solicitação, recuperação do contexto, seleção de mecanismos, correlação de fontes, identificação de lacunas e apresentação de recomendações fundamentadas.

Seu modelo valoriza **visão integrada**, **continuidade**, **especialização contextual**, **confiabilidade** e **evolução controlada**. A responsabilidade pelo dado de origem permanece no sistema correspondente; a decisão empresarial pertence ao gestor autorizado.

## 2. Capacidades e evidências

A tabela apresenta capacidades ou componentes encontrados no repositório e no runtime. Não significa que todas as combinações estejam prontas para uso irrestrito.

| Capacidade | Comportamento empresarial | Evidência e maturidade |
| --- | --- | --- |
| **Orquestrador canônico (Python)** | Coordena encaminhamentos, consultas ao Forge e decisões sobre execução | [GovernedOrchestrator](src/elo/application/use_cases/orchestrator.py) usado em rotas específicas do [CognitiveCore](src/elo/cognitive/_core.py); não comprovado em toda mensagem Web |
| **Roteamento de inteligência** | Seleciona caminhos e adaptadores de modelos | [Intelligence Router](src/elo/cognitive/routing/intelligence_router.py) implementado; requer provider configurado |
| **Core compartilhado** | Oferece mecanismos cognitivos gerais reutilizáveis | [`src/elo/core/`](src/elo/core/) |
| **Forge e especialistas** | Mantém skills, experiências e técnicas contextuais | [Forge](forge/) e [engenharia do conhecimento](06-knowledge-engineering/); maturidade por especialista |
| **Simbionte** | Observa capacidades, identifica lacunas e avalia candidatos sem autoridade de promoção | [Visibilidade governada](src/elo/cognitive/symbiont_capability_governance.py), [runtime de skills](src/elo/cognitive/symbiont_skill_runtime.py) e [Evolution Gate](.github/workflows/elo-evolution-gate.yml); ativada por chamadas ou eventos |
| **Consulta MCP** | Expõe consultas e read-models sob autorização | [`elo-mcp`](supabase/functions/elo-mcp/) ativo no Supabase; acesso depende da sessão |
| **Autorização e auditoria** | Verifica identidade, sessão, escopo e grants | [`elo-authz`](supabase/functions/elo-authz/) ativo; nem toda evolução em PR está implantada |
| **Gateway de dados** | Disponibiliza fronteira de integração com dados | [`elo-data-gateway`](supabase/functions/elo-data-gateway/) ativo; fontes dependem de contrato e permissão |
| **ELO Web** | Interface para navegação, autenticação e solicitações | [Aplicação Next.js](apps/elo-web/README.md); versão produtiva pode diferir da prévia |
| **Validação e evolução** | Executa testes, workflows e gates de mudança | [GitHub Actions](.github/workflows/) e [testes](tests/); CI verde não é merge |
| **Conhecimento e aprendizado** | Organiza referências, experiências e candidatos a aprendizado | [Plataforma cognitiva](05-cognitive-platform/) e [memória](memory/); promoção automática universal não comprovada |
| **RAG e recuperação** | Recupera informações relevantes, preserva fontes e pode se abster por falta de evidência | [`GovernedRetriever`](src/elo/knowledge/rag.py) e [SQLite lexical](src/elo/memory/persistent.py); mecanismo de referência implementado, sem prova de RAG vetorial empresarial geral |
| **Planejamento e controle da produção** | Verifica se a demanda cabe na capacidade e identifica quais registros faltam para analisar uma operação | [Mecanismos analíticos](src/elo/cognitive/pcp_control.py) e [consulta governada](supabase/functions/elo-mcp/README.md); dependem de fontes e permissões |
| **Orçamento e formação de custos** | Compara premissas e métodos de cálculos anteriores, sem presumir que se aplicam ao novo caso | [Recuperação com proveniência](src/elo/core/budgeting_retrieval.py); valores e critérios precisam de confirmação na fonte atual |

**Estados:** *implementado/testado* = código e evidência de testes; *serviço ativo* = componente implantado; *operacional comprovado* = comportamento observado na aplicação real; *em validação* = PR ou prévia; *planejado* = proposta sem implementação suficiente.

### Orquestrador e Simbionte — operação interna e acionamento

**Não é necessário mencionar esses componentes no pedido para que um fluxo programado os utilize.** Entretanto, não existe evidência suficiente para afirmar que os dois participem de todas as respostas ou estejam executando continuamente em segundo plano.

| Mecanismo | Responsabilidade | Como é acionado | Limite comprovado |
| --- | --- | --- | --- |
| **Orquestrador** | Coordena capacidades, consulta dados do Forge e decide sobre encaminhamentos conforme evidências e autorizações | Métodos do [`GovernedOrchestrator`](src/elo/application/use_cases/orchestrator.py) são chamados pelo [`CognitiveCore`](src/elo/cognitive/_core.py) em rotas específicas, como consulta ao Forge quando habilitada | O código do fluxo padrão do ELO Web não mostra uma chamada direta ao Orquestrador Python |
| **Simbionte** | Observa estado das capacidades, lacunas e candidatos; produz avaliações sem promover por conta própria | Chamadas de componentes internos Python e execução automática do filtro no [Evolution Gate](.github/workflows/elo-evolution-gate.yml) após eventos GitHub | Não está comprovada observação contínua de cada conversa |
| **Evolution Gate** | Consolida testes e avaliações para encaminhar mudanças à revisão | `pull_request`, `push` e execução manual conforme workflow | `READY_FOR_ELO_REVIEW` não é autorização de merge |
| **ELO Web** | Recebe consultas autenticadas e as processa na aplicação | A rota [`/api/cognitive`](apps/elo-web/src/app/api/cognitive/route.ts) aciona [`processLocalCognitiveMission`](apps/elo-web/src/lib/elo-cognitive-core.ts) | O caminho examinado é em TypeScript e não demonstra participação direta dos dois componentes Python |

```mermaid
flowchart TD
    W[Solicitação ao ELO Web] --> API[API cognitiva Web]
    API --> TS[Núcleo local TypeScript]
    TS --> OUT[Resposta local ou execução Hermes delimitada]
    P[Requisição recebida pelo CognitiveCore Python] --> C{Rota Forge habilitada?}
    C -->|Sim| O[GovernedOrchestrator]
    O --> F[Forge e evidências]
    C -->|Não| N[Outro processamento cognitivo]
    PR[Evento de PR no GitHub] --> G[Evolution Gate]
    G --> S[Filtro da Simbionte]
    S --> REV[Resultado para revisão governada]
```

*As três entradas representam caminhos distintos, não uma única cadeia automaticamente executada em cada solicitação.* **Acionamento automático por evento** não é a mesma coisa que **execução contínua**, e **chamada sob demanda por outro componente** não exige que o usuário peça pelo nome.

## 3. Como o ELO se comporta

O comportamento depende da intenção, do contexto, das evidências e das permissões. **Responder, recomendar e executar são operações diferentes.**

```mermaid
flowchart TD
    A[Pessoa ou sistema faz solicitação] --> B[Interface ou integração]
    B --> C[Identificar intenção e contexto]
    C --> D{Informação suficiente?}
    D -->|Não| E[Registrar GAP e fontes faltantes]
    E --> F[Explicar limites e próximos passos]
    D -->|Sim| G[Selecionar capacidades e fontes permitidas]
    G --> H[Core, Forge ou integração]
    H --> I[Analisar fatos, hipóteses e evidências]
    I --> J{Resultado necessário?}
    J -->|Consulta| K[Resposta contextualizada]
    J -->|Recomendação| L[Alternativas para decisão humana]
    J -->|Ação protegida| M{Autorização e gates válidos?}
    M -->|Não| N[Bloquear e registrar motivo]
    M -->|Sim| O[Executor governado]
    O --> P[Verificar resultado e registrar evidências]
    K --> Q[Encerrar ou continuar objetivo]
    L --> Q
    F --> Q
    N --> Q
    P --> Q
```

*Fluxo conceitual: suas etapas estão sujeitas à implementação e aos dados realmente disponíveis. Não equivale a uma prova de operação end-to-end.*

## 4. Dez fluxos do sistema

### 4.1 Recebimento e interpretação

**Entrada → intenção → contexto → classificação → encaminhamento.** Uma pergunta pode exigir leitura, análise, especialista ou execução. Se houver ambiguidade, deve ser esclarecida; não se presume acesso a dados ou autorização.

### 4.2 Raciocínio e construção da resposta

**Problema → fontes → relações → evidências → conclusão com limites.** O ELO organiza fatos e relações, compara alternativas e registra incertezas. Uma hipótese não deve ser apresentada como fato comprovado.

### 4.3 Orquestração e especialistas

**Necessidade → Core → Forge ou adaptador → resultado → consolidação.** O Core fornece mecanismos reutilizáveis, e o Forge preserva especializações e experiências. Nenhum especialista, modelo ou provider externo se transforma em autoridade canônica.

### 4.4 Interação com ChatGPT

**Usuário → ChatGPT ou ELO Web → integração disponível → ELO → resposta.** ChatGPT pode ser a interface conversacional quando existe conexão configurada e autenticada. A disponibilidade do MCP não comprova, por si só, que uma sessão específica esteja conectada.

### 4.5 Consulta e análise de dados empresariais

**Pergunta → localizar fontes → verificar escopo → consultar → comparar → explicar.** No planejamento operacional, pode envolver volume de trabalho, disponibilidade e capacidade; na elaboração de orçamentos, critérios de composição, premissas de custo e referências anteriores. Um registro recuperado é referência contextual, não um fato atual sem validação. Para analisar um atraso, por exemplo, são necessários registros adequados do processo. Na ausência de evidências suficientes, o ELO deve informar quais dados faltam, e não inventar causas.

### 4.6 Execução com autorização

**Pedido de alteração → identidade → escopo → grant e gates → execução → auditoria.** Alterações protegidas exigem autorização técnica explícita. Uma instrução em linguagem natural não substitui identidade autenticada nem um grant válido.

### 4.7 Memória, conhecimento e experiências

**Informação → origem → contexto → classificação → consulta → uso justificado.** O RAG governado adiciona referências rastreáveis ao contexto dentro de limites de domínio, organização e confiabilidade. Experiências anteriores são referências, não necessariamente dados do caso atual. O conhecimento específico do Forge não é promovido diretamente ao Core.

### 4.8 Aprimoramento do ELO

**Diagnóstico → evidência → correção → testes → Evolution Gate → revisão → autorização → merge.** Os workflows dão suporte à evolução, mas a integração só é concluída depois da aprovação e da verificação de `main`.

### 4.9 Tratamento de erros e GAPs

**Entrada → validação → contradição ou falta de dados → investigação ou bloqueio.** Se duas fontes divergem, o ELO deve indicar o conflito e preservar a proveniência. A ausência de prova não deve ser substituída por uma afirmação segura.

### 4.10 Continuidade de objetivos

**Objetivo → etapa → evidência → checkpoint → retomada → conclusão comprovada.** Há contratos e componentes de continuidade, mas o funcionamento depende de persistência, executores e integrações. Isso não significa memória ilimitada ou execução contínua em qualquer interface.

## 5. ChatGPT e outras plataformas

O ELO foi concebido para colaborar com tecnologias distintas **sem delegar sua identidade e governança** a elas.

```mermaid
flowchart LR
    U[Usuário] --> G[ChatGPT quando conectado]
    U --> W[ELO Web]
    G --> I[Conector ou API autorizada]
    W --> I
    I --> E[ELO Cognitivo]
    E --> C[Core e orquestração]
    C --> F[Forge e especialistas]
    E --> M[MCP e consultas permitidas]
    M --> S[Supabase e fontes autorizadas]
    F --> R[Resposta com evidências]
    S --> R
    C --> R
    R --> I
    I --> G
    I --> W
```

| Plataforma | Papel | Limite |
| --- | --- | --- |
| **ChatGPT / modelos externos** | Conversação e recursos de IA, se integrados | Não recebem autoridade sobre Core, dados ou merge |
| **GitHub** | Código, PRs, versões, revisões e CI | Permissões e gates controlam alterações |
| **Supabase / PostgreSQL** | Serviços e persistência | Não promove conhecimento ou decisão autonomamente |
| **ELO Web** | Interface e jornada de utilização | Não cria permissão administrativa por si só |
| **Forge / executores** | Especialização e execução delimitada | Não são segundo Core nem nova governança |
| **Sistemas empresariais** | Dados ou operações quando conectados | Cada fonte mantém a autoridade de registro |

O serviço [ELO-MCP](05-cognitive-platform/MCP_CANONICAL_MAP.md) expõe uma fronteira de leitura documentada e implantada. Para ser usado por ChatGPT ou outro cliente, é preciso haver conexão e autenticação adequadas.

## 6. Arquitetura canônica

```mermaid
flowchart TD
    A["ELO Cognitivo / Soul: identidade, cânone e limites"] --> B["Core: inteligência compartilhada"]
    B --> C[Contexto e conhecimento]
    B --> D[Raciocínio e roteamento]
    B --> E[Decisão e evidência]
    C --> F["Forge: especialistas e experiências"]
    D --> F
    E --> F
    F --> G["Application: ELO Web e APIs"]
    G --> H["Infrastructure: bancos, serviços e providers"]
```

*Este diagrama apresenta fronteiras de responsabilidade, não uma sequência literal obrigatória de chamadas.*

| Camada | Responsabilidade | Não deve se tornar |
| --- | --- | --- |
| **ELO Cognitivo / Soul** | Identidade, princípios e autoridade canônica | Implementação particular de especialista |
| **Core** | Faculdades cognitivas e contratos reutilizáveis | Depósito automático de experiências privadas |
| **Forge** | Técnicas, especialistas, contexto e construção | Segundo Core ou governança paralela |
| **Application** | Interfaces e fluxos do usuário | Autoridade de segurança independente |
| **Infrastructure** | Banco, APIs, runtime e ferramentas | Novo centro de autoridade cognitiva |

O Core executável está em [`src/elo/core/`](src/elo/core/). Veja também o [mapa canônico do repositório](02-architecture-library/ELO_REPOSITORY_CANONICAL_STRUCTURE_MAP.md).

## 7. Aplicações empresariais ilustrativas

**Analisar um atraso:** um gestor pergunta por que uma entrega mudou de prazo. O ELO procura fontes autorizadas, compara registros e apresenta possíveis causas com suas evidências. Se faltarem dados, informa o GAP.

**Apoiar uma decisão:** uma equipe compara alternativas. O ELO pode organizar critérios, premissas, riscos e consequências; a escolha permanece com o responsável autorizado.

**Consultar pelo ChatGPT:** uma pessoa formula uma pergunta. Se a integração estiver habilitada, a interface pode consultar dados permitidos e apresentar a resposta do ELO. Uma ação de escrita exige autorização adicional.

*Esses cenários são exemplos de aplicação, não casos produtivos, métricas ou resultados comprovados.*

## 8. RAG e experiências empresariais

### O que é RAG?

**RAG** (*Retrieval-Augmented Generation*) é uma forma de **buscar informações relevantes antes de formular uma resposta**. Em vez de tratar toda informação como conhecimento do modelo de IA, o ELO pode consultar referências empresariais autorizadas, observar de onde vieram e usá-las como apoio à análise.

Exemplo simples: uma experiência operacional anterior pode ajudar a investigar um desvio atual, mas só depois de confirmar que o contexto, as condições e as fontes são comparáveis. **Recuperar não significa validar, copiar ou autorizar.**

O [`GovernedRetriever`](src/elo/knowledge/rag.py) busca registros por organização e domínio, produz um contexto delimitado (`RAGContext`), preserva identificadores de evidência e pode se abster de responder com base em resultados insuficientes, desatualizados, conflitantes ou fora do escopo.

**Limite técnico importante:** a implementação de referência usa **SQLite com busca lexical determinística**, não um banco vetorial universal comprovado em produção. O ELO também possui consultas estruturadas via [MCP](supabase/functions/elo-mcp/README.md) e contratos para montagem de contexto. As rotas de recuperação não devem ser apresentadas como um único pipeline RAG continuamente ativo no ELO Web sem comprovação da integração.

### Fluxo — da pergunta à experiência reutilizável

```mermaid
flowchart TD
    A[Uma pessoa faz uma pergunta] --> B[Identificar domínio e contexto]
    B --> C[Descobrir fontes autorizadas]
    C --> D[Recuperar registros e experiências pertinentes]
    D --> E[Verificar escopo, proveniência e validade]
    E --> F{Há evidência suficiente?}
    F -->|Não| G[Registrar lacuna ou abster-se]
    F -->|Sim| H[Montar contexto com fontes identificadas]
    H --> I[Comparar referências com o caso atual]
    I --> J[Análise e recomendação com limites]
    J --> K{Resultado real observado e validado?}
    K -->|Não| L[Não promover como aprendizado]
    K -->|Sim| M[Experiência candidata com evidências]
    M --> N[Governança e possível evolução]
```

*O diagrama relaciona contratos existentes. Não significa que todas as etapas estejam conectadas e disponíveis em toda sessão.*

### Planejamento e controle da produção — lógica de análise

**Pergunta ilustrativa:** “A demanda do próximo período é compatível com a capacidade disponível?”

O fluxo de análise busca fontes autorizadas sobre **necessidade, capacidade disponível, sequência de atividades e restrições**. Em seguida, compara o planejado com o realizado ou confronta demanda e recursos para identificar diferenças, limitações e dados ausentes. Os [mecanismos de análise](src/elo/cognitive/pcp_control.py) preservam a distinção entre dados fornecidos e informações não localizadas; as regras de governança orientam a coleta de dados faltantes sem preencher lacunas por suposição.

O [serviço de consulta governada](supabase/functions/elo-mcp/README.md) oferece mecanismos para ler estados de demanda, dados pendentes e indicadores autorizados. A existência de estruturas de dados não confirma que a informação esteja completa nem que uma métrica tenha sido aprovada como indicador oficial. **O ELO deve apresentar o que foi comprovado e o que permanece desconhecido.**

**Comportamento correto:** se a capacidade do período não foi comprovada, explicar o que falta antes de calcular uma conclusão. **Valor buscado:** apoiar um planejamento rastreável sem esconder incertezas.

### Orçamento — lógica de recuperação e comparação de premissas

**Pergunta ilustrativa:** “Há uma experiência semelhante que ajude a preparar este orçamento?”

O ELO pode recuperar **métodos, premissas, critérios de composição e experiências anteriores**, comparar suas condições de aplicação com a nova necessidade e indicar quais relações são úteis apenas como **referência consultiva**. A recuperação não transfere automaticamente valores, quantidades ou características de um caso para outro.

O [componente de recuperação para orçamento](src/elo/core/budgeting_retrieval.py) conserva a origem das referências ao estruturar entradas. O modelo separa **conhecimento metodológico**, **registros de cálculo** e **evidências do caso atual**, preservando as responsabilidades do repositório e da memória persistente. As estruturas existentes **não comprovam geração automática de orçamentos completos**.

**Regra fundamental:** preço, quantidade ou premissa de outro orçamento **não são dados confirmados do orçamento atual** apenas porque foram encontrados na memória. É preciso validar aplicabilidade e fonte.

### Experiências e conhecimento entre setores

O ELO também possui estruturas para **experiências, relações e conhecimento**. Uma decisão encerrada e sustentada por evidência pode servir como precedente: o [índice de precedentes](src/elo/core/precedent_index.py) exige ciclo fechado e resultado observado.

A Simbionte pode avaliar relações, qualidade de evidências e oportunidades de aperfeiçoamento, mas **não promove uma experiência ao Core por conta própria**. A distinção é:

- **Dado atual:** registro válido para o processo que está sendo analisado.
- **Referência recuperada:** informação de outro momento ou caso, útil apenas se comparável.
- **Experiência:** o que foi feito, observado, corrigido e aprendido em determinado contexto.
- **Conhecimento validado:** conteúdo aceito segundo critérios de evidência, generalização e governança.

### O que já existe, e o que ainda depende de integração?

| Mecanismo / domínio | Evidência existente | Limite |
| --- | --- | --- |
| Recuperação lexical RAG | Código `GovernedRetriever` e `PersistentMemoryStore` | Referência implementada; pipeline vetorial universal não comprovado |
| Planejamento operacional | Mecanismos de comparação e consulta governada | Exige dados atuais e permissão; não presume capacidade ou resultado |
| Composição de custos | Regras de recuperação e evidências de cálculos anteriores | Valores anteriores não são fatos da nova solicitação |
| Memória empresarial | Estruturas de experiências, relações e conhecimento | Armazenamento não é aprovação cognitiva |
| ChatGPT e ELO Web | Superfícies de interface e integração | Cada conexão e encadeamento RAG precisam ser verificados |

**Em uma frase:** o ELO busca **encontrar o conhecimento certo, verificar se ele serve ao caso atual e explicar com evidências**, em vez de apenas reproduzir respostas ou reutilizar números antigos.

## 9. Memória e aprendizado governado

Dado, contexto, evidência, experiência e conhecimento validado são conceitos diferentes. Uma observação particular não deve virar regra geral sem generalização e validação.

```mermaid
flowchart TD
    A[Informação ou experiência] --> B[Identificar origem e contexto]
    B --> C[Classificar e validar evidência]
    C --> D[Consulta contextual]
    D --> E{Resultado observado?}
    E -->|Não| F[Manter como referência ou hipótese]
    E -->|Sim| G[Experiência no Forge]
    G --> H{Pode generalizar com testes?}
    H -->|Não| I[Preservar no contexto de origem]
    H -->|Sim| J[Evolution Gate e governança]
    J --> K{Promoção autorizada?}
    K -->|Não| I
    K -->|Sim| L[Conhecimento geral validado]
```

O gráfico descreve o **modelo de aprendizagem**, não uma afirmação de persistência ou promoção automática. O Supabase fornece memória consultiva dentro dos contratos; o ELO preserva a autoridade cognitiva.

## 10. Segurança e autorização

**Responder não é executar.** Consultas, análises e alterações possuem requisitos distintos.

```mermaid
flowchart TD
    A[Solicitação] --> B{Somente leitura?}
    B -->|Sim| C[Verificar acesso à consulta]
    C --> D[Responder ou negar acesso]
    B -->|Não| E[Validar identidade e sessão]
    E --> F{Papel e escopo válidos?}
    F -->|Não| Z[Bloquear e registrar motivo]
    F -->|Sim| G{Grant e gates aplicáveis válidos?}
    G -->|Não| Z
    G -->|Sim| H[Executar pelo caminho governado]
    H --> I[Verificar efeito e auditar]
```

**Falha fechada (fail closed):** se permissão ou evidência obrigatória não estiver comprovada, a alteração não acontece. A segurança também exige proveniência, isolamento por contexto empresarial e revisão independente em operações protegidas.

Consulte o [padrão de autorização](09-governance/contracts/standards/ELO_AUTHORIZATION_ENFORCEMENT_STANDARD.md).

## 11. Evolução e conclusão governada

```mermaid
flowchart LR
    A[Diagnosticar] --> B[Evidenciar]
    B --> C[Corrigir]
    C --> D[Testar]
    D --> E[Validar]
    E --> F[Evolution Gate]
    F --> G{Aprovação e grant válidos?}
    G -->|Não| H[Aguardar ou bloquear]
    G -->|Sim| I[Merge governado]
    I --> J[Verificar main e produção]
    J --> K[Aprendizado governado]
```

O **Loop de Conclusão** orienta consolidações: inventariar, classificar, identificar owner, preservar significado, reconciliar referências, testar, validar, integrar e confirmar ausência de órfãos. A regra de evolução é **inspecionar → reutilizar → fortalecer → refatorar → criar somente quando indispensável**.

O [ADR-0020](10-adr/ADR-0020-end-to-end-cycle.md) descreve o ciclo de implementação. CI aprovado ou `READY_FOR_ELO_REVIEW` **não significa** que uma alteração está em `main` ou em produção.

## 12. Ecossistema tecnológico

O projeto utiliza **Python** para componentes cognitivos e testes; **TypeScript / Next.js** para interfaces; **Supabase / PostgreSQL** para serviços e persistência; **MCP e APIs** para interoperabilidade; **GitHub Actions** para validação; **Vercel** para a interface Web; e adaptadores para modelos e executores externos.

Cada tecnologia possui um papel específico. Nenhuma delas substitui a autoridade do ELO Cognitivo.

## 13. Estado atual e limitações

**Referência documental: 7 de dezembro de 2026.** Revalidar o estado após novos commits, merges ou implantações.

| Componente | Estado observado | Limitação |
| --- | --- | --- |
| Core e orquestração | Código na `main` | Nem todo fluxo do modelo está comprovado end-to-end |
| Roteamento de IA | Implementação e contratos | Depende de providers e configuração |
| Orquestrador Python | Chamado por rotas do CognitiveCore | Acionamento geral no ELO Web não comprovado |
| Simbionte | Avaliação de capacidades e filtro automático do Evolution Gate | Não comprovada monitoração contínua de conversas |
| Forge | Mecanismos e especialistas por domínio | Maturidade variável; promoção governada |
| `elo-mcp` | Edge Function ativa no Supabase | Leitura sob autorização; conexão do cliente não presumida |
| `elo-authz` | Edge Function ativa, versão 15 | Novas ações em PR podem não estar implantadas |
| `elo-data-gateway` | Edge Function ativa, versão 3 | Não prova acesso a qualquer fonte empresarial |
| ELO Web | Interface Next.js implementada | Preview não é igual à produção |
| Central de Autorizações | Implementação em validação | Disponibilidade produtiva depende de integração e gates comprovados |
| Aprendizado autônomo irrestrito | Não comprovado | Evidências e governança necessárias |
| Merge governado | Workflows versionados | Depende de PR-ready, revisão, grant e gates |

**Maturidade:** *operacional comprovada* = execução real observada; *implementada/testada* = código e testes; *parcial* = apenas alguns caminhos validados; *em validação* = PR/preview; *planejada* = objetivo arquitetural; *não comprovada* = evidência ausente.

**Como comprovar um fluxo em produção:** verificar a versão implantada, executar a solicitação por uma interface autenticada, identificar as fontes consultadas e a proveniência retornada, confirmar as permissões aplicadas e conservar evidência do resultado. Uma passagem de CI ou a existência de tabelas e serviços não substitui essa verificação.

## 14. Visão de evolução

O ELO busca aperfeiçoar a continuidade entre solicitações, resultados e aprendizado; reduzir duplicações; ampliar integrações autorizadas; e aumentar a rastreabilidade. Estas são **direções de evolução**, não funcionalidades prometidas como já entregues.

## 15. Documentação técnica e rastreabilidade

| Referência | Papel |
| --- | --- |
| [`AGENTS.md`](AGENTS.md) | Regras de atuação e mudança para agentes |
| [`ELO_REPOSITORY_NAVIGATION_RULES.md`](ELO_REPOSITORY_NAVIGATION_RULES.md) | Navegação canônica e Loop de Conclusão |
| [Mapa da estrutura](02-architecture-library/ELO_REPOSITORY_CANONICAL_STRUCTURE_MAP.md) | Responsabilidade arquitetural das camadas |
| [Plataforma cognitiva](05-cognitive-platform/) | Contratos de conhecimento e inteligência |
| [Mapa MCP](05-cognitive-platform/MCP_CANONICAL_MAP.md) | Integrações e limites de autoridade |
| [Governança](09-governance/contracts/standards/ELO_AUTHORIZATION_ENFORCEMENT_STANDARD.md) | Segurança, identidade, escopo e permissões |
| [ADR-0020](10-adr/ADR-0020-end-to-end-cycle.md) | Evolução, gates e merge |
| [Core](src/elo/core/) | Mecanismos cognitivos compartilhados |
| [Orquestração](src/elo/application/use_cases/orchestrator.py) | Ciclo cognitivo e encaminhamentos |
| [ELO Web](apps/elo-web/README.md) | Interface e fronteiras de uso |
| [RAG e memória](docs/architecture/ELO_007_008_PERSISTENT_KNOWLEDGE_RAG_LEARNING.md) | Recuperação lexical, evidências e limites |
| [Análise de capacidade](src/elo/cognitive/pcp_control.py) | Comparações com dados informados, sem preenchimento artificial de lacunas |
| [Recuperação com proveniência](src/elo/core/budgeting_retrieval.py) | Uso de premissas recuperadas como referências, sujeito à validação |
| [Testes](tests/) | Evidência executável |
| [Workflows](.github/workflows/) | Validação e governança de PRs |

### Comprovação resumida dos dez fluxos

| Fluxos | Fonte principal | Limite |
| --- | --- | --- |
| **1–3**: intenção, análise e especialistas | Orquestrador Python, Intelligence Router, Core e Forge | Invocação depende da rota; não presumir presença na Web |
| **4**: ChatGPT e plataformas | Mapa MCP, adaptadores e Web | Conexão do cliente deve ser verificada |
| **5**: dados empresariais | Serviços de leitura governada e módulos de análise por domínio | Dependem de registros e fontes autorizadas |
| **6**: execução | `elo-authz` e contratos | Autorização técnica obrigatória |
| **7**: memória e RAG | `src/elo/knowledge/rag.py`, memória e contexto governado | Busca lexical de referência; RAG vetorial amplo não comprovado |
| **8**: evolução | Simbionte, ADR-0020, CI e Evolution Gate | Avaliação por evento não autoriza merge |
| **9**: GAPs | Contratos de evidência e governança | Depende do mecanismo disponível |
| **10**: continuidade | Orquestração e contratos de ciclo | Executor e persistência condicionais |

---

**Princípio central:** uma fonte canônica por responsabilidade, informação com proveniência, execução apenas quando autorizada e evolução baseada em evidências.
