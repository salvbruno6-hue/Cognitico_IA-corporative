DO $$
DECLARE n integer; p numeric; v text;
BEGIN
 SELECT valor_unitario INTO STRICT p FROM public.lista_mae WHERE cod_item='MON002' AND cod_produt='3200900003' AND ativo AND lower(un)='m²';
 IF p<>127.67 THEN RAISE EXCEPTION 'Preço mestre mudou: %',p; END IF;
 UPDATE public.kit_itens i SET lista_mae_id=l.id,valor_unitario=round(p*3,2),valor_total=round(p*3*i.quantidade,2),
 observacao=concat_ws(E'\n',i.observacao,'2026-12-07: MON002 2,50 x 1,20 m = 3 m²/placa; fonte Lista-Mãe R$127,67/m²; anterior R$320,64/un.'),
 vinculo_observacao='Código mestre MON002 / 3200900003; conversão 3 m² por placa validada pelo Analista.',
 elo_justificativa='Preço derivado do MON002 ativo; 3 m² por placa; sem duplicar cadastro de aquisição.'
 FROM public.kits k JOIN public.modelos m ON m.id=k.modelo_id CROSS JOIN public.lista_mae l
 WHERE i.kit_id=k.id AND m.codigo='M01' AND k.ativo AND i.ativo AND k.codigo IN ('KIT-M01','KIT-MONTAGEM-M01') AND i.cod_item='MON002' AND i.cod_produt='3200900003' AND i.valor_unitario=320.64 AND i.quantidade=5 AND l.cod_item='MON002' AND l.ativo;
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>2 THEN RAISE EXCEPTION 'Esperados dois kits ativos, encontrados %',n; END IF;
 UPDATE public.modelos SET valor_total=25939.93,updated_at=now() WHERE codigo='M01' AND valor_total=25628.08;
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>1 THEN RAISE EXCEPTION 'Modelo M01 não reconciliado'; END IF;
 IF (SELECT count(*) FROM public.vw_elo_m01_bom_reconciliada)<>89 OR (SELECT sum(valor_total) FROM public.vw_elo_m01_bom_reconciliada)<>25939.93 THEN RAISE EXCEPTION 'BOM não reconciliada'; END IF;
 SELECT pg_get_viewdef('public.vw_elo_m01_bom_controle'::regclass,true) INTO v;
 v:=regexp_replace(replace(v,'25628.08','25939.93'),';[[:space:]]*$','');
 EXECUTE 'CREATE OR REPLACE VIEW public.vw_elo_m01_bom_controle AS SELECT c.*, a.status_lista_mae, a.itens_conformes, a.itens_com_gap, a.detalhes_conformidade FROM ('||v||') c CROSS JOIN (
 WITH fonte AS (
 SELECT b.cod_item,b.grupo,b.un,b.valor_unitario,l.un AS un_mestre,l.valor_unitario AS preco_mestre,
 CASE
 WHEN b.cod_item=''MON002'' AND lower(l.un)=''m²'' AND lower(b.un) IN (''un'',''pç'') THEN round(l.valor_unitario*3,2)
 WHEN b.cod_item IN (''PEND-M01-019'',''PEND-M01-020'',''PEND-M01-028'') THEN e.valor_unitario_reconstituido
 WHEN lower(b.un)=lower(l.un) OR (lower(b.un) IN (''un'',''pç'') AND lower(l.un) IN (''un'',''pç'')) THEN round(l.valor_unitario,2)
 ELSE NULL END AS esperado
 FROM public.vw_elo_m01_bom_reconciliada b
 LEFT JOIN LATERAL (SELECT lm.un,lm.valor_unitario FROM public.lista_mae lm WHERE lm.ativo AND lm.cod_item=b.cod_item ORDER BY lm.id LIMIT 1) l ON true
 LEFT JOIN public.vw_kit_montagem_m01_completo e ON e."Item"=b.cod_item AND b.cod_item IN (''PEND-M01-019'',''PEND-M01-020'',''PEND-M01-028'')
 ), avaliacao AS (
 SELECT *,CASE WHEN esperado IS NULL THEN ''GAP_FONTE_OU_CONVERSAO'' WHEN esperado=0 OR valor_unitario=0 THEN ''GAP_PRECO_ZERO'' WHEN round(valor_unitario,2)=round(esperado,2) THEN ''CONFORME'' ELSE ''GAP_PRECO'' END AS situacao FROM fonte
 )
 SELECT CASE WHEN count(*) FILTER (WHERE situacao<>''CONFORME'')=0 THEN ''CONFORME'' ELSE ''GAP_LISTA_MAE'' END AS status_lista_mae,
 count(*) FILTER (WHERE situacao=''CONFORME'')::integer AS itens_conformes,
 count(*) FILTER (WHERE situacao<>''CONFORME'')::integer AS itens_com_gap,
 jsonb_agg(to_jsonb(avaliacao) ORDER BY grupo,cod_item) AS detalhes_conformidade FROM avaliacao
 ) a';
 INSERT INTO public.tb_elo_eventos_governanca(evento,etapa,componente_orquestrador,componente_membro,status,referencia,detalhes) VALUES('RECONCILIACAO_M01_MON002','VALIDACAO','ELO','FORGE_BUDGETING','VALIDADO','SO 258.26 / MON002',jsonb_build_object('preco_m2',127.67,'area_placa',3,'anterior',320.64,'novo',383.01,'kits_ativos',2,'bom_anterior',25628.08,'bom_nova',25939.93,'historico_inativo_preservado',true,'controle','status_lista_mae e detalhes_conformidade; demais GAPs não alterados'));
END $$;