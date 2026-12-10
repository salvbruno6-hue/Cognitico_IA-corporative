do $elo$
declare v_dim3010 uuid; v_dim2985 uuid; v_bom numeric; v_prod uuid; v_code text;
begin
 select total into strict v_bom from public.vw_elo_m01_bom_controle;
 select id into strict v_dim3010 from public.dimensoes where comprimento_mm=6000 and largura_mm=2440 and altura_mm=3010 and ativo order by case when referencia='20 pés' then 0 else 1 end,created_at limit 1;
 update public.dimensoes set area_m2=14.64 where id=v_dim3010 and area_m2 is distinct from 14.64;
 select id into v_dim2985 from public.dimensoes where referencia='20 pés — M04/M20/M27 rev 2026-12-10' and comprimento_mm=6000 and largura_mm=2440 and altura_mm=2985 limit 1;
 if v_dim2985 is not null then update public.dimensoes set ativo=false,referencia='20 pés — M04/M20/M27 R01 2985 mm — SUBSTITUÍDO R02 2026-12-10' where id=v_dim2985; end if;
 update public.modelos set dimensao_id=v_dim3010,area_util_m2=13.63,updated_at=now() where codigo in ('M01','MLT.M04','MLT.M20','MLT.M27');
 for v_code in select unnest(array['MLT.M04','MLT.M20','MLT.M27']) loop
   select id into strict v_prod from public.elo_produtos_conhecimento where codigo_produto=v_code;
   update public.elo_produtos_conhecimento set dimensao='6000 x 2440 x 3010 mm externos; área útil interna 13,63 m²',revisao_origem='R02 2026-12-10',observacao='Correção R02 do Analista em 10/12/2026: novo chassi sem bolsa = 13,63 m² internos e 6000 x 2440 x 3010 mm externos. Porta padrão 800 mm; janela padrão 790 x 1200 mm quando aplicável. R01 com 2985 mm fica histórica/substituída.',updated_at=now() where id=v_prod;
   update public.elo_produtos_atributos set status='SUBSTITUIDO',fonte='R01 substituída pela correção do Analista de 10/12/2026',documento_origem='04-knowledge-handbook/ELO_MODELOS_M04_M20_M27_FICHA_TECNICA_2026-12-10.md' where produto_id=v_prod and atributo='dimensoes_externas' and valor='6000 x 2440 x 2985';
   insert into public.elo_produtos_atributos(produto_id,atributo,valor,unidade,confianca,fonte,documento_origem,status)
   values(v_prod,'dimensoes_externas','6000 x 2440 x 3010','mm',1,'Correção do Analista 10/12/2026 — chassi atual sem bolsa','04-knowledge-handbook/ELO_MODELOS_M04_M20_M27_FICHA_TECNICA_2026-12-10.md','VIGENTE')
   on conflict (produto_id,atributo,valor) do update set unidade=excluded.unidade,confianca=1,fonte=excluded.fonte,documento_origem=excluded.documento_origem,status='VIGENTE';
   update public.elo_produtos_atributos set atributo='dimensoes_externas_cadastro_3010_preexistente',status='VIGENTE',fonte='Cadastro 3010 preexistente e reconfirmado pelo Analista em 10/12/2026'
   where produto_id=v_prod and atributo='dimensoes_externas_cadastro_generico_anterior' and valor='6000 x 2440 x 3010';
   update public.elo_produtos_evidencias set observacao=concat_ws(' | ',observacao,'SUPERSEDIDA para dimensões externas pela correção R02 do Analista em 10/12/2026: altura vigente 3010 mm.')
   where produto_id=v_prod and tipo_evidencia='ATUALIZACAO_ANALISTA' and revisao='R01 2026-12-10' and coalesce(observacao,'') not ilike '%SUPERSEDIDA para dimensões externas%';
   insert into public.elo_produtos_evidencias(produto_id,tipo_evidencia,documento_origem,revisao,referencia,trecho,observacao,confianca)
   select v_prod,'ATUALIZACAO_ANALISTA','04-knowledge-handbook/ELO_MODELOS_M04_M20_M27_FICHA_TECNICA_2026-12-10.md','R02 2026-12-10','Correção do chassi sem bolsa','Área útil interna 13,63 m²; dimensões externas 6000 x 2440 x 3010 mm; porta padrão 800 mm de largura; janela padrão 790 x 1200 mm quando aplicável.','R02 prevalece sobre R01 de 2985 mm. Custos/BOM de janelas não são alterados automaticamente pela correção dimensional.',1
   where not exists(select 1 from public.elo_produtos_evidencias where produto_id=v_prod and tipo_evidencia='ATUALIZACAO_ANALISTA' and revisao='R02 2026-12-10');
 end loop;
 select id into strict v_prod from public.elo_produtos_conhecimento where codigo_produto='MLT.M20';
 update public.elo_produtos_atributos set valor='2 janelas de correr 790 x 1200 mm com grades',unidade='mm',status='VIGENTE',confianca=1,fonte='Correção do Analista 10/12/2026 — janela padrão vigente',documento_origem='04-knowledge-handbook/ELO_MODELOS_M04_M20_M27_FICHA_TECNICA_2026-12-10.md' where produto_id=v_prod and atributo='janelas';
 update public.elo_produtos_atributos set status='VIGENTE',confianca=1,fonte='Prancha histórica 790 x 1200 corroborada pela correção do Analista em 10/12/2026' where produto_id=v_prod and atributo='janelas_dimensao_descricao_2025' and valor='2 x 790 x 1200';
 update public.elo_produtos_atributos set status='DIVERGENTE',fonte='Planta histórica 900 x 1200 diverge do padrão vigente 790 x 1200 confirmado pelo Analista em 10/12/2026' where produto_id=v_prod and atributo='janelas_dimensao_planta_2025' and valor='2 x 900 x 1200';
 insert into public.tb_elo_eventos_governanca(evento,etapa,componente_orquestrador,componente_membro,status,referencia,detalhes)
 select 'CORRECAO_CHASSI_SEM_BOLSA_3010_20261210','EVOLUTION_GATE','ELO','FORGE_PRODUTOS','ATUALIZADO','M01|MLT.M04|MLT.M20|MLT.M27',
 jsonb_build_object('area_util_interna_m2',13.63,'dimensoes_externas_mm','6000x2440x3010','porta_padrao_largura_mm',800,'janela_padrao_mm','790x1200','m20_janela_900x1200','DIVERGENTE','r01_altura_2985','SUBSTITUIDA','gap_custo_janela_m01','ESQ004/PEND-M01-019 ainda referenciam 800x1200; reconciliar com ESQ005/ESQ018 antes de alterar BOM/custo','gaps_fora_escopo',jsonb_build_array('MLT.M05 descrição ainda menciona 2985 mm','MLT.M09 descrição ainda menciona 2985 mm'),'bom_m01_preservada',v_bom)
 where not exists(select 1 from public.tb_elo_eventos_governanca where evento='CORRECAO_CHASSI_SEM_BOLSA_3010_20261210');
 if (select total from public.vw_elo_m01_bom_controle) is distinct from v_bom then raise exception 'BOM M01 alterada'; end if;
end $elo$;