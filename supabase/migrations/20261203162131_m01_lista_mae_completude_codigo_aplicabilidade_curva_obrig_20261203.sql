-- MLT.M01: Lista-Mãe contém os códigos da BOM, preservando a identidade da matéria-prima.
-- Peças fabricadas = cadastro de componente; não são ordens adicionais de compra.
-- Curva ABC não comprovada permanece PENDENTE_ABC; mão de obra = NAO_APLICAVEL.
-- Porta: vínculo existente PEND-M01-028 (PIR) x descrição BOM Salomão é GAP técnico.

update public.kit_itens i
set cod_item=lm.cod_item,
    observacao=concat_ws(' | ',nullif(i.observacao,''),'GAP_DESCRICAO: kit=BOM PORTA SALOMÃO 800X2100MM; lista_mae=PEND-M01-028 PORTA PIR 800X2100MM; equivalência técnica ainda não homologada.')
from public.lista_mae lm,public.kits k
where i.lista_mae_id=lm.id and i.kit_id=k.id and k.codigo='KIT-MONTAGEM-M01'
  and i.ativo and i.cod_item is null and i.descricao_oficial ilike '%PORTA SALOMÃO%';

with b as (
 select v.*, case when v.cod_item='PEND-M01-018' then 'ALIAS_NAO_COMPRAVEL'
                   when v.cod_item like 'MO-%' then 'MAO_DE_OBRA'
                   else 'FABRICADO' end natureza,
        (select lm.cod_item from public.lista_mae lm where lm.ativo and lm.cod_produt=v.cod_produt and v.cod_produt is not null limit 1) cod_materia_prima,
        (select i.curva from public.kit_itens i where i.ativo and i.cod_item=v.cod_item and i.curva is not null order by case when i.curva in ('A','B','C') then 0 else 1 end,i.id limit 1) curva_kit,
        (select i.obrigatoriedade from public.kit_itens i where i.ativo and i.cod_item=v.cod_item and i.obrigatoriedade is not null order by case when i.obrigatoriedade in ('O','P','PADRAO') then 0 else 1 end,i.id limit 1) obrig_kit
 from public.vw_elo_m01_bom_reconciliada v
 where v.cod_item is not null and not exists (select 1 from public.lista_mae lm where lm.cod_item=v.cod_item)
)
insert into public.lista_mae
 (cod_item,cod_produt,descricao_oficial,aplicacao,un,valor_unitario,curva,modelos_aplicaveis,obrigatoriedade,ativo,updated_at)
select b.cod_item,NULL,b.descricao,
       case when b.natureza='ALIAS_NAO_COMPRAVEL'
            then 'ALIAS BOM MLT.M01 de MON005 (COD_PRODUT 3200600295). Mesmo painel físico; NÃO REQUISITAR nem somar duas vezes. Custo unitário BOM referencial por placa; MON005 permanece mestre de compra em m².'
            when b.natureza='MAO_DE_OBRA'
            then 'M.O. do MLT.M01 padrão; composição originada da BOM validada. Não duplicar operação no kit.'
            else concat_ws(' ','Componente FABRICADO da estrutura metálica 20 pés para MLT.M01.',
                         case when b.cod_materia_prima is not null then 'Insumo de origem na Lista-Mãe: '||b.cod_materia_prima||' (COD_PRODUT '||b.cod_produt||'). Não requisitar matéria-prima novamente por esta linha.'
                              else 'Sem código de insumo de origem confirmado; validar apontamento produtivo.' end)
       end,
       b.un,b.valor_unitario,
       case when b.curva_kit in ('A','B','C') then b.curva_kit when b.natureza='MAO_DE_OBRA' then 'NAO_APLICAVEL' else 'PENDENTE_ABC' end,
       'MLT.M01',coalesce(nullif(b.obrig_kit,''),'O'),true,now()
from b on conflict(cod_item) do nothing;

with matched as (
 select lm.id,lm.cod_item,v.grupo,
       (select i.curva from public.kit_itens i join public.kits k on k.id=i.kit_id
        where i.ativo and i.cod_item=lm.cod_item and i.curva in ('A','B','C')
        order by case when (v.grupo='MONTAGEM_FECHAMENTO' and k.codigo='KIT-MONTAGEM-M01')
                       or (v.grupo='ELETRICA' and k.codigo='KIT-M01')
                       or (v.grupo='ESTRUTURA_FABRICACAO' and k.codigo='KIT-ESTRUTURA-MODULAR-PADRAO') then 0 else 1 end,i.id limit 1) curva_kit,
       (select i.obrigatoriedade from public.kit_itens i join public.kits k on k.id=i.kit_id
        where i.ativo and i.cod_item=lm.cod_item and i.obrigatoriedade is not null
        order by case when (v.grupo='MONTAGEM_FECHAMENTO' and k.codigo='KIT-MONTAGEM-M01')
                       or (v.grupo='ELETRICA' and k.codigo='KIT-M01')
                       or (v.grupo='ESTRUTURA_FABRICACAO' and k.codigo='KIT-ESTRUTURA-MODULAR-PADRAO') then 0 else 1 end,i.id limit 1) obrig_kit
 from public.vw_elo_m01_bom_reconciliada v join public.lista_mae lm on lm.ativo and lm.cod_item=v.cod_item
)
update public.lista_mae lm
set curva=coalesce(nullif(lm.curva,''),m.curva_kit,case when lm.cod_item like 'MO-%' then 'NAO_APLICAVEL' else 'PENDENTE_ABC' end),
    obrigatoriedade=coalesce(nullif(lm.obrigatoriedade,''),nullif(m.obrig_kit,''),'O'),
    modelos_aplicaveis=case
      when lm.modelos_aplicaveis is null or btrim(lm.modelos_aplicaveis)='' then 'MLT.M01'
      when lm.modelos_aplicaveis ilike '%M01%' or lower(lm.modelos_aplicaveis) like '%todos%' then lm.modelos_aplicaveis
      else lm.modelos_aplicaveis||' | MLT.M01' end,
    aplicacao=coalesce(nullif(lm.aplicacao,''),'Aplicação na BOM padrão MLT.M01 — '||m.grupo),
    updated_at=now()
from matched m where lm.id=m.id
and (lm.curva is null or btrim(lm.curva)='' or lm.obrigatoriedade is null or btrim(lm.obrigatoriedade)=''
  or lm.modelos_aplicaveis is null or btrim(lm.modelos_aplicaveis)=''
  or (lm.modelos_aplicaveis not ilike '%M01%' and lower(lm.modelos_aplicaveis) not like '%todos%')
  or lm.aplicacao is null or btrim(lm.aplicacao)=''
);

do $$
declare v_total integer;v_correspondente integer;v_sem_campos integer;v_duplicados integer;
begin
 select count(*),count(lm.id),count(*) filter(where lm.curva is null or lm.obrigatoriedade is null or lm.modelos_aplicaveis is null or lm.aplicacao is null)
 into v_total,v_correspondente,v_sem_campos
 from public.vw_elo_m01_bom_reconciliada v left join public.lista_mae lm on lm.cod_item=v.cod_item and lm.ativo;
 select count(*) into v_duplicados from (select cod_item from public.lista_mae where ativo group by cod_item having count(*)>1) d;
 if v_total<>89 or v_correspondente<>89 or v_sem_campos>0 or v_duplicados>0 then
   raise exception 'GAP_LISTA_MAE_M01: BOM %, correspondentes %, metadados incompletos %, duplicados %',v_total,v_correspondente,v_sem_campos,v_duplicados;
 end if;
end $$;
