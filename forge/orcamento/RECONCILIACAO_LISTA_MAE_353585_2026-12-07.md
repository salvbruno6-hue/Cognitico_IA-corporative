# Reconciliação Lista-Mãe 353585 — 2026-12-07

- Escopo: SO 258.26 / GDT-429; atualização de referência de aquisição no Forge, sem alteração arquitetural ou promoção ao Core.
- Produto: ISOTELHA PIR 30MM RAL9003 0,43/0,43; unidade m². Cotação vinculada 825027.1, de 18/05/2026, validade 5 dias, RB-ISOTELHA PIRAP 30MM-RAL9003 0,43/0,43.
- GAP: Lista-Mãe R$ 152,53/m² versus cotação R$ 136,62/m². Cabeçalho e item indicavam tributos não inclusos.
- Decisão expressa do Analista em 07/12/2026: mesma telha, cotação com ICMS e demais encargos inclusos, atualizar Lista-Mãe. Não reaplicar tributos. Frete histórico de R$ 4.075,16 registrado separadamente, sem confirmação de inclusão no preço por m² ou aplicabilidade à SO atual.
- Supabase (autoridade persistente): atualização transacional do único código 353585, de R$ 152,53 para R$ 136,62; item e cabeçalho da proposta com flags de inclusão corrigidas e histórico preservado nas observações. Proposta com único item. Evento de governança 34, RECONCILIACAO_LISTA_MAE_353585, VALIDADO.
- Testes: exatamente um item Lista-Mãe e um item de cotação atualizados; vínculo conferido; BOM M01 antes/depois R$ 25.628,08; leitura independente após operação confirmou R$ 136,62/m² e flags true. Sem mudança de schema, preços históricos de SOs ou liberação comercial.
- Impacto referencial SO 258.26: 60 m²/sala = R$ 8.197,20; 120 m² = R$ 16.394,40; redução R$ 1.909,20 para duas salas. Custo direto parcial revisado por sala R$ 101.750,75; duas salas R$ 203.501,50, antes de frete/pendências/BDI.
- Evolution Gate: correção específica de dado validada por decisão do Analista e leitura pós-atualização; manter origem e rastreabilidade. Cotação histórica vencida; renovar antes de aquisição/liberação comercial. Não presumir frete incluso ou homologação técnica.
