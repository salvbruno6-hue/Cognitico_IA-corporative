do $elo$
declare
  v_bom numeric;
  v_mem bigint;
  v_exc uuid;
  v_pintura_rate numeric := 32.34;
  v_area numeric := 0.4784;
  v_prof_dia numeric := 275.82;
  v_pintura numeric;
  v_desamasso numeric;
  v_total numeric;
begin
  select total into strict v_bom from public.vw_elo_m01_bom_controle;

  if exists(select 1 from public.excedentes where codigo_excedente='EXC-061') then
    raise exception 'EXC-061 já existe; reconciliar';
  end if;
  if exists(select 1 from public.elo_orcamento_memoria where conceito_key='AVARIA_COLUNA_DIREITA_DESAMASSO_PINTURA_R01') then
    raise exception 'Memória já existe; reconciliar';
  end if;

  if not exists(
    select 1 from public.excedentes
    where codigo_excedente='EXC-034' and ativo and custo_total=349.30 and memoria_calculo_id=102
  ) then raise exception 'EXC-034 mudou; reconciliar'; end if;

  if not exists(
    select 1 from public.elo_orcamento_memoria
    where id=102 and conceito_key='PINTURA_PU_ESTRUTURA_MODULAR_20_EXC_034'
      and (memoria_calculo->>'area_base_m2')::numeric=10.8
      and (memoria_calculo->>'custo_m2')::numeric=32.34
  ) then raise exception 'Memória 102 mudou; reconciliar'; end if;

  if not exists(
    select 1 from public.rh_mao_obra_custos
    where ativo and cargo='Profissional' and custo_dia_22=275.82
  ) then raise exception 'Custo diário do profissional mudou; reconciliar'; end if;

  if not exists(
    select 1 from public.lista_mae
    where cod_item='COL02' and ativo and descricao_oficial ilike 'Coluna direita%'
  ) then raise exception 'COL02 não encontrada'; end if;

  v_pintura := round(v_area * v_pintura_rate, 2);
  v_desamasso := round(0.5 * v_prof_dia, 2);
  v_total := v_pintura + v_desamasso;

  if v_pintura<>15.47 or v_desamasso<>137.91 or v_total<>153.38 then
    raise exception 'Falha cálculo: pintura %, desamasso %, total %',v_pintura,v_desamasso,v_total;
  end if;

  insert into public.elo_orcamento_memoria(
    tipo_memoria,aplicacao,necessidade,contexto,cod_item,quantidade,un,
    memoria_calculo,evidencias,resultado,valor_aprendizado,confianca,
    classificacao,conceito_key,titulo_conceito,conceito,tipo_conhecimento,
    decisao_governanca,status_conceito,origem_documento,ultima_evidencia_em
  )
  values(
    'CALCULO',
    'Avaria / reparo de coluna estrutural do módulo',
    'Desamassamento e recomposição de pintura PU da coluna direita danificada',
    'Coluna direita COL02 — chapa 12 galvanizada 2,70 mm. Área de pintura informada pelo Analista: 0,4784 m². Meio dia de um profissional para desamassamento.',
    'COL02',v_area,'m²',
    jsonb_build_object(
      'coluna',jsonb_build_object('cod_item','COL02','lado','direita','espessura_mm',2.7,'comprimento_referencia_m',2.66,'area_pintura_m2',v_area,'area_origem','informada pelo Analista; não recalculada'),
      'pintura',jsonb_build_object('excedente_referencia','EXC-034','memoria_referencia_id',102,'area_base_exc_m2',10.8,'custo_total_exc',349.30,'custo_m2_adotado',v_pintura_rate,'area_aplicada_m2',v_area,'custo',v_pintura,'inclui_materiais_e_mao_obra_de_pintura',true),
      'desamassamento',jsonb_build_object('funcao','Profissional','tempo_dia',0.5,'custo_dia',v_prof_dia,'custo',v_desamasso),
      'total',v_total,
      'regra_dupla_contagem','Não adicionar ajudante ou M.O. adicional de pintura: já incorporada no rateio do EXC-034. Não incluir custo de COL02 porque a coluna será reparada, não substituída.'
    ),
    jsonb_build_object(
      'decisao_analista','14/12/2026 — criar custo de avaria para coluna direita amassada; desamassar e pintar; usar valor por m² do EXC de pintura e 0,5 dia de profissional.',
      'fonte_pintura','EXC-034 / memória 102',
      'fonte_mao_obra','RH/RJ - 23/01/2026',
      'coluna_lista_mae','COL02'
    ),
    'Pintura R$15,47 + desamassamento R$137,91 = custo direto da avaria R$153,38.',
    0,0.95,'CASO','AVARIA_COLUNA_DIREITA_DESAMASSO_PINTURA_R01',
    'Avaria — desamassamento e pintura PU da coluna direita',
    'Para avaria com amassamento reparável da coluna estrutural: utilizar a área efetivamente danificada/pintada e o custo unitário da pintura estrutural compatível; somar mão de obra específica de desamassamento sem duplicar a mão de obra já embutida na pintura.',
    'REGRA_ORCAMENTARIA','MERGED_APPROVED','REFERENCIAL',
    'supabase/migrations/20261214123055_avaria_coluna_desamasso_pintura.sql',now()
  ) returning id into v_mem;

  insert into public.excedentes(
    codigo_excedente,tipo_instalacao,descricao,unidade,
    inclui_mao_obra,origem,observacao,ativo,possui_mao_obra_detalhada,memoria_calculo_id
  )
  values(
    'EXC-061','AVARIA / REPARO',
    'Avaria — desamassamento e pintura PU da coluna direita COL02',
    'UN',true,
    'Decisão do Analista 14/12/2026 + EXC-034/memória 102 + RH/RJ 23/01/2026',
    'Reparo de coluna existente, sem substituição de COL02. Pintura PU rateada em 0,4784 m² pelo custo validado de R$32,34/m² do EXC-034. Meio dia de Profissional exclusivamente para desamassamento. M.O. de pintura já está incluída no rateio do EXC-034 e não deve ser duplicada. Sem BDI/margem.',
    true,true,v_mem
  ) returning id into v_exc;

  insert into public.excedente_itens(
    excedente_id,sequencia,descricao,unidade,quantidade,valor_unitario,
    tipo_componente,observacao,cod_excedente,material,un_medida
  )
  values(
    v_exc,1,'PINTURA PU DA COLUNA — RATEIO DO EXC-034','m²',v_area,v_pintura_rate,
    'COMPOSICAO_EXCEDENTE',
    'Referência EXC-034/memória 102: R$349,30 / 10,80 m² = custo validado R$32,34/m². Inclui materiais e M.O. da pintura.',
    'EXC-061','PINTURA PU W-THANE / SISTEMA EXC-034','m²'
  );

  insert into public.excedente_mao_obra(
    excedente_id,sequencia,funcao,quantidade,tempo,unidade_tempo,valor_unitario,observacao
  )
  values(
    v_exc,1,'Profissional — desamassamento da coluna',1,0.5,'DIA',v_prof_dia,
    'Meio dia definido pelo Analista. Serviço de recuperação do amassamento antes da pintura; não inclui M.O. de pintura, já contida na linha rateada do EXC-034.'
  );

  if (select custo_total from public.excedentes where id=v_exc) is distinct from 153.38 then
    raise exception 'Custo EXC-061 divergente: %',(select custo_total from public.excedentes where id=v_exc);
  end if;

  insert into public.tb_elo_eventos_governanca(
    evento,etapa,componente_orquestrador,componente_membro,status,referencia,detalhes
  )
  values(
    'CADASTRO_AVARIA_COLUNA_DESAMASSO_PINTURA_20261214','EVOLUTION_GATE','ELO','FORGE_BUDGETING',
    'ATUALIZADO','EXC-061',
    jsonb_build_object('memoria_id',v_mem,'coluna','COL02','area_m2',v_area,'pintura_exc','EXC-034','pintura_custo',v_pintura,'profissional_dia',0.5,'mao_obra_desamasso',v_desamasso,'total',v_total,'bom_preservada',v_bom)
  );

  if (select total from public.vw_elo_m01_bom_controle) is distinct from v_bom then
    raise exception 'BOM M01 alterada';
  end if;
end $elo$;