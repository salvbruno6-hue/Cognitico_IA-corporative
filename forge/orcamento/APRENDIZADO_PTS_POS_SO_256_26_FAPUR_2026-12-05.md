# ELO — Aprendizado da PTS pós-SO 256.26 — FAPUR — 05/12/2026

**Natureza:** experiência específica de orçamento/PTS no **Forge**, observada; **não é promoção automática para Core, atualização da Lista-Mãe ou liberação da SO**.

**Fonte primária examinada:** `PTS_POS_SO_256_26_FAPUR_REV02.docx`, Revisão de trabalho 02, 05/12/2026; TR 6507/2026 citado no documento; composições da SO no Supabase. **Estado da SO:** `EM_ANALISE`.

## Diagnóstico → evidências → aprendizagens

| Tema | Evidência e aprendizado | Limite/GAP |
|---|---|---|
| Identidade dimensional | 3 módulos de 2,44 × 6 m = **43,92 m² nominais**. Corrigir descrições de 54 m² quando a largura real for 2,44 m | Validar dimensões físicas, implantação e altura |
| TR x solução oferecida | Três M01 acoplados e quatro janelas 1.500 × 1.200 mm, uma unidade Split 24.000 BTU, dois Lock Boxes | PIR 40/32 mm é alternativa ao EPS/forro da TR, não conformidade automática |
| Portas | A linha de R$ 850 representa **kit/base de esquadria**, e não duas portas acabadas com vão livre comprovado de 1 m | Detalhar quantidade, material, ferragens e portas já incluídas na BOM |
| BOM x kits | **R$ 25.628,08/M01**, 89 linhas na BOM reconciliada; kit montagem é subtotal, não custo completo somável ao KIT-M01 legado | Não duplicar painéis, esquadrias ou serviços |
| Adequação QDF | 3 × R$ 228,13 = **R$ 684,39**; memória com ELE070 e ELE068, e verba provisória de conexões | DR bipolar e DPS sujeitos ao projeto para rede 127/220 V |
| Interligação 25 m | 3 fases + neutro + PE, cinco singelos 6 mm², 125 m lineares e acessórios = **R$ 891,12** | Arranjo em mensageiro não homologado; PP 5×6 sem cotação; proteção, queda, ramais e cabos por projeto |
| Materiais da SO | A PTS Rev.02 soma **R$ 13.786,94** após corrigir 5 × R$ 34,54 para R$ 172,70 | Não constitui preço global e não valida preços de mercado |
| Serviços e entrega | Duas interfaces entre 3 módulos, montagem e mão de obra | Segregar junções, instalações, acabamento, testes, transporte e Licitação |
| Fronteira comercial | BOM padrão, custo modular após abatimento e preço final **não são valores intercambiáveis** | Abatimentos precisam memória comprovada; SO continua EM_ANALISE |

## Experiência registrada

Supabase `public.elo_aprendizado_experiencias`:
- **id:** `478beb40-4132-4005-a782-98cfb456c6a7`
- **origem_referencia:** `SO 256.26 — FAPUR — PTS_POS_SO_256_26_FAPUR_REV02.docx — 2026-12-05`
- **status_validacao:** `OBSERVADA`; confiança 0,78; escopo Forge/orçamento, não Core.
- A checagem prévia encontrou experiência existente sobre inferência x documentação (`a7173d4c-e479-40ca-99da-198180bb1254`), a qual permanece preservada; a presente complementa sem substituir.

## Testes e Evolution Gate

- Teste factual: `3 × 2,44 × 6 = 43,92`; `3 × 228,13 = 684,39`; `125 × 5,91 + 27 + 2,20 + 33,42 + 89,75 = 891,12`.
- Validações: custo canônico do modelo M01 = R$ 25.628,08; composição elétrica e material adicional **não homologados**; PTS Rev.02 e SO `EM_ANALISE`.
- **Gate: aprendizado OBSERVADO / permanência em Forge**. Para generalização futura, requer outras SOs comparáveis, revisão técnica, teste de não duplicação, governança e aprovação explícita.
- A fonte documental PTS é um arquivo da conversa, não migração SQL nem preço mestre. Memórias e decisões mantêm origem verificável.

**Referências de governança correlatas:** GitHub PR #1285 (BOM/Kit), #1287 (QDF), #1288 (interligação). Não altera preços da Lista-Mãe ou o preço de venda da SO.
