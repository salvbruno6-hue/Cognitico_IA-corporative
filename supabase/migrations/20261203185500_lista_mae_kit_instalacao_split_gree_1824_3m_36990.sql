-- SO 256.26: Lista-Mãe — kit de instalação de Split Gree Inverter 18/24.000 BTUs, 3 m.
-- Valor R$ 369,90 informado explicitamente pelo Analista em 2026-12-03.
-- Fonte Mercado Livre: /up/MLBU5347460588; anúncio não verificado como cotação formal.
-- Sem cod_produt (SKU interno não demonstrado); identificador cod_item é controle ELO.
-- Não confundir com kit de alumínio 410x690 do módulo, nem equipamento Split EOS On/Off.
-- Compatibilidade técnica Gree Inverter x EOS On/Off, bitolas, conexões,
-- comprimento requerido, impostos, frete, acessórios e MO: GAP até validação.
DO $$ BEGIN
 IF EXISTS (
   SELECT 1 FROM public.lista_mae
   WHERE cod_item='REFR-KIT-INST-1824-3M-GREE'
 ) THEN RAISE EXCEPTION 'GAP_DUPLICIDADE_LISTA_MAE_KIT_SPLIT_1824'; END IF;
 IF EXISTS (
   SELECT 1 FROM public.lista_mae WHERE ativo AND
   descricao_oficial ILIKE '%KIT%INSTALA%SPLIT%'
   AND descricao_oficial ILIKE '%18%'
   AND descricao_oficial ILIKE '%24%'
   AND descricao_oficial ILIKE '%3 M%'
 ) THEN RAISE EXCEPTION 'GAP_EQUIVALENTE_LISTA_MAE_EXISTENTE'; END IF;
END $$;

INSERT INTO public.lista_mae
(cod_item,cod_produt,descricao_oficial,aplicacao,un,valor_unitario,curva,
 modelos_aplicaveis,obrigatoriedade,ativo,updated_at)
VALUES (
 'REFR-KIT-INST-1824-3M-GREE',NULL,
 'KIT DE INSTALAÇÃO AR SPLIT 18.000 / 24.000 BTUS INVERTER 3 M GREE',
 'REFERÊNCIA COMERCIAL NÃO HOMOLOGADA — SO 256.26. Preço R$ 369,90 informado pelo Analista em 03/12/2026. Fonte: https://www.mercadolivre.com.br/kit-instalacao-ar-split-18--24000-btus-inverter-3-m-gree/up/MLBU5347460588 . Não comprova frete, impostos, materiais exatos, bitolas, MO ou compatibilidade com Split EOS On/Off R410 da cotação Frigelar. NÃO usar como custo de instalação completo sem validar.',
 'KIT',369.90,NULL,'SO 256.26 — referência a avaliar',
 'CONDICIONAL — validar compatibilidade técnica e escopo antes de comprar/orçar',
 true,now()
);

DO $$ BEGIN
 IF (SELECT count(*) FROM public.lista_mae WHERE cod_item='REFR-KIT-INST-1824-3M-GREE'
 AND cod_produt IS NULL AND valor_unitario=369.90 AND un='KIT' AND ativo)=1
 AND (SELECT total FROM public.vw_elo_m01_bom_controle)=26916.47
 THEN NULL;
 ELSE RAISE EXCEPTION 'GAP_VALIDACAO_KIT_SPLIT_OU_BOM'; END IF;
END $$;
