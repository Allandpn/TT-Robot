# Registro de Decisões do Projeto

Versão 1.6 — 04/12/2026 · **Registro oficial (ADR) de todas as decisões técnicas fechadas e pendentes.**

> Regra do projeto: nenhuma decisão técnica fica implícita em conversas ou código. Toda alteração de escopo, geometria, elétrica, compras ou software deve ser registrada aqui com data e justificativa.

---

## 1. Decisões fechadas (ordem cronológica reversa)

### 04/12/2026 — Revisão v2 da braçadeira dupla da mesa (`08_bracadeira_mesa.scad`)

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-043** | **Braçadeira dupla plana uniforme (`h = 24 / 20 mm`), manípulos `M6 × 110 mm` por cima (`x = ±46 mm`), porcas M6 capturadas embaixo e aperto traseiro `1 × M6 × 40` no PVC** | Na v1 de [`revisao/08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad), os manípulos em `x = ±36 mm` tinham só `8,65 mm` livres até o colar e `15,65 mm` até o cano PVC (colidindo com volantes > Ø 31 mm), o perfil em "bico de pato" (`12 mm` com nervuras externas) gerava degrau e rigidez inferior, o aperto traseiro 2 × M3 c/ inserto era subdimensionado para o PVC liso, e buchas americanas M6 em PETG são pouco práticas. Na v2: (1) corpo 100% plano e espesso (`h_cima = 24 mm`, `h_baixo = 20 mm`, sem "bico de pato" nem nervuras externas, zero suporte, cabem as 2 peças juntas na bandeja da A1); (2) manípulos entram **por cima** sobre o topo plano (acesso ergonômico e sobra da haste oculta sob a mesa), afastados para `x = ±46 mm` (`24,7 mm` livres até o PVC → suporta volantes até Ø 44 mm); (3) **2 porcas M6 sextavadas capturadas** em fenda lateral na peça de baixo (`10 mm` de PETG maciço acima da porca, `4,4 mm` de retenção abaixo — atende mesas de 42 a 60 mm na haste `110 mm`; como a mesa é fixa, basta afrouxar 3–4 voltas e deslizar pela borda); (4) aperto traseiro no cano reforçado para **`1 × M6 × 40`** (já disponível) com nicho sextavado M6 auto-suportado; (5) **2 calhas meia-cana (`Ø 14 mm`)** alinhadas nas paredes diagonais traseiras das duas peças (esquerda e direita, folga `8,5 mm` até volante Ø 38), com **orifícios colineares nas bochechas (`5,2 × 2,6 mm`, DEC-040, zero suporte)** para passar a abraçadeira de nylon reta por trás dos cabos e prender o chicote sem folga. |

### 04/12/2026 — Estética Híbrido B (colar traseiro limpo + domo ventilado dos ESCs)

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-042** | **Estética Híbrido B (v2): colar recuado c/ moldura frontal usinada 45° (`Ø 218 mm`, sem cortes `varre_capa`/`varre_incl`) + cone turbina traseiro [`tampa_tras_escs()`](../revisao/05_capa_frontal_v2.scad) de `15 mm` sobre os 3 ESCs** | Os cortes booleanos (`varre_capa` / `varre_incl`) no colar original deixavam a carenagem traseira dentada e a traseira da cabeça lançadora exposta. Priorizando **agilidade máxima nos servos, leveza e impressão em peça única na Bambu Lab A1** (`256 × 256 mm`), em vez de um tambor gigante de 35–40 cm: (1) em [`revisao/07_mira_b125r.scad`](../revisao/07_mira_b125r.scad), o colar foi recuado para `z = -30..+21,7 mm` com curva traseira `R 12` e moldura frontal usinada 45° (`r_out = 109,0`, `Ø 218 mm`, chanfro frontal de `4,7 mm`, boca interna `Ø 205 mm`), eliminando totalmente `varre_capa()` e `varre_incl()`, com [`tampa_rente()`](../revisao/07_mira_b125r.scad) contínua acompanhando o anel usinado (~118 g PETG no colar, ~22 g na tampa); (2) em [`revisao/05_capa_frontal_v2.scad`](../revisao/05_capa_frontal_v2.scad), [`tampa_tras_escs()`](../revisao/05_capa_frontal_v2.scad) foi modelada como um **cone turbina de `15,0 mm`** (`r = 74,0 → 52,0 mm`, diafragma traseiro fechado em `Ø 74 mm` ao redor do flange `Ø 71 mm` + passagem de cabos `270°`, 3 carenagens ventiladas em `30°/150°/245°`, ~30 g PETG, imprime de cabeça p/ baixo com **zero suporte**), fixado pelos mesmos 3 parafusos `M3 × 14–16` de `corpo_v4` (`60°/180°/300°`, `r = 73 mm`, **zero insertos extras**, **zero peças importadas**); (3) [`revisao/90_estetica.scad`](../revisao/90_estetica.scad) atualizado com toda a mecânica interna da mira em preto fosco + capa grafite (`est` e `est_tilt`). Validado no OpenSCAD CGAL com **40/40 testes de colisão VAZIO** (incluindo `b_t_domo_garfo` e `t_colisao_tampa_tras`, `giro = ±30°`, `tilt = -27°..+32°`, folga mínima `≥ 1,05 mm`) sem alterar [`06_mira_b.scad`](../revisao/06_mira_b.scad). |

### 03/12/2026 — Revisão estrutural e cinemática da Mira B (`06_mira_b.scad` + `07_mira_b125r.scad`)

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-041** | **Revisão v2 da Mira B: bielas 1:1 corrigidas ($\mu = 60°–90°$), fixo/garfo modulares, `XL4015` horizontal, passadores DEC-040 e `tubo_com_orelhas` integrado** | Auditoria revelou ponto morto ($\mu = 0°$) em ambas as bielas originais (giro a `+12,5°` e inclinação a `-25°`), além de abas do servo enterradas na mesa, braço do colar invadindo o servo da inclinação, `garfo` sem furo/sextavado M8 real (`chave 13 → Ø 15,36`), falta de buchas de anel interno nos `608ZZ`, e `placa_fixa` incompatível com cunha 1:20 e `nariz_beta`. Corrigido em [`revisao/06_mira_b.scad`](../revisao/06_mira_b.scad) e [`revisao/07_mira_b125r.scad`](../revisao/07_mira_b125r.scad): (1) giro com alavanca para `−z` (`phi_g ≈ -69,7°`) e inclinação para `+z` (`phi_i ≈ 80,5°`), $\mu \ge 60°$ em todo o curso e `alav` parametrizável (`22 mm`); (2) conjunto fixo modular (`placa_cunha` + `nariz_encaixe` beta trocável + `ponte_giro` com `608ZZ` verticais e `XL4015` horizontal no lado `−x` com rasgos padrão **DEC-040**); (3) `garfo` (passadores **DEC-040** no braço `−x`) + `suporte_servo_incl` aparafusado + `tubo_com_orelhas` definitivo (perfil `02_camara_beta` + porcas M8 embutidas); (4) reforços internos de `3,5 mm` nos 4 furos escareados radiais do colar, `tampa_rente` aparafusada por cima na ponte (`[-8,-24]` / `[8,-24]`), batentes TPU em rabo-de-andorinha e eliminação da dependência de `92–94`. |

### 03/12/2026 — Fixação oculta da capa frontal, disco LED, bocal cônico e padrão global de abraçadeiras

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-040** | **Padrão global de passagem de cabos: calha meia-cana + orifícios colineares (`5,2 × 2,6 mm`) para abraçadeira de nylon (padrão do arquivo `08_bracadeira_mesa.scad`)** | **Padrão obrigatório em todos os locais do projeto a partir de 04/12/2026** (cabeça, capa frontal, mira B, braçadeira/cano, interface e cesto/caixa elétrica): substituir passadores/alças simples por **calha semicircular meia-cana** com bochechas laterais (parede externa `≥ 2,4 mm`) e **2 orifícios colineares (`5,2 × 2,6 mm`, ponte curta imprimível sem suporte)** atravessando as bochechas e cruzando o fundo da meia-cana — a abraçadeira de nylon (`2,5–3,6 mm`) entra reta por um lado, passa por trás do chicote e fecha pela frente sem escorregar. **Diâmetro da calha por trecho:** `Ø 14 mm` no cano/externo (`08_bracadeira_mesa.scad`, 2× RJ45 + 16 AWG), `Ø 11 mm` no feixe principal (`05_capa_frontal_v2.scad` `alca_feixe_base()` em `270°` e `06_mira_b.scad` braço `−x` do `garfo_corpo()`), e `Ø 6 mm` nos fios finos do LED/capacitor (`05_capa_frontal_v2.scad` em `250°`). Replicar obrigatoriamente em `09_item4_interface.scad` e em qualquer nova peça com roteamento de cabos. *(Suportes de placas retangulares como ESCs e `XL4015` mantêm trilhos planos com rasgos `5,2 × 2,6 mm`.)* |
| **DEC-039** | **Capa frontal lisa fixada por 6 M3 pelo fundo + `disco_led` preso por 3 M3 ocultos no canal (12,2 mm) + difusor c/ ressaltos + bocal curto cônico (`Ø 47,6 → 50,0 mm`)** | Elimina todos os parafusos aparentes na frente e laterais: 6 parafusos M3 escareados entram pelo fundo da base (`corpo_v4`, faceados em `z = -41` p/ não encostar na mira) em 6 torres traseiras internas com rampa 45° (`60°/180°/300°` e `102°/222°/342°`). O `disco_led` (relevo `+5,0 mm`, traseira plana `z = 34,0` sem suporte) entra pela frente e fixa com 3 M3 escareados no piso do canal LED em 3 orelhas internas (`30°/150°/270°`), ficando escondidos atrás da dupla-face (`2,5–3 mm`) + anel WS2812B (`3,6 mm`) + vão óptico (`~5,6 mm`). O difusor PETG usa folga justa (`0,15 mm`) + 6 micro-ressaltos de encaixe (compatível com gotas de cola leve). Bocal encurtado (`bocal_h = 1,5 mm`) e alargado em cone `Ø 47,6 → 50,0 mm` dobra a tolerância angular da bola (`~7°`), reduzindo risco de raspar em lançamentos com efeito forte. Clipe do capacitor `1000 µF` movido para a face interna frontal da capa em `270°`. |

### 02/12/2026 — Alinhamento estrutural, fluxo de revisão e fechamento CAD Etapa B

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-038** | **Fixação do colar no garfo com 4 furos/insertos radiais** | Nos 2 braços inferiores (`y = −76 mm`), insertos horizontais ao longo de `±x` encontravam a casca cilíndrica do colar a ~47°. Girar os 4 blocos e furos escareados M3 na direção radial (`atan2(y, s·xw)`) deixa os parafusos 100% rentes à parede de 1,8 mm (`revisao/mira_b.scad` + `revisao/mira_b125r.scad`). |
| **DEC-037** | **Alojamento definitivo: `XL4015` no lado `−x` da ponte fixa + 3 ESCs na traseira do corpo** | Validado no OpenSCAD (8/8 colisões VAZIO em todo o curso): `XL4015` espelha o servo do giro dentro do furo superior do colar (`x = −31..−16`, `y = 47..98`, zero peso na inclinação, fácil acesso ao trimpot pela tampa rente com colunas realinhadas em `[-10, -24]` e `[10, -24]` sobre a ponte `y = 66`); 3 × `LittleBee 30A-S` na traseira de `corpo_v4()` em `30°/150°/245°` (livrando o furo `Ø 11` em `270°`, no fluxo de ar). |
| **DEC-036** | **Fluxo de revisão e impressão 3D: `revisao/` (`.scad`) → `Para impressao/` (`.stl`)** | A revisão acontece nos arquivos **`.scad`** dentro de `revisao/` (acompanhados de `revisao/renders/*.png` para conferência visual rápida, sem gerar `.stl` antecipadamente). Somente após o Allan revisar, ajustar e aprovar o `.scad`, o `.stl` definitivo é gerado em `Para impressao/` e o `.scad` aprovado é promovido para `SCAD/`. |
| **DEC-035** | **Reorganização modular da documentação em `docs/` e limpeza de `SCAD/`** | O arquivo compilado único tinha duplicações e contradições entre datas. Separado em documentos temáticos + este registro de decisões; originais preservados em `docs/arquivo/` e versões CAD superadas em `SCAD/arquivo/`. |
| **DEC-034** | **Altura da saída no cesto: `H = 155 mm` (centro do furo Ø 50 a `180 mm` do fundo)** | No modo mesa apoiado direto no tampo, a cabeça (`L = 125 mm`) inclinada a `+30°` para baixo desce `172,3 mm` abaixo do eixo do furo, e o colar desce `105,8 mm`. Com `H = 90 mm` (saída a `115 mm`), a cabeça batia na mesa e o painel `XT60 + 2×RJ45` (`y = -146..-106`) ficava abaixo do fundo. Em `H = 155 mm`, libera curso total de `-30°` a `+25°`, acomoda o painel a `34–74 mm` da mesa, iguala quase exatamente a altura da boca nos dois modos (~18 cm mesa vs. ~20 cm chão) e mantém ~210 bolas de capacidade num cesto de 50 cm (parametrizável após medição real). |
| **DEC-033** | **Adaptador `U → PVC 50` deslizável no `u_cesto` para Modo Chão** | Confirmado pelas fotos do TT-Robot (`docs/imagens/referencias/tt_robot_adaptador_u_pvc.png`). O `u_cesto` fica parafusado fixo no cesto; no Modo Mesa encaixa a cabeça direto e no Modo Chão desliza uma placa macho em cunha com luva DN 50 conectada à curva longa inferior. Troca rápida sem soltar parafusos no PP. |
| **DEC-032** | **Encaixe em cunha com furo passante opcional M3/M4 no topo do trilho** | Mantém o encaixe limpo por cunha 1:20 (sem lingueta elástica e sem alavanca de bike), mas adiciona 1 furo passante no topo do trilho (fora da varredura do colar) para inserção opcional de pino/parafuso de segurança contra subida acidental sob vibração a 4.500 rpm (~1,2–1,4 kg em balanço). |
| **DEC-031** | **Alojamento do buck `XL4015` (51 × 26 mm) validado no CAD** | Priorizar a **placa fixa** (evita somar massa na inclinação); caso não haja folga segura contra o colar/garfo no curso completo, mover para a traseira do corpo da cabeça junto aos 3 ESCs (somando ~25 g). |
| **DEC-030** | **Uso de 2 canais livres do `SN74AHCT125N` para os 2 servos; 3 ESCs diretos no ESP32** | O `74AHCT125` tem 4 canais e só 1 era usado (LED). Usar 2 canais nos servos eleva o PWM para 5 V (maior imunidade a ruído no cabo RJ45 de 2–3 m) sem comprometer os 3 pinos dos ESCs, que ficam livres em 3,3 V direto no ESP32 para testar **Bluejay / DSHOT bidirecional** na Fase 1.6. |

### 25/11/2026 — Alimentador (Fase 2)

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-029** | **Disco dosador em 2 pratos de bolo de MDF 25 cm × 5–6 mm** | Base cortada em anel de piso (`r 65–115`) + círculo interno (`Ø ~130`) para base do motor. Disco superior misto: recorte 2D em MDF (ponta de cunha ~3 mm endurecida com cola/CA) + cúpula com 12 estrias curvas e cubo impressos em PETG em sanduíche (3 × M3). Descartados: acrílico 5 mm e disco todo impresso. |
| **DEC-028** | **4 pedestais impressos em PETG com rolamentos `683ZZ` (`r ≈ 57 mm`)** | Posicionados a 45°/135°/225°/315°. Os rolamentos rodam numa pista de PETG (`1,5 mm`) colada sob o MDF, suportando o peso do disco e das bolas (~300 g) fora do redutor do motor. |
| **DEC-027** | **Acoplamento do disco com folga vertical (flange 6 mm + 2 pinos M3 × 20)** | Pinos deslizam em furos Ø 3,6 no cubo PETG (folga 2 mm abaixo, 12 mm acima). Permite sacar o disco puxando para cima (limpeza), evita desgaste de furo em D no PETG nas reversões e absorve pequenos desalinhamentos. |
| **DEC-026** | **Lâmina de saída + defletor de alimentação em espiral logarítmica** | Modelo TT-Robot: lâmina (`alfa` 30°/40°/50°, padrão 40°) logo após o furo (14°) desvia bolas sobre o disco; defletor (`beta` 35°, r 35–70 em 180°, opcional nos testes) guia bolas da cúpula para a faixa da cavidade. `moldura_dentro()` descartada abaixo de `z ~24` (colide com os discos). |

### 23/11/2026 — Revisão beta da câmara e flange do tubo

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-025** | **Primeiro teste físico da câmara com chanfro duplo de 45° (`camara_beta.scad`)** | Reduz o vão no piso de 16,5 para 13,9 mm; sem colisão em 58 poses até 35°. Imprimir `nariz_beta` + `tubo_beta` com calços de ângulo fixo; só adotar lingueta flexível ou pivô deslocado (`SCAD/arquivo/camara_piso.scad`) se travar fisicamente. |
| **DEC-024** | **Afastar parafusos do flange do tubo móvel para `r ≈ 30,5` (flange Ø 71)** | Em `r = 29` o poço Ø 6,2 comia 1,1 mm da parede externa do tubo (`r = 27`). Aumentar `flange_r` para `35,5`, mover ressaltos do corpo e retestar colisões na mira. |

### 22/11/2026 — Fechamento da Mira B, estética, cabeamento e compras AliExpress

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-023** | **Encaixe da cabeça nos trilhos em U por cunha 1:20 (sem lingueta, sem alavanca, sem ímã)** | Lingueta PETG descartada por fadiga/desgaste; alavanca de bicicleta descartada no cesto (ficaria no meio das bolas) e mantida só como plano B. Refinada pela **DEC-032** (furo opcional de segurança no topo). |
| **DEC-022** | **Estética final da cabeça: frente triângulo + disco Ø 84 com anel LED 72/54; tampa rente ao colar; traseira aberta** | Colar redondo `r = 104`, parede `1,8 mm` (~216 g) preso ao garfo por 4 braços com insertos M3; tampa rente (`fresta 0,8 mm`); traseira aberta (rascunho de escudo descartado). |
| **DEC-021** | **Eixo do giro com 608ZZ mais afastados (`y 50–76`, 19 mm entre centros) + parafuso `M8 × 40`** | Reduz balanço/jogo do garfo; M8 do giro passou de 30 para 40 mm. Batentes macios em TPU modelados para giro (±32,5°) e inclinação (−28°/+33°). |
| **DEC-020** | **12 V da cabeça em fio de silicone paralelo 16 AWG; adaptadores de hélice de reserva não comprados** | 16 AWG suporta o fusível de 15 A com queda ~0,8 V em 3 m e flexibilidade nos laços da mira. Adaptador do 4º motor serve de reserva. |
| **DEC-019** | **Servos alimentados a 6,5 V (XL4015); parafusos M3 em toda a cabeça (inclusive placas de motor)** | DS3218 PRO aceita até 6,8 V (ganha torque/velocidade). Unificação para M3 elimina insertos/parafusos M4 e usa os 50 insertos M3 já comprados. |
| **DEC-018** | **`L = 125 mm` confirmado; sem pré-inclinação trocável; mola de compensação condicional** | Simulações com `L = 105–115 mm` colidem capa da frente com os servos; `L = 120` ganha só ~4% de torque. Zero acertado no estriado + firmware. Pino da biela do giro movido para a barra do garfo (`+x = 25 mm`). |

### 21/11/2026 — Arquitetura elétrica, Mira B, impressora própria e metas top de linha

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-017** | **2º cabo de rede dedicado ao anel de LED + 2º buck LM2596 (5 V) + conversor `SN74AHCT125N`** | Evita faltar vias no RJ45 de sinais e garante alimentação limpa para 24 LEDs WS2812B (~30% brilho ≈ 0,4 A) e nível lógico 5 V no DIN. Cabos comprados prontos (2 m e 1 m) serão cortados ao meio e soldados (sem alicate de crimpar). |
| **DEC-016** | **Mira B: servos fora dos eixos ligados por bielas impressas com `683ZZ` (1:1, alavancas 25 mm)** | Referência AIMY; elimina carga lateral nos servos e zera folga de rótulas (rótulas M3 compradas só como plano B). Servo do giro fixo ao lado da ponte; servo da inclinação no garfo sob a câmara. |
| **DEC-015** | **Impressão 3D em casa com Bambu Lab A1 (sem AMS), estrutural em PETG** | Substitui impressão por serviço. Mesa 256 mm (`max_peca = 240 mm`). PETG em toda a estrutura; TPU em batentes/buchas; PLA só em gabaritos. Serviço fica apenas como reserva para ASA/nylon-CF se as placas de motor aquecerem demais. |
| **DEC-014** | **Caixa elétrica termoplástica (25 × 19,6 × 10 cm) na traseira do cesto, sem botão de emergência dedicado** | 220 V isolado dentro da caixa; parada pelo interruptor da tomada IEC C14 (trocar fusível 10 A por **T2A 5 × 20 mm**). Botoeiras Metaltex compradas ficam para a oficina. Furos caixa ↔ cesto abaixo do fundo falso. |
| **DEC-013** | **Metas niveladas aos robôs top de linha (PongBot Nova/Omni/Halo S Pro)** | Velocidade 2–15 m/s; efeito 60 r/s mínimo / 100 r/s alvo com controle 360° pelas 3 rodas; cadência 20–90 bolas/min (90/min para bola repetida; com troca de efeito o firmware segura o disco durante a rampa ≥ 0,5 s). |
| **DEC-012** | **Geometria da cabeça v1.1–1.4 + trilhos em U + câmara para 35° (limite firmware 30°)** | 3 rodas a 120° (1 em cima + 2 embaixo), aperto inicial Ø 37,5 mm (`δ = 1,25 mm`, `R = 50,75 mm`, regulagem ±3 mm, gabaritos `δ = 0,75–2,25`), inclinação `−30° a +25°`, giro `±25°`, altura fixa ~20 cm no modo chão. Ventosas descartadas; fixação na mesa por braçadeira com 2 manípulos `M6 × 110 mm`. |
| **DEC-011** | **Capa frontal triangular de pontas arredondadas + anel de LED em volta da boca; cano transparente descartado** | Contorno mínimo (`R = 48 mm` nas pontas) sem colisão das rodas no curso máximo; anel WS2812B 24 LEDs com difusor translúcido substitui 3 janelas laterais. |

### 19–20/11/2026 — Arquitetura base e compras iniciais

| ID | Decisão | Justificativa / Impacto |
|---|---|---|
| **DEC-010** | **Mira por 2 servos `DS3218 PRO` 20 kg 180° + rolamentos `608ZZ`** | Substitui NEMA17 + TMC2209 + correias + fins de curso. Reduz custo, complexidade e peso na cabeça (mesma abordagem TT-Robot/AIMY). |
| **DEC-009** | **Alimentador modelo TT-Robot com motorredutor `JGB37-520` 12 V 60 rpm + encoder Hall (3,3 V) + ponte H `BTS7960`** | Empurrão positivo em cunha (2 bolas/volta) em vez de funil; encoder conta bolas e detecta travamento; BTS7960 permite reversão automática. |
| **DEC-008** | **Lançador 3 rodas: 3 × `A2212 1000KV` + `LittleBee 30A-S DSHOT` + rodas espuma `Kyosho 36237-42B` (Ø 64 × 26 mm, Shore 42)** | Potência com sobra (~12.000 rpm sem carga para alvo de ~4.500 rpm); 3 rodas permitem efeito 360° sem girar a cabeça no próprio eixo. |
| **DEC-007** | **Controle por `ESP32 DevKit V1 30P` + App Web Bluetooth (Android Chrome)** | Celular do Allan é Android → Web Bluetooth confirmado. Alimentação principal em 12 V (fonte colmeia 12 V / 10 A + fusível lâmina 15 A). |
| **DEC-006** | **Cano PVC esgoto DN 50 (DI 47,5 mm) + 2 curvas longas; cesto cilíndrico Ø ~24 cm** | Validado no teste 0.5 do cano; juntas alisadas com Durepoxi; fixação no cesto apenas mecânica (PP não aceita cola). |

---

## 2. Decisões pendentes (com gatilho definido)

| ID | Pendência | Quando decidir |
|---|---|---|
| **PEND-01** | **Ajuste fino de parâmetros CAD com medidas reais** (cesto — inclusive verificar conicidade —, motor A2212 + perfil do adaptador de hélice, rodas Kyosho, DS3218 + braço 25T, JGB37-520 + flange, anel de LED, XL4015) | Ao retornar de viagem (~09/12/2026) usando [`docs/medicoes-reais.md`](medicoes-reais.md) |
| **PEND-02** | **Furo do sextavado 12 mm (5 ou 6 mm) e validação de concentricidade no adaptador de hélice** | Ao medir o adaptador real do A2212 (antes do Lote 2) |
| **PEND-03** | **Posição final do `XL4015` (placa fixa vs. traseira do corpo) e suporte dos 3 ESCs** | Etapa B (revisão CAD 1.4 em andamento) |
| **PEND-04** | **Teste físico da câmara `nariz_beta` + `tubo_beta`** (definir se precisa lingueta no piso, limite de inclinação para cima ou pivô deslocado) | Primeira impressão na Bambu Lab A1 |
| **PEND-05** | **Bluejay / DSHOT bidirecional nas `LittleBee 30A-S` (inclusive com cabo RJ45 de 2 m)** vs. curvas calibradas por motor (AIMY) + tacômetro laser | Fase 1.6 (bancada) |
| **PEND-06** | **Gabarito ideal de aperto (`δ = 0,75 / 1,25 / 1,75 / 2,25 mm`) e perfil de roda (reto vs. côncavo/TPU)** | Fase 1.7 (testes de dispersão e spin 60–100 r/s em 240 fps) |
| **PEND-07** | **Material definitivo das placas de motor (PETG vs. ASA/nylon-CF/alumínio)** | Fase 1.7 (após medir temperatura em uso contínuo) |
| **PEND-08** | **Comprimento exato dos 2 patch cords extensores (1 m vs. 1,5 m)** | Ao fechar o desenho da coluna no modo chão e medir a distância real cesto → cabeça |
| **PEND-09** | **Necessidade de defletor de alimentação, ângulo da lâmina (30°/40°/50°) e retenção axial do disco dosador na reversão** | Fase 2 (testes físicos no cesto cheio) |
| **PEND-10** | **Mola de compensação na inclinação** | Fase 3 (se o servo DS3218 aquecer/tremer sob carga) |
| **PEND-11** | **Tabela de cores e animações do anel de LED WS2812B por tipo de efeito** | Fase 5 (firmware integrado) |
