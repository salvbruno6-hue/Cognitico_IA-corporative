# Padrão Canônico — Chassi Sanitário Modular (Base Estrutural e Hidrossanitária)

**Código:** CHASSI_SANITARIO_MODULAR_CANONICO  
**Status:** CANÔNICO — REFERÊNCIA CONCEITUAL NÃO EXECUTIVA  
**Domínio:** ELO / Forge / Orçamento / Engenharia  
**Origem de evidência:** SO 263.26 — chassi sanitário modular M14, revisões conceituais Rev.02/Rev.03/Rev.04  
**Escopo:** padrão reutilizável de representação, compatibilização e memória de cálculo para chassi sanitário modular.  
**Limite:** não substitui projeto estrutural/hidrossanitário, ART/RRT, BOM liberada ou validação de Engenharia.

## 1. Finalidade

Estabelecer uma base canônica para representar e raciocinar sobre o chassi de módulos sanitários, preservando a separação entre estrutura metálica, travessas transversais, elementos longitudinais, coletor principal DN100, derivações/ramais DN50, passagens estruturais, reforços, assoalho e fechamento, proteção anticorrosiva, testes e inspeções.

O padrão deve ser reutilizado como referência de arquitetura e compatibilização, sem copiar quantitativos históricos automaticamente.

## 2. Representação canônica

### Estrutura
1. O envelope geométrico deve ser definido pelo modelo real.
2. Travessas transversais são elementos estruturais e não tubulações.
3. Os elementos longitudinais internos são elementos estruturais, não tubos.
4. Toda passagem estrutural efetivamente existente deve ser compatibilizada com reforço.

### Esgoto principal
1. Coletor principal nominal DN100.
2. O eixo do coletor pode ser deslocado do centro geométrico conforme layout e interferências.
3. Quando o layout determinar duas saídas de extremidade, as saídas DN100 devem ser representadas nas duas faces transversais correspondentes.
4. Caimento, suportação e posição final dependem do projeto.

### Ramais
1. Ramais nominais DN50 devem derivar do coletor principal DN100.
2. Não representar DN50 como dois coletores longitudinais contínuos quando forem apenas ramais.
3. Esperas verticais devem ser identificadas como esperas, não como descidas.
4. Saídas explicitamente canceladas devem permanecer suprimidas nas revisões posteriores.

## 3. Passagens e reforços

### Passagem DN100 em travessas
- Referência conceitual de abertura: Ø115 mm para tubulação nominal DN100.
- Cada abertura efetivamente executada deve possuir reforço estrutural correspondente.
- Quantidade e posição das aberturas devem ser definidas pelo projeto.

### Passagem DN50 em elementos longitudinais
- Quantidade de elementos longitudinais de referência: 2.
- Passagem nominal: DN50.
- Diâmetro real da abertura e quantidade por elemento: conforme projeto.
- Reforço: conforme avaliação estrutural.

## 4. Assoalho

O padrão exige compatibilização entre passagens, suportes, tubulação, estrutura, fechamento do piso, impermeabilização, fixações e acessibilidade de manutenção.

Material, espessura, apoios e fixações do assoalho não devem ser inventados quando não estiverem documentados.

## 5. Processo de fabricação/compatibilização

1. Identificar todas as travessas e elementos longitudinais.
2. Localizar passagens conforme projeto.
3. Executar aberturas.
4. Executar reforços estruturais.
5. Verificar integração e soldagem.
6. Instalar coletor DN100.
7. Instalar ramais DN50.
8. Verificar alinhamento, suportação e caimento.
9. Testar estanqueidade.
10. Tratar regiões de corte/solda contra corrosão.
11. Somente então executar o fechamento final do assoalho.

## 6. Regra de orçamento

A representação do chassi deve gerar itens a conferir, e não inclusão automática de custos.

Para cada elemento:

REQUISITO → GEOMETRIA → QUANTIDADE → COMPOSIÇÃO → MEMÓRIA → PREÇO → VALIDAÇÃO

Não transferir automaticamente número de travessas, número de furos, comprimento de tubulação, quantidade de reforços, preço de mão de obra ou espessura/material do assoalho de um modelo para outro.

## 7. Regra de aplicabilidade

O padrão é reutilizável para:
- chassi de módulo sanitário;
- compatibilização estrutural/hidrossanitária;
- plantas conceituais BIM/CAD;
- preparação de memória de cálculo;
- identificação de dependências de orçamento.

Para contêiner marítimo 40 pés, a aplicação é condicionada à validação específica de Engenharia, porque a estrutura pode diferir do chassi modular de referência.

## 8. Representação gráfica canônica

A representação canônica deve preservar:
- vista em planta;
- identificação de 2 elementos longitudinais estruturais;
- travessas transversais;
- coletor DN100 deslocado quando determinado pelo layout;
- ramais DN50;
- espera vertical quando existente;
- passagens e reforços;
- saídas anuladas claramente removidas;
- cotas do envelope apenas como referência quando ainda não houver projeto executivo.

## 9. Estado e governança

Este padrão é canônico como referência conceitual do ELO, mas não executivo.

Não autoriza fabricação, furação estrutural, soldagem, alteração de BOM liberada, alteração automática da Lista-Mãe, alteração automática de preços ou uso direto em contêiner marítimo sem validação de Engenharia.

## 10. Proveniência

A base deste padrão foi consolidada a partir das evidências registradas na experiência da SO 263.26:
- procedimento de chassi/assoalho;
- correções de representação Rev.02/Rev.03;
- planta conceitual Rev.04;
- correções sobre coletor DN100 deslocado à esquerda;
- saídas DN100 nas duas faces de 2440 mm;
- ramais DN50 derivados do DN100;
- supressão das saídas marcadas com X;
- espera vertical;
- duas estruturas longitudinais internas;
- travessas com aberturas e reforço.

A SO 263.26 é a origem da evidência, não o limite de aplicabilidade do padrão.

## 11. Critério de evolução

Qualquer ampliação deste padrão deve preservar:

evidência → equivalência → teste → validação → governança → Evolution Gate

A inclusão de novos parâmetros executivos exige evidência específica e validação de Engenharia.
