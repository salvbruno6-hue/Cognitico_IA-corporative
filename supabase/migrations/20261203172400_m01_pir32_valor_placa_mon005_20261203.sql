-- MLT.M01 32mm PIR: update canonical BOM alias to Lista-Mãe MON005 physical panel.
-- 1.13 * 2.31 = 2.6103 m2; R$144/m2 -> R$375.88/plate. No duplicate MON005.
-- Preserves 89 lines, six labor operations, 40mm MON004 cost and fiscal GAP.
DO $$ BEGIN
 IF (SELECT count(*) FROM public.kit_itens i JOIN public.kits k ON i.kit_id=k.id WHERE k.codigo='KIT-MONTAGEM-M01' AND i.ativo AND i.cod_item='PEND-M01-018' AND i.quantidade=5 AND i.valor_unitario=372.93 AND i.valor_total=1864.65)<>1
  THEN RAISE EXCEPTION 'GAP_PIR32_CANONICAL_KIT_BEFORE_UPDATE'; END IF;
 IF (SELECT count(*) FROM public.lista_mae WHERE cod_item='MON005' AND ativo AND un='m²' AND valor_unitario=144.00 AND cod_produt='3200600295')<>1
  THEN RAISE EXCEPTION 'GAP_PIR32_LISTA_MAE_MON005'; END IF;
 IF (SELECT count(*) FROM public.lista_mae WHERE cod_item='PEND-M01-018' AND ativo AND cod_produt IS NULL AND aplicacao ILIKE '%MON005%' AND valor_unitario=372.93)<>1
  THEN RAISE EXCEPTION 'GAP_PIR32_BOM_ALIAS'; END IF;
 IF (SELECT total FROM public.vw_elo_m01_bom_controle)<>26852.59 THEN RAISE EXCEPTION 'GAP_M01_PRIOR_BOM'; END IF;
END $$;
UPDATE public.kit_itens i SET valor_unitario=375.88,valor_total=1879.40,
observacao=concat_ws(' | ',nullif(i.observacao,''),'REV 2026-12-03 PIR32: MON005 Lista-Mãe 144.00/m² x (1.13m x 2.31m = 2.6103m²) = R$375.88/placa. Alias PEND-M01-018 não comprável; não adicionar MON005 à BOM.')
FROM public.kits k WHERE k.id=i.kit_id AND k.codigo='KIT-MONTAGEM-M01' AND i.ativo AND i.cod_item='PEND-M01-018' AND i.valor_unitario=372.93;
UPDATE public.lista_mae SET valor_unitario=375.88,updated_at=now()
WHERE cod_item='PEND-M01-018' AND ativo AND cod_produt IS NULL AND valor_unitario=372.93;
UPDATE public.modelos SET valor_total=26867.34,updated_at=now()
WHERE codigo='M01' AND ativo AND valor_total=26852.59;
DO $$ DECLARE v text; BEGIN
 v:=pg_get_viewdef('public.vw_elo_m01_bom_controle'::regclass,true);
 IF (length(v)-length(replace(v,'26852.59','')))<>16 THEN RAISE EXCEPTION 'GAP_M01_GATE_PRIOR_TOTAL'; END IF;
 EXECUTE 'CREATE OR REPLACE VIEW public.vw_elo_m01_bom_controle AS '||replace(v,'26852.59','26867.34');
END $$;
UPDATE public.elo_orcamentos SET contexto=jsonb_set(
 jsonb_set(
  jsonb_set(contexto,'{reconciliacao_m01_bom}',
   coalesce(contexto->'reconciliacao_m01_bom','{}'::jsonb)||
   jsonb_build_object('total_bom',26867.34,'subtotal_bom_so',80602.02,
     'fonte_preco_pir32','MON005 Lista-Mãe R$144/m² × 1,13 × 2,31 m = R$375,88/placa, alias PEND-M01-018',
     'gap_mon005_tributos','SEM_COMPROVACAO'),true),
  '{subtotal_base_m01_referencia}',to_jsonb(80602.02::numeric),true),
 '{acoplamento_m01_paredes}',coalesce(contexto->'acoplamento_m01_paredes','{}'::jsonb)||
 jsonb_build_object('custo_base_3_modulos',80602.02,'custo_parcial_pos_abatimento',70772.82),true),updated_at=now()
WHERE orcamento_id='SO 256.26';
UPDATE public.elo_orcamentos SET contexto=jsonb_set(contexto,'{acoplamento_m01_resumo_abates}',
coalesce(contexto->'acoplamento_m01_resumo_abates','{}'::jsonb)||
 jsonb_build_object('base_3_modulos',80602.02,'subtotal_parcial_pos_abates',59888.50,
   'subtotal_cenario_abatimento_bom_janelas_completas',59888.50,
   'subtotal_condicionado_identificacao_4o_kit',59888.50,
   'subtotal_com_3_kits_ac_e_6_janelas_bom',60408.50,
   'observacao','Cenário R$59.888,50 com PIR40 MON004 R$491,46 e PIR32 PEND-M01-018 R$375,88, 6 janelas padrão pelo custo total BOM, quatro kits AC a R$520 e kit porta a R$850; quarto kit AC e composição só alumínio das seis janelas pendentes. Impostos/frete sem confirmação.'),true),updated_at=now()
WHERE orcamento_id='SO 256.26';
DO $$ BEGIN
 IF (SELECT linhas FROM public.vw_elo_m01_bom_controle)<>89 OR
 (SELECT total FROM public.vw_elo_m01_bom_controle)<>26867.34 OR
 (SELECT status FROM public.vw_elo_m01_bom_controle)<>'ALINHADO' OR
 (SELECT mao_obra_total FROM public.vw_elo_m01_bom_controle)<>1511.79 OR
 (SELECT status_mao_obra FROM public.vw_elo_m01_bom_controle)<>'ALINHADO'
 THEN RAISE EXCEPTION 'GAP_PIR32_BOM_GATE'; END IF;
END $$;
