-- MLT.M01 canonical BOM — MON004 price update (analyst decision 2026-12-03).
-- SOURCE: Lista-Mãe MON004 R$164.12/m², panel 1130×2650mm = 2.9945m².
-- Unit price R$491.46/plate; 14 plates R$6,880.44. No tax/freight assumption.
-- Preserve the other 88 BOM rows and six labor operations.
DO $$ BEGIN
 IF (SELECT count(*) FROM public.kit_itens i JOIN public.kits k ON i.kit_id=k.id
   WHERE k.codigo='KIT-MONTAGEM-M01' AND i.ativo AND i.cod_item='MON004'
     AND i.quantidade=14 AND i.valor_unitario=489.00 AND i.valor_total=6846.00)<>1
 THEN RAISE EXCEPTION 'GAP_MON004_SOURCE'; END IF;
 IF (SELECT count(*) FROM public.lista_mae WHERE cod_item='MON004' AND ativo
     AND un='m²' AND valor_unitario=164.12)<>1
 THEN RAISE EXCEPTION 'GAP_MON004_LISTA_MAE'; END IF;
END $$;
UPDATE public.kit_itens i SET valor_unitario=491.46,valor_total=6880.44,
 observacao=concat_ws(' | ',nullif(i.observacao,''),
 'REV 2026-12-03: 1.13m x 2.65m = 2.9945m² x R$164.12/m² da Lista-Mãe MON004 = R$491.46 por placa; 14 placas R$6880.44; tributos/frete sem prova documental.')
FROM public.kits k WHERE i.kit_id=k.id AND k.codigo='KIT-MONTAGEM-M01'
 AND i.ativo AND i.cod_item='MON004' AND i.valor_unitario=489.00;
UPDATE public.modelos SET valor_total=26852.59,updated_at=now()
 WHERE codigo='M01' AND ativo AND valor_total=26818.15;
DO $$ DECLARE v text; BEGIN
 v:=pg_get_viewdef('public.vw_elo_m01_bom_controle'::regclass,true);
 IF (length(v)-length(replace(v,'26818.15','')))<>16
 THEN RAISE EXCEPTION 'GAP_GATE_M01_OLD_TOTAL_REFS'; END IF;
 EXECUTE 'CREATE OR REPLACE VIEW public.vw_elo_m01_bom_controle AS '||
 replace(v,'26818.15','26852.59');
END $$;
UPDATE public.elo_orcamentos SET
 contexto=jsonb_set(jsonb_set(jsonb_set(jsonb_set(
 contexto,'{reconciliacao_m01_bom}',
 coalesce(contexto->'reconciliacao_m01_bom','{}'::jsonb)||
 jsonb_build_object('total_bom',26852.59,'subtotal_bom_so',80557.77,
 'fonte_preco_mon004','Lista-Mãe 164.12/m² x 2.9945m² = 491.46/placa',
 'gap_mon004_tributos','SEM_COMPROVACAO'),true),
 '{modelo_m01_valor_total_cadastrado}',to_jsonb(26852.59::numeric),true),
 '{subtotal_base_m01_referencia}',to_jsonb(80557.77::numeric),true),
 '{acoplamento_m01_paredes}',coalesce(contexto->'acoplamento_m01_paredes','{}'::jsonb)||
 jsonb_build_object('valor_unitario_bom',491.46,'abatimento_material',9829.20,
 'custo_base_3_modulos',80557.77,'custo_parcial_pos_abatimento',70728.57,
 'gap_fiscal','TRIBUTOS_NAO_HOMOLOGADOS'),true),updated_at=now()
 WHERE orcamento_id='SO 256.26';
UPDATE public.elo_orcamentos SET contexto=jsonb_set(contexto,
 '{acoplamento_m01_resumo_abates}',
 coalesce(contexto->'acoplamento_m01_resumo_abates','{}'::jsonb)||
 jsonb_build_object('base_3_modulos',80557.77,'paineis_mon004_abatimento',9829.20,
 'abatimentos_conhecidos',20713.52,'subtotal_parcial_pos_abates',59844.25,
 'subtotal_cenario_abatimento_bom_janelas_completas',59844.25,
 'abatimentos_totais_cenario_bom_completo',20713.52,
 'subtotal_com_3_kits_ac_e_6_janelas_bom',60364.25,
 'subtotal_condicionado_identificacao_4o_kit',59844.25,
 'status','CENARIO_ATUALIZADO_MON004_GAPS_ESQUADRIAS'),true),updated_at=now()
 WHERE orcamento_id='SO 256.26';
DO $$ BEGIN
 IF (SELECT linhas FROM public.vw_elo_m01_bom_controle)<>89 OR
 (SELECT total FROM public.vw_elo_m01_bom_controle)<>26852.59 OR
 (SELECT status FROM public.vw_elo_m01_bom_controle)<>'ALINHADO' OR
 (SELECT status_mao_obra FROM public.vw_elo_m01_bom_controle)<>'ALINHADO'
 THEN RAISE EXCEPTION 'GAP_M01_BOM_POSTUPDATE'; END IF;
END $$;
