do $elo$
declare v_bom numeric; v_id bigint; v_mat numeric; v_mo numeric; v_exc numeric;
begin
 select total into strict v_bom from public.vw_elo_m01_bom_controle;
 select id into strict v_id from public.elo_orcamento_memoria where conceito_key='LEITURA_PLANTA_PERCURSO_CABOS_M01_R01';
 select e.custo_total,
        coalesce((select sum(i.valor_total) from public.excedente_itens i where i.excedente_id=e.id),0),
        coalesce((select sum(m.valor_parcial) from public.excedente_mao_obra m where m.excedente_id=e.id),0)
 into strict v_exc,v_mat,v_mo from public.excedentes e where e.codigo_excedente='EXC-011';
 if v_exc<>95.65 or v_mat<>42.98 or v_mo<>51.17 then raise exception 'EXC-011 mudou: %, %, %',v_exc,v_mat,v_mo; end if;
 update public.elo_orcamento_memoria
 set memoria_calculo = memoria_calculo || jsonb_build_object(
   'evolucao_r02',jsonb_build_object(
     'data','2026-12-09',
     'regra','EXC unitário é referência de composição e produtividade; multiplicação direta só quando o escopo se repete integralmente.',
     'parcelas',jsonb_build_object(
       'por_ponto',jsonb_build_array('tomada','caixa','espelho'),
       'por_circuito',jsonb_build_array('disjuntor/proteção'),
       'por_metragem',jsonb_build_array('cabos','dutopop/canaleta'),
       'mao_obra','usar produtividade do EXC e ajustar ao escopo',
       'compartilhados','lançar uma vez e evitar dupla contagem'
     ),
     'caso_teste',jsonb_build_object(
       'exc','EXC-011','valor_unitario',95.65,'quantidade',3,'multiplicacao_direta',286.95,
       'orcamento_analitico',363.25,'diferenca',76.30,'subestimacao_pct',21.00,
       'cabos_exc_x3_m',11.70,'cabos_analitico_m',38.61,'dutopop_exc_x3_m',6,'dutopop_analitico_m',4,
       'disjuntor_exc_x3',0,'disjuntor_analitico',1
     ),
     'gap_exc011',jsonb_build_object(
       'valor_cadastrado',v_exc,'materiais_detalhados',v_mat,'mao_obra_detalhada',v_mo,
       'soma_detalhada',round(v_mat+v_mo,2),'diferenca',round(v_exc-(v_mat+v_mo),2),
       'memoria_45_material',44.48,'status','RECONCILIAR antes de tratar como composição fechada canônica'
     ),
     'formula','fixos_por_circuito + soma(por_ponto) + soma(metragem*custo_unitario) + mao_obra_ajustada - compartilhados_duplicados',
     'limite','Forge/LEARNING_CANDIDATE; não promover ao Core sem recorrência, validação e Evolution Gate'
   )
 ),
 conceito='Quantificar segmentos físicos em planta e elevação; usar EXCs existentes como referência decomponível; multiplicar diretamente apenas quando o escopo unitário se repetir integralmente; recalcular parcelas por circuito, ponto e metragem e evitar dupla contagem.',
 origem_documento='forge/orcamento/LEITURA_PLANTA_QUANTIFICACAO_CABOS_M01_2026-12-08.md',
 ultima_evidencia_em=now()
 where id=v_id;
 insert into public.tb_elo_eventos_governanca(evento,etapa,componente_orquestrador,componente_membro,status,referencia,detalhes)
 select 'EVOLUCAO_METODO_HIBRIDO_EXC_TOMADAS_20261209','VALIDACAO','ELO','FORGE_BUDGETING','CANDIDATO','LEITURA_PLANTA_PERCURSO_CABOS_M01_R01',
 jsonb_build_object('memoria_id',v_id,'exc_referencia','EXC-011','multiplicacao_direta',286.95,'analitico',363.25,'gap_exc011',1.50,'bom_preservada',v_bom,'promocao_core',false)
 where not exists(select 1 from public.tb_elo_eventos_governanca where evento='EVOLUCAO_METODO_HIBRIDO_EXC_TOMADAS_20261209');
 if (select total from public.vw_elo_m01_bom_controle) is distinct from v_bom then raise exception 'BOM alterada'; end if;
end $elo$;