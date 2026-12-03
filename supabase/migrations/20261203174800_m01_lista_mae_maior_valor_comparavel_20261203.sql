-- MLT.M01: analyst rule 2026-12-03 keep highest proven, LIKE-FOR-LIKE value in Lista-Mãe.
-- Direct comparison only with same product, measurement unit and scope.
-- ACT01 reverts premature downward synchronization of canonical kit: 48.70 > 45.07.
-- ELE027, ELE122: BOM-confirmed prices replace ZERO without new quotation claims.
-- MO-M01-MONT-FECH: verified original method 6 workers x R$275.82 / 10 modules = R$165.49.
-- ELE078 (master SKU unbound), ELE085 (1P vs 3P), FIX038 (bolt vs full fastener set),
-- MON002 (plate vs m²), and packaging-price comparisons remain GAP, not copied.
DO $$ BEGIN
 IF (SELECT total FROM public.vw_elo_m01_bom_controle) <> 26912.84
   THEN RAISE EXCEPTION 'GAP_M01_BASE_TOTAL'; END IF;
 IF (SELECT count(*) FROM public.lista_mae WHERE ativo AND
   ((cod_item='ACT01' AND valor_unitario=45.07 AND upper(un)='KG')
    OR (cod_item='ELE027' AND valor_unitario=0 AND un='PÇ' AND cod_produt='3300300058')
    OR (cod_item='ELE122' AND valor_unitario=0 AND un='PÇ' AND cod_produt='3301100008')
    OR (cod_item='MO-M01-MONT-FECH' AND valor_unitario=55.16 AND upper(un)='UN'))) <> 4
   THEN RAISE EXCEPTION 'GAP_M01_MASTER_PRIOR_PRICES'; END IF;
 IF (SELECT count(*) FROM public.kit_itens i JOIN public.kits k ON k.id=i.kit_id
     WHERE k.codigo='KIT-MONTAGEM-M01' AND i.cod_item='ACT01' AND i.ativo
       AND i.quantidade=1 AND i.valor_unitario=45.07 AND i.valor_total=45.07) <>1
   THEN RAISE EXCEPTION 'GAP_M01_ACT01_SOURCE'; END IF;
 IF (SELECT count(*) FROM public.kit_itens i JOIN public.kits k ON k.id=i.kit_id
     WHERE k.codigo='KIT-MONTAGEM-M01' AND i.cod_item='MO-M01-MONT-FECH' AND i.ativo
       AND i.valor_unitario=165.49 AND i.observacao ILIKE '%6 profissionais%'
       AND i.observacao ILIKE '%10 módulos%')<>1
   THEN RAISE EXCEPTION 'GAP_M01_MO_MEMORIA'; END IF;
 IF (SELECT count(*) FROM public.vw_elo_m01_bom_reconciliada
     WHERE (cod_item='ELE027' AND valor_unitario=15)
        OR (cod_item='ELE122' AND valor_unitario=1.68))<>2
   THEN RAISE EXCEPTION 'GAP_M01_ELECTRICAL_REFERENCE'; END IF;
END $$;

UPDATE public.lista_mae lm SET valor_unitario = s.preco,updated_at=now()
FROM (VALUES
 ('ACT01',45.07::numeric,48.70::numeric),
 ('ELE027',0.00,15.00),
 ('ELE122',0.00,1.68),
 ('MO-M01-MONT-FECH',55.16,165.49)
) s(codigo,anterior,preco)
WHERE lm.cod_item=s.codigo AND lm.ativo AND lm.valor_unitario=s.anterior;

UPDATE public.kit_itens i SET valor_unitario=48.70,valor_total=48.70,
 observacao=concat_ws(' | ',nullif(i.observacao,''),
 '2026-12-03 REGRA ANALISTA: manter maior preço documentado comparável: ACT01 R$48.70/kg histórico da BOM contra Lista-Mãe R$45.07/kg; restaurado preço maior; referência não equivale a nova cotação.')
FROM public.kits k
WHERE i.kit_id=k.id AND k.codigo='KIT-MONTAGEM-M01' AND i.cod_item='ACT01'
AND i.ativo AND i.valor_unitario=45.07 AND i.quantidade=1;

UPDATE public.modelos SET valor_total=26916.47,updated_at=now()
WHERE codigo='M01' AND ativo AND valor_total=26912.84;

DO $$ DECLARE d text; BEGIN
 d:=pg_get_viewdef('public.vw_elo_m01_bom_controle'::regclass,true);
 IF (length(d)-length(replace(d,'26912.84','')))<>16
 THEN RAISE EXCEPTION 'GAP_M01_EXPECTED_GATE_REFS'; END IF;
 EXECUTE 'CREATE OR REPLACE VIEW public.vw_elo_m01_bom_controle AS ' ||
  replace(d,'26912.84','26916.47');
END $$;

UPDATE public.elo_orcamentos SET contexto=jsonb_set(
 jsonb_set(
 jsonb_set(
 jsonb_set(contexto,'{reconciliacao_m01_bom}',
 coalesce(contexto->'reconciliacao_m01_bom','{}'::jsonb) ||
 jsonb_build_object('total_bom',26916.47,'subtotal_bom_so',80749.41,
 'regra_lista_mae','Manter maior valor comprovado por código, escopo e unidade comparáveis; não comparar conjunto e componente nem embalagem sem conversão.',
 'maiores_precos_retidos_20261203',jsonb_build_object(
 'ACT01',48.70,'ELE027',15.00,'ELE122',1.68,'MO-M01-MONT-FECH',165.49),
 'gaps_conservados','ELE078 sem código mestre correlacionado; ELE085 1P versus 3P; FIX038 conjunto x peça; MON002 UN x m²; demais embalagens e fontes fiscais pendentes'),true),
 '{modelo_m01_valor_total_cadastrado}','26916.47'::jsonb,true),
 '{subtotal_base_m01_referencia}','80749.41'::jsonb,true),
 '{acoplamento_m01_paredes}',
 coalesce(contexto->'acoplamento_m01_paredes','{}'::jsonb)||
 jsonb_build_object('custo_base_3_modulos',80749.41,'custo_parcial_pos_abatimento',70920.21),true),
 updated_at=now() WHERE orcamento_id='SO 256.26';

UPDATE public.elo_orcamentos SET contexto=jsonb_set(contexto,
'{acoplamento_m01_resumo_abates}',
 coalesce(contexto->'acoplamento_m01_resumo_abates','{}'::jsonb)||
 jsonb_build_object('base_3_modulos',80749.41,
 'subtotal_parcial_pos_abates',60035.89,
 'subtotal_cenario_abatimento_bom_janelas_completas',60035.89,
 'subtotal_condicionado_identificacao_4o_kit',60035.89,
 'subtotal_com_3_kits_ac_e_6_janelas_bom',60555.89,
 'status','PRECO_MAIOR_COMPARAVEL_M01_RECONCILIADO_GAPS_ABERTOS',
 'observacao','Cenário parcial R$60035.89 com regra de preço maior comparável; exige homologar janela completa versus kit só alumínio e origem do quarto kit AC. Não é preço final.'),true),updated_at=now()
WHERE orcamento_id='SO 256.26';

DO $$ BEGIN
 IF (SELECT linhas FROM public.vw_elo_m01_bom_controle)<>89 OR
 (SELECT total FROM public.vw_elo_m01_bom_controle)<>26916.47 OR
 (SELECT status FROM public.vw_elo_m01_bom_controle)<>'ALINHADO' OR
 (SELECT status_mao_obra FROM public.vw_elo_m01_bom_controle)<>'ALINHADO'
 THEN RAISE EXCEPTION 'GAP_M01_FINAL_GATE'; END IF;
END $$;
