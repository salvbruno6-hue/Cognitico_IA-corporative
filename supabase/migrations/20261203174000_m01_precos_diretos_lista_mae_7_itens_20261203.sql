-- M01 canonical BOM: seven direct-equivalence price updates from Lista-Mãe (2026-12-03).
-- Already aligned: PIR40 MON004 and PIR32 alias PEND-M01-018.
-- No automatic overwrite of bundles, fabricated pieces, MO, zero-price items, packaging conversions.
-- Explicit independent deltas: ACT01 -3.63, FIX033 +1.80, ELE051 +8.82,
-- ELE052 +21.42, ELE053 +12.60, ELE131 +2.55, ELE132 +1.94 = +45.50/M01.
DO $$ DECLARE n int; BEGIN
 IF (SELECT total FROM public.vw_elo_m01_bom_controle)<>26867.34
 THEN RAISE EXCEPTION 'GAP_M01_DIRECT_RECONCILIATION_BASE'; END IF;
 SELECT count(*) INTO n FROM (
  VALUES
   ('ACT01','KIT-MONTAGEM-M01',48.70::numeric,45.07::numeric),
   ('FIX033','KIT-MONTAGEM-M01',0.05,0.08),
   ('ELE051','KIT-M01',2.01,2.43),
   ('ELE052','KIT-M01',2.01,2.43),
   ('ELE053','KIT-M01',2.01,2.43),
   ('ELE131','KIT-M01',4.00,4.85),
   ('ELE132','KIT-M01',4.21,6.15)
 ) a(code,kit,old_price,new_price)
 JOIN public.kits k ON k.codigo=a.kit
 JOIN public.kit_itens i ON i.kit_id=k.id AND i.cod_item=a.code AND i.ativo
 JOIN public.lista_mae lm ON lm.cod_item=a.code AND lm.ativo
 WHERE i.valor_unitario=a.old_price AND lm.valor_unitario=a.new_price
  AND (upper(i.un)=upper(lm.un) OR (upper(i.un) IN ('UN','PÇ','UNID') AND upper(lm.un) IN ('UN','PÇ','UNID')))
  AND (lm.cod_produt IS NULL OR lm.cod_produt=i.cod_produt)
  AND (i.lista_mae_id=lm.id OR (i.cod_produt IS NOT NULL AND i.cod_produt=lm.cod_produt));
 IF n<>7 THEN RAISE EXCEPTION 'GAP_M01_DIRECT_EQUIVALENCE: matched % of 7',n; END IF;
END $$;
WITH source AS (
 SELECT a.code,a.kit,a.old_price,lm.valor_unitario new_price
 FROM (VALUES
   ('ACT01','KIT-MONTAGEM-M01',48.70::numeric),
   ('FIX033','KIT-MONTAGEM-M01',0.05),
   ('ELE051','KIT-M01',2.01),('ELE052','KIT-M01',2.01),
   ('ELE053','KIT-M01',2.01),('ELE131','KIT-M01',4.00),('ELE132','KIT-M01',4.21)
 ) a(code,kit,old_price)
 JOIN public.lista_mae lm ON lm.cod_item=a.code AND lm.ativo
)
UPDATE public.kit_itens i SET valor_unitario=s.new_price,
 valor_total=round(i.quantidade*s.new_price,2),
 observacao=concat_ws(' | ',nullif(i.observacao,''),
 'RECONCILIADO LISTA-MÃE 2026-12-03: preço direto por mesma unidade e identidade de código/produto. Sem alterar quantidade; outros conjuntos/GAPs excluídos.')
FROM source s,public.kits k
WHERE i.kit_id=k.id AND k.codigo=s.kit AND i.cod_item=s.code
  AND i.ativo AND i.valor_unitario=s.old_price;
UPDATE public.modelos SET valor_total=26912.84,updated_at=now()
WHERE codigo='M01' AND ativo AND valor_total=26867.34;
DO $$ DECLARE v text; BEGIN
 v:=pg_get_viewdef('public.vw_elo_m01_bom_controle'::regclass,true);
 IF (length(v)-length(replace(v,'26867.34','')))<>16
 THEN RAISE EXCEPTION 'GAP_M01_DIRECT_GATE_REFS'; END IF;
 EXECUTE 'CREATE OR REPLACE VIEW public.vw_elo_m01_bom_controle AS '||replace(v,'26867.34','26912.84');
END $$;
UPDATE public.elo_orcamentos SET
contexto=jsonb_set(
 jsonb_set(
  jsonb_set(
   jsonb_set(contexto,'{reconciliacao_m01_bom}',
    coalesce(contexto->'reconciliacao_m01_bom','{}'::jsonb)||
    jsonb_build_object('total_bom',26912.84,'subtotal_bom_so',80738.52,
      'itens_lista_mae_preco_direto_atualizados','ACT01,FIX033,ELE051,ELE052,ELE053,ELE131,ELE132',
      'diferenca_outros_itens_por_modulo',45.50,
      'demais_gaps','FIX038 conjunto vs parafuso; VED006 descrição distinta; ELE025 valor anômalo; ELE027/ELE078/ELE085/ELE122 preço mestre zero ou descrição distinta; MON002,MON003,PIN004,PIN024,VED014 exigem conversão; MO-M01-MONT-FECH requer memória de mão de obra'),true),
   '{modelo_m01_valor_total_cadastrado}','26912.84'::jsonb,true),
  '{subtotal_base_m01_referencia}','80738.52'::jsonb,true),
 '{acoplamento_m01_paredes}',
 coalesce(contexto->'acoplamento_m01_paredes','{}'::jsonb)||
 jsonb_build_object('custo_base_3_modulos',80738.52,'custo_parcial_pos_abatimento',70909.32),true),
updated_at=now() WHERE orcamento_id='SO 256.26';
UPDATE public.elo_orcamentos SET contexto=jsonb_set(contexto,
'{acoplamento_m01_resumo_abates}',
 coalesce(contexto->'acoplamento_m01_resumo_abates','{}'::jsonb)||
 jsonb_build_object('base_3_modulos',80738.52,
 'subtotal_parcial_pos_abates',60025.00,
 'subtotal_cenario_abatimento_bom_janelas_completas',60025.00,
 'subtotal_condicionado_identificacao_4o_kit',60025.00,
 'subtotal_com_3_kits_ac_e_6_janelas_bom',60545.00,
 'status','RECONCILIACAO_PARCIAL_7_ITENS_SEGUROS_DEMAIS_GAPS_EM_INVESTIGACAO',
 'observacao','Cenário com 7 itens BOM reconciliados de preços da Lista-Mãe; 6 janelas padrão inteiras e 4 kits de janela AC ainda exigem validação de escopo. Não homologar como preço final.'),true),
updated_at=now() WHERE orcamento_id='SO 256.26';
DO $$ DECLARE n int;t numeric;g text;mo numeric; BEGIN
 SELECT linhas,total,status,mao_obra_total INTO n,t,g,mo
 FROM public.vw_elo_m01_bom_controle;
 IF n<>89 OR t<>26912.84 OR g<>'ALINHADO' OR mo<>1511.79 OR
 (SELECT status_mao_obra FROM public.vw_elo_m01_bom_controle)<>'ALINHADO'
 THEN RAISE EXCEPTION 'GAP_M01_DIRECT_GATE: %, %, %, %',n,t,g,mo; END IF;
END $$;
