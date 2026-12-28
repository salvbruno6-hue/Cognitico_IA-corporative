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
