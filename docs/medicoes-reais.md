# Ficha de Medições Reais (Recebimento com Paquímetro)

Versão 2.3 — 02/01/2027 · **Fonte única de conferência física (`PEND-01` — ✅ 100% ENCERRADA!)** para revisão e exportação de todos os STLs em [`Para impressao/`](../Para%20impressao/). Cada cota está ligada diretamente ao arquivo e parâmetro OpenSCAD que ela controla.

> **Como medir sem erro:**
> - **Entre centros (furos / PCD):** meça da **borda esquerda de um furo até a borda esquerda do outro furo** (ou da borda interna + diâmetro de 1 furo). Nunca confunda o diâmetro externo do corpo com o círculo dos furos!
> - **Entre faces (porcas sextavadas):** apoie os bicos do paquímetro em **2 faces planas paralelas opostas** (não nos cantos/vértices).
> - **Envelope externo:** informe sempre na ordem **Comprimento × Largura × Altura** (incluindo dissipadores, indutores, termorretrátil ou abas quando pedido).

---

## Resumo do Status (`02/01/2027` — **6/6 blocos 100% medidos ✅**)

| Bloco | O que destrava | Status |
|---|---|---|
| **Seção 1 — Painel Frontal do Cesto (`09`)** | `painel_imp` + `trava_xt60_imp` (`SCAD/09`) | ✅ **100% Medido e STLs Exportados** *(Placa 8 — 23–30/12)* |
| **Seção 2 — Mira B + Colar (`06` / `07`)** | **9 arquivos / 20 sólidos** (`SCAD/06` e `SCAD/07`) | ✅ **100% Medido e STLs Exportados** *(Placas 9A/9C/10B — v3.3 29/12)* |
| **Seção 3 — Cabeça Lançadora (`04` / `05`)** | **6 arquivos / 8 sólidos** (`SCAD/04` e `SCAD/05`) + **Lote 2 definido** | ✅ **100% Medido e STLs Exportados** *(Placas 11A/12B/13E — 24/12)* |
| **Seção 4 — Eletrônica no Fundo, Porta Traseira & Caixa ESP32 (`14` / `15` / `18` — DEC-053)** | `tampa_220v_imp`, `berco_fonte_imp`, `par_orelhas_tampa_220v_imp`, `moldura_traseira_imp`, `trava_iec_imp`, `contra_moldura_imp`, `porta_traseira_imp`, `2× grade_vent_imp` + **5 STLs Caixa ESP32 (`18` v1.1)** | ✅ **100% Medido e STLs Exportados** *(Placas 14A–14C & 16 — 28/12–02/01)* |
| **Seção 5 — Cesto Plástico (DEC-052) + PVC DN 50 + Porcas M6/M8** | `u_cesto`, `contra_chapas`, `suporte_parede`, `lamina`, `u_cano_luva`, `adaptador_pvc`, `bracadeira` | ✅ **100% Medido e Impresso** *(Placas 2, 5, 6 e 7A)* |
| **Seção 6 — `JGB37-520`, Flange `6 mm` e MDF `6,3 mm`** | `cupula`, `bucha_608`, `suporte_motor`, `cubo`, `3× mancal_608` (`SCAD/10` e `SCAD/11`) | ✅ **100% Medido e Impresso** *(Placas 4, 7A e 7C)* |

---

## 1. Painel Frontal do Cesto (`revisao/09_item4_interface.scad`) — ✅ MEDIDO EM 23/12/2026 (100% COMPLETO)

> Destrava **`painel_imp`** e **`trava_xt60_imp`** e conclui **100%** das peças de `09_item4_interface.scad` (v3.5 auditada **`APROVADO`** em 23/12, aguardando aprovação do Allan para exportar STLs).

| Componente / Cota | Como medir | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|---|
| **`XT60H-F` (fêmea)** — bico frontal (L × A × Prof.) | Seção do bico frontal amarelo que entra no rasgo do painel | `~15,8 × ~8,1` *(antigo)* | `xt60_w = 14,1`, `xt60_h = 6,6`, `z_xt_back = z_p_frente - 8,2` | **`13,8 × 6,3 × 8,3`** | Aplicado em `09_item4_interface.scad` v3.5 |
| **`XT60-F` (sem capinha — medido 29/12)** — corpo traseiro atrás do painel | Corpo amarelo real sem capinha `H` que encosta atrás de `z_xt_back` | — | cavidade `trava_xt60` v3.9: `16,5 × 8,2 mm`, batente `42,6°` em `7,67 mm` | **`16,1 × 7,8 × 7,6`** | Aplicado em `SCAD/09_item4_interface.scad` **v3.9** (`trava_xt60_imp` compacta, zero recuo) |
| **`XT60H-F`** — chanfro do lado `+` | Chanfro em 45° nos 2 cantos do lado positivo | `2,4` *(antigo)* | `xt60_ch = 2,0` | **`2,0`** | Aplicado em `09_item4_interface.scad` v3.5 |
| **`XT60-F`** — 2 terminais de solda traseiros | Copinhos de latão (passo `7,2 mm`, `Ø 4,5 × ~5,5 mm`) p/ fios `16 AWG` + termoretrátil | — | saída oblonga `13,0 × 5,8 mm` (`tr_xt_h = 11,6 mm`) | **`±3,60 mm` (`Ø 4,5`)** | Trava traseira v3.9 (`2× M3`, abas planas em `Z = 0`, `0,0%` overhang, `1,3–1,8 g`) |
| **`XT60H-M` (macho — medido 29/12)** — saia externa (L × A × C) | Saia amarela que abraça por fora o bico do `XT60H-F` | — | poço frontal `16,3 × 8,8 mm` + rampa `42,5°` | **`15,5 × 8,0 × 12,0`** | Aplicado em `SCAD/09_item4_interface.scad` **v3.8** (`painel_imp` v3.8) |
| **`RJ45 Keystone` (fêmea-fêmea branco)** — quantidade | Contar quantos acopladores têm entrada RJ45 dos **dois lados** | `≥ 4 un.` | — | **`6 un.` disponíveis** | 2 no painel + 2 na emenda Modo Chão = 4 un. (**DEC-053** dispensou caixa externa) |
| **`RJ45 Keystone`** — corpo e batentes (modelo exato `adaptadore_rj45.scad` 29/12) | Corpo + batentes laterais `±X` + aba `-Y` + gancho elástico `+Y` | `14,2 × 16,2` | frente faceada `14,60 × 16,50 mm` + torre traseira `42 × 27,3 mm` c/ barra *snap-in* `2,50 mm` | **Corpo `14,30 × 16,20 × 32,20`** / **batentes `±X` `15,90 × 7,90` em `10,00..11,50`** / **dente `+Y` `9,00` em `8,70` (`alt. 21,60`)** / **aba `-Y` `7,20` em `8,30`** | Aplicado em `SCAD/09_item4_interface.scad` **v3.8** (100% faceado pela frente + clique oculto traseiro — sem `trava_rj45_imp`!) |
| **Porca sextavada `M3`** | Medida **entre 2 faces paralelas** da porca | `~5,5` | `m3_porca_ch = 5,55` | **`5,3`** | *(M6 = `9,6 mm` e M8 = `12,7 mm` já medidos na Seção 5)* |
| **Porca sextavada `M5`** | Medida **entre 2 faces paralelas** da porca | `~8,0` | `m5_porca_ch = 7,95` | **`7,7`** | Aplicado em `09_item4_interface.scad` (`contra_chapas` já impressas seguem compatíveis) |

---

## 2. Mira B e Colar Traseiro (`revisao/06_mira_b.scad`, `07_mira_b125r.scad`) — ✅ MEDIDO EM 23/12/2026 (100% COMPLETO)

> Destrava **9 arquivos / 20 sólidos**: `b_ponte_imp`, `b_garfo_imp`, `b_suporte_incl_imp`, `b_alavanca_incl_imp`, `b_biela_giro_imp`, `b_haste_incl_imp`, `b_buchas_imp` (12 un.), `x_colar_imp` e `b_tampa_rente_imp` (**v3.1/v2.1 auditadas `APROVADO` em 23/12 — 54/54 CGAL `PASS_VAZIO`**, aguardando aprovação p/ STLs).

| Componente / Cota | Como medir | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|---|
| **`DS3218 PRO`** — corpo (C × L × A) | Somente o bloco retangular do servo (**sem eixo e sem as abas laterais**) | `40,5 × 20,0 × 40,0` *(antigo)* | `sv_l = 40,0`, `sv_w = 20,4`, `sv_h = 40,5` | **`40,0 × 20,4 × 40,5`** | Aplicado em `06_mira_b.scad` v3.1 |
| **`DS3218 PRO`** — posição do eixo 25T | Distância do **centro do eixo estriado** até a face externa mais próxima do corpo | `10,0` | `sv_eixo = 10,0` | **`10,0`** | Confirmado igual ao nominal |
| **`DS3218 PRO`** — altura do eixo/ressalto | Quanto o ressalto + eixo estriado sobe **acima da tampa superior** do corpo | — | `sv_eixo_h = 5,1` | **`5,1`** | Aplicado em `06_mira_b.scad` v3.1 |
| **`DS3218 PRO`** — comprimento total com abas | Ponta-a-ponta incluindo as 2 abas laterais de fixação | `54,5` | `sv_orelha_l = 54,5` | **`54,5`** | Confirmado igual ao nominal |
| **`DS3218 PRO`** — espessura das abas | Espessura da aba plástica onde passam os 4 parafusos | `2,5` *(antigo)* | `sv_orelha_t = 3,0` | **`3,0`** | Aplicado em `06_mira_b.scad` v3.1 |
| **`DS3218 PRO`** — altura das abas desde o fundo | Da **base inferior do servo** até a **face inferior** (e face superior) das abas | `28,0` *(antigo)* | `sv_orelha_h = 27,6` | **`27,6`** *(base→inf.)* / **`~31,0`** *(base→sup.)* | **Ressalto central `1,4 × 6,2 × 2,5 mm`** na face superior de cada aba → 2 rasgos de alívio dedicados abertos em `ponte_giro()`! |
| **`DS3218 PRO`** — furos das abas (entre centros) | Distância **entre centros** dos 4 furos (comprimento × largura) | `49,5 × 10,0` *(antigo)* | `furos_servo = [-14,4, 34,4]`, `furos_servo_w = 4,8` | **`48,8 × 9,6`** | Aplicado em `ponte_giro()` e `suporte_servo_incl()` |
| **Braço alumínio `25T` — distâncias dos furos (CRÍTICO!)** | Do **centro do eixo 25T** até o **centro de cada furo** disponível no braço | `22,0` *(antigo)* | `alav = 20,0` | **`20,0` e `24,0`** *(apenas 2 furos)* | Adotado **`alav = 20,0 mm`** em toda a cinemática 1:1 |
| **Braço alumínio `25T`** — rosca/Ø dos furos, espessura e cubo | Confirmar rosca `M3`, espessura da haste e altura do cubo no eixo | `M3` | `arm_t = 5,9`, `arm_ext = 6,9`, `sv_incl_x = 62,9` | **`M3` roscado** / **`5,9`** *(extremos e cubo)* / **`3,8`** *(meio)* | Buchas pino B recalculadas (`1,5 mm` giro / `2,2 mm` incl.); preservado `fl_x = 50,0 mm` |
| **Buck `XL4015 CC/CV`** — envelope máximo (C × L × A) | Comprimento × Largura × Altura total **incluindo dissipador, indutor e trimpot** | `51,0 × 26,0 × 15,0` *(antigo)* | `xl_l = 51,5`, `xl_w = 27,0`, `xl_h = 13,6`, `xl_x0 = -30,1` | **`51,5 × 27,0 × 13,6`** | Berço na ponte atualizado com 2 abraçadeiras DEC-040 |

---

## 3. Cabeça Lançadora (`revisao/04_cabeca_v2.scad`, `05_capa_frontal_v2.scad`) — ✅ MEDIDO EM 24/12/2026 (v2.3 auditada — aguardando aprovação DEC-036)

> Destrava **6 arquivos / 8 sólidos**: `placa` (3×), `corpo_v4_imp`, `capa_imp`, `disco_imp`, `difusor_imp`, `tampa_tras_imp` (**v2.3 auditada `APROVADO`, 33/33 CGAL `PASS_VAZIO`, 100% Zero-Suporte**) — e **definiu o Lote 2** (Opção B: sextavados `12 mm` furo `5 mm` esp. `5–6 mm` + porcas M5 autotravantes + capacitores `1000 µF / 25 V` `Ø 10 mm`).

| Componente / Cota | Como medir | Valor nominal no CAD | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|---|
| **Rodas `Kyosho 36237-42B`** — quantidade recebida | Conferir se chegaram 4 rodas (2 pares) | `4 un.` | — | **`4 un.`** | 2 pares recebidos |
| **Rodas `Kyosho`** — Ø externo (todas as 4 rodas) | Ø externo de cada uma das 4 rodas | `64,0` *(antigo)* | `roda_d = 64,5` | **2× (`64,5` e `64,3`) + 2× (`64,6` e `64,9`)** | Adotadas as 3 mais próximas (`64,3 / 64,5 / 64,6`, variação `0,3 mm`, **`roda_d = 64,5`**; `64,9` de reserva) |
| **Rodas `Kyosho`** — largura total | Largura do pneu/aro de face a face | `26,0` | `roda_l = 26,0` | **`26,0`** | Confirmado igual ao nominal (`u_flange = 84,0` e `lobo_c` 100% preservados!) |
| **Rodas `Kyosho`** — sextavado interno `12 mm` e furo | Entre faces do sextavado, profundidade até o batente e Ø do furo central | `12,0` | `folga_adaptador = 12,0` | **Hex `11,5` / prof. `4,5` / furo `Ø 4,0`** | Na Opção B (pinça M5), **alargar o furo central da roda para `Ø 5,2 mm`** |
| **Motor `A2212 1000KV`** — Ø externo e comprimento | Ø externo da carcaça + comprimento do corpo sem eixo | `Ø 27,5 × 30,0` *(antigo)* | `motor_d = 27,6`, `motor_l = 27,6` | **`Ø 27,6 × 27,6`** | `−2,4 mm` mais curto que o nominal; eixo frontal nu `Ø 3,0–3,17 × 10,8 mm` |
| **Motor `A2212`** — furação da base M3 (entre centros) | Entre centros dos 2 pares opostos M3 + prof. máx. segura | `16,0 × 19,0` | `cruz_a = 16`, `cruz_b = 19` *(mini-rasgo `16..19`)* | **`16,0`** / prof. máx. segura **`4,0`** | Mini-rasgo `16..19 mm` na `placa`; **usar parafusos `M3 × 6 mm`** p/ não tocar a bobina! |
| **Motor `A2212`** — ressalto/eixo traseiro | Ø do eixo traseiro + anel trava + projeção atrás da base | `Ø 12,0` *(antigo)* | `furo_centro = 9,0` | **Eixo `Ø 3,0` + trava `Ø 6,0` (`~2 mm`)** | `furo_centro = 9,0 mm` (`1,5 mm` radial livre e parede `1,8 mm` nos M3) |
| **Adaptador de hélice `A2212` (Opção B — Lote 2!)** | Pinça cônica `M5`: tampa dourada→face serrilhada + sobra acima (liso + rosca) | `folga = 4,0` *(antigo)* | `folga_adaptador = 12,0` | **Base→serrilhada `11,0` / sobra `13,5` (`2,5` liso + `11,0` rosca `M5 Ø ~5,0`)** | **Opção B escolhida pelo Allan:** sextavado `12 mm` furo `5 mm` esp. `5–6 mm` − rebaixo `4,5 mm` da roda → ponto médio **`folga_adaptador = 12,0 mm`** |
| **ESC `LittleBee-Spring 30A`** — envelope com termorretrátil | Comprimento × Largura × Espessura + saída dos fios | `36,0 × 18,0 × 6,0` *(antigo)* | `esc_l = 38,0`, `esc_w = 18,0`, `esc_h = 5,5` | **`38,0 × 18,0 × 5,5`** | `+2,0 mm` mais longo; fios 16 AWG + sinal de um lado, 3 pads motor do outro → pods alargados em `tampa_tras_escs()` |
| **Anel LED `WS2812B` (24 LEDs)** — Ø ext / Ø int / espessura | Ø ext, Ø int e espessura total (incluindo soldas) | `72,0 / 54,0 / 3,6` *(antigo)* | `anel_de = 73,2`, `anel_di = 52,3`, `anel_esp = 3,0` | **`72,7 / 52,8 / 3,0`** | Rabichos pré-soldados no verso (manter `DI`, remover `DO`); bocal `46,6→48,6` (`bocal_de = 51,5`), rasgo `264°..276°` |
| **Capacitor `1000 µF / 25 V`** — Ø × comprimento | Ø externo × altura do corpo | `~10,0 × 17,0` | `cap_d = 10,6`, `cap_l = 17,5` | **Pendente compra (Lote 2)** | Não localizado no pacote Shopee (amarelo `104` `Ø 5,6 mm` é o cerâmico `100 nF` do `74AHCT125` ✅); clipe mantido p/ padrão comercial **`Ø 10 × 17–20 mm`** |
| **Receptor IR `5 mm`** — Ø bulbo e aba | Ø do bulbo e Ø da aba da base | `5,0` *(CAD `5,2`)* | `ir_d = 5,1` | **Bulbo `4,8` / aba `5,6`** | Aplicado `ir_d = 5,1 mm` em `corpo_v4()` (aba `5,6 mm` atua como batente) |

---

## 4. Eletrônica no Fundo do Cesto, Fonte Colmeia, Tomada `IEC C14` & Caixa ESP32 (`SCAD/14_eletronica_fundo_v1.scad`, `15_porta_traseira_cesto_v1.scad`, `18_caixa_esp32_v1.scad`) — ✅ 100% MEDIDO (`24/12/2026–01/01/2027`, `PEND-01` ENCERRADA!)

> **Arquitetura final (DEC-053):** eletrônica acomodada no **fundo interno do cesto (`h = 0..225 mm`, `Ø int ~223 mm`)**, **dispensando a caixa elétrica termoplástica externa** (`DEC-014`). Fonte colmeia no fundo (MDF naval `15 mm`) + **Caixa Articulada/Basculante `0°..40°` sob o tabuleiro MDF `6,3 mm` (`h = 225,0 mm`)** (`SCAD/18_caixa_esp32_v1.scad` v1.1 promovido e 5 STLs exportados em `02/01/2027`).

| Componente / Cota | Como medir | Valor nominal / esperado | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| **Caixa elétrica termoplástica externa** | — | `~250 × 196 × 100` *(antigo)* | **Dispensada (DEC-053)** | Eletrônica integrada no fundo do cesto (`h = 0..225 mm`) com porta traseira removível em `180°` + ventilação passiva cruzada (`38,56 cm²`) |
| **Fonte colmeia `12 V / 10 A`** — envelope externo (C × L × A) | Dimensões externas totais da carcaça metálica | — | **`110,0 × 78,5 × 36,0`** | Aplicado em `SCAD/14_eletronica_fundo_v1.scad` (`berco_fonte_imp` + `tampa_220v_imp`) |
| **Fonte colmeia** — régua de bornes `220 V / 12 V` | Largura × Altura + recuos frontal, lateral esquerdo (`220 V`) e direito (`12 V`) | — | **`48,8 × 17,0`** / recuo frontal **`3,5`** / esq. **`10,8`** / dir. **`17,5`** | `tampa_220v_imp` isola 100% o lado `220 V` c/ divisória física `2,0 mm` separando `220 V × 12 V` + gravação `"220V"` |
| **Fonte colmeia** — furos de fixação (fundo e laterais) | Posições a partir dos cantos/topo + diâmetro/rosca | `M3` | **Fundo (2× diagonais):** `5,0 × 4,5` e rasgo `5,0 × 2,1` nos cantos opostos · **Laterais (2×/lado):** a `8,5` do topo (`4,5` da frente e rasgo `3,5` do fundo) · todos **`Ø 3,1` (`M3 × 6 mm`)** | `berco_fonte_imp` usa `2× M3 × 6 mm` escareados no fundo; `tampa_220v_imp` usa `2× M3 × 6 mm` nos furos laterais frontais + `par_orelhas_tampa_220v_imp` |
| **Tomada `IEC C14`** (c/ interruptor e porta-fusível — medido 30/12) | Corpo atrás da aba + aba frontal no paquímetro + chanfros `4,5 mm` (`18,0 mm` plano) + 4 travinhas `1.0` (`0,7–1,0 mm`) | — | **Corpo `46,7 × 27,1 × 18,5`** / **aba `50,2 × 30,8 × 3,3`** / **travas `1.0`** | Aplicado em `SCAD/15_porta_traseira_cesto_v1.scad` **v1.3** — **sanduíche entrando por trás** (janela frontal `46,8 × 27,2` em parede `2,0 mm` + bolso/colar `50,8 × 31,6` + **`trava_iec_imp`** c/ janela cabos `42,6 × 23,6` e `2× M3 × 12 DIN 912`; ventilação total `38,56 cm²`) |
| **`ESP32 ESP32S 30P Expansion board` + ESP32 DevKit V1** *(medido 01/01/2027 — 6 fotos paquímetro)* | Envelope PCB (L conectores→antena × W DC→USB-C × altura total face inf.→blindagem), espessura PCB, soldas inf. e geometria ponta/conectores | — | **`66,0 × 51,0 × 19,2`** (PCB `1,6`, soldas `~2,2`); ponta língua **`33,5`** + degrau **`11,0`**; **DC Jack** borda `1,7` / eixo **`8,3`**; **USB-C** `8,5` + **`11,5`** até **Micro-USB** | Aplicado em `SCAD/18_caixa_esp32_v1.scad` **v1.1** (`esp_l = 66,0`, `esp_w = 51,0`, `7,0 mm` livres atrás p/ soldas, janela lateral aberta limpa `48,9 mm` em `+X`) |
| **`ESP32 ESP32S 30P Expansion board`** — 4 furos de fixação `Ø 3,0 mm` *(medido 01/01/2027)* | Posições em trapézio assimétrico (`L` a partir da borda dos conectores; `W` a partir da borda DC Jack) | `Ø 3,0` | **`L = 14,5`** (`W = 2,3` e `48,7`, entre centros **`46,4`**) · **`L = 64,1`** (`W = 7,5` e `34,5`, entre centros **`27,0`**, `dL = 49,6`) | 4 torres escalonadas c/ insertos M3 `Ø 4,0 × 6,7` (`4× M3 × 6 mm`); prova anti-espelhamento (regra mão direita) e `t_alinhamento_furos` = `PASS_VAZIO` |
| **Placa perfurada `SN74AHCT125N`** *(medido 01/01/2027)* | Envelope externo (`X × Y × espessura`) e altura total c/ componentes (CI + resistores + cap `100 nF`) | — | **`65,0 × 65,2 × 1,5`** / alt. total **`12,0`** (margem lisa periférica `3,0`) | Aplicado em `SCAD/18_caixa_esp32_v1.scad` **v1.1**: alojamento `65,9 × 66,1 mm`, berço contínuo Zero-Suporte c/ **`6,6 mm` livres atrás** p/ soldas/fios + 2 presilhas `trava_perf_imp` (`2× M3 × 8 mm`) |
| **Insertos `M3` (`4,6 × 5,7`) + pontas `900M`** | Encaixe no ferro de solda e teste no `cupom_teste.stl` (`Ø 4,0 × 6,7`) | `Ø 4,6 × 5,7` | **Testados e aprovados ✅** | Fixação mecânica validada no cupom PETG |

---

## 5. Histórico Medido ✅ — Cesto Plástico (DEC-052), PVC DN 50 e Porcas M6/M8

### 5.1 Cesto Plástico (`SCAD/09_item4_interface.scad`, `SCAD/10_disco_v1.scad`, `SCAD/11_pedestal_v1.scad`, `revisao/12_lamina_v1.scad`, `SCAD/17_pes_cesto_v1.scad`) — ✅ MEDIDO EM 10/12 E 30/12/2026 (DEC-052)

| Cota | Valor nominal anterior | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| Altura total interna do cesto | `~500` | — | **`555,0`** | `55,5 cm` internos; sobram `~30,1 cm` úteis acima do disco (`~210 bolas`) na Opção A |
| Espessura da parede de PP | `3,0` | `cesto_par` | **`2,1`** | Mais flexível (~34% de rigidez vs 3 mm) → reforçado pela aba MDF integrada em `contra_chapa_inf` + 3 suportes de parede |
| Ressaltos internos ("dentes") | *Inexistente* | `n_dentes`, `dente_*` | **4× (`1,5 × 3,5 mm`, `h = 0..225 mm`)** | Alinhados em `45°/135°/225°/315°` (frente `0°` e suportes `90/180/270°` em parede 100% lisa!); piso falso em `H = 231,3 mm` (face inf. MDF `6,3 mm` em `225,0 mm` apoiada sobre os dentes) |
| **Ø interno útil junto ao fundo (`h = 0`)** | `234,0` | — | **`~219,0`** *(entre dentes)* / `~223,0` *(liso)* | Compatível com conicidade `0,66°` |
| **Circunferência ext. / Ø na altura dos dentes (`h = 225 mm`)** | `240,0` | — | **`C = 730,0` → `Ø ext 232,4` / `Ø int liso 228,2`** | Disco máximo confirmado no cesto físico: **`Ø ≤ 225 mm`** → adotado **`Ø 224,0 mm` (`R_disco = 112,0`)** |
| **Ø interno liso na altura da saída (`h = 256 mm`)** | `234,0` (`R 117`) | `R_cesto` | **`228,8` (`R 114,4`)** | Usado em `10`/`11`/`12`/`13` (`xc = 92,5`, `r_dome = 67`, `r_rol = 60`) |
| **Ø externo na altura da saída (`h = 256 mm`)** | `240,0` (`r 120`) | `cesto_r_ext` | **`233,0` (`r 116,5`)** | Define curvatura de `u_cesto`, `contra_chapas`, `painel` e suportes da caixa |
| **Ø externo / interno na boca (`h = 555 mm`)** | `240,0 / 234,0` | `cesto_cone_deg` | **`240,0` ext / `235,8` int** | Conicidade real fechada em **`cesto_cone_deg = 0,66°`** |
| **Fundo curvo real do cesto PP (medido c/ régua em 30/12/2026)** | *Plano (`z = 0`)* | `z_pp_bot`, `r_degrau`, `h_degrau`, `h_centro` (`17_pes_cesto_v1.scad` v2.1) | **Aro periférico `z = 0` (`z_pp_bot = −2,1`) · degrau `+5,5` a `8,0` da borda ext. (`r = 105,55`) · `+6,5` nos furos (`r = 95,7`) · centro `+15,5`** | Aplicado em `SCAD/17_pes_cesto_v1.scad` **v2.1** (`bandeja_8_calcos_imp.stl`, `calco_ext_imp.stl`, `calco_int_imp.stl`); MDF naval `15 mm` elevado p/ `h = 15,5..30,5 mm` e porta traseira `180°` deslocada `+15,5 mm` p/ `h = 33,5..185,5 mm` |

### 5.2 Curvas PVC DN 50 e Porcas M6/M8 — ✅ MEDIDO (10/12 e 22/12/2026)

| Componente | Medido (mm) | Parâmetro SCAD | Situação / Resultado |
|---|---|---|---|
| **Curva 90° PVC esgoto `DN 50` (Ponta × Bolsa, NBR 5688)** | **`DE = 50,6`** / **`DI ponta lisa = 46,4–46,5`** (`di_cano = 46,45`), Ponta × Bolsa confirmada *(22/12/2026)* | `de_cano = 50,6`, `di_cano = 46,45`, `luva_di = 50,70 → 50,10`, `luva_de = 58,0` (`09_item4_interface.scad` v3.4) | ✅ **`u_cano_luva_imp.stl` e `adaptador_pvc_imp.stl` v3.4 impressas e aprovadas na Placa 7A (23/12)!** |
| **Porca sextavada `M6`** *(entre faces)* | **`9,6`** *(10/12/2026)* | `porca_m6_ch = 10,15` (`08_bracadeira_mesa.scad`) | ✅ Validada (`bracadeira_cima/baixo` impressas na Placa 2) |
| **Porca sextavada `M8`** *(entre faces)* | **`12,7`** *(10/12/2026)* | `m8_ch = 12,9` (`06_mira_b.scad`) | ✅ Validada (`b_tubo_orelhas_imp` impressa na Placa 1) |

---

## 6. Histórico Medido ✅ — Motorredutor `JGB37-520`, Flange `6 mm` e MDF `6,3 mm` (`SCAD/10_disco_v1.scad`, `SCAD/11_pedestal_v1.scad`) — ✅ 100% COMPLETO EM 22/12/2026

| Componente / Cota | Valor nominal anterior | Parâmetro SCAD | Medido (mm) | Obs. / Conferência |
|---|---|---|---|---|
| `JGB37-520`: Ø corpo + comprimento total (com encoder) | `Ø 37 × ~68` | `mot_d`, `mot_l` | **`Ø 36,4 × ~62,7`** | Aplicado em `SCAD/11_pedestal_v1.scad` v4.1 |
| Face do redutor: círculo `6× M3`, ressalto e **excentricidade** | `Ø 31` / `Ø 12 × 5,5` / `ecc = 7,0` | `mot_pcd`, `mot_boss_*`, `ecc_mot` | **`mot_pcd = Ø 31,0` / ressalto `Ø 11,8 × 5,5` / `ecc = 7,0`** | ✅ 100% confirmado em 22/12/2026 → `suporte_motor_imp.stl` **impresso e aprovado na Placa 7A (23/12)** |
| Eixo do motorredutor: Ø, comprimento livre e chanfro em D | `Ø 6,0` / `21,0` (`15,5` livre) | `mot_eixo_l` | **`Ø 5,9` / `21,0` total (`14,5` livre)** | Aplicado em `SCAD/11_pedestal_v1.scad` v4.1 |
| Flange rígida `6 mm`: Ø base, altura total, círculo dos furos e rosca | `Ø 22` / `h = 12` / `Ø 16` | `fl_*`, `pino_r` | **`Ø 21,8` / `h = 11,9` (`9,8 + 2,1`) / `Ø 16,0` (`pino_r = 8,0`)** | **4 furos M3 passantes** (travados com 2 porcas M3 por cima da aba da flange) → `cubo_imp.stl` **impresso e aprovado na Placa 7A (23/12)** |
| Kit c/ 2 tabuleiros MDF 25 cm: espessura real e Ø real | `6,0` / `250` | `t`, `mdf`, `H` | **`6,3` / `250`** | Aplicado em `SCAD/10` v3.1 e `SCAD/11` v4.1 (`H = 231,3`, face inf. em `225,0 mm`) → `3× mancal_608_imp.stl` **impressos e aprovados na Placa 7C (23/12)** |
| **Rolamento `608ZZ` (furo interno) + vão axial impresso do mancal** *(23/12/2026)* | `Ø 8,0` / vão `7,0` | `bucha_608` (`Ø 8,10 × 6,75`), `manc_folga_ax = 0,15` | **Furo `608ZZ = Ø 7,8`** / **vão real impresso `mancal_608 = 6,9`** / **bucha v4.2 impressa: `7,30 × 6,70`** | **Contração empírica observada em cilindro externo pequeno PETG (`Ø < 10 mm`) na A1: `7,65 → 7,30 = −0,35 mm`** *(anotar p/ calibrar `b_buchas_imp` da Mira B!)*. Altura `6,70 mm` perfeita p/ vão `6,9 mm` → `revisao/11_pedestal_v1.scad` v4.3 calibrou `bucha_od = 8,10 mm` (alvo impresso `~7,75 mm`, folga `~0,05 mm` no `608ZZ Ø 7,8 mm`; **os 3 mancais da Placa 7C seguem 100% utilizáveis!**) |
