# Ficha de Medições Reais (Recebimento com Paquímetro)

Versão 1.0 — 02/12/2026 · Preencher quando as peças físicas forem medidas no retorno da viagem (~09/12/2026). Cada cota está ligada diretamente ao arquivo e parâmetro OpenSCAD que ela controla.

> **Como usar:** preencher a coluna **Medido (mm)** e anotar qualquer desvio relevante na coluna **Obs.**. Depois atualizamos os parâmetros de uma só vez e rodamos a bateria de colisão antes de exportar os STLs finais.

---

## 1. Rodas `Kyosho 36237-42B` e Motor `A2212 1000KV` (`SCAD/cabeca_v2.scad`)

| Componente / Cota | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| Quantidade de rodas recebidas | 4 un. | — | | Confirmar se vieram 4 (2 pares) |
| Diâmetro externo de cada roda (4 rodas) | `64,0` | `roda_d` | | Diferença entre as 3 escolhidas deve ser `< 0,3 mm` |
| Largura da roda | `26,0` | `roda_l` | | |
| Profundidade e encaixe do sextavado 12 mm | — | `folga_adaptador` | | Conferir profundidade até o batente |
| Diâmetro externo do motor `A2212` | `27,5` | `motor_d` | | |
| Comprimento do corpo do motor (sem eixo) | `30,0` | `motor_l` | | |
| Furação da base do motor (cruzeta M3) | `16,0 × 19,0` | `cruz_a`, `cruz_b` | | Conferir rosca M3 e comprimento máx. do parafuso sem tocar bobina |
| Comprimento total com adaptador de hélice | — | `folga_adaptador` | | |
| **Perfil do adaptador de hélice (CRÍTICO p/ Lote 2)** | M5 ou M6 | — | | Medir Ø da rosca, Ø e comprimento da parte lisa (se existir!) antes de comprar os sextavados 12 mm |

## 2. Servos `DS3218 PRO` e Eletrônica da Cabeça (`SCAD/mira_b.scad`, `SCAD/estetica.scad`)

| Componente / Cota | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| Corpo do `DS3218 PRO` (C × L × A) | `40 × 20 × 40,5` | `sv_*` em `mira_b.scad` | | Medir corpo abaixo e acima das abas |
| Distância entre furos das abas do servo | `49,5 × 10,0` | mesa dos servos | | Conferir Ø dos furos nas abas |
| Braço de alumínio 25T: furos e distância ao eixo | `25,0` (alvo) | `alav` | | **CRÍTICO:** confirmar se existe furo em `25 mm` e qual a rosca/Ø do furo (M3?) |
| ESC `LittleBee 30A-S` (C × L × E) | `~35 × 17 × 5` | suporte ESC (Etapa B) | | Medir com termorretrátil e saída de fios |
| Buck `XL4015 CC/CV` (C × L × A + furos) | `~51 × 26 × 15` | suporte XL4015 (Etapa B) | | Medir altura do dissipador e distância entre furos de fixação |
| Anel de LED `WS2812B` 24 LEDs (Ø ext / Ø int / esp.) | `72,0 / 54,0` | `anel_de`, `anel_di` | | Conferir lado da solda dos fios e espessura total com LEDs |
| Capacitor `1000 µF / 25 V` (Ø × A) | `~10 × 17` | berço frontal | | Conferir para o espaço atrás do disco Ø 84 |
| Receptor IR 5 mm | 2 pinos / Ø 5 | `ir_d` (`5,2`) | | Confirmar se é fototransistor ou fotodiodo (testar com multímetro) |

## 3. Cesto Plástico (`revisao/09_item4_interface.scad`, `10_disco_v1.scad`, `11_pedestal_v1.scad`, `12_lamina_v1.scad`) — ✅ MEDIDO EM 10/12/2026 (DEC-052)

| Cota | Valor nominal anterior | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| Altura total interna do cesto | `~500` | — | **`555,0`** | `55,5 cm` internos; sobram `~30,1 cm` úteis acima do disco (`~210 bolas`) na Opção A |
| Espessura da parede de PP | `3,0` | `cesto_par` | **`2,1`** | Mais flexível (~34% de rigidez vs 3 mm) → reforçado pela aba MDF integrada em `contra_chapa_inf` + 3 suportes de parede |
| Ressaltos internos ("dentes") | *Inexistente* | `n_dentes`, `dente_*` | **4× (`1,5 × 3,5 mm`, `h = 0..225 mm`)** | Alinhados em `45°/135°/225°/315°` (frente `0°` e suportes `90/180/270°` em parede 100% lisa!); piso falso subido p/ `H = 231 mm` (face inf. MDF em `225 mm` apoiada sobre os dentes) |
| **Ø interno útil junto ao fundo (`h = 0`)** | `234,0` | — | **`~219,0`** *(entre dentes)* / `~223,0` *(liso)* | Compatível com conicidade `0,66°` |
| **Circunferência ext. / Ø na altura dos dentes (`h = 225 mm`)** | `240,0` | — | **`C = 730,0` → `Ø ext 232,4` / `Ø int liso 228,2`** | Disco máximo confirmado no cesto físico: **`Ø ≤ 225 mm`** → adotado **`Ø 224,0 mm` (`R_disco = 112,0`)** |
| **Ø interno liso na altura da saída (`h = 256 mm`)** | `234,0` (`R 117`) | `R_cesto` | **`228,8` (`R 114,4`)** | Usado em `10`/`11`/`12`/`13` (`xc = 92,5`, `r_dome = 67`, `r_rol = 60`) |
| **Ø externo na altura da saída (`h = 256 mm`)** | `240,0` (`r 120`) | `cesto_r_ext` | **`233,0` (`r 116,5`)** | Define curvatura de `u_cesto`, `contra_chapas`, `painel` e suportes da caixa |
| **Ø externo / interno na boca (`h = 555 mm`)** | `240,0 / 234,0` | `cesto_cone_deg` | **`240,0` ext / `235,8` int** | Conicidade real fechada em **`cesto_cone_deg = 0,66°`** |

## 4. Motorredutor `JGB37-520`, Flange `6 mm` e MDF (`revisao/11_pedestal_v1.scad`, `10_disco_v1.scad`) — 🔄 QUASE COMPLETA (22/12/2026 — só confirmar `mot_pcd = Ø 31 mm`)

| Componente / Cota | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| `JGB37-520`: Ø corpo + comprimento total (com encoder) | Ø 37 × ~68 | `mot_d`, `mot_l` | **`Ø 36,4 × ~62,7`** | Aplicado em `11_pedestal_v1.scad` v4.1 (`mot_d = 36,4`, `mot_l = 62,7`) |
| Face do redutor: círculo `6× M3`, ressalto e **excentricidade** | `Ø 31` / `Ø 12 × 5,5` / **`ecc = 7,0`** | `mot_pcd`, `mot_boss_*`, `ecc_mot` | **`mot_pcd`: confirmar `Ø 31,0` / ressalto `Ø 11,8 × 5,5` / `ecc = 7,0` confirmado!** | **PENDÊNCIA RÁPIDA:** `mot_pcd` veio preenchido `Ø 36,4` (Ø externo da caixa repetido) — mantido `Ø 31,0 mm` nominal no CAD aguardando confirmação física do Allan antes do STL de `suporte_motor_imp` |
| Eixo do motorredutor: Ø, comprimento livre e chanfro em D | `Ø 6,0` / `21,0` total (`15,5` livre) | `mot_eixo_l` | **`Ø 5,9` / `21,0` total (`14,5` livre)** | Aplicado em `11_pedestal_v1.scad` v4.1 |
| Flange rígida `6 mm`: Ø base, altura total, círculo dos furos e rosca | `Ø 22` / `h = 12` (`10+2`) / `Ø 16` | `fl_*`, `pino_r` | **`Ø 21,8` / `h = 11,9` (`9,8 + 2,1`) / `Ø 16,0` (`pino_r = 8,0`)** | **4 furos M3 passantes** (travados com 2 porcas M3 por cima da aba da flange — alívio modelado em `cubo_imp` v4.1) |
| Kit c/ 2 tabuleiros MDF 25 cm: espessura real e Ø real | `6,0` / `250` | `t`, `mdf` | **`6,3` / `250`** | Aplicado em `10_disco_v1.scad` v3.1 e `11_pedestal_v1.scad` v4.1 (`t = 6,3`, `mdf = 6,3`, `H = 231,3` mantendo face inferior em `h = 225,0 mm` sobre os 4 ressaltos) |

## 5. Outros conferíveis na bancada

| Item | O que conferir | Situação |
|---|---|---|
| Caixa elétrica termoplástica | Dimensões internas reais (`240 × 190 × 90 mm`) + espaço com fonte colmeia deitada + IEC C14 | [ ] |
| Fonte colmeia `12 V / 10 A` | Dimensões externas, posição dos bornes 220 V (para modelar a tampa isolante) e furos de fixação | [ ] |
| Emendas RJ45 keystone (3 antigas + 3 novas) | Confirmar dimensões do rasgo de painel (`painel()`) e que ao menos 4 são acopladores fêmea-fêmea | [ ] |
| Insertos M3 (`4,6 × 5,7`) + pontas 900M | Confirmar se o adaptador 900M encaixa no ferro do Allan; testar aperto no `cupom_teste.scad` | [ ] |
| Cano PVC esgoto `DN 50` + 2 curvas 90° (ponta × bolsa, NBR 5688) | **Medido 22/12/2026:** **Ø externo real da ponta lisa = `50,6 mm`** (`de_cano = 50,6`), **Ø interno real da ponta lisa = `46,4–46,5 mm`** (`di_cano = 46,45`), curva confirmada **Ponta × Bolsa** (bolsa p/ cano vertical de prolongamento) → aplicado em `09_item4_interface.scad` v3.2 (luva externa grossa `3,5 mm`, `luva_di = 50,85 / luva_de = 57,85 mm`). **Pendente conferência rápida:** comprimento reto útil da ponta antes da dobra (`curva_ponta_prof = 22 mm`) | [~] |
| Porcas sextavadas reais (entre faces paralelas) | **M6 = `9,6 mm`** (medido 10/12 → `porca_m6_ch = 10,15` em `08`); **M8 = `12,7 mm`** (medido 10/12 → `m8_ch = 12,9` em `06` p/ `b_garfo_imp`); M3 (`~5,5`) e M5 (`~8,0`) pendentes | [~] |
