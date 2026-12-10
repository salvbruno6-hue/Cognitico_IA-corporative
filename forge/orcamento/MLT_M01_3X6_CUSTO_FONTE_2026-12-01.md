# Leitura canônica atual — M01 padrão (10/12/2026)

Decisão expressa do Analista, SO 262.26 — SAF BOTAFOGO: atualizar os nove preços unitários de insumos elétricos por COD_PRODUT na Lista-Mãe ativa e nas composições de custo dependentes. A BOM mantém 89 linhas. Base anterior de 07/12/2026: R$25.939,93; acréscimo de R$36,69 exclusivamente na elétrica. Não somar o agregador legado aos subconjuntos.

| Grupo canônico | Linhas | Custo R$ |
|---|---:|---:|
| Estrutura/fabricação | 34 | 6.842,73 |
| Montagem/fechamento | 24 | 18.062,03 |
| Elétrica | 31 | 1.071,86 |
| **Total M01 padrão** | **89** | **25.976,62** |

Elétrica: materiais R$943,92; M.O. R$127,94. M.O. integral R$1.511,79 (6 códigos, sem alteração). Fonte viva: `public.vw_elo_m01_bom_reconciliada`; `public.modelos` M01 = 25976.62. Controle `public.vw_elo_m01_bom_controle`: total e M.O. ALINHADO; status_lista_mae = GAP_LISTA_MAE, 75 conformes e 14 GAPs. A conformidade de preço dos nove produtos foi verificada por COD_PRODUT; ELE078 (kit) corresponde a PEND-M01-008 (mestre), sem criação de cadastro. Não promover o conjunto ao Core nem declarar conformidade integral.

| COD_PRODUT | COD_ITEM BOM | Preço anterior BOM | Preço anterior mestre | Preço aprovado |
|---|---|---:|---:|---:|
| 3301100011 | ELE002 | 7,87 | 7,87 | 8,23 |
| 2700100339 | ELE005 | 19,11 | 19,11 | 21,98 |
| 3301100009 | ELE124 | 1,46 | 1,46 | 1,93 |
| 3300300032 | ELE139 | 32,63 | 32,63 | 3,50 |
| 3300700008 | ELE131 | 4,85 | 4,85 | 5,65 |
| 3300900029 | ELE078 | 23,68 | 23,68 | 27,58 |
| 3300900005 | PEND-M01-007 | 34,52 | 34,52 | 27,58 |
| 3300300002 | ELE025 | 15,00 | 216,26 | 26,45 |
| 3300300058 | ELE027 | 15,00 | 15,00 | 35,80 |

Propagação verificada: EXC-001 164,23 → 150,85; EXC-008 87,26 → 146,75; EXC-011 95,65 → 98,18; EXC-021 390,39 → 405,46; EXC-044 584,01 → 587,24. Os três primeiros tiveram variação de totalização além do delta dos preços informados, por recálculo de componentes e M.O. pelos triggers existentes; GAP para investigação, não alterar quantidades automaticamente. Seis linhas de SO 233.26 e SO 249.26 em análise atualizadas: três materiais diretos e três ocorrências de EXC-011. Linha não aplicável e linha EXC-021 sem medição/preço preservadas. Nenhuma revisão de históricos comerciais, cotações, pedidos ou compras; nenhuma nova autoridade de preços.

Migração aplicada e verificada: `supabase/migrations/20261210172730_atualiza_precos_eletrica_m01_so262_20261210.sql`. Evento de governança ATUALIZACAO_PRECOS_ELETRICA_M01, SO 262.26 / 2026-12-10. O trigger de auditoria da Lista-Mãe registra antes/depois; o evento guarda preços anteriores e totais de excedentes.

---

# Histórico — M01 padrão (07/12/2026)

Decisão do Analista: reconciliar MON002 (3200900003) com a Lista-Mãe ativa. R$127,67/m² × 2,50 × 1,20 = R$383,01/placa. Cinco placas = R$1.915,05; acréscimo R$311,85/módulo. KIT-M01 legado e KIT-MONTAGEM-M01 ativos vinculados ao MON002; PEND-M01-021 inativo e variantes históricas preservados. Não somar o agregador legado.

| Grupo canônico | Linhas | Custo R$ |
|---|---:|---:|
| Estrutura/fabricação | 34 | 6.842,73 |
| Montagem/fechamento | 24 | 18.062,03 |
| Elétrica | 31 | 1.035,17 |
| **Total M01 padrão** | **89** | **25.939,93** |

Fonte viva: Supabase, public.vw_elo_m01_bom_reconciliada; modelos M01 = 25939.93. Controle public.vw_elo_m01_bom_controle: 89 linhas, total e M.O. alinhados; status_lista_mae = GAP_LISTA_MAE, 74 conformes na comparação de preço/unidade e 15 GAPs em 07/12/2026. Consultar detalhes_conformidade antes de apresentar qualquer tabela de modelo padrão. O status de totalização ALINHADO não equivale a conformidade integral com a Lista-Mãe. MON002 conforme; não copiar preços de conjuntos, unidades incompatíveis, zeros, fontes faltantes ou composições sem validação. A auditoria atual é do M01; demais modelos precisam de regras de equivalência próprias, sem promoção ao Core. Preço de aquisição vem da Lista-Mãe, consumo da BOM e conversão documentada. Em caso de mudança, recalcular e reconciliar fontes ativas sob governança; nunca reescrever históricos. SO 258.26 já usa R$383,01/placa, sem novo acréscimo.

Migration aplicada 20261207181436_reconcilia_m01_mon002_controle_lista_mae; SQL de rastreabilidade em forge/orcamento/RECONCILIACAO_M01_MON002_CONTROLE_LISTA_MAE_2026-12-07.sql.

---

# Histórico — M01 padrão (05/12/2026)

**Decisão do Analista:** o custo-base integral do **M01 padrão** é **R$ 25.628,08**, reconciliado em `public.vw_elo_m01_bom_reconciliada`, com **89 linhas**. A versão de 03/12/2026 abaixo é **histórico** e não substitui o estado atual. Toda consulta a kit, BOM e modelo deve identificar o **escopo** do preço antes de comparar, somar ou responder.

| Grupo canônico | Linhas na BOM | Custo (R$) | Fonte |
|---|---:|---:|---|
| Estrutura/fabricação | 34 | 6.842,73 | componentes estruturais, insumos, perdas e M.O. |
| Montagem/fechamento | 24 | 17.750,18 | `KIT-MONTAGEM-M01` / `vw_kit_montagem_m01_completo` |
| Elétrica | 31 | 1.035,17 | materiais e M.O. elétricos |
| **Total M01 padrão** | **89** | **25.628,08** | `vw_elo_m01_bom_reconciliada` |

**Contratos de leitura persistidos:**
- `public.modelos` (`codigo='M01'`): `valor_total=25628.08`.
- `public.vw_elo_m01_bom_controle`: 89 linhas; `total=total_esperado=25628.08`; mão de obra 6 linhas, R$ 1.511,79; `status='ALINHADO'` e `status_mao_obra='ALINHADO'`.
- `public.vw_kit_montagem_m01_completo`: preserva 24 linhas e R$ 17.750,18 **somente montagem/fechamento**, com campos adicionais `custo_total_bom_m01=25628.08`, `custo_total_kit_montagem=17750.18`, `escopo_da_view='SUBCONJUNTO_MONTAGEM_FECHAMENTO'` e `regra_totalizacao`.
- `public.vw_elo_modelo_kit_bom_consolidado`: retorna `m01_custo_bom_integral`, `m01_subtotal_montagem` apenas para o kit de montagem, `m01_escopo_custo` e `m01_total_repetido_nao_somar`; esses totais são metadados repetidos por linha, **não agregá-los via SUM**.
- `KIT-M01` = agregador **legado** com linhas sobrepostas, não constitui custo completo e **não pode ser somado** ao `KIT-MONTAGEM-M01`.
- `public.vw_kit_montagem_m01_completo_legacy` = leitura histórica do **mesmo** subconjunto (R$ 17.750,18), não uma fonte somável adicional.

**Esquadrias por M01, sem painel PIR duplicado:** 2 janelas padrão 800×1200 mm × R$ 962,45; 1 janela de ar 410×690 mm × R$ 588,24; 1 porta 800×2100 mm × R$ 960,00. Cada linha é **esquadria base + abertura de vão + M.O. de confecção**. As 14 placas `MON004` × R$ 491,46 (R$ 6.880,44) são independentes. `MO-M01-MONT-FECH` R$ 165,49 é **instalação das esquadrias prontas no módulo junto com paredes/piso**, etapa diferente da confecção. Para detalhe por esquadria, usar campos `custo_esquadria_base`, `custo_abertura_vao`, `custo_confeccao`, `fonte_memoria_composicao` e `status_memoria_composicao` da view de montagem.

**Restrições de governança:** os EXCs 045/046 permanecem inativos como referência de composição; cadastros históricos `PEND-M01` de painéis-janelas completos não substituem os preços atuais de esquadria da BOM; conferência do ERP ESQ004 ainda pendente. O custo **SO 256.26 acoplado** não é igual ao custo-base padrão M01: seus abatimentos, novas esquadrias e união dos módulos são tratados à parte. Não promover cenários parciais como preço fechado.

---

# Forge — M01 3×6 m — SO 255.26

## Reconciliação canônica do M01 padrão — 03/12/2026

**Decisão expressa do Analista:** para o **MLT.M01 padrão**, a Lista BOM validada em 03/12/2026 é a autoridade de composição e custo. Ela possui **89 linhas** e total de **R$ 26.818,15 por módulo**. Tabelas auxiliares não podem concorrer com esse total: devem corresponder a subconjuntos/fontes da BOM, sem dupla soma.

Estrutura organizada do read-model: **Estrutura/Fabricação = 34 linhas, R$ 6.842,73; Montagem/Fechamento = 24 linhas, R$ 18.987,58; Elétrica = 31 linhas, R$ 987,84; total = R$ 26.818,15**. A view `public.vw_elo_m01_bom_reconciliada` consolida essas fontes e `public.vw_elo_m01_bom_controle` exige 89 linhas e R$ 26.818,15. O campo `public.modelos.valor_total` do M01 deve corresponder a esse total.

**Fronteiras:** `KIT-M01` é agregador legado/operacional e não deve ser somado ao `KIT-MONTAGEM-M01`; `KIT-MONTAGEM-M01` é apenas montagem/fechamento; a elétrica é lida pelo subconjunto elétrico e sua M.O.; `estrutura_metalica_20_componentes` representa peças fabricadas; `vw_estrutura_modular_20_completa` é uma **variação/composição estrutural 20 pés sem paredes e esquadrias** e não substitui a BOM completa do M01. Peças fabricadas não devem ser cadastradas como compras apenas para satisfazer `mt_bom_itens`.

As composições R01/R02 de M01-3X6 abaixo permanecem como **histórico/variante de estudo**. Seus totais de R$ 28.305,35 e R$ 29.614,03 **não são o custo do M01 padrão** e não podem substituir a Lista BOM validada. Abatimentos ou customizações de uma SO também não alteram a BOM padrão; são tratados na composição da SO.

**Rastreabilidade:** migration Supabase `20261203152545_reconcilia_m01_lista_bom_20261203`; fonte operacional validada pelo Analista; nenhuma promoção ao Core.


Referência orçamentária de 2026-12-01. Área nominal 18 m². Variante M01-3X6 separada do M01 padrão, não liberada para BOM, MRP ou compras. Fonte: tabelas do Analista e elétrica padrão Supabase. Estrutura reutilizável após validação de compatibilidade.

## Estrutura metálica
| ITEM | COD_PRODUT matéria-prima | Descrição | Qtd | Peso un kg | Peso total kg | R$/kg | R$/peça | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| COL01 | 3200600075 | Coluna esquerda 2,66m | 2 | 27 | 54.97 | 8.03 | 220.64 | 441.29 |
| COL02 | 3200600075 | Coluna direita 2,66m | 2 | 27 | 54.97 | 8.03 | 220.64 | 441.29 |
| PRZ01 | 3200600075 | Perfil Z lateral 5,64m | 2 | 10.96 | 21.93 | 8.68 | 95.17 | 190.34 |
| PRZ02 | 3200600075 | Perfil Z frontal 2,67m | 2 | 5.19 | 10.38 | 8.68 | 45.05 | 90.11 |
| SPT01 | 3200600075 | Suporte travessa | 18 | 0.19 | 3.43 | 8.92 | 1.70 | 30.59 |
| LGIL06 | 3200600288 | Longarina lateral inferior 6m | 2 | 36.78 | 73.56 | 8.12 | 298.65 | 597.31 |
| LGIF0244 | 3200600289 | Longarina frontal inferior 3m | 2 | 15.33 | 30.66 | 8.12 | 124.48 | 248.96 |
| RFLI01 | 3200600289 | Reforço inferior 1,15m | 8 | 5.88 | 47.01 | 8.12 | 47.72 | 381.74 |
| RFLI02 | 3200600289 | Reforço inferior 1,18m | 2 | 6.03 | 12.06 | 8.12 | 48.96 | 97.92 |
| TRV01 | 3200600289 | Travessa piso 2,90m | 9 | 14.82 | 133.37 | 8.03 | 119 | 1070.97 |
| LGSL06 | 3200600335 | Longarina lateral superior 6m | 2 | 32.40 | 64.80 | 8.12 | 263.09 | 526.18 |
| LGSF244 | 3200600335 | Longarina frontal superior 3m | 2 | 16.20 | 32.40 | 8.12 | 131.54 | 263.09 |
| PRTH01 | 3200600291 | Travessa telha 2,88m | 7 | 7.63 | 53.42 | 8.12 | 61.97 | 433.80 |
| PRTL01 | 3200600239 | Perfil T lateral 5,66m | 2 | 10.60 | 21.19 | 8.68 | 91.97 | 183.94 |
| PRTF02 | 3200600239 | Perfil T frontal 2,67m | 2 | 5 | 10 | 8.68 | 43.38 | 86.77 |
| CNU01 | 3200600260 | Conector U um furo | 4 | 0.32 | 1.29 | 6 | 1.93 | 7.72 |
| CNUC01 | 3200600260 | Cantoneira maior | 8 | 0.28 | 2.27 | 6 | 1.71 | 13.65 |
| CNUC02 | 3200600260 | Cantoneira maior base | 4 | 0.28 | 1.14 | 6 | 1.71 | 6.82 |
| CNUC03 | 3200600260 | Conector U dois furos | 4 | 0.42 | 1.67 | 6 | 2.50 | 10.01 |
| CNUC04 | 3200600260 | Triângulo içamento | 4 | 2.44 | 9.76 | 6 | 14.64 | 58.56 |
| CNUC05 | 3200600260 | Cantoneira menor | 8 | 0.22 | 1.79 | 6 | 1.35 | 10.77 |
| CNUC06 | 3200600260 | Cantoneira menor base | 4 | 0.22 | 0.90 | 6 | 1.35 | 5.38 |

Subtotal 5197,21.

## Perdas
| COD_PRODUT | Material | Peças | Compra kg | Uso kg | Perda kg | Perda % | R$/kg | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 3200600291 | UDC 3 | PRTH01 | 56.589 | 53.420 | 3.169 | 5.60 | 8.12 | 25.73 |
| 3200600289 | UDC 5 | LGIF0244 RFLI01 RFLI02 TRV01 | 223.100 | 223.100 | 0 | GAP | 8.12 | 0 |
| 3200600288 | UDC 6 | LGIL06 | 73.560 | 73.560 | 0 | GAP | 8.12 | 0 |
| 3200600335 | UDC 8 | LGSL06 LGSF244 | 115.712 | 97.200 | 18.512 | 16.00 | 8.12 | 150.32 |
| 3200600075 | Chapa 2,70 | COL01 COL02 PRZ01 PRZ02 SPT01 | 152.097 | 145.690 | 6.407 | 4.21 | 7.78 | 49.85 |
| 3200600239 | Chapa 1,95 | PRTL01 PRTF02 | 60.297 | 31.190 | 29.107 | 48.27 | 8.78 | 255.56 |
| 3200600260 | Chapa 6,35 | CNU01 CNUC01–06 | 27.942 | 18.820 | 9.122 | 32.65 | 6 | 54.73 |
| 3200600100 | Primer branca 0,50 | ACAB_COLUNA | 28.800 | 10.030 | 18.770 | 65.17 | 12 | 225.24 |
| 3200600124 | Primer stucco 0,50 | ACAB_TETO | 2.880 | 2.250 | 0.630 | 21.88 | 21.21 | 13.36 |
| 3200600065 | Chapa 1,55 | PRZ_EXT_2080 PRZ_EXT_2820 | 44.640 | 28.335 | 16.305 | 36.53 | 8 | 130.44 |

Subtotal 905,23; 102,022 kg / 785,617 kg = 12,99%. UDC 5/6 GAP, provisão zero. Complementos mantidos provisoriamente. Compra estimada = uso/(1-taxa positiva). Não compensar negativos.

## Montagem
| COD_ITEM | COD_PRODUT | Descrição | UN | Qtd | Unitário | Total | Curva | Obrigatoriedade | Finalidade |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ACT02 |  | Acabamento coluna chapa prime branca | KG | 4 | 37.20 | 148.80 |  | O* | Arremate coluna |
| ACT01 | 3200600124 | Acabamento teto chapa prime branca | KG | 1 | 48.70 | 48.70 |  | O* | Arremate teto |
| PIN003 | 2400300021 | Catalisador PU 5011 900ml | ML | 0.9 | 36.52 | 32.87 | A | O* | Catalisação |
| PIN004 | 2400300022 | Diluente PU 5003 5L | ML | 550 | 0.02 | 11.88 | B | O* | Diluição |
| VED006 | 2600400004 | Espuma vedação telha | UN | 7 | 3 | 21 | C | O* | Vedação |
| PEND-M01-020 |  | Janela ar-condicionado Salomão 410×690mm | UN | 1 | 978.68 | 978.68 | B | O* | Esquadria |
| PEND-M01-019 |  | Janela Salomão 900×1200mm | UN | 2 | 1325.72 | 2651.44 | A | O* | Esquadrias |
| MON004 | 3200600105 | Painel Frigo PIR AP 40mm RAL9003 2650mm | UN | 15 | 489 | 7335 | A | O* | Paredes |
| PEND-M01-018 | 3200600295 | Painel PIR 32mm | UN | 5 | 467.01 | 2335.03 | A | O* | Forro |
| MON002 | 3200900003 | Painel Wall 30mm | UN | 5 | 320.64 | 1603.20 | A | O* | Base piso |
| EMP11 | 2400300017 | Base preparadora Decorlit 18kg | KG | 5 | 14.44 | 72.20 |  |  | Preparação |
| VED014 | 2400200005 | Massa Única Flex 25kg Decorlit | KG | 7 | 13.83 | 96.80 | C |  | Regularização |
| MO-M01-MONT-FECH |  | M.O. montagem paredes piso vinílico esquadrias | UN | 1 | 165.49 | 165.49 |  |  | Montagem |
| FIX038 | 3500800028 | Parafuso 1/2 × 1.1/2 com porca arruela | UN | 24 | 3.20 | 76.80 | C | O* | Fixação estrutural |
| FIX033 | 3500800008 | Parafuso autobrocante | UN | 60 | 0.05 | 3 | C | O* | Fixação |
| M30 | M30 | Perfil U 40×42×40×2650mm | UN | 10 | 19.63 | 196.30 | B | O* | Travamento |
| PEND-M01-024 |  | Perfil Z externo frontal 74×2080×1,55mm | UN | 6 | 26.53 | 159.18 | B | O* | Travamento |
| PEND-M01-025 |  | Perfil Z externo lateral 74×2820×1,55mm | UN | 8 | 34.68 | 277.44 | B | O* | Travamento |
|  |  | Perfil soleira 1000×100×0,5mm | UN | 1 | 8.84 | 8.84 |  |  | 1 por porta |
|  |  | Perfil U batente 950×92×1,95mm | UN | 1 | 17.23 | 17.23 |  |  | 1 por porta |
|  |  | Porta Salomão 800×2100mm | UN | 1 | 1131.41 | 1131.41 | A | O* | Esquadria |
| VED016 | 2600003 | Selante silicone PU40 branco | UN | 1 | 29.99 | 29.99 | C | O* | Vedação |
| PIN050 | 2400300020 | Tinta PU PDA 514 Easy Clean RAL9003 2,7L | UN | 1.9 | 178.36 | 338.88 | A | O* | Pintura |
| HID002 | 2500200194 | Tubo PVC esgoto 50mm × 6000mm | M | 12 | 7.37 | 88.46 | C | O* | Drenagem |
| MO-EST-MONT |  | M.O. montagem estrutura metálica | VB | 1 | 110.33 | 110.33 |  | O estrutura | Montagem |
| MON003 | 3201400002 | Piso vinílico | m² | 18 | 57.27 | 1030.86 | A |  | Revestimento |
| EMP31 |  | Telha fibra formato bacia 6×2,44m | m² | 18 | 114.02 | 2052.36 | A | O* | Cobertura |
| MO-EST-PINT |  | M.O. pintura PU estrutura | UN | 1 | 127.94 | 127.94 |  | O | Pintura |
| EMP24 |  | Insumos pintura | VB | 1 | 45.37 | 45.37 | C | O* | Consumíveis |

Subtotal 21195,48. Valores informados, arredondamentos preservados. PIR 32: MON005 144/m² na Lista-Mãe; inclusão tributária não comprovada, quantidade de placas e dimensão a validar.

## Elétrica
| COD_ITEM | COD_PRODUT | Descrição | UN | Qtd | Unitário | Total | Curva | Obrigatoriedade |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ELE024 | 3300300024 | BARRAMENTO   BIFÁSICO 80A 440V 57 PÓLOS DE 1000MM - STECK REF.: S2F1000B | PÇ | 1 | 10.28 | 10.28 | B | O |
| ELE025 | 3300300002 | BARRAMENTO NEUTRO 11 TERMINAIS | un | 1 | 15 | 15 | B | O |
| ELE027 | 3300300058 | BARRAMENTO TERRA 11 TERMINAIS | un | 1 | 15 | 15 | B | O |
| ELE052 | 3300200003 | CABO   FLEXÍVEL SINGELO 750V 70° 2,5MM² PRETO | MT | 56.1 | 2.01 | 112.76 | A | O |
| ELE051 | 3300200004 | CABO FLEXÍVEL SINGELO 750V 70°   2,5MM² AZUL | MT | 23.1 | 2.01 | 46.43 | A | O |
| ELE053 | 3300200002 | CABO FLEXÍVEL SINGELO 750V 70°   2,5MM² VERDE | MT | 33 | 2.01 | 66.33 | A | O |
| ELE168 | 3300200167 | CABO PP   750V 4 X 2,5MM PRETO | MT | 1.1 | 7.66 | 8.43 | — | O |
| ELE151 | 3300700131 | CAIXA CONDULETE E 3/4 | PÇ | 1 | 0 | 0 | — | O |
| ELE002 | 3301100011 | CAIXA EM   PVC PARA DUTOPOP 105X60X40MM CREME - CÓD. D300 | PÇ | 14 | 7.87 | 110.18 | C | P |
| ELE004 | 3301101452 | CANALETA   EM PVC RECORTE FECHADO 30X30X2000MM CREME - CÓD. 109.071 | MT | 1 | 20.53 | 20.53 | — | O |
| ELE140 | 4000100195 | CONECTOR RJ45 MACHO BLINDADO VAZADO | PÇ | 1 | 1.49 | 1.49 | — | — |
| ELE005 | 2700100339 | DUTOPOP EM PVC 16X16X2000MM COM   ADESIVO CREME - CÓD. 512195.2FT | PÇ | 10 | 19.11 | 191.1 | C | P |
| ELE122 | 3301100008 | ESPELHO   EM PVC PARA DUAS TECLAS SIMPLES COD D300-G | PÇ | 1 | 0 | 0 | C | O |
| ELE123 | 3301101453 | ESPELHO CEGO PVC CREME COD D300-A | un | 10 | 1.46 | 14.6 | C | O |
| ELE124 | 3301100009 | ESPELHO EM PVC PARA RJ45 DUPLO COR BRANCA - CÓD. D300J | PÇ | 1 | 1.46 | 1.46 | — | — |
| PEND-M01-013 | 3301100013 | ESPELHO EM PVC TOMADA NOVO PADRAO COR BRANCA COD D300K | un | 4 | 1.7 | 6.8 | C | O |
| ELE098 | 3300700009 | LUMINÁRIA   DE LED 36W/BIVOLT LUZ BRANCA 6500K 1000X74MM - AVANT ELEGANCE FIT | PÇ | 3 | 19.73 | 59.19 | B | O |
| ELE085 | 3300900034 | MINI DISJUNTOR CURVA C - MONOPOLAR 1P 16A | un | 1 | 8.44 | 8.44 | C | O |
| ELE170 | 3300900051 | MINI DISJUNTOR CURVA C 1P X 10A 230/400V | PÇ | 1 | 13.8 | 13.8 | — | O |
| ELE141 | 3300900004 | MINI DISJUNTOR CURVA C 2P X 10A 230/400V | PÇ | 1 | 13.8 | 13.8 | — | — |
| PEND-M01-007 | 3300900005 | MINI DISJUNTOR CURVA C 2P X 16A 230/400V | un | 1 | 34.52 | 34.52 | C | O |
| ELE078 | 3300900029 | MINI DISJUNTOR CURVA C 2P X 25A 230/400V | un | 1 | 23.68 | 23.68 | C | O |
| ELE032 | 3300900009 | QUADRO   DE DISTRIBUIÇÃO DE SOBREPOR EM PVC PARA 8 DISJ IP40 | PÇ | 1 | 39.33 | 39.33 | A | O |
| ELE013 | 3300200082 | SPIRADUTO DE 1/2'' - ORGANIZADOR   DE CABOS | MT | 2 | 4.03 | 8.06 | — | O |
| ELE169 | 3300700031 | TAMPA   DE ALUMINIO CEGA PARA CONDULETE MULTIPLO 1 | PÇ | 1 | 3.14 | 3.14 | — | O |
| ELE136 | 3300200059 | TERMINAL   AGULHA PRE ISOLADO 1,5 - 2,5MM² AZUL | PÇ | 10 | 0.19 | 1.9 | C | O |
| ELE137 | 3300200019 | TERMINAL AGULHA PRE ISOLADO   AMARELO 4,0 A 6MM | PÇ | 20 | 0.22 | 4.4 | — | O |
| ELE139 | 3300300032 | TERMINAL/SPATA DE COBRE / APERTO   A PRESSÃO 35MM² | PÇ | 1 | 32.63 | 32.63 | B | O |
| ELE132 | 3300700007 | TOMADA   DE EMBUTIR NOVO PADRÃO 2P+T 20A/250V REDONDA PRETA | PÇ | 1 | 4.21 | 4.21 | B | O |
| ELE131 | 3300700008 | TOMADA DE EMBUTIR NOVO PADRÃO   2P+T 10A/250V REDONDA PRETA | PÇ | 3 | 4 | 12 | B | O |
| MO-ELETRICA-M01 | — | M.O. montagem elétrica | VB | 1 | 127.94 | 127.94 | — | — |

Subtotal 1007,43. Cabos ELE052/051/053/168 +10%; demais itens mantidos. Dois preços zero e conflito luminária. M.O. 127,94: 1 profissional + 1 ajudante, 4 módulos/9h.

## Total
28305,35 BRL por módulo, 113221,40 para 4 módulos. Sem BDI, frete e adequação integral TR. Persistência referencial em modelos/kits/kit_itens inativos, sem alterar Lista-Mãe nem M01 padrão. Campos físicos por linha em observação. Não promover ao Core.


## Descritivo simples — MLT.M01 Módulo Habitacional 20 pés Amplo — 3 × 6 m

Módulo habitacional metálico pré-fabricado, medindo 3,00 × 6,00 m, com área nominal de 18 m², estrutura metálica com pintura PU, fechamento em painéis termoisolantes PIR de 40 mm, forro em painéis PIR de 32 mm, piso em painel Wall de 30 mm revestido em vinílico, cobertura em telha de fibra, 01 porta de 800 × 2100 mm, 02 janelas de 900 × 1200 mm, 01 janela para ar-condicionado de 410 × 690 mm e instalação elétrica composta por quadro de distribuição, disjuntores, 03 luminárias LED de 36 W e 04 tomadas, sendo 03 de 10 A e 01 de 20 A.

Escopo: modelo individual referencial M01-3X6; não inclui fornecimento de aparelho de ar-condicionado, acoplamento ou adequações de SO. Área nominal, não área útil; altura útil/externa e compatibilidade da cobertura dependem de validação de engenharia. Descritivo não libera BOM/MRP/produção e não altera quantitativos, custos ou status. Destino: public.modelos.descricao, codigo M01-3X6.


## BOM referencial R01 — 2026-12-02 — modelo M01-3X6

Solicitação do Analista: criar lista BOM do módulo 3 × 6 m, a partir da tabela enviada de 89 registros (R$ 26.818,15, soma dos parciais conferida) e da composição específica acima. A tabela apresentada contém piso 14 m² e telha 14,64 m², travessas 4 e suportes 8; não é evidência de revisão dimensional completa para 18 m². Não substituir silenciosamente os quantitativos específicos já registrados.

Lista hierárquica referencial por unidade: estrutura 22 registros, montagem 29 (26 materiais/componentes e 3 operações), elétrica 31 (30 materiais e 1 operação), perdas 10. Reutilizar os 92 registros inativos dos kits KIT-M01-3X6-EST, KIT-M01-3X6-MONT, KIT-M01-3X6-ELE, KIT-M01-3X6-PERDA; 78 linhas físicas, 4 operações e 10 linhas de perda. Custo referencial persistido: R$ 28.305,35. Componentes fabricados não são compra direta de matéria-prima; explodir aço em kg por código após validação dimensional, sem somar novamente peças e aço. Perdas são custo/consumo adicional, não componente comprado separadamente. Roteiro M.O. não integra BOM física. Esquadrias completas não devem ser duplicadas com kits avulsos. Abatimentos comerciais específicos da SO não alteram a BOM padrão.

### Reconciliação com tabela do Analista — pendências de integração
- MO001 gás MIG 1 m³ R$ 167,65; MO002 arame MIG 5 kg R$ 105,00; MO003 insumos de soldagem 1 vb R$ 18,87; MO-EST-CD corte/dobra R$ 152,63; MO-EST-SP solda/preparação/furação R$ 827,46; EMP13 parafuso 6,3×50 1 un R$ 0,17; EMP28 parafuso telha 30 un R$ 6,90; PIN024 redutor 2 L R$ 30,00. Total histórico adicional potencial R$ 1.308,68, não aplicado. MO001/002 têm códigos ERP informados na tabela mas nulos na Lista-Mãe; PIN024 Lista-Mãe R$ 3.100/L e descrição embalagem 200 kg vs R$ 15/L na tabela: GAP de unidade/embalagem. Verificar absorção nos componentes/custos de processo e dimensionamento antes de adicionar. Não duplicar operações existentes.
- ELE122 R$ 1,68 no anexo e zero na Lista-Mãe; ELE151 zero. Não considerar custo nulo como confirmado. M30 Lista-Mãe R$ 16/m versus referência 19,63/peça de 2,65 m: GAP de unidade/preço. MON005 cadastro 1130×2310 mm vs memória 1130×2870 mm, conferir fornecedor, área e tributos; 5 placas na memória cobrem apenas 16,2155 m² nominais. Piso Wall 5 peças e telha 18 m² exigem plano de corte/cobertura.
- Fixadores, espessuras, alturas e soldagem dependem de projeto; revisar códigos, unidade, vínculo único à Lista-Mãe, preços, fatores de perda e corte. Nenhum dos 92 registros referenciais tem lista_mae_id preenchido. mt_versoes_bom e mt_bom_itens são o destino operacional canônico; mt_bom_itens exige lista_mae_id não nulo. Não criar BOM operacional parcial nem ativar kits/modelo sem reconciliação e validação engenharia/PCP. Estado: BOM_REFERENCIAL_R01, NÃO LIBERADA MRP/COMPRAS. Não criar tabela/view paralela nem duplicar a composição existente.


## BOM referencial R02 — composição por etapas industriais — 02/12/2026

Decisão do Analista: refazer a lista por etapa de mão de obra seguindo o M01 2,44 × 6 m e salvar nas tabelas relacionadas aos módulos. A R02 mantém os 92 registros R01 e inclui os oito complementos descritos abaixo como provisões explícitas. Fonte dimensional: M01-3X6 R01; não transferir abatimentos da SO para a base. Valores históricos, não custo homologado. Preservar R01 nesta fonte e snapshot da composição na memória 172 antes de atualizar os quatro kits existentes; não criar modelo, kit ou tabela paralela.

| Fase | Grupo/centro | Material e perdas | M.O. | Total R$ |
|---|---|---:|---:|---:|
| 01 — Corte e dobra | Estrutura | 6102,44 | 152,63 | 6255,07 |
| 02 — Soldagem e preparação | Soldagem | 291,52 | 827,46 | 1118,98 |
| 03 — Montagem estrutural | Estrutura | 76,80 | 110,33 | 187,13 |
| 04 — Pintura | Pintura | 459,00 | 127,94 | 586,94 |
| 05 — Fechamento e acabamento | Montagem | 18124,27 | 165,49 | 18289,76 |
| 06 — Cobertura e drenagem | Cobertura | 2168,72 | GAP | 2168,72 |
| 07 — Instalação elétrica | Elétrica | 879,49 | 127,94 | 1007,43 |
| Total conhecido | | 28102,24 | 1511,79 | 29614,03 |

### Inclusões R02 (quantidade por módulo; preços referenciais, sem duplicação de custo comprovado)
| Kit existente | Fase | COD_ITEM | COD_PRODUT | Descrição | UN | Qtd | Unitário | Total |
|---|---|---|---|---|---|---:|---:|---:|
| EST | 01 | MO-EST-CD | — | M.O. corte e dobra | VB | 1 | 152,63 | 152,63 |
| EST | 02 | MO001 | — | Gás de proteção MIG | m³ | 1 | 167,65 | 167,65 |
| EST | 02 | MO002 | — | Arame MIG ER70S-6 | kg | 5 | 21,00 | 105,00 |
| EST | 02 | MO003 | — | Insumos de soldagem | VB | 1 | 18,87 | 18,87 |
| EST | 02 | MO-EST-SP | — | M.O. solda, preparação e furação | VB | 1 | 827,46 | 827,46 |
| MONT | 04 | PIN024 | 2400300008 | Redutor acabamento | L | 2 | 15,00 | 30,00 |
| MONT | 05 | EMP13 | 3500800024 | Parafuso Philips 6,3 × 50 mm | UN | 1 | 0,17 | 0,17 |
| MONT | 06 | EMP28 | 3500800058 | Parafuso telha 1/4 × 1" | UN | 30 | 0,23 | 6,90 |

Total adicional R$ 1.308,68. R02: 100 registros (84 materiais/componentes, 10 perdas, 6 operações com custo), R$ 29.614,03/un e R$ 118.456,12/4 un, antes de GAPs. Kit EST 27 linhas R$ 6.468,82; MONT 32 linhas R$ 21.232,55; ELE 31 linhas R$ 1.007,43; PERDA 10 linhas R$ 905,23. Atribuir fase e centro_custo aos registros existentes sem duplicá-los. MONT: ordens R01 14,25 → 03; 3,4,23,28,29 → 04; 5,24,27 → 06; demais → 05. EST e PERDA existentes → 01; ELE → 07. Manter ordem original por kit; ordenação humana por fase, ordem. Corrigir interpretação de PIN003 para 0,9 lata de 900 ml; PIN004 R$107,98/5000 ml = R$0,021596/ml, parcial R$11,88 preservado; PIN050 unidade lata. ELE137 COD_PRODUT 3300200019 confirmado na Lista-Mãe e kit; RFLI02 R$48,96/peça. Nenhum custo histórico alterado. A descrição de fase não constitui aprovação de produtividade.

### Memória de M.O. e bloqueios
- Corte/dobra: 138 min profissional + 188 min ajudante por referência 20 pés; diárias R$275,82 e R$235,92/540 min; R$152,63 conforme view de resumo (arredondamento de etapas). Soldagem: Lista-Mãe R$827,46, provisão adotada; view atual R$551,64 = teto 137,91 + fundo 137,91 + preparação 275,82 (2 profissionais por operação, 4 tetos/4 fundos/2 módulos por jornada), produtividade atualizada 23/11/2026; não somar os dois cenários. Montagem estrutura 4 profissionais/10 estruturas R$110,33; pintura R$127,94 (referência sem detalhamento de equipe confirmado); fechamento 6 profissionais/10 módulos R$165,49 (Lista-Mãe 55,16 divergente); elétrica 1 profissional + 1 ajudante/4 módulos R$127,94. Jornada 9 h. Produtividade 3×6 não homologada.
- Cobertura/drenagem: M.O. não individualizada, verificar absorção nas operações existentes; GAP, não zero. Inspeção e testes finais: GAP. Custos extras incorporados referencialmente a pedido do Analista, não confirmação de ausência de sobreposição; validar consumos, fixadores, corte, piso Wall, PIR32, telha, M30, PIN024 e códigos elétricos antes de homologar. Não usar valores zerados como custo confirmado.
- Persistência: atualizar apenas kits e kit_itens inativos vinculados ao modelo M01-3X6, versão dos kits/itens R02; preservar IDs existentes, versão cadastral do modelo e valor_total do modelo (não atribuir custo referencial a preço de venda). Não ativar registros, não alterar Lista-Mãe, M01 padrão, mt_versoes_bom ou mt_bom_itens. Vinculação inequívoca à Lista-Mãe e aprovação Engenharia/PCP continuam como gate. Estado R02 REFERENCIAL NÃO LIBERADA.


## Gate de mão de obra da Lista BOM padrão — 03/12/2026

Correção de interpretação validada pelo Analista: a Lista BOM é o consolidado de todos os custos do MLT.M01 padrão. A presença de um custo em uma tabela-fonte e novamente na Lista BOM **não é duplicidade**; duplicidade ocorre somente quando o mesmo custo/código é contabilizado mais de uma vez dentro da BOM consolidada.

A BOM padrão deve conter exatamente uma ocorrência de cada operação: `MO-EST-CD = R$152,63`, `MO-EST-ELE = R$127,94`, `MO-EST-MONT = R$110,33`, `MO-EST-PINT = R$127,94`, `MO-EST-SP = R$827,46` e `MO-M01-MONT-FECH = R$165,49`. Total de M.O. esperado: **R$1.511,79**.

O gate `public.vw_elo_m01_bom_controle` passa a exigir: 6 linhas de M.O., 6 códigos distintos, zero códigos duplicados e total de R$1.511,79. Estado verificado em 03/12/2026: `ALINHADO`.

GAPs de origem preservados, sem dupla soma: `MO-EST-SP` permanece R$827,46 na BOM enquanto a tabela operacional de solda/preparação calcula R$551,64 após a produtividade atualizada em 23/11/2026; os dois cenários não podem ser somados. `MO-M01-MONT-FECH` vale R$165,49 na BOM/kit, enquanto a Lista-Mãe ainda contém R$55,16; essa divergência cadastral precisa de reconciliação própria e não altera o valor BOM validado.

As finalidades corretas são: `MO-EST-CD` = corte e dobra; `MO-EST-ELE` = instalações elétricas completas; `MO-EST-SP` = solda + preparação/furação. As descrições/finalidades trocadas em apresentações anteriores são erro de classificação textual, não custos adicionais.


## Lista-Mãe — cadastro integral dos códigos da BOM (03/12/2026)

**Decisão do Analista:** todos os 89 itens do read-model `vw_elo_m01_bom_reconciliada` devem possuir uma correspondência única na `public.lista_mae`, com `cod_item`, `aplicacao`, `modelos_aplicaveis`, `curva` e `obrigatoriedade`. O valor BOM permanece **R$26.818,15**; cadastrar uma peça **não cria custo adicional**.

**Resultado operacional:** 89/89 códigos da BOM conciliados à Lista-Mãe, zero duplicidades de `cod_item`, zero valores obrigatórios nulos. São 55 curvas A/B/C documentadas, 6 operações de M.O. com `NAO_APLICAVEL` e 28 entradas com `PENDENTE_ABC` (não classificar artificialmente). Operações e peças fabricadas preservam seu próprio `cod_item` e **não reutilizam `cod_produt` da matéria-prima**, impedindo compras repetidas. `PEND-M01-018` é alias não comprável de `MON005`. A porta usa o `cod_item` preexistente `PEND-M01-028` vinculado por FK, mas **há GAP de equivalência técnica**: Salomão 800x2100 na BOM x PIR 800x2100 na Lista-Mãe; não confirmar equivalência sem evidência técnica.

A classificação `O` para itens padrão sem metadados anteriores indica presença no M01 BOM, não autorização de requisição duplicada; `P` e `PADRAO` preexistentes foram preservados. Preços e unidades anteriores da Lista-Mãe não foram sobrescritos, pois conversões por kg/m²/peça têm identidade própria. A BOM é autoridade do custo consolidado do modelo, não uma lista de compras bruta.

**Migration:** `20261203162131_m01_lista_mae_completude_codigo_aplicabilidade_curva_obrig_20261203.sql`.
**Regressão:** `supabase/tests/m01_lista_mae_bom_completude.sql`.


## Revisão canônica de preço MON004 — 03/12/2026

**Decisão do Analista:** atualizar a Lista BOM padrão integral MLT.M01 a partir do preço cadastrado na Lista-Mãe de **MON004** (PIR AP 40 mm; COD_PRODUT **3200600105**). Medida exata de uma placa: **1,13 × 2,65 = 2,9945 m²**. Preço Lista-Mãe **R$164,12/m²**. Valor convertido e arredondado à placa: **R$491,46/un** (anterior **R$489,00/un**, calculado com R$163/m² × 3,00m²). O kit fonte canônico **KIT-MONTAGEM-M01** contém **14 placas**, cujo subtotal foi atualizado de **R$6.846,00** para **R$6.880,44** (+R$34,44).

**BOM completa:** 89 linhas, **R$26.852,59/módulo** (+R$34,44), M.O. 6 operações **R$1.511,79** inalteradas. `public.modelos` M01 e `public.vw_elo_m01_bom_controle` sincronizados; status `ALINHADO`. `KIT-M01` legado e variante inativa `KIT-M01-3X6-MONT` não são fontes da BOM padrão e não foram atualizados: não somar em duplicidade nem atualizar variantes silenciosamente. Referências antigas de R$26.818,15 neste documento são **histórico até esta revisão**, não valores vigentes.

**SO 256.26:** 3 M01 = **R$80.557,77** (anterior R$80.454,45); 20 painéis internos abatidos × R$491,46 = **R$9.829,20** (anterior R$9.780,00). Cenário parcial da SO com retiradas indicadas = **R$59.844,25**; continua **NÃO HOMOLOGADO**: seis janelas padrão ainda referenciadas pelo preço completo e não apenas kit de alumínio, quarto kit de janela AC não reconciliado, tributação/frete de MON004 sem confirmação.

**Evidência e governança:** migração `20261203171704_m01_mon004_valor_placa_lista_mae_20261203.sql`; teste `supabase/tests/m01_lista_mae_bom_completude.sql`. Alteração apenas na fonte canônica da BOM e seus valores derivados; não cria nova autoridade, não altera preço por m² da Lista-Mãe, nem presume tributos.


## Atualização adicional PIR 32 mm — 03/12/2026

Após revisão MON004 40 mm, o painel PIR 32 mm da BOM MLT.M01 (alias **PEND-M01-018**, cinco placas) foi reconciliado com o mestre de compra **MON005**, COD_PRODUT 3200600295. Dimensão 1,13 × 2,31 m = **2,6103 m²/placa**; Lista-Mãe **R$144,00/m²**; preço convertido **R$375,88/placa** (antes R$372,93). Cinco placas = **R$1.879,40** (antes R$1.864,65), incremento **R$14,75/módulo**. A linha alias não é nova compra; não adicionar MON005 uma segunda vez à BOM.

**BOM padrão MLT.M01 após PIR 40 mm e PIR 32 mm corrigidos:** **89 itens**, **R$26.867,34 por módulo**; 6 linhas M.O. **R$1.511,79**. 3 módulos SO 256.26: **R$80.602,02**. Os 20 painéis internos de PIR 40 mm continuam abatidos por R$9.829,20, sem abater PIR 32 mm do forro. Cenário SO 256.26 **R$59.888,50**, provisório devido a GAP da composição só de alumínio das seis janelas padrão e vínculo do quarto kit AC. Condição fiscal de ambos os painéis não comprovada.

Migração incremental **20261203172400_m01_pir32_valor_placa_mon005_20261203.sql**; teste **supabase/tests/m01_lista_mae_bom_completude.sql** com novo total. Valores históricos anteriores nesta fonte são snapshots e não devem substituir a BOM vigente. Alteração específica de MLT.M01; não modifica variante 3×6.


## Reconciliação parcial dos demais itens da Lista-Mãe — 03/12/2026

Após PIR 40 mm e PIR 32 mm, foram auditadas as 89 linhas do MLT.M01 contra a Lista-Mãe. **Sete itens** com correspondência de código, identidade de produto e unidade foram atualizados diretamente (sem nova linha nem somar o KIT-M01 operacional):

| Código | Qtde M01 | Preço BOM anterior | Preço mestre | Variação por M01 |
|---|---:|---:|---:|---:|
| ACT01 | 1 kg | R$48,70 | R$45,07 | -R$3,63 |
| FIX033 | 60 pç | R$0,05 | R$0,08 | +R$1,80 |
| ELE051 | 21 m | R$2,01 | R$2,43 | +R$8,82 |
| ELE052 | 51 m | R$2,01 | R$2,43 | +R$21,42 |
| ELE053 | 30 m | R$2,01 | R$2,43 | +R$12,60 |
| ELE131 | 3 pç | R$4,00 | R$4,85 | +R$2,55 |
| ELE132 | 1 pç | R$4,21 | R$6,15 | +R$1,94 |

**Impacto:** R$45,50 por módulo. **BOM padrão vigente:** 89 linhas, **R$26.912,84 por M01**, M.O. 6 linhas **R$1.511,79** preservada. **Grupos:** estrutura R$6.842,73; montagem/fechamento R$19.034,94; elétrica R$1.035,17. Três módulos SO 256.26: **R$80.738,52** antes dos abatimentos. Cenário parcial das retiradas anteriormente indicadas: **R$60.025,00** (não preço final e não homologado por GAPs das esquadrias).

**Itens ainda não substituídos automaticamente:** PIN024 (preço recipiente de 200 kg versus consumo em litros; densidade não comprovada); MON002 (m² versus placa e geometria da placa); MON003 (R$280,05/caixa de 4,89 m² já convertido aproximadamente para R$57,27/m²); PIN004 (R$107,98 por lata de 5 L já convertido a R$0,021596/mL); VED014 (R$345,70 por 25 kg já convertido a R$13,828/kg); FIX038 (conjunto com porca/arruela versus peça isolada); VED006 (espuma vedação de telha versus spray expansivo 500mL); ELE025 (R$216,26 cadastrado frente a R$15,00 no kit, variação anômala); ELE027, ELE078, ELE085, ELE122 (zeros/identidade técnica em aberto); MO-M01-MONT-FECH (memória de M.O. distinta); EMP31 (arredondamento subcentésimo por m², sem mudança de base); MON004 (convertido para placa pela revisão anterior). **Não substituir um conjunto pelo preço de um componente, nem preço zero por ausência de cotação.**

Fonte: Supabase `vw_elo_m01_bom_reconciliada`, `lista_mae`, `kit_itens`. Migração **20261203174000_m01_precos_diretos_lista_mae_7_itens_20261203.sql**. Teste de regressão da Lista-Mãe `supabase/tests/m01_lista_mae_bom_completude.sql`. Condição de impostos/frete permanece GAP fiscal.


## Regra do Analista — manter o maior preço comparável na Lista-Mãe (03/12/2026)

**Critério governado:** quando o mesmo componente, unidade e escopo têm dois preços documentados, manter no mestre o **maior preço**. Não comparar custo de conjunto montado com preço de parafuso avulso, embalagem com consumo em unidades diferentes, nem transferir valor de equipamento 1P para cadastro 3P. Ausência de cotação/tributos não autoriza arbitragem. A regra não significa que preço maior esteja validado fiscalmente.

| Código | Lista-Mãe antes | Referência maior existente na BOM/Memória | Lista-Mãe após | BOM após |
|---|---:|---:|---:|---:|
| ACT01 (kg) | R$45,07 | R$48,70 (valor histórico da BOM antes PR #1272) | R$48,70 | R$48,70 |
| ELE027 (pç) | R$0,00 (lacuna cadastral) | R$15,00 na BOM, mesmo código/SKU | R$15,00 | R$15,00 |
| ELE122 (pç) | R$0,00 (lacuna cadastral) | R$1,68 na BOM, mesmo código/SKU | R$1,68 | R$1,68 |
| MO-M01-MONT-FECH (un) | R$55,16 | R$165,49 na BOM; memória: 6 × R$275,82 ÷ 10 = R$165,49 | R$165,49 | R$165,49 |

**BOM canônica revisada:** R$26.916,47 por M01 (+R$3,63 face a R$26.912,84), **89 linhas**, M.O. (6 códigos) **R$1.511,79**, sem linha ou compra duplicada. Três M01 SO 256.26 = **R$80.749,41**; cenário preliminar com retiradas = **R$60.035,89** (não homologado).

**GAPs não promovidos:** ELE078 sem identidade mestre SKU homologada; ELE085 (1P x 3P) incompatível; FIX038 kit parafuso+porca+arruela versus apenas parafuso; MON002 e embalagens requerem conversão; preços fiscais/frete ainda sem comprovação. Histórico ACT01 R$45,07 permanece nas migrations anteriores como evidência, mas não é mais o preço vigente do mestre. Migração: `20261203174800_m01_lista_mae_maior_valor_comparavel_20261203.sql`. Gate e testes atualizados.


## Regra ELO — VW das esquadrias no M01, decisão de 05/12/2026

**Decisão do Analista (SO 256.26):** a Lista-Mãe conserva exclusivamente o custo do kit/esquadria de alumínio (ex.: ESQ001 porta social = R$ 850,00), enquanto o custo composto do kit M01 agrega **abertura de vão + mão de obra de confecção**, sem adicionar placa PIR. A operação `MO-M01-MONT-FECH` (R$ 165,49 por módulo) cobre montagem de paredes, piso vinílico e **instalação/encaixe de esquadrias prontas no módulo**; não é custo de confecção.

**View existente atualizada no Supabase:** `public.vw_kit_montagem_m01_completo`. Foram preservadas as colunas anteriores, acrescentando `custo_esquadria_base`, `custo_abertura_vao`, `custo_confeccao`, `valor_unitario_reconstituido`, `acrescimo_sobre_esquadria`, `fonte_memoria_composicao`, `status_memoria_composicao` e `fronteira_custo`. Não criar nova autoridade ou somar a composição duas vezes. A view reconstrói o valor a partir de Lista-Mãe/EXC onde existentes e sinaliza divergência `GAP_COMPOSICAO_PRECO`. Para itens não esquadria, esses campos ficam nulos.

| Linha da BOM | Esquadria isolada | Abertura | Confecção | Preço composto unitário | Fonte da base |
| --- | ---: | ---: | ---: | ---: | --- |
| PEND-M01-028 porta 800×2100 | R$ 850,00 | R$ 25,00 | R$ 85,00 | **R$ 960,00** | ESQ001 e decisão do Analista |
| PEND-M01-019 janela 800×1200 | R$ 891,80 | R$ 25,59 | R$ 45,06 | **R$ 962,45** | ESQ004 + EXC-046 inativo |
| PEND-M01-020 janela ar 410×690 | R$ 520,00 | R$ 25,59 | R$ 42,65 | **R$ 588,24** | EXC-045 inativo |

A Lista-Mãe ESQ004 foi corrigida para **800×1200 mm**, preservando R$ 891,80. O código ERP precisa de conferência documental. **EXC-045 e EXC-046 continuam inativos**: aritmética reconciliada não significa homologação de suas fontes. A base completa M01 permanece em **89 linhas, R$ 25.628,08**, com M.O. total R$ 1.511,79; `vw_elo_m01_bom_controle` ALINHADO. O custo de instalação no módulo não deve reaparecer na composição de confecção.

**Risco de governança:** os três vínculos antigos `lista_mae_id` nas linhas do KIT-MONTAGEM-M01 apontam para registros históricos PEND-M01 de conjunto completo, mas o preço da esquadria isolada é obtido explicitamente da fonte ESQ001/ESQ004/EXC-045. A view declara essa origem, sem assumir equivalência histórica silenciosa. Recalcular os abatimentos da SO 256.26 em etapa separada, sem desconto duplicado.
