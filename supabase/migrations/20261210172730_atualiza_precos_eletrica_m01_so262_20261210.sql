DO $$
DECLARE n int; v text; antes jsonb; exc_antes jsonb; novos jsonb := '{"3301100011":8.23,"2700100339":21.98,"3301100009":1.93,"3300300032":3.50,"3300700008":5.65,"3300900029":27.58,"3300900005":27.58,"3300300002":26.45,"3300300058":35.80}'::jsonb;
BEGIN
 IF (SELECT count(*) FROM public.vw_elo_m01_bom_reconciliada)<>89 OR (SELECT sum(valor_total) FROM public.vw_elo_m01_bom_reconciliada)<>25939.93 THEN RAISE EXCEPTION 'Base M01 mudou'; END IF;
 IF (SELECT count(*) FROM public.lista_mae WHERE ativo AND novos ? cod_produt)<>9 OR (SELECT count(DISTINCT cod_produt) FROM public.lista_mae WHERE ativo AND novos ? cod_produt)<>9 THEN RAISE EXCEPTION 'Identidade mestre divergente'; END IF;
 SELECT jsonb_agg(to_jsonb(l)) INTO antes FROM public.lista_mae l WHERE ativo AND novos ? cod_produt;
 SELECT jsonb_agg(jsonb_build_object('codigo',codigo_excedente,'valor',custo_total)) INTO exc_antes FROM public.excedentes WHERE ativo AND codigo_excedente IN ('EXC-001','EXC-008','EXC-011','EXC-021','EXC-044');
 PERFORM set_config('app.lista_mae_aprovada','SIM',true);
 UPDATE public.lista_mae SET valor_unitario=(novos->>cod_produt)::numeric,updated_at=now() WHERE ativo AND novos ? cod_produt;
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>9 THEN RAISE EXCEPTION 'Lista Mae: %',n; END IF;
 UPDATE public.kit_itens i SET valor_unitario=(novos->>i.cod_produt)::numeric,valor_total=round(i.quantidade*(novos->>i.cod_produt)::numeric,2),observacao=concat_ws(E'\n',i.observacao,'2026-12-10: preço unitário atualizado por decisão expressa do Analista, SO 262.26; fonte Lista-Mãe.')
 FROM public.kits k,public.lista_mae l WHERE i.kit_id=k.id AND k.ativo AND i.ativo AND i.lista_mae_id=l.id AND l.ativo AND l.cod_produt=i.cod_produt AND novos ? i.cod_produt AND lower(i.un) IN ('un','pç') AND lower(l.un) IN ('un','pç');
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>9 THEN RAISE EXCEPTION 'Kits: %',n; END IF;
 IF (SELECT count(*) FROM public.vw_elo_m01_bom_reconciliada WHERE novos ? cod_produt AND valor_unitario=(novos->>cod_produt)::numeric)<>9 OR (SELECT sum(valor_total) FROM public.vw_elo_m01_bom_reconciliada)<>25976.62 THEN RAISE EXCEPTION 'BOM nao reconciliada'; END IF;
 UPDATE public.modelos SET valor_total=25976.62,updated_at=now() WHERE ativo AND codigo='M01' AND valor_total=25939.93;
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>1 THEN RAISE EXCEPTION 'Modelo: %',n; END IF;
 SELECT pg_get_viewdef('public.vw_elo_m01_bom_controle'::regclass,true) INTO v;
 IF position('25939.93' in v)=0 THEN RAISE EXCEPTION 'Gate mudou'; END IF;
 v:=replace(v,'25939.93','25976.62');
 EXECUTE 'CREATE OR REPLACE VIEW public.vw_elo_m01_bom_controle AS '||v;
 IF (SELECT status FROM public.vw_elo_m01_bom_controle)<>'ALINHADO' THEN RAISE EXCEPTION 'Gate total'; END IF;
 IF EXISTS(SELECT 1 FROM public.excedente_itens i JOIN public.excedentes e ON e.id=i.excedente_id WHERE e.ativo AND novos ? i.cod_produt AND i.valor_unitario<>(novos->>i.cod_produt)::numeric) THEN RAISE EXCEPTION 'Excedentes nao propagados'; END IF;
 UPDATE public.elo_orcamento_composicao_itens i SET valor_unitario=l.valor_unitario,updated_at=now(),fonte=concat_ws(' | ',i.fonte,'Atualização Lista-Mãe 10/12/2026 SO 262.26')
 FROM public.lista_mae l, public.elo_orcamentos o WHERE i.orcamento_id=o.orcamento_id AND o.status='EM_ANALISE' AND i.status='EM_ANALISE' AND i.orcamento_id='SO 233.26' AND i.codigo_excedente IS NULL AND i.cod_item=l.cod_item AND l.ativo AND novos ? l.cod_produt AND lower(i.unidade) IN ('un','pç') AND lower(l.un) IN ('un','pç') AND i.quantidade IS NOT NULL;
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>3 THEN RAISE EXCEPTION 'Composicoes diretas: %',n; END IF;
 UPDATE public.elo_orcamento_composicao_itens i SET valor_unitario=e.custo_total,updated_at=now(),fonte=concat_ws(' | ',i.fonte,'Atualização composição EXC-011 10/12/2026 SO 262.26')
 FROM public.excedentes e,public.elo_orcamentos o WHERE o.orcamento_id=i.orcamento_id AND o.status='EM_ANALISE' AND i.status='EM_ANALISE' AND i.codigo_excedente=e.codigo_excedente AND e.ativo AND e.codigo_excedente='EXC-011' AND i.orcamento_id IN ('SO 233.26','SO 249.26') AND i.valor_unitario=95.65 AND i.quantidade IS NOT NULL;
 GET DIAGNOSTICS n=ROW_COUNT; IF n<>3 THEN RAISE EXCEPTION 'Composicoes EXC: %',n; END IF;
 INSERT INTO public.tb_elo_eventos_governanca(evento,etapa,componente_orquestrador,componente_membro,status,referencia,detalhes) VALUES('ATUALIZACAO_PRECOS_ELETRICA_M01','VALIDACAO','ELO','FORGE_BUDGETING','VALIDADO','SO 262.26 / 2026-12-10',jsonb_build_object('lista_mae_antes',antes,'precos_novos',novos,'excedentes_antes',exc_antes,'bom_antes',25939.93,'bom_depois',25976.62,'kits',9,'orcamentos_em_analise',6,'historico_preservado',true));
END $$;
