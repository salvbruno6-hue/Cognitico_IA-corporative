# ELO — Controle mensal de SOs encerradas por inatividade sem atendimento registrado

**Apuração:** 08/12/2026. **Fontes:** Painel Desktop 2026 e histórico de transições Jira GDT.

## Indicador canônico
Contar apenas SOs concluídas pela regra administrativa de **inatividade superior a 21 dias**, que **nunca passaram por "Em andamento" no Jira** e **não possuem Layout = SIM nem Orçamento = SIM na fonte Desktop**, nem outra evidência de atividade. Isso significa **sem registro de atendimento**, não prova de que nenhum trabalho ocorreu fora desses sistemas.

## Resultado auditado (lote de 11 fechamentos por prazo)

| Mês de criação no Jira | Quantidade de SOs posteriormente encerradas por prazo sem atividade registrada |
| --- | ---: |
| Outubro/2026 | **6** |

| Mês do encerramento administrativo | Quantidade de SOs sem atividade registrada encerradas no mês |
| --- | ---: |
| Dezembro/2026 | **6** |

**Observação:** O campo *Data da Solicitação* está vazio nessas seis SOs; por isso, usa-se explicitamente o mês da **criação no Jira**, não o mês da solicitação. As duas séries têm denominadores distintos e não devem ser somadas. Nenhuma declaração de zero para demais meses sem auditoria completa.

| SO | Cliente | Jira | Criação Jira | Fechamento administrativo | Histórico Jira |
| --- | --- | --- | --- | --- | --- |
| 179.26 | DIASE CONSTRUÇÃO | GDT-379 | 07/10/2026 | 08/12/2026 | To Do → Done |
| 183.26 | TRAMMAX | GDT-380 | 07/10/2026 | 08/12/2026 | To Do → Done |
| 193.26 | OCEANPACT | GDT-383 | 07/10/2026 | 08/12/2026 | To Do → Done |
| 194.26 | GÁVEA LOG | GDT-384 | 07/10/2026 | 08/12/2026 | To Do → Done |
| 198.26 | GÁS VERDE | GDT-389 | 15/10/2026 | 08/12/2026 | To Do → Done |
| 210.26 | FARMOQUÍMICA S.A. | GDT-394 | 26/10/2026 | 08/12/2026 | To Do → Done |

**Resultado inicial auditável: 6 SOs encerradas por prazo sem registro de atendimento.**

## Excluídas da contagem estrita, embora encerradas por prazo sem passagem por "Em andamento" no Jira

- SO 175.26 — SERVICE ENGENHARIA (GDT-378): Layout = SIM.
- SO 195.26 — MULTICON (GDT-385): Layout = SIM e Orçamento = SIM.
- SO 208.26 — HUCAM-UFES (GDT-393): Orçamento = SIM.
- SO 212.26 — DME ENG (GDT-396): Orçamento = SIM.
- SO 213.26 — IMM HOLDING (GDT-397): Orçamento = SIM.

**Total: 11 sem passagem por Em andamento no Jira; 6 sem qualquer atividade registrada na fonte e Jira.**

## Regra para atualização mensal

1. Ignorar coluna ID; identificar SO pelo número/ano em "Nº SOLICITAÇÃO/ATIVIDADE" + cliente; não duplicar setores ou SOs.
2. Identificar fechamento por prazo com justificativa na linha histórica; não confundir com conclusão por orçamento, envio ou entrega.
3. Examinar **histórico completo de status Jira**, não somente status atual: qualquer passagem por "Em andamento" exclui da métrica estrita.
4. Cruzar Layout e Orçamento: se qualquer um = SIM (ou outro registro de atividade confiável), excluir de "sem atendimento" e computar separadamente como **fechado por prazo com atividade registrada**.
5. Agrupar por **mês de criação/solicitação** e **mês do encerramento** em visões diferentes. Preferir data de solicitação válida; quando ausente, usar criação Jira com identificação clara do substituto.
6. Persistir para cada caso: SO, cliente, Jira key, datas, evidência de atividade, motivo de fechamento, referência do painel e revisões. Se reaberto ou se surgir atividade posterior, retificar sem apagar histórico.
7. Distinguir sempre **sem registro de atendimento** de **não atendido comprovadamente**. Proibir tratar o fechamento por prazo como prova de entrega de orçamento.
8. A apuração atual cobre **apenas os 11 tickets encerrados pela regra em 08/12/2026**. Não alegar cobertura de todas as solicitações históricas sem conciliação integral.

Esta política é uma especialização governada de "Regra de sincronização do Painel Desktop → Jira v1.1", sem criar outro status nem autoridade de dados.
