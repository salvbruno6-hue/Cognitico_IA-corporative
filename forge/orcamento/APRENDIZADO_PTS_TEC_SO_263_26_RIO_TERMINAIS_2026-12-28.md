# ELO — Experiência observada: locação curta, conversão de contêiner e reversibilidade — SO 263.26

**Camada:** Forge / Especialista de Orçamento (contexto da SO, sem promoção ao Core)  
**Data de consolidação:** 28/12/2026  
**Estado cognitivo:** `OBSERVADA` — não homologada, confiança registrada 0,25  
**Experiência persistente:** Supabase `public.elo_aprendizado_experiencias.id=d0562700-4943-40d4-8f21-a430b6d236bb`  
**Identidade:** `SO 263.26` / `SO-263.26` / `SO_263_26`  
**Natureza desta nota:** síntese contextual referenciando a experiência persistente, não nova fonte canônica para regras, preços, equipamentos ou obrigação contratual.

## 1. Conclusão analítica — condicional

Numa locação curta de sanitários, a opção de menor custo **não pode ser escolhida apenas pelo aluguel unitário, pela geometria nominal ou pela durabilidade potencial**. É necessário comparar soluções funcionalmente equivalentes durante o **ciclo da contratação e o destino do ativo após o retorno**.

A proposta de usar módulos pré-fabricados de 12 m é **alternativa a estudar**, não solução comprovadamente mais barata, homologada ou aceita pelo cliente.

## 2. Fatos documentais, observações e hipóteses (separados)

| Tipo de evidência | Conteúdo preservado | Limite |
|---|---|---|
| **FATO — SO** | `263_RIO TERMINAIS_D.pdf`: modalidade **LOCAÇÃO**, duração informada **6 meses**, Terminal 1; layout e orçamento solicitados | A SO não autoriza substituir unilateralmente o produto especificado |
| **FATO — escopo** | `Escopo_Conteineres_Modelo_Suprimentos.docx`: dois contêineres sanitários masculinos marítimos de 40 pés (12,19 × 2,44 m) e um feminino de 20 pés (6,06 × 2,44 m); total de 10 vasos, 8 mictórios e 10 lavatórios | Escopo prevê acessibilidade e aprovação de implantação, sem projeto executivo validado |
| **FATO — contingente** | 480 colaboradores em três turnos de 160 | Distribuição por sexo, sobreposição de turnos e exposição ocupacional não foram confirmadas |
| **OBSERVAÇÃO DO ANALISTA — base operacional** | O equipamento marítimo de 40 pés seria originalmente configurado como depósito, necessitando transformação para sanitário, com possível readequação ao padrão interno ao término | A observação não substitui vistoria, cadastro físico de ativos, engenharia ou política de retorno |
| **CONSTATAÇÃO CADASTRAL — Supabase** | Referência `MLT.M05` sanitário de 20 pés e dimensões nominais de 40 pés (12.000 × 2.440 mm) em `taxonomia`/`dimensoes`; nenhum modelo marítimo sanitário de 40 pés identificado na taxonomia consultada em 28/12/2026 | Ausência de código no catálogo **não comprova** inexistência no estoque físico, nem aprovação de um módulo sanitário de 12 metros |
| **HIPÓTESE TÉCNICA** | Substituição por dois módulos sanitários masculinos de 12 m e um módulo feminino de 6 m, preservando o programa funcional | Engenheiro deve validar estrutura, dimensões úteis, transporte, içamento, instalações, corrosão e acessibilidade; cliente deve aceitar a alternativa |
| **GAP CONTRATUAL** | Período dito de seis meses versus intervalo 20/01/2027–30/06/2027 no escopo | Confirmar datas de medição, início, fim e condições de locação |

A conta `160/20 = 8` é **base matemática preliminar** para referência geral de instalações. Não comprova a adequação final do conjunto sem segregação por sexo, análise de SST, necessidades de lavatórios/chuveiros e acessibilidade nos termos aplicáveis da NR-24.

## 3. Raciocínio diferencial para a solução

| Critério | Cenário A: marítimo 40 pés depósito convertido | Cenário B: módulo sanitário adaptado de 12 m |
|---|---|---|
| Estado inicial do produto | Depósito, se confirmado pelo estoque | Base modular a confirmar |
| Adequação inicial | Transformação integral sanitária; cortes/reforços, instalações, acabamento | Customização sanitária e eventual alongamento/projeto estrutural |
| Funcionalidade | Só é comparável se atender à configuração 4 vasos, 4 mictórios e 4 lavatórios por unidade masculina | Mesmo atendimento funcional, submetido à engenharia |
| Requisitos de campo | Acessos, posicionamento, bases, redes, tratamento anticorrosivo, testes | Os mesmos requisitos de campo, sem dispensa normativa |
| Situação pós-contrato | Retorno a depósito **ou** manutenção como sanitário para futuro uso, conforme decisão | Reaproveitamento, retorno a configuração anterior **ou** manutenção como sanitário, conforme decisão |
| Reversibilidade | Readequação só entra no custo se tecnicamente necessária no destino definido | Também pode exigir reversão; não considerar custo zero sem comprovação |
| Situação comercial | Produto conforme especificação documental, sujeito a projeto e preço | Alternativa não aceita formalmente pelo cliente |
| Resultado | Valor e viabilidade não apurados | Valor e viabilidade não apurados |

**Nunca inferir:** módulo = sempre mais barato; marítimo = sempre mais durável em todas as condições; ausência de taxonomia = ausência de estoque; possibilidade de reuso = crédito financeiro realizado.

## 4. Modelo lógico de custo e decisão — sem inventar preços

Para cada alternativa `S`, com horizonte e responsabilidades equivalentes:

```text
CICLO(S) =
    adaptação incremental específica (S)
  + mobilização/frete/implantação (S)
  + instalação/interligações/testes (S)
  + manutenção e serviços de vigência atribuídos à contratada (S)
  + desmobilização/frete de retorno (S)
  + reversão pós-contrato, SOMENTE se aplicável e comprovada (S)
  + indisponibilidade/custo de oportunidade, SOMENTE se mensurável (S)
  - créditos efetivamente demonstráveis e não já compensados (S)
```

A análise comercial deve considerar também a receita contratual de locação e a regra de medição; **custo não é preço, nem lucro presumido**. Não duplicar custo de mão de obra de montagem com composição de serviço ou custo de reversão já provisionado em outro item. Não abater valor de investimento anterior como se fosse economia nova. O efeito patrimonial de reter um contêiner transformado para contratos futuros é um cenário distinto, não exclusão automática da reversão.

**Critério de seleção:** primeiro excluir cenários inviáveis, sem atendimento técnico/normativo ou sem aceite do cliente; depois comparar o custo incremental total das alternativas remanescentes e registrar a sensibilidade às premissas de estoque, reversão e disponibilidade.

## 5. Matriz de decisões e validações

| ID | Decisão lógica / hipótese | Responsável | Estado |
|---|---|---|---|
| V01 | Confirmar estoque físico real de 40 pés, condição depósito/sanitário e histórico | PCP / Estoque | **PENDENTE** |
| V02 | Validar projeto e configuração do sanitário modular de 12 m, adequação ao ambiente portuário e transportabilidade | Engenharia | **PENDENTE** |
| V03 | Compor custos comprovados de **ambos** os ciclos, separar adaptação, locação, manutenção, retorno e possível reversão | Orçamento | **PENDENTE** |
| V04 | Validar número de homens/mulheres por turno e requisitos NR-24, SST, acessibilidade e chuveiros quando aplicáveis | Cliente / SST | **PENDENTE** |
| V05 | Obter aceite formal para alternativa modular e delimitar obras civis, redes, bases e janelas operacionais | Facilities / Cliente | **PENDENTE** |
| V06 | Resolver seis meses versus 20/01/2027 a 30/06/2027 e forma de medição | Comercial / Cliente | **PENDENTE** |
| V07 | Confrontar outros casos, validação de especialista e Evolution Gate antes de qualquer regra generalizada | Governança ELO | **PENDENTE** |

## 6. Testes do senso crítico — casos que devem mudar a conclusão

1. **Se existir um marítimo sanitário 40 pés já pronto e disponível**, refazer a linha de base: conversão integral pode deixar de ser necessária.
2. **Se o cliente não aceitar módulos pré-fabricados como equivalentes**, a alternativa modular é inviável comercialmente, mesmo que mais barata.
3. **Se o marítimo convertido permanecer sanitário para próximos contratos**, não lançar automaticamente custo de reversão a depósito; avaliar uso futuro com evidência.
4. **Se o módulo de 12 m exigir reforços, fabricação especial ou transporte mais caro**, não presumir vantagem sobre a conversão marítima.
5. **Se a distribuição feminina do maior turno exigir mais equipamentos do que os dois vasos femininos**, revisar layout e custos antes de concluir atendimento.
6. **Se custos de montagem já constarem da composição-base**, proibir repetição na customização e na desmobilização.
7. **Se faltar qualquer custo ou validação relevante**, registrar GAP e sensibilidade em vez de declarar vencedora uma alternativa.

## 7. Rastreabilidade e governança

- **Fluxo existente:** diagnóstico → evidência documental → interpretação diferencial → alternativas → comparação econômica → validação técnica e contratual → PTS Técnica → Orçamento (com comando expresso) → PTS Pós → Evolution Gate → aprendizado.
- **Precedentes consultivos, não aprovações deste caso:** experiência SO 162.26 (`358ee63b-96d1-4d28-b0a6-10313758890f`, modulação); SO 178.26 (`5e6e1a82-2f99-403d-94f0-f578a0296475`, rastreabilidade de decisão); experiência SO 256.26 (`478beb40-4132-4005-a782-98cfb456c6a7`, confronto e custos).
- **Diretrizes GitHub:** `08-ai/ELO/DIRETRIZES/PTS/PTS_TECNICA_TEMPLATE.md.j2`, `08-ai/ELO/DIRETRIZES/PTS/TRIAGEM_LICITACOES_ORCAMENTO.md`, `08-ai/ELO/ESPECIALISTAS/ORCAMENTO/PTS_TECNICA_MATURIDADE.md`, `10-adr/ADR-0015-crl-learn-policy.md`.
- **Persistência existente, sem nova tabela:** `public.elo_aprendizado_experiencias`, ID acima, estado `OBSERVADA`, nenhuma promoção a `VALIDADA` ou `INCORPORADA`. O registro traz sete decisões e sete verificações.
- **Gate desta contribuição:** conteúdo de **caso contextual em Forge**, passível de merge documental depois de validação da consistência e deduplicação; **merge do documento não equivale a aceite da SO, homologação da solução, autorização de preço ou promoção do Core**.
- **Não afetados:** arquitetura canônica, taxonomia, Lista-Mãe, preços, BOM operacional, PTS Pós, contrato, aplicações e políticas de acesso.

**Aprendizado reutilizável como método de pergunta, não como resposta automática:** «Qual a base existente, o custo incremental para atender, o custo potencial de retorno e o destino patrimonial do ativo, observados o prazo, a conformidade e a aprovação do cliente?»


## 8. Adendo operacional 28/12/2026 — proposta de reaproveitar M14 + M15 e M05

**Origem e natureza:** orientação explícita do Analista na conversa da SO 263.26, após a consolidação inicial: "oferecer os módulos 7 vasos acoplado com módulo 9 mictório" e "para feminino o módulo coletivo". Trata-se de **alternativa técnica consultiva em análise**, não revisão do escopo da contratante nem produto automaticamente aprovado.

### 8.1 Referências reais do Supabase

- `public.modelos` contém **MLT.M14 — Módulo Habitacional 20 pés Sanitário 7 Vasos**, ficha de referência de 09/12/2026: **7 vasos, 3 lavatórios e 1 mictório de fibra de 1.200 × 420 mm**, sem chuveiros informados; referência externa 6.000 × 2.440 × 2.985 mm; kit/BOM pendentes.
- `public.modelos` contém **MLT.M15 — Módulo Habitacional 20 pés Sanitário 9 Mictórios**, registro ativo porém **sem descrição de lavatórios, geometria detalhada, kit/BOM e custo**. O numeral 9 é o nome do modelo; conferir elementos físicos.
- `public.modelos`/`public.taxonomia` contém **MLT.M05 — Módulo Habitacional 20 pés Sanitário Coletivo**, ficha de referência de 09/12/2026: **3 vasos, 3 lavatórios, 4 chuveiros elétricos e 1 mictório de fibra**, configuração não exclusivamente feminina. Referência externa 6.000 × 2.440 mm, 13,63 m² úteis, kit/BOM pendentes.
- Auditoria operacional em GitHub `docs/audits/ELO_MT_MODELS_M14_M15_VALIDATION_20261023.md`: registros históricos de **21 unidades distintas M14** e **5 unidades distintas M15** vinculadas a reparos; isso **não comprova disponibilidade hoje nem aptidão imediata para locação**.
- GAP de cadastro: `taxonomia` consultada não espelha integralmente M14/M15 presentes em `modelos`; não corrigir automaticamente e não criar novos produtos sem governança.

### 8.2 Comparação obrigatória com escopo original

| Configuração | Vasos masculinos | Mictórios masculinos | Vasos femininos | Lavatórios (evidência) | Observação |
|---|---:|---|---:|---|---|
| Contratação original | 8 | 8 | 2 | 10 (8 masc. + 2 fem.) | 2 contêineres masc. 40 pés e 1 fem. 20 pés |
| **1 M14 + 1 M15 + 1 M05** | **7** | **9 nominais no M15** + 1 peça tipo fibra no M14; equivalência não validada | **3** | **6 confirmados** (3 M14 + 3 M05); M15 sem ficha para somar | Uma dupla masculina substitui *em quantidade* apenas um conjunto de 40 pés, e faltaria 1 vaso masculino contra escopo |
| **2 M14 + 2 M15 + 1 M05** | **14** | **18 nominais M15** + 2 peças tipo fibra M14; equivalência não validada | **3** | **9 confirmados** (6 M14 + 3 M05); M15 não detalhado | Preserva número de dois conjuntos masculinos equivalentes a 40 pés, mas supera vasos/mictórios e pode exigir mais instalações |
  
Não transformar o mictório de fibra `1200×420` em um número inventado de posições individuais. Lavatórios do M15 permanecem **desconhecidos**, não zero comprovado. A expressão *acoplamento* depende de desenho: lateral (aprox. 6 × 4,88 m), longitudinal (aprox. 12 × 2,44 m) ou outra configuração, sujeita a viabilidade estrutural, acesso e implantação. Geometrias são apenas ilustrações nominais de duas unidades de 6 × 2,44 m, **não projeto aprovado**.

### 8.3 Censo, sexo, SST e norma

O maior turno declarado possui 160 pessoas, mas a distribuição efetiva entre masculino/feminino não está informada. A proporção geral da NR-24 (24.2.2) de uma instalação por 20 trabalhadores ou fração, separadas por sexo, **não autoriza somar vasos masculinos e femininos indiferentemente**. Exemplo meramente hipotético de 120 homens/40 mulheres exigiria 6 instalações masculinas e 2 femininas; o atendimento global ainda depende dos lavatórios, mictórios, exposição ocupacional, acessibilidade, proximidade e aprovação de SST.

A proposta de M05 para feminino requer analisar **remoção/isolamento do mictório de fibra, pertinência dos quatro chuveiros e adaptações internas**, incluindo custos de reversibilidade pós-locação. Não assumir que chuveiros devam ser retirados sem decisão de SST, nem que a manutenção dos equipamentos seja isenta de custo.

### 8.4 Questões que impedem conclusão de equivalência/custo

1. O cliente exige **duas unidades masculinas de 40 pés**, ou aceita um único conjunto M14+M15 se a capacidade comprovada atender? Formalizar a mudança de quantidade/tipologia.
2. Como será o acoplamento e a circulação? Validar vista baixa/cortes/acessibilidade, vedações, estrutura, uso e saída.
3. Quais são os lavatórios efetivamente instalados no M15 e a equivalência funcional do mictório de fibra do M14?
4. O M05 poderá ser utilizado como sanitário feminino sem intervenções que prejudiquem sua recuperação e futura locação?
5. Inventário real por unidade/estado/ocupação e custos de recuperação dos M14/M15/M05 estão disponíveis? Cadastro físico histórico não demonstra disponibilidade.
6. Qual o custo incremental completo das opções em seis meses, inclusive acoplamento, interfaces sanitárias, manutenção, retorno e reversão?
7. Onde estão aprovação de SST (usuários por sexo), ART/projeto e **aceite formal da ICTSI RIO** para substituição dos contêineres marítimos?

### 8.5 Regra cognitiva preservada

**Selecionar módulos da linha existente não dispensa análise diferencial nem comprova menor custo.** O método aprendido pergunta: *a composição disponível realiza a função correta, na quantidade e distribuição correta, com as interfaces corretas, sem criar excedentes, retrabalho e custos de recuperação maiores?*

**Persistência:** adendo à **mesma** experiência Supabase `d0562700-4943-40d4-8f21-a430b6d236bb` (D08/V08), estado `OBSERVADA`, sem nova experiência, novo conceito ou promoção ao Core. A adaptação para feminino continua alternativa condicionada às validações.


## 9. Adendo de dimensionamento — desenho conceitual 3 módulos e 3 turnos (28/12/2026)

**Origem:** solicitação explícita do Analista de representar o acoplamento de dois módulos masculinos (M14+M15) e um feminino (M05), com cálculo para 480 trabalhadores em 3 turnos de 160. **Natureza:** análise preliminar, não projeto executivo e não aprovação NR-24.

### Configuração desenhada
- **Masculino, um par acoplado:** MLT.M14 (20 pés; 7 vasos, 3 lavatórios, mictório de fibra) + MLT.M15 (20 pés; 9 mictórios por denominação do modelo; lavatórios não discriminados). O arranjo longitudinal 6m+6m≈12m é apenas conceitual; geometria exata, portas, vãos e acoplamento a projetar.
- **Feminino independente:** MLT.M05 (20 pés; 3 vasos, 3 lavatórios, 4 chuveiros e 1 mictório existente). Destinação do mictório e dos chuveiros a analisar; não inventar remoção/abatimento.
- **Três módulos físicos**, sendo dois masculinos + um feminino. Não confundir com cenário alternativo de **dois conjuntos masculinos completos** (2 M14 + 2 M15 + 1 M05 = cinco módulos).

### Critérios legais consultados
NR-24 vigente consultada no Ministério do Trabalho em 28/12/2026: item 24.1.1, turno com maior contingente; 24.2.1, instalação sanitária com bacia e lavatório; 24.2.2, mínimo de um conjunto para cada 20 trabalhadores ou fração, por sexo; 24.2.2.1, um lavatório para cada 10 em exposições especificadas; 24.2.1.1, mictórios, incluindo escalonamento após 100; 24.3.2.1/.2, comprimento mínimo por unidade de calha. Fonte oficial: https://www.gov.br/trabalho-e-emprego/pt-br/acesso-a-informacao/participacao-social/conselhos-e-orgaos-colegiados/comissao-tripartite-partitaria-permanente/arquivos/normas-regulamentadoras/nr-24-atualizada-2022.pdf/%40%40download/file . Anexo IV Portaria MTE 1.591/2026 requer validação de projeto modular.

### Capacidade conservadora pelos lavatórios documentados

| Setor | Vasos conhecidos | Lavatórios conhecidos | Teto teórico pela razão 1:20 | Limite |
|---|---:|---:|---:|---|
| M14 + M15 masculino | 7 | **3 confirmados no M14**; M15 a conferir | **60 homens por turno pelos 3 lavatórios conhecidos** | Vasos sozinhos suportariam referência de até 140 homens/turno, mas NÃO dispensam lavatórios |
| M05 feminino | 3 | 3 | **60 mulheres por turno** | Com acessórios a adequar |
| **Três módulos** | 10 | **6 confirmados** | **120 pessoas/turno, 360 trabalhadores distintos em 3 turnos sem sobreposição** | **Inferior à demanda 160/turno, 480 no total, enquanto M15 não é conferido** |

Não interpretar `lavatórios M15 não informados` como `lavatórios M15 inexistentes`. Se a distribuição for de 120 homens/40 mulheres por turno, os 7 vasos masculinos + 3 femininos podem atender ao mínimo de vasos, mas a regra geral requer 6 lavatórios masculinos; confirmados no M14 apenas 3. Assim, **confirmar ou acrescentar três lavatórios masculinos** no M15 (ou solução equivalente validada), mais todas as verificações normativas pendentes. Outras distribuições mudam o número: 100 homens/60 mulheres => 5 masculinos, exigindo ao menos 2 adicionais; 140 homens/20 mulheres => 7 masculinos, exigindo ao menos 4 adicionais. Acima de 140 homens ou de 60 mulheres por turno, o número de vasos desse trio deixa de bastar segundo a razão geral. Atendimento especial com lavatório por 10 pode exigir redimensionamento completo.

### Alternativa com dois pares masculinos, se a expressão “dois masculinos” significar dois conjuntos

Com **2×(M14 + M15) + 1×M05**, são 5 módulos, 14 vasos masculinos, 3 femininos, 6 lavatórios masculinos documentados nos dois M14 e 3 femininos no M05, e 18 mictórios nominais dos M15. Pela regra geral e condicionantes, **120 homens + 60 mulheres por turno = até 180**, correspondendo até **540 trabalhadores distintos em três turnos** sem sobreposição. Exemplo 120 homens + 40 mulheres em cada turno (480 trabalhadores distintos no total) é compatível com esse quantitativo básico de peças, mas não garante conformidade de acessibilidade, implantação, chuveiros ou operação.

**Resultado cognitivo:** a decisão pelo número de módulos deve ser governada pelo **elemento limitante** (vasos *e* lavatórios por sexo), e não por capacidade teórica dos vasos isolada. Há lacuna D09/V09 persistida na mesma experiência `d0562700-4943-40d4-8f21-a430b6d236bb` em status `OBSERVADA`.


## 10. Premissa expressa do Analista — M14 = 140 homens pelo critério de vasos (28/12/2026)

**Orientação textual do Analista:** “SE TEMOS 7 VASOS SENDO 1/20 VAMOS CONSIDERAR 140 PESSOAS”. Aplicável exclusivamente à **SO 263.26**, não altera a composição cadastrada ou as exigências da NR-24.

| Perspectiva | Quantitativo | Cálculo | Estado |
|---|---:|---|---|
| **M14 masculino — vasos** | **140 homens por turno** | 7 vasos × 20 = 140 | **PREMISSA DE DIMENSIONAMENTO ADOTADA** |
| **M05 feminino — vasos** | 60 mulheres por turno | 3 vasos × 20 = 60 | Capacidade de referência por vasos |
| Combinação por vasos | 200 pessoas por turno (limite somado, se distribuição e outras condições permitirem) | 140 + 60 = 200 | **NÃO É CAPACIDADE NORMATIVA VALIDADA** |
| Demanda da SO | 160 pessoas por turno | 480 / 3 = 160 | Fato documental |
| Exemplo de distribuição para atender a SO | **140 homens + 20 mulheres por turno** | 3 turnos = **420 homens + 60 mulheres = 480** trabalhadores distintos | **EXEMPLO DE PLANEJAMENTO, NÃO CENSO REAL** |

### Diferença de critério: vaso versus lavatório

O limite de **60 homens/turno** usado na análise anterior foi a capacidade **conservadora pelos três lavatórios comprovados no M14**, **não** a capacidade dos seus sete vasos. Assim, **ambas as contas são matematicamente corretas, mas respondem perguntas diferentes**.

Para **140 homens por turno**, conforme a proporção geral da NR-24, devem existir **7 vasos e 7 lavatórios masculinos**. O M14 possui 7 vasos e 3 lavatórios na ficha técnica: **confirmar quatro lavatórios adicionais no M15 ou projetar seu complemento**. A ficha do M15 continua sem quantidade de lavatórios demonstrada. Se forem aplicáveis requisitos especiais de lavatórios (por exemplo proporção 1/10), a necessidade aumenta e deve ser verificada pela SST.

**Decisão para a PTS:** dimensionar o M14 com **140 homens por turno pelos vasos**, sem declarar que o conjunto M14+M15 já atende automaticamente a 140 pessoas ou à NR-24 integralmente. Dimensionar M05 com capacidade referencial de 60 mulheres por turno pelos vasos; verificar os usuários reais por sexo, acessibilidade, condições ocupacionais, acoplamento e aprovação do cliente antes de fechar equivalência.

**Persistência cognitiva:** experiência Supabase existente `d0562700-4943-40d4-8f21-a430b6d236bb`, decisão `D10`, validação `V10`, status `OBSERVADA`. Corrige interpretação da apresentação anterior, sem apagar evidência de lacuna dos lavatórios e sem promover regra ao Core.


## 11. ELO APRENDER — revisão de aprendizado sem promoção (28/12/2026)

**Comando do Analista:** `ELO APRENDER`. **Owner:** `FORGE-BUDGETING-001`, sob `ELO_ORCAMENTISTA_APRENDIZADO_CONTINUO.md`, `prompts/ELO_ORCAMENTO_EXECUTION_CONTRACT.yaml`, `src/elo/core/learning_governance.py` e `ADR-0015-crl-learn-policy.md`.

**Persistência:** atualização **da mesma experiência** Supabase `public.elo_aprendizado_experiencias.id=d0562700-4943-40d4-8f21-a430b6d236bb` em `resultado.revisao_aprendizado_so_263_26`, estado `OBSERVADA`. Este adendo é a projeção **operacional explicativa** do pacote cognitivo; não constitui conhecimento canônico separado.

### 11.1. Raciocínio que deve ser reutilizado com ressalvas

1. **Separar grandezas:** capacidade por bacias (M14: 7 × 20 = **140 homens/turno**) NÃO é automaticamente capacidade integral da instalação. A ficha M14 documenta 3 lavatórios, equivalentes a 3 × 20 = **60 homens/turno apenas pelo critério de lavatórios conhecidos**. Para cenário de 140 homens devem existir ao menos **7 lavatórios masculinos gerais**: confirmar 4 adicionais no M15 ou prever adequação. Lavatórios não detalhados no M15 são **desconhecidos**, não inexistentes.
2. **Segregar por sexo e turno:** 140 homens/20 mulheres × 3 turnos = 420 homens e 60 mulheres **somente como distribuição hipotética**, não contingente sexual declarado. O máximo por vasos masculinos e femininos não é capacidade normativamente homologada, pois há demais requisitos NR-24, SST, acessibilidade e condições de exposição.
3. **Não confundir módulo físico, conjunto funcional e geometria solicitada:** um conjunto masculino 2×20 pés (M14+M15) com M05 feminino soma 3 módulos físicos, mas não reproduz automaticamente a exigência de dois marítimos 40 pés masculinos; dois conjuntos 2×20 pés + M05 somam 5 módulos.
4. **Orçamento de locação é custo de ciclo incremental:** comparar a transformação do 40 pés originalmente depósito com o reaproveitamento/acoplamento M14/M15/M05, considerando adequação, mobilização, manutenção, retorno, reversão **se** exigida, disponibilidade e destinação patrimonial. Sem preços reais/decisão de retorno, nenhuma alternativa é demonstradamente mais econômica.
5. **Conhecimento já existente é referência:** o padrão cognitivo `modulacao_por_contexto` já existe em `public.elo_aprendizado_padroes_raciocinio` (`52697a29-23da-436d-a766-839e97d0ee3c`, status `CANDIDATA`). SO 162.26 e SO 178.26 fornecem precedentes consultivos. **Não criar regra ou tabela paralela**, não promover o exemplo ao Core.

### 11.2. Classificação e escopo

| Categoria | Conteúdo | Estado de integração |
|---|---|---|
| CASE | 7 vasos M14 = 140 homens/turno pelo critério isolado, uso M14+M15 e M05, condição de seis meses | Preservado **só como premissa e contexto desta SO** |
| PRECEDENT consultivo | Seleção contextual do modelo; separar base, adequação, custo de reversibilidade | Referência cruzada às experiências existentes, sem afirmar generalização |
| Proposta de LEARNING_CANDIDATE | Não confundir capacidade por dispositivo com capacidade sistêmica; comparar alternativas pelo ciclo completo da locação | **Não despachada para promoção** sem owner, evidências e Symbiont |
| GAP | Lavatórios M15, distribuição de sexo, disponibilidade, projeto de acoplamento, aceite contratual, custos e PTS Pós | Abertos |
| CONFLICT potencial | Dois contêineres masculinos marítimos 40 pés no escopo versus oferta de apenas um par masculino 2×20 pés | Não corrigir o escopo silenciosamente |

### 11.3. REVISÃO DE APRENDIZADO DA SO — 10 perguntas aguardando owner

Os campos completos de cada pergunta — `pergunta`, `porque_importa`, `evidencia_atual`, `proposta_integracao`, `status` — estão na experiência Supabase `resultado.revisao_aprendizado_so_263_26.perguntas`. A projeção resumida abaixo é somente um índice de revisão.

| ID | Tema específico pendente de confirmação | Estado |
|---|---|---|
| Q01 | Um ou dois pares M14 + M15 masculinos frente a dois 40 pés contratados? | AGUARDANDO_OWNER |
| Q02 | Distribuição real por sexo: 140/20 é cenário ou dado? | AGUARDANDO_OWNER |
| Q03 | Quantidade física de lavatórios no M15 e complemento necessário? | AGUARDANDO_OWNER |
| Q04 | Exposição ocupacional, chuveiros e critérios especiais de SST/acessibilidade? | AGUARDANDO_OWNER |
| Q05 | M05 feminino: destino dos quatro chuveiros e mictório, intervenção reversível? | AGUARDANDO_OWNER |
| Q06 | Engenharia aprovou planta, abertura de acoplamento, circulação e instalações? | AGUARDANDO_OWNER |
| Q07 | Quais unidades M14/M15/M05 estão livres e aptas na data? | AGUARDANDO_OWNER |
| Q08 | Estratégia patrimonial no fim da locação: reverter ou reusar? | AGUARDANDO_OWNER |
| Q09 | Custos incrementais verificáveis das alternativas, sem dupla cobrança? | AGUARDANDO_OWNER |
| Q10 | Cliente aceita formalmente mudança de tipologia, quantidade e distribuição? | AGUARDANDO_OWNER |

### 11.4. Testes do pacote e Evolution Gate

**Teste aritmético:** `7×20=140`; `3×20=60`; `ceil(140/20)-3=4`; `140+20=160`; `(140+20)×3=480`. Todos são cálculos **preliminares, condicionados** — não laudo NR-24.

**Teste de conflito:** registrar `GAP` se qualquer um dos seguintes faltar: sexo real, lavatórios M15, estoque, engenharia/acessibilidade, aceite do cliente, composição de custo/reversão.

**Condição de estágio:** experiência `OBSERVADA`; 10 perguntas `AGUARDANDO_OWNER`; orçamento não emitido; PTS Pós não realizada. **Revisão de aprendizado não concluída**, logo não há classificação arbitrada nem despacho governado. `SymbiontLabObservation` e execução/avaliação laboratorial não comprovadas; conforme ADR-0015, **não declarar `LEARNED` e não promover Core**.

**Evolution Gate:** `RETER_NO_FORGE` com pendências, sem promoção cognitiva. O merge desta atualização documental apenas confirma a integração no ramo canônico GitHub; não comprova liberação de solução, orçamento, aptidão de unidades ou atendimento normativo.

**Próximo gatilho de governança:** owner responde/revisa as 10 perguntas e apresenta evidências; então classificar `CASE`/`PRECEDENT`/`LEARNING_CANDIDATE`/`GAP`/`CONFLICT` e despachar automaticamente conforme contrato canônico, sem promover sem aprovação humana e Evolution Gate.


## 12. Revisão operacional prevalente — Tiago Taboza — solução marítima e composição masculina (28/12/2026)

**Origem:** orientação comunicada explicitamente pelo Analista: o responsável do setor **Tiago Taboza** determinou seguir o **tipo de produto que o cliente pediu**, ou seja, **contêiner marítimo adaptado para sanitário**. É uma decisão operacional relatada pelo Analista; não há documento de aprovação independente anexado. Não substituir por módulos M14/M15/M05 na proposta principal.

**Estado anterior preservado:** propostas de M14+M15 e M05 foram alternativas estudadas; permanecem histórico **não selecionado** para a proposta principal, sem apagar cálculo, GAP ou experiência. **Diretriz vigente SO 263.26:** 2 contêineres masculinos marítimos de 40 pés e 1 feminino de 20 pés, modalidade locação 6 meses. Modelo específico canônico de 40 pés sanitário não foi localizado; **não assumir** que `MLT.C06` de depósito de 20 pés equivale ao de 40 pés.

### Por CADA masculino 40 pés — solicitação supervisionada

| Linha | Requisito / escolha | Quantidade por 40 pés | Quantidade para 2 unidades | Fonte | Estado |
|---|---|---:|---:|---|---|
| M01 | Abertura em chapa marítima para basculantes | 4 vãos | 8 vãos | Decisão Tiago/Analista | Medição de corte pendente |
| M02 | Abertura em chapa marítima para porta | 1 vão | 2 vãos | Decisão Tiago/Analista | Corte/reforço pendentes |
| M03 | Porta metálica EXC candidata | 1 un | 2 un | EXC-018 porta 800×2100 PIR32, R$ 936,48/un | Validar PIR32, M.O. e adequação |
| M04 | Basculantes EXC candidatos | 4 un | 8 un | EXC-051 600×600 R$277,66/un; **ou** EXC-052 800×800 R$387,96/un | Dimensão não definida; **não somar opções** |
| M05 | Instalação elétrica 40 pés **SEM TOMADAS** | 1 cj | 2 cj | Orientação do Analista | Projeto de iluminação, QDF, circuitos, DR/DPS/terra conforme necessidade; sem kit M01 completo |
| M06 | Vasos sanitários, caixas, assentos e ligações | 4 un | 8 un | Lista-Mãe HID042, HID044, HID047 | Componentes referenciais; validar equivalência técnica |
| M07 | Mictórios com descargas | 4 un | 8 un | Escopo cliente | Não localizados com correspondência inequívoca na Lista-Mãe |
| M08 | Lavatórios completos | 4 un | 8 un | Escopo cliente | HID043 é lavatório com coluna para PNE; EXC-060 é triplo fibra; **nenhum automaticamente equivale a 4 lavatórios** |
| M09 | Cabines internas, divisórias e portas de privacidade | 4 cabines por 40 pés, geometria a validar | 8 | Escopo cliente | Seleção/construção a definir |
| M10 | Tubos, conexões, válvulas, drenagem, ralos, suportes, anticorrosão, instalação, fretes, manutenção e reversão condicional | Conforme projeto | Conforme projeto | Escopo cliente | Sem custo quantificado |

### Referências de custo já verificadas, sem orçamento fechado

| Fonte | Item e quantidade por 40 pés | Valor unitário referencial | Parcial aritmético de referência | Limite |
|---|---|---:|---:|---|
| LM HID042 | Vaso caixa acoplada ×4 | R$341,00 | **R$1.364,00** | Ficha aponta aplicação M05; verificar compatibilidade com solução marítima |
| LM HID044 | Assento comum ×4 | R$33,63 | **R$134,52** | Conferir padrão e assento integrante do fornecimento |
| LM HID047 | Anel vedação guia ×4 | R$6,87 | **R$27,48** | Selecionar **um** tipo de anel, não também HID048 |
| LM HID059 | Torneira automática ×4 | R$55,90 | **R$223,60** | Apenas torneira; cuba, bancada e sifão conforme solução |
| LM HID060 | Sifão flexível ×4 | R$5,46 | **R$21,84** | Conferir duplicidade com kit de lavatório |
| **Subtotal apenas dessas 5 linhas LM** | — | — | **R$1.771,44 por 40 pés** | **R$3.542,88 para dois**; não é subtotal de equipamento hidrossanitário completo |
| EXC-018 | Porta metálica PIR32 ×1 | R$936,48 | **R$936,48** | Custo-base de porta+PIR32; observação informa horas de projetista/ajudante não somadas, apesar do campo `inclui_mao_obra` |
| EXC-051 | Basculante 600×600 ×4 | R$277,66 | **R$1.110,64** | **Inclui abertura em PIR**, não corte de chapa marítima; custo referencial a reconciliar |
| EXC-052 (alternativa) | Basculante 800×800 ×4 | R$387,96 | **R$1.551,84** | **Alternativa**, não cumulativa com EXC-051; inclui abertura em PIR |

**CRÍTICO — não somar EXC-051/052 integralmente ao corte marítimo como se fossem adequações equivalentes.** A decomposição na tabela `excedente_itens` mostra `PEND-SRV-VAO-ESQ-001` = **abertura em PIR** já incluída nos EXC-051/052, e perfis U próprios de painel PIR. Se o preço integral for usado como referência, discriminar/esclarecer sua parte inaplicável ao Dry; cortar aço, reforçar e instalar esquadria são outros escopos, cuja composição e M.O. podem se sobrepor.

**EXC-016:** denominação de *abertura de cinco painéis de aço lateral de contêiner* (R$71,03/m² no título), mas cadastro exibe `custo_total=R$2.183,69`, observação histórica R$947,49 e produto de referência divergente; a experiência SO 233.26 já proibiu aplicação automática. Medir 4 vãos para janela +1 para porta **fisicamente**, calcular a área real por medidas aprovadas e reconciliar produtividade, gás, corte, reforço e mão de obra antes de atribuir qualquer valor unitário. Sem assumir EXC-016 como 5 aberturas equivalentes.

**Elétrica:** usuário especificou **40 pés sem tomadas**; não reutilizar a composição M01 nem a elétrica da SO 233.26, que previa 3 tomadas. Contar iluminação, circuitos, quadro, proteções, aterramento, cabos, eletrodutos, interruptores e interfaces conforme projeto, com fontes LM verificadas e sem inserir `ELE131`/EXC-001/EXC-011 como pontos de tomada.

**Orçamento:** sem cadastro de cabeçalho/composição da SO 263.26 previamente localizado, e sem pacote completo validado; **somente composição preliminar de referência, não custo total fechado, não preço de venda/locação, não BDI aplicado**. A Planilha Base Mestre contém BDI de locação 65%, aplicável **somente ao fechamento governado** com custos reconciliados; não inventar valores faltantes. O feminino 20 pés permanece no escopo do cliente e aguarda composição própria.

**Governança:** Supabase `elo_aprendizado_experiencias.id=d0562700-4943-40d4-8f21-a430b6d236bb`, decisões D11/D12 e validações V11–V15, status `OBSERVADA`. Nada foi promovido ao Core ou à Lista-Mãe. A decisão de produto não elimina requisitos da NR-24, NR-29 quando aplicável, acessibilidade, documentação de origem/transformação, vistoria, projetos e aceite da ICTSI RIO.

**Documento operacional de PTS Técnica Rev.02:** `forge/orcamento/PTS_TEC_SO_263_26_RIO_TERMINAIS_REV02_MARITIMO.md` (referenciar, sem criar outra autoridade).
