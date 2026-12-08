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

## 3. Cesto Plástico (`SCAD/item4_rascunho.scad`, `SCAD/disco_v1.scad`, `SCAD/pedestal_v1.scad`)

| Cota | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| Altura total interna do cesto | `~500` | — | | Anúncio citava 33 cm (verificar!) |
| Espessura da parede de PP | `3,0` | parede em `item4` | | |
| **Ø interno junto ao fundo** | `234,0` (`R 117`) | `R_cesto` | | **CRÍTICO para checar conicidade!** |
| **Ø interno na altura da saída (`~180 mm`)** | `234,0` (`R 117`) | `R_cesto`, `cesto_r` | | Se for cônico, usar o Ø nesta altura para o disco e para `u_cesto` |
| **Ø interno perto da boca** | `234,0` | — | | Calcula o ângulo de conicidade da parede |
| Ø externo na altura da saída (`~180 mm`) | `240,0` (`r 120`) | `cesto_r` | | Define curvatura das costas do `u_cesto` e suportes da caixa |

## 4. Motorredutor `JGB37-520`, Flange `6 mm` e MDF (`SCAD/pedestal_v1.scad`, `SCAD/disco_v1.scad`)

| Componente / Cota | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| `JGB37-520`: Ø corpo + comprimento total (com encoder) | Ø 37 × ~68 | `mot_d`, `mot_l` | | Confirmar cabo PH2.0 6P e posição do conector no fundo |
| Face do redutor: círculo `6× M3`, ressalto e **excentricidade** | `Ø 31` / `Ø 12 × 5,5` / **`ecc = 7,0`** | `mot_pcd`, `mot_boss_*`, `ecc_mot` | | **CRÍTICO:** confirmar no paquímetro se a excentricidade real é `6,8` ou `7,0 mm`! |
| Eixo do motorredutor: Ø, comprimento livre e chanfro em D | `Ø 6,0` / `21,0` total (`15,5` livre) | `mot_eixo_l` | | |
| Flange rígida `6 mm`: Ø base, altura total, círculo dos furos e rosca | `Ø 22` / `h = 12` (`10+2`) / `Ø 16` | `fl_*`, `pino_r` | | Confirmar se os 4 furos M3 em `Ø 16` são roscados ou passantes (`2 × M3 × 12`) |
| Kit c/ 2 tabuleiros MDF 25 cm: espessura real e Ø real | `6,0` / `250` | `t`, `mdf` | | Conferir planicidade e espessura real (paquímetro) antes de cortar |

## 5. Outros conferíveis na bancada

| Item | O que conferir | Situação |
|---|---|---|
| Caixa elétrica termoplástica | Dimensões internas reais (`240 × 190 × 90 mm`) + espaço com fonte colmeia deitada + IEC C14 | [ ] |
| Fonte colmeia `12 V / 10 A` | Dimensões externas, posição dos bornes 220 V (para modelar a tampa isolante) e furos de fixação | [ ] |
| Emendas RJ45 keystone (3 antigas + 3 novas) | Confirmar dimensões do rasgo de painel (`painel()`) e que ao menos 4 são acopladores fêmea-fêmea | [ ] |
| Insertos M3 (`4,6 × 5,7`) + pontas 900M | Confirmar se o adaptador 900M encaixa no ferro do Allan; testar aperto no `cupom_teste.scad` | [ ] |
| Cano PVC esgoto `DN 50` + 2 curvas 90° (ponta × bolsa, NBR 5688) | Medir **Ø externo real do cano/ponta** (`de_cano`, NBR 5688 `~50,7 mm`; `cano_de` em `08_bracadeira_mesa.scad` = `50,8`), **Ø interno real da ponta lisa da curva** (`di_cano`, nominal `47,5 mm` → define `espiga_de = di_cano - 0,3` em `09_item4_interface.scad`, **CRÍTICO** p/ encaixe da espiga interna!) e **comprimento reto interno útil da ponta antes da curva** (`espiga_comp`, nominal `22 mm`) | [ ] |
