-- MLT.M01 — Lista BOM completa deve corresponder a Lista-Mãe sem duplicar compras.
-- Read-only; exception = regressão. Execute após as migrations M01.
begin;
do $$
declare
  n_bom int;
  n_correspondentes int;
  n_sem_metadados int;
  n_curva_invalida int;
  n_cod_duplicado int;
  n_produto_duplicado int;
  n_fabricados_errados int;
  n_alias_errado int;
  n_porta_errada int;
  valor numeric;
begin
  select count(*),count(lm.id),
    count(*) filter(where lm.curva is null or lm.obrigatoriedade is null or lm.modelos_aplicaveis is null or lm.aplicacao is null),
    count(*) filter(where lm.curva not in ('A','B','C','PENDENTE_ABC','NAO_APLICAVEL')),
    round(sum(v.valor_total),2)
  into n_bom,n_correspondentes,n_sem_metadados,n_curva_invalida,valor
  from public.vw_elo_m01_bom_reconciliada v
  left join public.lista_mae lm on lm.cod_item=v.cod_item and lm.ativo;

  select count(*) into n_cod_duplicado from (
    select cod_item from public.lista_mae where ativo group by cod_item having count(*)>1
  ) x;
  select count(*) into n_produto_duplicado from (
    select cod_produt from public.lista_mae where ativo and cod_produt is not null
    group by cod_produt having count(*)>1
  ) x;
  select count(*) into n_fabricados_errados
  from public.vw_elo_m01_bom_reconciliada v
  join public.lista_mae lm on lm.cod_item=v.cod_item and lm.ativo
  where v.fonte_origem='estrutura_metalica_20_componentes'
    and (lm.cod_produt is not null or lm.aplicacao not ilike '%FABRICADO%');
  select count(*) into n_alias_errado
  from public.lista_mae lm
  where lm.cod_item='PEND-M01-018' and
   (lm.cod_produt is not null or lm.aplicacao not ilike '%MON005%');
  if (select count(*) from public.lista_mae where cod_item='PEND-M01-018' and ativo) <> 1 then
    raise exception 'GAP_M01_ALIAS_PIR32_AUSENTE';
  end if;
  select count(*) into n_porta_errada
  from public.vw_elo_m01_bom_reconciliada v
  where v.descricao ilike '%PORTA SALOM%' and v.cod_item is distinct from 'PEND-M01-028';

  if n_bom<>89 or n_correspondentes<>89 or n_sem_metadados<>0 or n_curva_invalida<>0
     or n_cod_duplicado<>0 or n_produto_duplicado<>0
     or n_fabricados_errados<>0 or n_alias_errado<>0 or n_porta_errada<>0
     or valor<>26852.59 then
    raise exception 'GAP_M01_LISTA_MAE: BOM %, vinculados %, sem meta %, curva invalida %, cod dup %, prod dup %, fabricados %, alias %, porta %, total %',
      n_bom,n_correspondentes,n_sem_metadados,n_curva_invalida,n_cod_duplicado,
      n_produto_duplicado,n_fabricados_errados,n_alias_errado,n_porta_errada,valor;
  end if;
  if (select status_mao_obra from public.vw_elo_m01_bom_controle)<>'ALINHADO' then
    raise exception 'GAP_M01_MAO_OBRA';
  end if;
end $$;
rollback;
