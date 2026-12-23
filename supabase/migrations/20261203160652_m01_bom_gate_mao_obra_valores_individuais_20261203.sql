create or replace view public.vw_elo_m01_bom_controle
with (security_invoker = true)
as
with base as (
  select count(*)::integer linhas,
         round(sum(valor_total),2)::numeric(14,2) total,
         count(*) filter(where cod_item is null)::integer linhas_sem_cod_item
  from public.vw_elo_m01_bom_reconciliada
),
expected_mo(cod_item, valor_esperado) as (
  values
    ('MO-EST-CD'::text,152.63::numeric),
    ('MO-EST-ELE',127.94),
    ('MO-EST-MONT',110.33),
    ('MO-EST-PINT',127.94),
    ('MO-EST-SP',827.46),
    ('MO-M01-MONT-FECH',165.49)
),
actual_mo as (
  select v.cod_item,count(*)::integer ocorrencias,
         round(sum(v.valor_total),2)::numeric(14,2) valor_total
  from public.vw_elo_m01_bom_reconciliada v
  join expected_mo e on e.cod_item=v.cod_item
  group by v.cod_item
),
mo as (
  select coalesce(sum(a.ocorrencias),0)::integer mao_obra_linhas,
         coalesce(round(sum(a.valor_total),2),0)::numeric(14,2) mao_obra_total,
         count(a.cod_item)::integer mao_obra_codigos_distintos,
         count(*) filter(where a.cod_item is null)::integer mao_obra_codigos_faltantes,
         count(*) filter(where a.cod_item is not null and a.valor_total<>e.valor_esperado)::integer mao_obra_codigos_valor_divergente
  from expected_mo e
  left join actual_mo a on a.cod_item=e.cod_item
),
dup as (
  select count(*)::integer mao_obra_codigos_duplicados
  from actual_mo where ocorrencias>1
)
select b.linhas,b.total,89::integer linhas_esperadas,26818.15::numeric(14,2) total_esperado,b.linhas_sem_cod_item,
       case when b.linhas=89 and b.total=26818.15 then 'ALINHADO' else 'DIVERGENTE' end::text status,
       mo.mao_obra_linhas,mo.mao_obra_total,6::integer mao_obra_linhas_esperadas,
       1511.79::numeric(14,2) mao_obra_total_esperado,mo.mao_obra_codigos_distintos,dup.mao_obra_codigos_duplicados,
       case when mo.mao_obra_linhas=6 and mo.mao_obra_codigos_distintos=6
                  and dup.mao_obra_codigos_duplicados=0
                  and mo.mao_obra_codigos_faltantes=0
                  and mo.mao_obra_codigos_valor_divergente=0
                  and mo.mao_obra_total=1511.79
            then 'ALINHADO' else 'DIVERGENTE' end::text status_mao_obra,
       mo.mao_obra_codigos_faltantes,
       mo.mao_obra_codigos_valor_divergente
from base b cross join mo cross join dup;

comment on view public.vw_elo_m01_bom_controle is
'Gate do M01 contra a Lista BOM validada. M.O. exige seis códigos exatamente uma vez, total R$1.511,79 e valor individual por código: CD 152,63; ELE 127,94; MONT 110,33; PINT 127,94; SP 827,46; MONT-FECH 165,49. Fonte + BOM não é duplicidade; duplicidade é repetição dentro da BOM consolidada.';
