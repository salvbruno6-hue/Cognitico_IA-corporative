# SO 256.26 — Interligação elétrica de 25 metros — memória preliminar

Data: 05/12/2026. Origem: revisão do Analista da tabela da SO 246.26 adaptada à SO 256.26.

## Premissas

Alimentador comum 127/220 V trifásico dos 3 módulos M01; orçamento preliminar 3F+N+PE, 25 m de percurso e cinco condutores singelos 750 V de cobre 6 mm² (125 metros lineares). A Lista-Mãe não tem preço homologado de cabo PP multipolar 5×6 mm², preferencial se adequado ao método de instalação. Não usar preço de cabo singelo como preço do PP. A bitola e o método não estão homologados por engenheiro.

| Material | Un. | Qtd. | Preço unitário (R$) | Total (R$) | Referência |
|---|---|---:|---:|---:|---|
| Cobre 6 mm² preto, fases | m | 75 | 5,91 | 443,25 | ELE059 Lista-Mãe |
| Cobre 6 mm² azul, neutro | m | 25 | 5,91 | 147,75 | ELE058 Lista-Mãe |
| Cobre 6 mm² verde, PE | m | 25 | 5,91 | 147,75 | ELE060 Lista-Mãe |
| Eletroduto galvanizado 3/4 pol | m | 6 | 4,50 | 27,00 | Memória anterior, proteção parcial |
| Terminais 4–6 mm² | un | 10 | 0,22 | 2,20 | Estimativa mínima 2 pontas×5 condutores; sem ramais |
| Esticador 3/8 pol | un | 2 | 16,71 | 33,42 | Memória anterior |
| Cabo aço 1/8 pol (mensageiro) | m | 25 | 3,59 | 89,75 | Memória anterior |
| **Total estimado de materiais** | | | | **891,12** | |

**Comparação comercial:** linha anterior interligação externa R$ 533,07, substituída nesta simulação por R$ 891,12; **delta +R$ 358,05**. Os valores antigos tinham arredondamentos inconsistentes (75×5,09=381,75; 25×3,59=89,75). Não somar novo subtotal ao anterior. Não altera preço global comercial sem conciliação da planilha.

**GAP técnico:** cabos singelos **não podem ser dispostos soltos em trecho aéreo sobre mensageiro**. Definir método, canalização ou cabo multipolar apropriado para instalação externa, proteção mecânica e ambiente, derivação aos três QDFs, terminais adicionais, comprimentos de derivação e reservas; confirmar ampacidade, distribuição de carga (inclusive 220 V entre fases), proteção, curto-circuito e queda de tensão conforme projeto/NBR 5410. Eletroduto de 6 metros não cobre todo percurso. Cabo PP 5×6 mm² permanece em cotação. Todos os acessórios são referências, não homologação de execução.

**Persistência:** `public.elo_orcamentos.contexto.revisoes_so25626.interligacao_eletrica_25m_20261205`. Fronteira ELO: decisão específica de SO no Forge; não altera catálogo genérico Lista-Mãe nem BOM padrão M01.
