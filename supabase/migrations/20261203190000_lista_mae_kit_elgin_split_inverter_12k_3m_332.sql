-- SO 256.26: second distinct commercial reference, Elgin Split Inverter 12.000 BTUs 3m with support.
-- Unit price R$332.00 explicitly provided by Analyst on 2026-12-03.
-- Source: https://www.mercadolivre.com.br/kit-instalacao-ar-inverter-12000-btu-3mt-elgin-com-suporte/up/MLBU5269146072
-- Never reuse for 24.000 BTUs; capability, technical compatibility, contents, shipping and labor not validated.
DO $$ BEGIN
 IF EXISTS(SELECT 1 FROM public.lista_mae WHERE cod_item='REFR-KIT-INST-12K-3M-ELGIN-SUP')
 THEN RAISE EXCEPTION 'GAP_DUPLICIDADE_KIT_SPLIT_ELGIN'; END IF;
 IF EXISTS(SELECT 1 FROM public.lista_mae WHERE descricao_oficial ILIKE '%KIT%INSTALA%'
 AND descricao_oficial ILIKE '%ELGIN%' AND descricao_oficial ILIKE '%12.000%' AND ativo)
 THEN RAISE EXCEPTION 'GAP_EQUIVALENTE_EXISTENTE_KIT_ELGIN'; END IF;
END $$;
INSERT INTO public.lista_mae
(cod_item,cod_produt,descricao_oficial,aplicacao,un,valor_unitario,curva,modelos_aplicaveis,obrigatoriedade,ativo,updated_at)
VALUES(
'REFR-KIT-INST-12K-3M-ELGIN-SUP',NULL,
'KIT DE INSTALAÇÃO AR SPLIT INVERTER 12.000 BTUS 3 M ELGIN COM SUPORTE',
'REFERÊNCIA COMERCIAL NÃO HOMOLOGADA — valor R$ 332,00 informado pelo Analista em 03/12/2026; Mercado Livre https://www.mercadolivre.com.br/kit-instalacao-ar-inverter-12000-btu-3mt-elgin-com-suporte/up/MLBU5269146072 . O anúncio informado diz incluir suporte; conferir conteúdo exato, bitolas, gás, adequação ao aparelho, frete, tributos e mão de obra. NÃO substitui kit 18/24.000 BTUs e NÃO é aplicável diretamente à SO 256.26 de 24.000 BTUs.',
'KIT',332.00,NULL,'SPLIT INVERTER 12.000 BTUS — REFERÊNCIA',
'CONDICIONAL — verificar instalação específica de Split 12.000 BTUs',true,now());
DO $$ BEGIN
 IF (SELECT count(*) FROM public.lista_mae WHERE cod_item='REFR-KIT-INST-12K-3M-ELGIN-SUP'
 AND valor_unitario=332 AND un='KIT' AND ativo)=1
 AND (SELECT count(*) FROM public.lista_mae WHERE cod_item='REFR-KIT-INST-1824-3M-GREE'
 AND valor_unitario=369.90 AND ativo)=1
 AND (SELECT total FROM public.vw_elo_m01_bom_controle)=26916.47 THEN NULL;
 ELSE RAISE EXCEPTION 'GAP_KITS_VALIDATION'; END IF;
END $$;
