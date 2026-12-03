create or replace view public.vw_elo_m01_bom_controle
with (security_invoker = true)
as
with base as (
  select count(*)::integer linhas,
         round(sum(valor_total),2)::numeric(14,2) total,
         count(*) filter(where cod_item is null)::integer linhas_sem_cod_item
  from public.vw_elo_m01_bom_reconciliada
),
mo as (
  select count(*)::integer mao_obra_linhas,
         round(sum(valor_total),2)::numeric(14,2) mao_obra_total,
         count(distinct cod_item)::integer mao_obra_codigos_distintos
  from public.vw_elo_m01_bom_reconciliada
  where cod_item in ('MO-EST-CD','MO-EST-ELE','MO-EST-MONT','MO-EST-PINT','MO-EST-SP','MO-M01-MONT-FECH')
),
dup as (
  select count(*)::integer mao_obra_codigos_duplicados
  from (
    select cod_item
    from public.vw_elo_m01_bom_reconciliada
    where cod_item in ('MO-EST-CD','MO-EST-ELE','MO-EST-MONT','MO-EST-PINT','MO-EST-SP','MO-M01-MONT-FECH')
    group by cod_item having count(*)>1
  ) d
)
select b.linhas,b.total,89::integer linhas_esperadas,26818.15::numeric(14,2) total_esperado,b.linhas_sem_cod_item,
       case when b.linhas=89 and b.total=26818.15 then 'ALINHADO' else 'DIVERGENTE' end::text status,
       mo.mao_obra_linhas,mo.mao_obra_total,6::integer mao_obra_linhas_esperadas,
       1511.79::numeric(14,2) mao_obra_total_esperado,mo.mao_obra_codigos_distintos,dup.mao_obra_codigos_duplicados,
       case when mo.mao_obra_linhas=6 and mo.mao_obra_codigos_distintos=6
                  and dup.mao_obra_codigos_duplicados=0 and mo.mao_obra_total=1511.79
            then 'ALINHADO' else 'DIVERGENTE' end::text status_mao_obra
from base b cross join mo cross join dup;

comment on view public.vw_elo_m01_bom_controle is
'Gate do M01 contra a Lista BOM validada. Exige 89 linhas/R$26.818,15 e, para M.O., exatamente 6 códigos sem duplicidade e total R$1.511,79. Repetição entre tabela-fonte e BOM não é duplicidade; duplicidade é ocorrência repetida dentro da BOM consolidada.';
