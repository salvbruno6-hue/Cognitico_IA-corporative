-- Regression test for MLT.M01 labor consolidation gate.
-- Covers valid baseline, missing operation, duplicate code, wrong total,
-- and exchanged per-code values that preserve the aggregate.
begin;

do $$
declare
  r record;
begin
  select * into r from public.vw_elo_m01_bom_controle;
  if r.status_mao_obra <> 'ALINHADO'
     or r.mao_obra_linhas <> 6
     or r.mao_obra_codigos_distintos <> 6
     or r.mao_obra_codigos_duplicados <> 0
     or r.mao_obra_codigos_faltantes <> 0
     or r.mao_obra_codigos_valor_divergente <> 0
     or r.mao_obra_total <> 1511.79 then
    raise exception 'M01_MO_BASELINE_FAILED: %', row_to_json(r);
  end if;
end $$;

create temporary table tmp_m01_mo_gate (
  cod_item text not null,
  valor_total numeric(14,2) not null
) on commit drop;

create or replace function pg_temp.m01_mo_gate_status()
returns text
language sql
as $fn$
with expected_mo(cod_item,valor_esperado) as (
  values
    ('MO-EST-CD'::text,152.63::numeric),
    ('MO-EST-ELE',127.94),
    ('MO-EST-MONT',110.33),
    ('MO-EST-PINT',127.94),
    ('MO-EST-SP',827.46),
    ('MO-M01-MONT-FECH',165.49)
),
actual_mo as (
  select cod_item,count(*)::integer ocorrencias,
         round(sum(valor_total),2)::numeric(14,2) valor_total
  from tmp_m01_mo_gate
  group by cod_item
),
metrics as (
  select
    coalesce(sum(a.ocorrencias),0)::integer linhas,
    coalesce(round(sum(a.valor_total),2),0)::numeric(14,2) total,
    count(a.cod_item)::integer distintos,
    count(*) filter(where a.cod_item is null)::integer faltantes,
    count(*) filter(where a.cod_item is not null and a.valor_total<>e.valor_esperado)::integer valores_divergentes,
    (select count(*) from actual_mo where ocorrencias>1)::integer duplicados
  from expected_mo e
  left join actual_mo a on a.cod_item=e.cod_item
)
select case
  when linhas=6 and total=1511.79 and distintos=6 and faltantes=0
       and valores_divergentes=0 and duplicados=0
  then 'ALINHADO' else 'DIVERGENTE' end
from metrics;
$fn$;

insert into tmp_m01_mo_gate values
 ('MO-EST-CD',152.63),('MO-EST-ELE',127.94),('MO-EST-MONT',110.33),
 ('MO-EST-PINT',127.94),('MO-EST-SP',827.46),('MO-M01-MONT-FECH',165.49);

do $$ begin
  if pg_temp.m01_mo_gate_status() <> 'ALINHADO' then
    raise exception 'M01_MO_SYNTH_BASELINE_SHOULD_ALIGN';
  end if;
end $$;

delete from tmp_m01_mo_gate where cod_item='MO-EST-ELE';
do $$ begin
  if pg_temp.m01_mo_gate_status() <> 'DIVERGENTE' then
    raise exception 'M01_MO_MISSING_CODE_NOT_REJECTED';
  end if;
end $$;

truncate tmp_m01_mo_gate;
insert into tmp_m01_mo_gate values
 ('MO-EST-CD',152.63),('MO-EST-ELE',127.94),('MO-EST-MONT',110.33),
 ('MO-EST-PINT',127.94),('MO-EST-SP',827.46),('MO-M01-MONT-FECH',165.49),
 ('MO-EST-CD',152.63);
do $$ begin
  if pg_temp.m01_mo_gate_status() <> 'DIVERGENTE' then
    raise exception 'M01_MO_DUPLICATE_CODE_NOT_REJECTED';
  end if;
end $$;

truncate tmp_m01_mo_gate;
insert into tmp_m01_mo_gate values
 ('MO-EST-CD',152.63),('MO-EST-ELE',128.94),('MO-EST-MONT',110.33),
 ('MO-EST-PINT',127.94),('MO-EST-SP',827.46),('MO-M01-MONT-FECH',165.49);
do $$ begin
  if pg_temp.m01_mo_gate_status() <> 'DIVERGENTE' then
    raise exception 'M01_MO_WRONG_TOTAL_NOT_REJECTED';
  end if;
end $$;

truncate tmp_m01_mo_gate;
insert into tmp_m01_mo_gate values
 ('MO-EST-CD',827.46),('MO-EST-ELE',127.94),('MO-EST-MONT',110.33),
 ('MO-EST-PINT',127.94),('MO-EST-SP',152.63),('MO-M01-MONT-FECH',165.49);
do $$ begin
  if pg_temp.m01_mo_gate_status() <> 'DIVERGENTE' then
    raise exception 'M01_MO_EXCHANGED_VALUES_NOT_REJECTED';
  end if;
end $$;

rollback;
