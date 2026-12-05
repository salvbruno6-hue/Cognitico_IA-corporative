# SO 256.26 — FAPUR — adequação dos quadros de distribuição (05/12/2026)

## Decisão do Analista

Registrar o custo unitário adicional de **R$ 228,13 por QDF** para 3 módulos M01, total **R$ 684,39**, substituindo o **valor da planilha comercial anterior de R$ 633,75**, sem somar ambos.

| Componente | Qtd/QDF | R$/unidade | Total/QDF (R$) | Total em 3 QDF (R$) | Fonte |
|---|---:|---:|---:|---:|---|
| Disjuntores adicionais | 2 | 8,44 | 16,88 | 50,64 | Decisão do Analista |
| DR bipolar 40 A / 30 mA | 1 | 94,80 | 94,80 | 284,40 | Lista-Mãe ELE070 |
| DPS 15 kA / 275 V | 2 | 32,94 | 65,88 | 197,64 | Lista-Mãe ELE068 |
| Diferença quadro de 8 para 12 DIN | 1 | 30,57 | 30,57 | 91,71 | Decisão do Analista |
| Cabos, terminais, conectores e fixações | 1 verba | 20,00 | 20,00 | 60,00 | Provisão sem lista detalhada |
| **Total** | | | **228,13** | **684,39** | |

Diferencial sobre a previsão comercial de R$ 633,75: **+ R$ 50,64**, não sendo um acréscimo à BOM padrão do M01 nem preço revisado de venda.

## Registros Supabase

- `public.elo_orcamentos.contexto.revisoes_so25626.adequacao_qdf_20261205`: composição analítica, origem, premissas elétricas e status pendente de homologação.
- `public.elo_orcamento_composicao_itens` linha **`2.2.QDF-REV20261205`**, seção 2.2, quantidade 3 quadros, unitário R$ 228,13, parcial gerado R$ 684,39, status `EM_ANALISE`.
- **Não sobrescrever `2.2.7`** dessa tabela: este identificador já pertence a requisito do TR de **piso**; `2.2.7` na **planilha comercial** corresponde à adequação do QDF. O mapeamento é explícito.
- `public.lista_mae` não alterada; DR `ELE070` R$ 94,80 e DPS `ELE068` R$ 32,94 foram conferidos.

## Verificações e limites

- Subtotal QDF 16,88+94,80+65,88+30,57+20,00 = R$ 228,13; 3 × 228,13 = R$ 684,39.
- O alimentador comum está sendo estudado para rede **trifásica 127/220 V**. A hipótese dos QDF **bifásicos 220 V com DR bipolar e 2 DPS** precisa ser compatibilizada com projeto, distribuição entre fases e condutor neutro, antes de compras ou execução.
- R$ 20,00/QDF é **provisão**, sem itens/códigos detalhados. Curva de carga, capacidade do quadro 12 DIN, proteções, DR, DPS, seletividade e diagrama unifilar seguem sujeitos à validação técnica.
- Este registro **não recalcula nem aprova o total comercial da SO**; a revisão requer reconciliação das demais pendências da TR e do orçamento.
- Fronteiras ELO: experiência SO no Forge, sem promoção automática à BOM padrão/Core.
