-- MLT.M01 — reconciliação da Lista BOM validada pelo Analista em 2026-12-03.
-- Autoridade de custo do M01 padrão: 89 linhas / R$ 26.818,15.
-- Fontes especializadas alimentam o read-model; não podem competir com a BOM nem ser somadas em duplicidade.
-- A estrutura modular 20 pés permanece composição/variação estrutural sem paredes e esquadrias.

with src(item,valor_pecas) as (values
('CNUC01',22.72::numeric),('CNUC02',11.36),('CNUC03',16.68),('CNUC05',17.92),('CNUC06',8.96),
('COL01',441.28),('COL02',441.28),('LGIF0244',202.48),('LGIL06',597.30),('PRTF02',68.24),
('PRZ02',70.54),('RFLI01',381.76),('SPT01',13.60),('TRV01',399.68)
)
update public.estrutura_metalica_20_componentes e
set valor_pecas=s.valor_pecas, updated_at=now(),
    fonte_associacao=case
      when coalesce(e.fonte_associacao,'') like '%ALINHADO_LISTA_BOM_M01_2026-12-03%' then e.fonte_associacao
      else concat_ws(' | ',nullif(e.fonte_associacao,''),'ALINHADO_LISTA_BOM_M01_2026-12-03') end
from src s where e.item=s.item and e.ativo;

with src(cod_item,quantidade,qtd_uni,valor_unitario,valor_total) as (values
('EMP13',1::numeric,1::numeric,0.17::numeric,0.17::numeric),
('EMP24',1,1,45.37,45.37),('EMP28',30,30,0.23,6.90),
('MO001',1,1,167.65,167.65),('MO002',5,5,21.00,105.00),('MO003',1,1,18.87,18.87),('PIN024',2,2,15.00,30.00)
)
update public.kit_itens i
set quantidade=s.quantidade,qtd_uni=s.qtd_uni,valor_unitario=s.valor_unitario,valor_total=s.valor_total,
    fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03',
    observacao=case when coalesce(i.observacao,'') like '%não constitui BOM completa%' then i.observacao
      else concat_ws(' | ',nullif(i.observacao,''),'Fonte estrutural derivada; não constitui BOM completa e não deve ser somada novamente ao M01.') end
from src s, public.kits k
where i.kit_id=k.id and k.codigo='KIT-ESTRUTURA-MODULAR-PADRAO' and i.ativo and i.cod_item=s.cod_item;

update public.kit_itens i set valor_total=120.36,fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03'
from public.kits k where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item='ACT02';

update public.kit_itens i set quantidade=1,qtd_uni=1,valor_unitario=48.70,valor_total=48.70,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03'
from public.kits k where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item='ACT01';

update public.kit_itens i set quantidade=1,qtd_uni=1,valor_unitario=14.43,valor_total=14.43,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03',
observacao='Quantidade/custo do M01 padrão conforme Lista BOM validada; não reutilizar rateio antigo de 3 kg.'
from public.kits k where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item='EMP11';

update public.kit_itens i set cod_item='PEND-M01-018',cod_produt='3200600295',
descricao_oficial='PAINEL PIR 32 MM',un='UN',quantidade=5,qtd_uni=5,valor_unitario=372.93,valor_total=1864.65,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03',
observacao='Alias BOM PEND-M01-018; lista_mae_id preserva vínculo físico com MON005. Não somar MON005 novamente.'
from public.kits k
where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item in ('MON005','PEND-M01-018');

update public.kit_itens i set valor_unitario=114.02,valor_total=1669.25,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03'
from public.kits k where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item='EMP31';

with lm as (
 select id from public.lista_mae where ativo and cod_item='EMP22' order by updated_at desc nulls last,created_at desc nulls last limit 1
)
update public.kit_itens i set lista_mae_id=lm.id,cod_item='EMP22',cod_produt='2400300020',
descricao_oficial='TINTA PU W-THANE PDA 514 3,6 L',un='un',quantidade=1,qtd_uni=1,valor_unitario=273.72,valor_total=273.72,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03',
observacao='BOM M01 padrão requer EMP22; referência PIN050 anterior permanece somente em outros contextos.'
from public.kits k,lm
where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item in ('PIN050','EMP22');

with lm as (
 select id from public.lista_mae where ativo and cod_item='EMP30' order by updated_at desc nulls last,created_at desc nulls last limit 1
)
update public.kit_itens i set lista_mae_id=lm.id,cod_item='EMP30',cod_produt='2500200194',
descricao_oficial='SISTEMA DE DRENAGEM PLUVIAL Ø50 MM',un='m',quantidade=12,qtd_uni=12,valor_unitario=7.94,valor_total=95.28,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03',
observacao='BOM M01 padrão define EMP30 12 m; HID002 anterior não compõe o M01 padrão.'
from public.kits k,lm
where i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01' and i.ativo and i.cod_item in ('HID002','EMP30');

update public.kit_itens i set valor_unitario=1.68,valor_total=1.68,
fonte='LISTA BOM MLT.M01 validada pelo Analista em 2026-12-03'
from public.kits k where i.kit_id=k.id and k.codigo='KIT-M01' and i.ativo and i.cod_item='ELE122';

update public.kits
set descricao=case when coalesce(descricao,'') like '%Não é BOM completa%' then descricao
 else concat_ws(' ',nullif(descricao,''),'Agregador legado/operacional do M01. Não é BOM completa e não deve ser somado ao KIT-MONTAGEM-M01; a reconciliação integral usa public.vw_elo_m01_bom_reconciliada.') end,
 updated_at=now()
where codigo='KIT-M01';

update public.kits
set descricao='Fonte de montagem e fechamento do M01 padrão. Subconjunto da Lista BOM; não constitui custo completo do modelo isoladamente.',
 updated_at=now()
where codigo='KIT-MONTAGEM-M01';

update public.modelos set valor_total=26818.15,updated_at=now() where codigo='M01' and ativo;

create or replace view public.vw_elo_m01_bom_reconciliada
with (security_invoker = true)
as
with estrutura_pecas as (
 select 1::integer grupo_ordem,row_number() over(order by e.item)::integer ordem_grupo,
 'ESTRUTURA_FABRICACAO'::text grupo,'estrutura_metalica_20_componentes'::text fonte_origem,
 e.item::text cod_item,e.cod_produt::text cod_produt,e.descricao::text descricao,'UN'::text un,
 e.quantidade::numeric quantidade,e.valor_unitario_peca::numeric valor_unitario,e.valor_pecas::numeric valor_total
 from public.estrutura_metalica_20_componentes e
 where e.ativo and e.item in ('CNU01','CNUC01','CNUC02','CNUC03','CNUC04','CNUC05','CNUC06','COL01','COL02',
 'LGIF0244','LGIL06','LGSF244','LGSL06','PRTF02','PRTH01','PRTL01','PRZ01','PRZ02','RFLI01','RFLI02','SPT01','TRV01')
), estrutura_insumos as (
 select 1::integer,(100+row_number() over(order by i.cod_item))::integer,'ESTRUTURA_FABRICACAO'::text,
 'KIT-ESTRUTURA-MODULAR-PADRAO'::text,i.cod_item::text,i.cod_produt::text,i.descricao_oficial::text,i.un::text,
 i.quantidade::numeric,i.valor_unitario::numeric,i.valor_total::numeric
 from public.kit_itens i join public.kits k on k.id=i.kit_id
 where k.codigo='KIT-ESTRUTURA-MODULAR-PADRAO' and i.ativo
 and i.cod_item in ('EMP13','EMP24','EMP28','MO001','MO002','MO003','PIN024')
), estrutura_mo_lista as (
 select 1::integer,(200+row_number() over(order by lm.cod_item))::integer,'ESTRUTURA_FABRICACAO'::text,
 'lista_mae'::text,lm.cod_item::text,lm.cod_produt::text,lm.descricao_oficial::text,lm.un::text,
 1::numeric,lm.valor_unitario::numeric,lm.valor_unitario::numeric
 from public.lista_mae lm where lm.ativo and lm.cod_item in ('MO-EST-CD','MO-EST-PINT','MO-EST-SP')
), estrutura_montagem as (
 select 1::integer,250::integer,'ESTRUTURA_FABRICACAO'::text,
 'vw_custo_mao_obra_montagem_estrutura_modular_20'::text,'MO-EST-MONT'::text,null::text,
 'M.O. montagem da estrutura metálica'::text,'VB'::text,1::numeric,
 v.custo_mao_obra_por_estrutura::numeric,v.custo_mao_obra_por_estrutura::numeric
 from public.vw_custo_mao_obra_montagem_estrutura_modular_20 v where v.ativo
), estrutura_perda as (
 select 1::integer,260::integer,'ESTRUTURA_FABRICACAO'::text,'KIT-M01/PERDA-EST-MET'::text,
 i.cod_item::text,i.cod_produt::text,i.descricao_oficial::text,i.un::text,
 i.quantidade::numeric,i.valor_unitario::numeric,i.valor_total::numeric
 from public.kit_itens i join public.kits k on k.id=i.kit_id
 where k.codigo='KIT-M01' and i.ativo and i.cod_item='PERDA-EST-MET'
), montagem as (
 select 2::integer,"Ord."::integer,'MONTAGEM_FECHAMENTO'::text,'KIT-MONTAGEM-M01'::text,
 "Item"::text,"Cód. produto"::text,"Descrição"::text,"Un."::text,"Qtd."::numeric,"V. unit."::numeric,v_total::numeric
 from public.vw_kit_montagem_m01_completo
), eletrica_materiais as (
 select 3::integer,v.ordem::integer,'ELETRICA'::text,'vw_kit_eletrico_m01_completo'::text,
 v.cod_item::text,coalesce(v.cod_produto_lista_mae,v.cod_produto_kit)::text,
 coalesce(v.descricao_lista_mae,v.descricao_kit)::text,v.un::text,
 v.quantidade::numeric,v.valor_unitario::numeric,v.valor_total::numeric
 from public.vw_kit_eletrico_m01_completo v
), eletrica_mo as (
 select 3::integer,999::integer,'ELETRICA'::text,'vw_custo_mao_obra_kit_eletrico_m01'::text,
 'MO-EST-ELE'::text,null::text,'M.O. instalações elétrica modular'::text,'VB'::text,1::numeric,
 v.custo_por_modulo::numeric,v.custo_por_modulo::numeric
 from public.vw_custo_mao_obra_kit_eletrico_m01 v where v.ativo
)
select * from estrutura_pecas
union all select * from estrutura_insumos
union all select * from estrutura_mo_lista
union all select * from estrutura_montagem
union all select * from estrutura_perda
union all select * from montagem
union all select * from eletrica_materiais
union all select * from eletrica_mo;

comment on view public.vw_elo_m01_bom_reconciliada is
'Read-model reconciliado do MLT.M01 padrão. Autoridade de conteúdo/custo: Lista BOM validada pelo Analista em 2026-12-03 (89 linhas; R$ 26.818,15). Consolida fontes existentes sem duplicá-las. Estrutura modular 20 pés permanece variação estrutural e não substitui esta composição. Não transforma peças fabricadas em itens de compra.';

create or replace view public.vw_elo_m01_bom_controle
with (security_invoker = true)
as
with a as (
 select count(*)::integer linhas,round(sum(valor_total),2)::numeric(14,2) total,
 count(*) filter(where cod_item is null)::integer linhas_sem_cod_item
 from public.vw_elo_m01_bom_reconciliada
)
select a.linhas,a.total,89::integer linhas_esperadas,26818.15::numeric(14,2) total_esperado,a.linhas_sem_cod_item,
 case when a.linhas=89 and a.total=26818.15 then 'ALINHADO' else 'DIVERGENTE' end::text status
from a;

comment on view public.vw_elo_m01_bom_controle is
'Gate de reconciliação do M01 padrão contra a Lista BOM validada pelo Analista. Não é fonte de preço; apenas verifica contagem e total do read-model.';
