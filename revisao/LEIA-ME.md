# Pasta `revisao` — Arquivos `.scad` em Revisão (Numerados na Ordem de Revisão/Impressão)

Atualizado em **31/12/2026** · Conforme **DEC-036**, a revisão acontece diretamente nos arquivos **`.scad`** desta pasta (acompanhados das imagens de prévia em [`renders/`](renders/)).

> **Fluxo:** abra o `.scad` no OpenSCAD seguindo a ordem `01 → 13` → peça ajustes de forma/medidas → assim que você aprovar a peça, geramos o `.stl` definitivo diretamente em [`Para impressao/`](../Para%20impressao/) e promovemos o `.scad` aprovado para [`SCAD/`](../SCAD/).
>
> **Regras obrigatórias para qualquer alteração nesta pasta:**
> 1. **Seletores `peca = ...` + Customizer *select* obrigatório:** toda criação ou edição de `.scad` deve declarar `peca = "<padrao>"; // [sel1, sel2, ...]` dentro de `/* [Visualizacao / Peca] */` no topo do arquivo (sem aspas nos itens e sem texto após `]`) para habilitar o dropdown (`select`) no Customizer do OpenSCAD com **100% dos seletores** (montagens, peças imprimíveis `*_imp` e testes de colisão), além de mantê-los listados no cabeçalho do `.scad` e na tabela abaixo.
> 2. **Sempre fazer `git commit` + `git push`:** após concluir e validar qualquer alteração, fazer push imediato para `origin/main` para permitir `git pull` e inspeção direta no OpenSCAD local.

*(Todos os `.scad` em revisão ficam juntos nesta pasta para que os `include <...>` funcionem sem erro ao abrir no OpenSCAD. Os arquivos `90–94` são apenas visualizações completas ou bases internas usadas pelos outros arquivos e não imprimem peças diretamente.)*

---

## Ordem recomendada de revisão e impressão (`01 → 13`)

### Etapa 1 — Testes iniciais (primeiras impressões na Bambu Lab A1)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) | Status |
|---|---|---|---|---|
| 01 | [`01_cupom_teste.scad`](01_cupom_teste.scad) | Cupom de folgas rev. 2 (`234 × 160 mm` p/ A1: insertos M3, M3/M4/M6/M8, `608ZZ`/`683ZZ` c/ extração, trilhos e machos individuais) | `"tudo"` \| `"furos"` \| `"ranhuras"` \| `"chave"` | ✅ STL gerado |
| 02 | [`02_camara_beta.scad`](02_camara_beta.scad) | Base geométrica da câmara com chanfro duplo 45° + flange Ø 71 (**DEC-024**) — **não precisa imprimir separado**: substituído na impressão por `b_nariz_imp` (c/ 3 abas M3) e `b_tubo_orelhas_imp` (c/ 2 orelhas M8) direto no [`06_mira_b.scad`](06_mira_b.scad)! | `"corte"` \| `"nariz_imp"` \| `"tubo_imp"` \| `"perfis"` | 🔁 Substituído p/ impressão pelo `06` |
| 03 | [`03_gabarito_camara_teste.scad`](03_gabarito_camara_teste.scad) | Berço angular fixo (25° / 30° / 0°) p/ testar `nariz_beta` + `tubo_beta` *(opcional — pode testar na mão sobre risco no papel)* | `"gab_montagem"` \| `"gab_imp"` (`ang_teste = -25`) | ⏭️ Opcional |

### Etapa 2 — Cabeça lançadora (placas de motor, gabaritos de aperto, corpo e capa frontal)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 04 | [`04_cabeca_v2.scad`](04_cabeca_v2.scad) | **✅ Aprovado v2.4 (24/12 — promovido p/ `SCAD/` + `placa_motor_imp.stl` / `corpo_v4_imp.stl` v2.4 Placa 11A):** `Kyosho` `roda_d = 64,5`, `A2212` `27,6 × 27,6`, `folga_adaptador = 12,0` (Opção B pinça M5), `furo_centro = 9,0`, mini-rasgos `16..19 mm` (**`M3 × 6 mm`**), `ir_d = 5,1`, **3 abas sólidas/fechadas (zero janela central)**, `u_flange = 84,0` e `lobo_c` 100% preservados + **Customizer *select* c/ 16 seletores** | `"montagem"` \| `"explodido"` \| `"ajuste"` \| `"corpo"` \| `"placa"` \| `"gabarito"` \| `"colisao"` \| `"trilho"` \| `"capa"` \| `"capa_explodida"` \| `"capa_lateral"` \| `"capa_frente"` \| `"colisao_capa"` \| `"teste_contorno"` \| `"teste_corte"` \| `"corpo_contorno"` |
| 05 | [`05_capa_frontal_v2.scad`](05_capa_frontal_v2.scad) | **✅ Aprovado v2.4 (24/12 — promovido p/ `SCAD/` + 5 STLs Placas 11A/12B/13E, 100% Zero-Suporte):** `corpo_v4_imp.stl` (v2.4 abas sólidas), `capa_imp.stl` (90° DEC-047, `C1 44°`, torres/orelhas `42,7°`), `disco_imp.stl` (**v2.4 rasgo curvo `~28,1 × 8,4 mm` em `266°..302°`**, `WS2812B` `73,2/52,3`, `3× M3 × 20–22 mm`), `difusor_imp.stl` (`1,6 mm` translúcido) e `tampa_tras_imp.stl` (`11 mm` `43,7°`, `LittleBee 38×18×5,5`, `3× M3 × 12–14 mm`) + **Customizer *select* c/ 12 seletores** | `"montagem"` \| `"explodido"` \| `"corte_capa"` \| `"capa_imp"` \| `"disco_imp"` \| `"difusor_imp"` \| `"tampa_tras_imp"` \| `"corpo_v4_imp"` \| `"t_colisao_capa"` \| `"t_colisao_disco"` \| `"t_colisao_escs"` \| `"t_colisao_tampa_tras"` |

### Etapa 3 — Mira B e colar traseiro
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 06 | [`06_mira_b.scad`](06_mira_b.scad) | **✅ Aprovado v3.3 (29/12/2026 — promovido p/ `SCAD/` + STLs em `Para impressao/`):** correção anti-travamento `683ZZ` preservando 100% das peças grandes já impressas — **`b_kit_bielas_imp`** *(STL único Perfil C c/ 10 sólidos: 2 bielas + 7 buchas M3 + 1 bucha `Ø 5,5 × 6,8 mm` do pino do giro, `5,0 g` sólido)*, `b_biela_giro_imp` (`bi_y0=43,4`, `bi_borda=0,6`, `bi_t=3,4`, borda `Ø 5,90`, `683ZZ` `+0,2 mm`), `b_haste_incl_imp` (`hi_borda=0,8`, `hi_t=3,6`, borda `Ø 5,90`, `683ZZ` `+0,2 mm`), `b_buchas_m3_imp` (7 buchas escalonadas M3 `Ø 4,40` CAD → `~4,10 mm` real p/ anel interno `683ZZ`) e `b_buchas_imp` (15 buchas); `29/29` CGAL `PASS_VAZIO`, `0,0%` overhang + **Customizer *select* c/ 37 seletores** | `"b_montagem"` \| `"b_zoom"` \| `"b_cabos"` \| `"b_explodido"` \| `"b_explodido_pecas"` \| `"b_placa_cunha_imp"` \| `"b_nariz_imp"` \| `"b_ponte_imp"` \| `"b_garfo_imp"` \| `"b_suporte_incl_imp"` \| `"b_tubo_orelhas_imp"` \| `"b_biela_giro_imp"` \| `"b_haste_incl_imp"` \| `"b_alavanca_incl_imp"` \| `"b_buchas_imp"` \| `"b_buchas_m3_imp"` \| `"b_kit_bielas_imp"` \| `"b_t_sgiro_ponte"` \| `"b_t_xl_ponte"` \| `"b_t_sincl_suporte"` \| `"b_t_sgiro_garfo"` \| `"b_t_sgiro_cabeca"` \| `"b_t_biela"` \| `"b_t_sincl_cabeca"` \| `"b_t_alav_garfo"` \| `"b_t_sincl_fixo"` \| `"b_t_haste"` \| `"b_t_haste_fixo"` \| `"b_t_garfo_cabeca"` \| `"b_t_fixob_cabeca"` \| `"b_t_garfo_fixo"` \| `"bt_giro"` \| `"bt_incl"` \| `"b_t_caboF"` \| `"b_t_caboG"` \| `"b_t_caboH"` \| `"b_t_caboH_fixo"` |
| 07 | [`07_mira_b125r.scad`](07_mira_b125r.scad) | **✅ Aprovado Híbrido B v2.1 (promovido p/ `SCAD/` + 100% dos STLs Placa 10B):** colar traseiro recuado (`Ø 218 mm`, `colar_boca_ri = 103,5`, `colar_ombro_z = 21,2`) + `tampa_rente()` (`y = 72`); *envelope fantasma `tampa_tras_env` sincronizado em 24/12 (regressão CGAL `PASS_VAZIO`)* + **Customizer *select* c/ 19 seletores** | `"b_montagem"` \| `"b_cabos_colar"` \| `"b_explodido_completo"` \| `"b_bandeja_tudo"` \| `"x_colar_imp"` \| `"b_tampa_rente_imp"` \| `"x_colar"` \| `"b_tampa_rente"` \| `"b_t_colar_cabeca"` \| `"b_t_colar_garfo"` \| `"b_t_colar_fixo"` \| `"b_t_colar_mov"` \| `"b_t_biela_colar"` \| `"b_t_tampa_colar"` \| `"b_t_tampa_cabeca"` \| `"b_t_tampa_garfo"` \| `"b_t_tampa_fixo"` \| `"b_t_domo_garfo"` \| `"b_t_incl_fora"` |

### Etapa 4 — Fixação na mesa e Interface (Modo Mesa / Modo Chão)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 08 | [`08_bracadeira_mesa.scad`](08_bracadeira_mesa.scad) | **Revisado v2 (DEC-043/051):** braçadeira dupla plana (sem "bico de pato", `h = 24 / 20 mm`, zero suporte), PVC DN 50 NBR 5688 (`cano_de = 50,8` / deslizável `51,4 mm`), 2 × manípulos `M6 × 110 mm` **por cima** (`x = ±46 mm`, folga Ø 44 até o PVC) + 2 porcas M6 capturadas em fenda lateral embaixo + aperto traseiro `1 × M6 × 40` com porca M6 embutida + 2 calhas **meia-cana Ø 14 mm** com orifícios p/ abraçadeira (**DEC-040**) | `"montagem"` \| `"explodido"` \| `"corte"` \| `"cima"` \| `"baixo"` \| `"bandeja"` |
| 09 | [`09_item4_interface.scad`](09_item4_interface.scad) | **✅ Aprovado v3.9 (30/12 — promovido p/ `SCAD/` + `trava_xt60_imp.stl` v3.9 exportado!):** `painel_imp` v3.8 100% preservado (idêntico triângulo-a-triângulo!) + **nova `trava_xt60_imp` v3.9 compacta (`21,5 × 27,2 × 11,6 mm`, `0,0%` overhang, `1,3–1,8 g`)** para `XT60-F` real sem capinha traseira (`16,1 × 7,8 × 7,6 mm`, batente cônico `42,6°` + saída oblonga `13,0 × 5,8 mm` p/ 2 copinhos de solda + termoretrátil; 5/5 CGAL `PASS_VAZIO`) + **Customizer *select* c/ 47 seletores** | `"montagem_mesa"` \| `"montagem_chao"` \| `"montagem_cano"` \| `"montagem_painel_conectores"` \| `"explodido_item4"` \| `"corte_mesa"` \| `"corte_chao"` \| `"corte_cano"` \| `"corte_painel"` \| `"u_cesto_imp"` \| `"contra_chapas_imp"` \| `"u_cano_trilho_imp"` \| `"u_cano_luva_imp"` \| `"adaptador_pvc_imp"` \| `"painel_imp"` \| `"trava_xt60_imp"` \| `"contra_chapa_painel_imp"` \| `"bandeja_cesto"` \| `"bandeja_chao"` \| `"u_cesto"` \| `"contra_chapas"` \| `"u_cano"` \| `"u_cano_trilho"` \| `"u_cano_luva"` \| `"adaptador_pvc"` \| `"painel"` \| `"trava_xt60"` \| `"contra_chapa_painel"` \| `"t_placa_u"` \| `"t_adaptador_u"` \| `"t_curva_u_cesto"` \| `"t_curva_adaptador"` \| `"t_curva_u_cano"` \| `"t_colar_u_cesto"` \| `"t_colar_u_cano"` \| `"t_colar_painel"` \| `"t_cabeca_mesa"` \| `"t_caboF_u_cesto"` \| `"t_lamina_contra"` \| `"t_u_cano_pecas"` \| `"t_trava_painel"` \| `"t_xt60_f_trava"` \| `"t_painel_janela"` \| `"t_rj45_conectores"` \| `"t_xt60_macho_painel"` \| `"t_dentes_contra"` \| `"t_contra_painel_cesto"` |

### Etapa 5 — Alimentador (Fase 2)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 10 | [`10_disco_v1.scad`](10_disco_v1.scad) | **🔎 Revisão 31/12 — auditado APROVADO, aguardando Allan (v3.5):** enxertos PETG anti-cunha `a_face = 65°` (Opção A, reaproveita disco MDF `6,3 mm` já cortado em 30°) — `enxerto_disco_imp` / `par_enxertos_disco_imp`, 3/3 CGAL `PASS_VAZIO`, **Customizer *select* c/ 12 seletores** (ver [boletim](#boletim-de-auditoria--disco-v35-enxertos-anti-cunha--lâmina-v20-elevada-31122026--aprovado-aguardando-allan)). | `"montagem"` \| `"montagem_enxerto"` \| `"disco"` \| `"cupula_imp"` \| `"enxerto_disco_imp"` \| `"par_enxertos_disco_imp"` \| `"gabarito"` \| `"dxf2d"` \| `"cupula"` \| `"teste_cupula"` \| `"teste_bola_cavidade"` \| `"teste_enxerto"` |
| 10 *(hist.)* | [`10_disco_v1.scad`](10_disco_v1.scad) | **✅ Aprovado v3.3 (29/12 — promovido p/ `SCAD/` + `gabarito_disco_sup_imp.stl` exportado; `cupula_imp.stl` Placa 4 100% intacta):** disco superior MDF `6,3 mm` `Ø 224 mm` com cavidade corrigida p/ serra copo **`Ø 44 mm` em `xc = 91,5 mm`** + espiral 30° **100% tangente C1 (`alfa0 = 203,10°`)** (`Ø 42,4` no disco / `Ø 44,4` no cesto, janela 5,1× maior) + **película-gabarito `0,40 mm` (2 camadas, ~`17 g`) c/ 2 alças piloto `Ø 2,5 mm` nos centros `±91,5 mm`** + 5/5 CGAL `PASS_VAZIO` + **Customizer *select* c/ 8 seletores** + moldes 1:1 em [`gabaritos/`](gabaritos/) | *(seletores v3.3 — superados pela lista v3.5 acima)* |
| 11 | [`11_pedestal_v1.scad`](11_pedestal_v1.scad) | **✅ Aprovado v4.4 (29/12 — promovido p/ `SCAD/` + `bucha_608_imp.stl` + `gabarito_disco_inf_imp.stl` exportados):** adiciona **`gabarito_inferior_imp` (película `0,40 mm` / 2 camadas, ~`19 g`, `Ø 224 mm` c/ todos os 19 furos)** mantendo 100% intactas as peças v4.3 (`bucha_608_imp` `Ø 8,10 × 6,75`, mancais/suportes/motor/cubo) + 17/17 CGAL `PASS_VAZIO` + **Customizer *select* c/ 15 seletores** | `"pedestal_montagem"` \| `"aberta"` \| `"corte"` \| `"centro"` \| `"explodido"` \| `"suporte_parede_imp"` \| `"mancal_608_imp"` \| `"bucha_608_imp"` \| `"suporte_motor_imp"` \| `"cubo_imp"` \| `"bandeja_imp"` \| `"gabarito_inferior_imp"` \| `"dxf2d_inferior"` \| `"pedestal"` \| `"teste_colisoes"` |
| 12 | [`12_lamina_v1.scad`](12_lamina_v1.scad) | **🔎 Revisão 31/12 — auditado APROVADO, aguardando Allan (v2.0):** lâmina elevada zero-travamento (`z_l0 = 41,0 mm`, topo `z = 76 mm`, `aba_a0 = 14,5°` / `a_w = 15,5°`, aba desce a `36,5 mm` só na parede, mantém os 3 furos já feitos no cesto `[[22,68],[33,42],[33,68]]`, impressão de cabeça p/ baixo; `R_cesto = 114,4`, aba cônica `0,66°` — **DEC-052**) — 3/3 CGAL `PASS_VAZIO`, **Customizer *select* c/ 8 seletores** | `"lamina"` \| `"lamina_imp"` \| `"peca"` \| `"pecas"` \| `"topo"` \| `"t_lamina_parede"` \| `"t_lamina_bola_cavidade"` \| `"t_lamina_contra"` |
| 13 | [`13_defletor_v1.scad`](13_defletor_v1.scad) | Defletor de alimentação em 180° *(opcional — `d_r1 = 67`, aba cônica `0,66°` — **DEC-052**)* | `"montagem"` \| `"defletor"` \| `"pecas_defletor"` \| `"vista_topo"` \| `"teste"` |

### Etapa 6 — Eletrônica no Fundo do Cesto, Porta Traseira e Pés (**DEC-053**)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 14 | [`14_eletronica_fundo_v1.scad`](14_eletronica_fundo_v1.scad) | **✅ Aprovado v1.2 (31/12 — promovido p/ `SCAD/` + `par_orelhas_tampa_220v_imp.stl` / `orelha_tampa_220v_imp.stl` exportados; `tampa_220v_imp` e `berco_fonte_imp` Placa 14A intactos — DEC-053):** adiciona **2 orelhas em L ambidestras** (`2,2–3,2 g` o par, `0,0%` overhang, `8/8` CGAL `PASS_VAZIO`, degrau `2,9 mm` p/ colagem alinhada sob as laterais da `tampa_220v_imp` + `2×` parafuso madeira `Ø 3,0–3,5 × 12 mm` no MDF naval `15 mm`) + **Customizer *select* c/ 7 seletores** | `"montagem"` \| `"explodido"` \| `"tampa_220v_imp"` \| `"berco_fonte_imp"` \| `"orelha_tampa_220v_imp"` \| `"par_orelhas_tampa_220v_imp"` \| `"t_colisao_eletronica"` |
| 15 | [`15_porta_traseira_cesto_v1.scad`](15_porta_traseira_cesto_v1.scad) | **✅ Aprovado v1.3 (30/12 — promovido p/ `SCAD/` + `moldura_traseira_imp.stl` e `trava_iec_imp.stl` v1.3 exportados!):** **sanduíche IEC C14 entrando POR TRÁS** (travado nos 2 sentidos! Aba real `50,2 × 30,8 × 3,3 mm` presa atrás de parede frontal `2,0 mm` c/ janela `46,8 × 27,2 mm`, bolso + colar guia `50,8 × 31,6 mm`, `2×` insertos M3 traseiros + 2 fendas inf. = **`38,56 cm²`** totais) + **`trava_iec_imp` v1.3** (`71,6 × 33,0 × 8,8 mm`, **janela traseira livre `42,6 × 23,6 mm`** p/ cabos/fastons, `2× M3 × 12 DIN 912`, `0,01%` overhang, `3,0–4,4 g`); recorte `96 × 128 mm`, `6×` furos M3 e `contra_moldura_imp`/`porta_traseira_imp`/`grade_vent_imp` **100% preservados**! + **Customizer *select* c/ 9 seletores** | `"montagem"` \| `"explodido"` \| `"corte"` \| `"moldura_traseira_imp"` \| `"trava_iec_imp"` \| `"contra_moldura_imp"` \| `"porta_traseira_imp"` \| `"grade_vent_imp"` \| `"t_colisao_porta_cesto"` |
| 16 | [`16_adaptador_rj45_v1.scad`](16_adaptador_rj45_v1.scad) | **✅ Aprovado v1.1 (`bloco_rj45_imp.stl` promovido em `SCAD/` + `Para impressao/`):** **Bloco Duplo *Poka-Yoke* (`bloco_rj45_imp.stl`)** unindo os 2 plugues RJ45 azuis (`passo 23,0 mm`, `3× M3 × 12` + porcas M3, gravações `"SINAL"`/`"LED"` na PEI); *(luvas `op1`/`op2` substituídas definitivamente por `painel_imp` v3.8 faceado + snap-in oculto em `09_item4_interface.scad`!)* + **Customizer *select* c/ 24 seletores** | `"passo_a_passo_op2"` \| `"montagem_completa_op2_pokayoke"` \| `"comparacao_op1_op2"` \| `"montagem_op1_calco"` \| `"montagem_op2_rente"` \| `"corte_op1"` \| `"corte_op2"` \| `"explodido_bloco_rj45"` \| `"corte_bloco_rj45"` \| `"op1_calco_rj45_imp"` \| `"op2_trava_rj45_imp"` \| `"bloco_rj45_imp"` \| `"op1_calco_rj45"` \| `"op2_trava_rj45"` \| `"bloco_rj45_base"` \| `"bloco_rj45_tampa"` \| `"t_op1_painel"` \| `"t_op1_keystone"` \| `"t_op2_painel"` \| `"t_op2_cesto"` \| `"t_op2_keystone"` \| `"t_bloco_painel"` \| `"t_bloco_plugs"` \| `"t_bloco_metades"` |
| 17 | [`17_pes_cesto_v1.scad`](17_pes_cesto_v1.scad) | **✅ Aprovado v2.1 (30/12 — promovido p/ `SCAD/` + `bandeja_8_calcos_imp.stl` / `calco_ext_imp.stl` / `calco_int_imp.stl` exportados em `Para impressao/`; 4 sapatas já impressas e gabarito 100% intactos):** adiciona **calços externo (`calco_ext_imp`) e interno (`calco_int_imp`) para o fundo curvo real do cesto PP** + bandejas (`bandeja_8_calcos_imp` — **`40,4–58,3 g`** PETG p/ os 8 calços juntos, `0,0%` overhang, `min_Z = 0,0 mm`, `flut = 0`, `12/12` CGAL `PASS_VAZIO`); MDF naval 15 mm em `h = 15,5..30,5 mm` c/ **rebaixo superior `Ø 16 × 6,5 mm`** p/ `M5 × 40` embutido (ou `8×` chipboard `Ø 4,5–5,0 × 40 mm`); ⚠️ **deslocar porta traseira `180°` `+15,5 mm` p/ `h = 33,5..185,5 mm`** e usar **`brim` 3–5 mm nos calços externos** + **Customizer *select* c/ 13 seletores** | `"montagem"` \| `"explodido"` \| `"corte"` \| `"sapata_pe_imp"` \| `"bandeja_4_pes_imp"` \| `"calco_ext_imp"` \| `"bandeja_4_calcos_ext_imp"` \| `"calco_int_imp"` \| `"bandeja_4_calcos_int_imp"` \| `"bandeja_8_calcos_imp"` \| `"gabarito_mdf_fundo_imp"` \| `"dxf2d_mdf_fundo"` \| `"t_colisao_pes"` |

---

## Visualização geral e dependências internas (`90–94`, não imprimem diretamente)
| # | Arquivo `.scad` | Papel |
|---|---|---|
| 90 | [`90_estetica.scad`](90_estetica.scad) | Montagem visual completa **Híbrido B (DEC-042)** com cores PETG grafite + preto fosco (`peca = "est"` \| `"est_tilt"`) |
| 91 | [`91_camara_v1.scad`](91_camara_v1.scad) | Base geométrica da câmara (`flange_r = 35,5`, `corpo_v3`) — incluído por `02` e `05` |
| 92–94 | `92_mira_v1.scad` / `93_capa_servos_v2.scad` / `94_capa_servos_v3.scad` | Legado histórico (substituídos por `06_mira_b.scad` + `07_mira_b125r.scad` na **DEC-041**; não são mais incluídos) |

---

## Boletim de Auditoria — Disco v3.5 (enxertos anti-cunha 65°) & Lâmina v2.0 elevada (`31/12/2026` — `APROVADO`, aguardando Allan)

**Motivação (disco):** bola esmagada contra a parede lisa do cesto com rampa 30° (`N_rad 87%`, `mu_crit 0,58`, curso `37,8°`) → face 65°: `N_tan 91%`, `N_rad 42%`, `mu_crit 2,14`, curso de expulsão `~7,6°`. Enxerto monolítico `8,3 mm` (`6,3` rente ao topo do MDF + aba `2,0 mm` por baixo, aba `12 mm` atrás da espiral 30°, `r = 72..112 mm`), folga de encaixe `0,4 mm`, 2 furos opcionais `Ø 3,2 mm` (parede `≥ 4,4 mm`) p/ parafusos `Ø 3 × 8 mm` + cola CA/epóxi.

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Apoio `Z = 0` | Overhang | Massa PETG prática (100%) | Contact sheet / render |
|---|---|---|---:|---:|---|---|
| `enxerto_disco_imp` | `10_disco_v1.scad` v3.5 | `46,31 × 70,73 × 8,3` | `1839 mm²` | `0,0%` | `5,7–8,2 g` (`12,6 g`) | [`10_disco_v1__enxerto_disco_imp_audit_2x2.png`](renders/10_disco_v1__enxerto_disco_imp_audit_2x2.png) |
| `par_enxertos_disco_imp` | `10_disco_v1.scad` v3.5 | `102,31 × 70,73 × 8,3` | `3678 mm²` | `0,0%` | `11,3–16,3 g` (`25,1 g`) | [`10_disco_v1__par_enxertos_disco_imp_audit_2x2.png`](renders/10_disco_v1__par_enxertos_disco_imp_audit_2x2.png) |
| `cupula_imp` *(regressão — intacta)* | `10_disco_v1.scad` v3.5 | — | — | — | — | [`10_disco_v1__cupula_imp_audit_2x2.png`](renders/10_disco_v1__cupula_imp_audit_2x2.png) |
| `montagem_enxerto` *(visual)* | `10_disco_v1.scad` v3.5 | — | — | — | — | [`10_disco_v1__montagem_enxerto.png`](renders/10_disco_v1__montagem_enxerto.png) |
| `lamina_imp` | `12_lamina_v1.scad` v2.0 | `58,34 × 43,12 × 39,5` | `411,7 mm²` | `0,3%` *(só arcos dos 3 furos M3 horizontais)* | `8,6–12,4 g` (`19,1 g`) | [`12_lamina_v1__lamina_imp_audit_2x2.png`](renders/12_lamina_v1__lamina_imp_audit_2x2.png) · [`12_lamina_v1__lamina.png`](renders/12_lamina_v1__lamina.png) |

*CGAL `PASS_VAZIO`: `teste_cupula`, `teste_bola_cavidade`, `teste_enxerto` (disco); `t_lamina_parede`, `t_lamina_bola_cavidade` (toro 360° `Ø 41`), `t_lamina_contra` (lâmina); regressão `11_pedestal_v1` `teste_colisoes` e `13_defletor_v1` `teste` = `PASS_VAZIO`. Todas as peças imprimíveis: `min_Z = 0`, `manifold = True`, `0` ilhas soltas, envelope `< 240 mm`, Zero-Suporte.*

*Lâmina v2.0: `z_l0 = 41,0 mm` (`+1,0 mm` livre acima da bola da cavidade `z = 0..40`; `2,15 mm` abaixo do equador `43,15` das bolas sobre o disco), livre da `contra_chapa_sup` e do ressalto M5 `Ø 14`.*

> **Montagem:** cortar/trocar os parafusos compridos que sobram para dentro do cesto (3× M3 da aba da lâmina e 2× M5 da `contra_chapa_sup`) para ficarem rentes às porcas. A lâmina antiga (`lamina_40_imp.stl`) deve ser substituída somente após a aprovação final do Allan (DEC-036).

---

## Boletim de Auditoria — Cabeça Lançadora v2.3 / v2.4 (`24/12/2026` — `APROVADO`, CGAL `PASS_VAZIO`, Zero-Suporte)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 |
|---|---|---|---:|---|---|
| `placa` *(3×)* | `04_cabeca_v2.scad` | `34,0 × 42,0 × 7,0` | `0,0%` | `4,8–7,0 g`/un. (`10,7 g`) | [`04_cabeca_v2__placa_audit_2x2.png`](renders/04_cabeca_v2__placa_audit_2x2.png) |
| `corpo_v4_imp` *(v2.4 — abas sólidas)* | `05_capa_frontal_v2.scad` | `200,8 × 186,8 × 68,0` | `1,62%` | `126,6–182,8 g` (`281,2 g`) | [`05_capa_frontal_v2__corpo_v4_imp_audit_2x2.png`](renders/05_capa_frontal_v2__corpo_v4_imp_audit_2x2.png) |
| `capa_imp` | `05_capa_frontal_v2.scad` | `207,6 × 193,6 × 86,5` | `0,1%` | `114,1–164,8 g` (`253,6 g`) | [`05_capa_frontal_v2__capa_imp_audit_2x2.png`](renders/05_capa_frontal_v2__capa_imp_audit_2x2.png) |
| `disco_imp` *(v2.4 — rasgo `266°..302°`)* | `05_capa_frontal_v2.scad` | `84,0 × 84,0 × 17,5` | `0,01%` | `13,9–20,0 g` (`30,8 g`) | [`05_capa_frontal_v2__disco_imp_audit_2x2.png`](renders/05_capa_frontal_v2__disco_imp_audit_2x2.png) |
| `difusor_imp` | `05_capa_frontal_v2.scad` | `74,5 × 74,5 × 1,6` | `0,0%` | `2,1–3,0 g` (`4,6 g` sólido) | [`05_capa_frontal_v2__difusor_imp_audit_2x2.png`](renders/05_capa_frontal_v2__difusor_imp_audit_2x2.png) |
| `tampa_tras_imp` | `05_capa_frontal_v2.scad` | `141,5 × 143,5 × 11,0` | `0,1%` | `12,6–18,3 g` (`28,1 g`) | [`05_capa_frontal_v2__tampa_tras_imp_audit_2x2.png`](renders/05_capa_frontal_v2__tampa_tras_imp_audit_2x2.png) |

*Todas as 6 peças: `min_Z = 0,0 mm`, `manifold = True`, `floating_islands = 0`, envelope `≤ 207,6 mm < 240 mm`, 100% Zero-Suporte; CGAL v2.4 + regressão `07_mira_b125r.scad` = `PASS_VAZIO`. Total prático (c/ 3× `placa` + `corpo_v4_imp` v2.4 + `disco_imp` v2.4): **`~283,7–409,9 g`** (`630,4 g` 100%).*

---

## Boletim de Auditoria — Eletrônica no Fundo v1.2 & Porta Traseira v1.3 (`30–31/12/2026` — `APROVADO` & PROMOVIDO DEC-036, `8/8` CGAL `PASS_VAZIO`, Zero-Suporte — **DEC-053**)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 / Prévia |
|---|---|---|---:|---|---|
| `par_orelhas_tampa_220v_imp` *(v1.2 — ✅ STL Perfil A, 2× orelhas em L)* | `SCAD/14_eletronica_fundo_v1.scad` | `39,6 × 17,0 × 21,0` *(par)* | **`0,0%`** | **`2,2–3,2 g`** *(o par)* | [`par_orelhas_tampa_220v_imp_audit_2x2.png`](renders/14_eletronica_fundo_v1__par_orelhas_tampa_220v_imp_audit_2x2.png) · [`montagem.png`](renders/14_eletronica_fundo_v1__montagem.png) · [`explodido.png`](renders/14_eletronica_fundo_v1__explodido.png) |
| `orelha_tampa_220v_imp` *(v1.2 — ✅ STL avulso, degrau `2,9 mm`)* | `SCAD/14_eletronica_fundo_v1.scad` | `15,8 × 17,0 × 21,0` | **`0,0%`** | `1,1–1,6 g`/un. | [`orelha_tampa_220v_imp_audit_2x2.png`](renders/14_eletronica_fundo_v1__orelha_tampa_220v_imp_audit_2x2.png) |
| `tampa_220v_imp` *(✅ promovida — intacta v1.1)* | `SCAD/14_eletronica_fundo_v1.scad` | `104,9 × 38,8 × 39,4` | `0,41%` | `16,5–23,8 g` (`36,6 g`) | [`14_eletronica_fundo_v1__tampa_220v_imp_audit_2x2.png`](renders/14_eletronica_fundo_v1__tampa_220v_imp_audit_2x2.png) |
| `berco_fonte_imp` *(✅ promovida — intacto v1.1)* | `SCAD/14_eletronica_fundo_v1.scad` | `105,5 × 114,0 × 14,0` | `0,0%` | `18,0–26,1 g` (`40,1 g`) | [`14_eletronica_fundo_v1__berco_fonte_imp_audit_2x2.png`](renders/14_eletronica_fundo_v1__berco_fonte_imp_audit_2x2.png) |
| `moldura_traseira_imp` *(v1.3 — ✅ STL exportado!)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `152,0 × 116,0 × 20,0` | `0,01%` | `56,6–81,8 g` (`125,8 g`) | [`15_porta_traseira_cesto_v1__moldura_traseira_imp_audit_2x2.png`](renders/15_porta_traseira_cesto_v1__moldura_traseira_imp_audit_2x2.png) · [`corte_montagem_2x2.png`](renders/15_porta_traseira_cesto_v1__corte_montagem_2x2.png) |
| `trava_iec_imp` *(v1.3 — ✅ STL exportado!)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `33,0 × 71,6 × 8,8` | `0,01%` | `3,0–4,4 g` (`6,7 g`) | [`15_porta_traseira_cesto_v1__trava_iec_imp_audit_2x2.png`](renders/15_porta_traseira_cesto_v1__trava_iec_imp_audit_2x2.png) · [`corte_montagem_2x2.png`](renders/15_porta_traseira_cesto_v1__corte_montagem_2x2.png) |
| `contra_moldura_imp` *(✅ 100% preservada!)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `152,0 × 116,0 × 21,3` | `0,0%` | `34,2–49,3 g` (`75,9 g`) | [`15_porta_traseira_cesto_v1__contra_moldura_imp_audit_2x2.png`](renders/15_porta_traseira_cesto_v1__contra_moldura_imp_audit_2x2.png) |
| `porta_traseira_imp` *(✅ 100% preservada!)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `88,0 × 96,0 × 5,2` | `0,0%` | `12,0–17,3 g` (`26,6 g`) | [`15_porta_traseira_cesto_v1__porta_traseira_imp_audit_2x2.png`](renders/15_porta_traseira_cesto_v1__porta_traseira_imp_audit_2x2.png) |
| `grade_vent_imp` *(2× — ✅ 100% preservada!)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `54,0 × 68,0 × 8,2` | `0,0%` | `8,1–11,8 g`/un. (`18,1 g`) | [`15_porta_traseira_cesto_v1__grade_vent_imp_audit_2x2.png`](renders/15_porta_traseira_cesto_v1__grade_vent_imp_audit_2x2.png) |

*`14_eletronica_fundo` v1.2 (`31/12` — **aprovado pelo Allan e promovido DEC-036**): `par_orelhas_tampa_220v_imp.stl` + `orelha_tampa_220v_imp.stl` (`min_Z = 0,0 mm`, `manifold = True`, `flut = 0`, `0,0%` overhang, `2,2–3,2 g` o par, `8/8` CGAL `PASS_VAZIO`; `tampa_220v_imp` e `berco_fonte_imp` 100% intactos). `15_porta_traseira_cesto` v1.3 (`30/12` — **aprovado pelo Allan e promovido DEC-036**): sanduíche IEC C14 entrando **por trás** (`trava_iec_imp` janela livre `42,6 × 23,6 mm`, `8/8` CGAL `PASS_VAZIO`, `contra_moldura`/`porta`/`grades` `EXACT_TRI_SET_MATCH = True`, ventilação livre = **`38,56 cm²`**).*
- **Recortes no cesto PP:** traseiro `180°` = **`96 × 128 mm`** (`h = 45,5..173,5 mm` c/ moldura `33,5..185,5 mm` na v2.1, `R 4`); 2× laterais `90°/270°` = **`52 × 38 mm`** (`h = 116..154 mm`, `R 4`).
- **Ferragens:** `4× M3 × 6 mm` na fonte (`2×` tampa + `2×` escareados berço) + **`6×` madeira `Ø 3,0–3,5 × 12 mm` no MDF `15 mm`** (`4×` berço + `2×` orelhas em L coladas na `tampa_220v_imp`), `6× M3 × 25 mm` escareados + `6×` porcas M3 (sanduíche traseiro), `4×` insertos M3 + `4× M3 × 10 mm` escareados (porta), **`2×` insertos M3 + `2× M3 × 12 mm` DIN 912 (`trava_iec_imp` v1.3)**, `8× M3 × 12–14 mm` escareados + porcas/arruelas M3 (2 grades laterais).

---

## Boletim de Auditoria — Painel Frontal v3.8 / `trava_xt60_imp` v3.9 & Bloco *Poka-Yoke* (`30/12/2026` — `APROVADO` & PROMOVIDO DEC-036, Zero-Suporte)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 / Prévia |
|---|---|---|---:|---|---|
| `painel_imp` *(v3.8 — ✅ STL exportado e impresso! 100% preservado na v3.9)* | `SCAD/09_item4_interface.scad` | `106,5 × 40,0 × 18,66` | `1,3%` *(letras PEI + calha DEC-040 + 2× ponte reta `9,8 mm`)* | `21,4–30,9 g` (`47,5 g`) | [`painel_imp_audit_2x2.png`](renders/09_item4_interface__painel_imp_audit_2x2.png) · [`v38_overlay_allan_rj45.png`](renders/09_item4_interface__v38_overlay_allan_rj45.png) · [`montagem_painel_conectores.png`](renders/09_item4_interface__montagem_painel_conectores.png) |
| `trava_xt60_imp` *(v3.9 — ✅ STL exportado!)* | `SCAD/09_item4_interface.scad` | `21,5 × 27,2 × 11,6` | **`0,0%`** *(cone `42,6°` + saída oblonga `13,0 × 5,8`)* | **`1,3–1,8 g`** (`2,8 g`) | [`trava_xt60_imp_audit_2x2.png`](renders/09_item4_interface__trava_xt60_imp_audit_2x2.png) · [`corte_painel.png`](renders/09_item4_interface__corte_painel.png) |
| `bloco_rj45_imp` *(base + tampa — ✅ STL exportado!)* | `SCAD/16_adaptador_rj45_v1.scad` | `108,0 × 19,5 × 7,0` | `0,6%` *(apenas teto texto `Z=0,60`)* | `5,6–8,1 g` (`12,4 g`) | [`bloco_rj45_imp_audit_2x2.png`](renders/16_adaptador_rj45_v1__bloco_rj45_imp_audit_2x2.png) |

*5/5 testes CGAL em `09` v3.9 = `PASS_VAZIO` (incluindo `t_xt60_f_trava`); `trava_xt60_imp` v3.9 `min_Z = 0,00 mm`, `manifold = True`, `flut = 0`, `0,0%` overhang, `painel_imp` triângulo-a-triângulo idêntico à v3.8 já impressa. Aprovado pelo Allan em 30/12/2026: `SCAD/09_item4_interface.scad` v3.9 promovido e `Para impressao/trava_xt60_imp.stl` v3.9 exportado (DEC-036).*

---

## Boletim de Auditoria — Mira B v3.3 (`29/12/2026` — `APROVADO` & PROMOVIDO DEC-036; `29/29` CGAL `PASS_VAZIO`, Zero-Suporte)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 |
|---|---|---|---:|---|---|
| `b_kit_bielas_imp` *(NOVO — ✅ STL único Perfil C: 2 bielas + 7 buchas M3 `683ZZ` + 1 bucha pino giro = 10 sólidos)* | `SCAD/06_mira_b.scad` | `77,0 × 54,7 × 6,8` | `0,0%` | `2,2–3,2 g` (`5,0 g` sólido) | [`06_mira_b__b_kit_bielas_imp_audit_2x2.png`](renders/06_mira_b__b_kit_bielas_imp_audit_2x2.png) |
| `b_biela_giro_imp` *(v3.3 — ✅ STL exportado! `bi_y0=43,4`, `bi_borda=0,6`, `bi_t=3,4`, borda `Ø 5,90`, `683ZZ` `+0,2 mm`)* | `SCAD/06_mira_b.scad` | `38,6 × 21,6 × 3,4` | `0,0%` | `0,7–1,0 g` (`1,6 g` sólido) | [`06_mira_b__b_biela_giro_imp_audit_2x2.png`](renders/06_mira_b__b_biela_giro_imp_audit_2x2.png) |
| `b_haste_incl_imp` *(v3.3 — ✅ STL exportado! `hi_borda=0,8`, `hi_t=3,6`, borda `Ø 5,90`, `683ZZ` `+0,2 mm`)* | `SCAD/06_mira_b.scad` | `18,6 × 68,6 × 3,6` | `0,0%` | `1,4–2,1 g` (`3,2 g` sólido) | [`06_mira_b__b_haste_incl_imp_audit_2x2.png`](renders/06_mira_b__b_haste_incl_imp_audit_2x2.png) |
| `b_buchas_m3_imp` *(NOVO — ✅ STL exportado! 7 buchas escalonadas M3 `Ø 4,40` CAD → `~4,10 mm` real p/ anel interno `683ZZ`)* | `SCAD/06_mira_b.scad` | `65,1 × 5,8 × 2,8` | `0,0%` | `0,1 g` (`0,2 g` sólido) | [`06_mira_b__b_buchas_m3_imp_audit_2x2.png`](renders/06_mira_b__b_buchas_m3_imp_audit_2x2.png) |
| `b_buchas_imp` *(v3.3 — ✅ STL exportado! conjunto completo 15 buchas)* | `SCAD/06_mira_b.scad` | `108,0 × 24,9 × 12,0` | `0,0%` | `1,4–2,0 g` (`3,1 g` sólido) | [`06_mira_b__b_buchas_imp_audit_2x2.png`](renders/06_mira_b__b_buchas_imp_audit_2x2.png) |

*Todas as 5 peças revisadas: `min_Z = 0,00 mm`, `manifold = True`, `floating_islands = 0`, `0,0%` overhang (100% Zero-Suporte). `29/29` testes CGAL = `PASS_VAZIO` (incluindo extremos de curso e regressão `07_mira_b125r.scad`); peças grandes já impressas (`placa_cunha`, `nariz`, `ponte`, `garfo`, `suporte_incl`, `alavanca_incl` e `tubo_orelhas`) 100% preservadas. **Promovido DEC-036 em 29/12/2026:** `SCAD/06_mira_b.scad` v3.3 e os 5 STLs finais exportados em `Para impressao/`.*

---

## Boletim de Auditoria — Disco Dosador v3.3, Tabuleiro Inferior v4.4 & 4 Pés ("Patas Híbrido B") v1.1 (`29/12/2026` — `APROVADO` & PROMOVIDO DEC-036, Zero-Suporte)

| Peça / Artefato (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 / Prévia |
|---|---|---|---:|---|---|
| `bandeja_4_pes_imp` *(✅ STL Perfil A — 4 sapatas juntas na A1)* | `SCAD/17_pes_cesto_v1.scad` | `120,0 × 124,0 × 31,1` | `0,01%` *(micro-degrau `0,019 mm`, zero suporte)* | `98,8–142,7 g` (`219,5 g` sólido) | [`17_pes_cesto_v1__bandeja_4_pes_imp_audit_2x2.png`](renders/17_pes_cesto_v1__bandeja_4_pes_imp_audit_2x2.png) |
| `sapata_pe_imp` *(✅ STL Perfil A — unidade individual)* | `SCAD/17_pes_cesto_v1.scad` | `54,0 × 56,0 × 31,1` | `0,01%` *(micro-degrau `0,019 mm`, zero suporte)* | `24,7–35,7 g`/un. (`54,9 g` sólido) | [`17_pes_cesto_v1__sapata_pe_imp_audit_2x2.png`](renders/17_pes_cesto_v1__sapata_pe_imp_audit_2x2.png) |
| `gabarito` *(✅ `gabarito_disco_sup_imp.stl` — esquelético `0,40 mm` / 2 camadas + 2 pilotos `Ø 2,5`)* | `SCAD/10_disco_v1.scad` (v3.4) | `218,86 × 224,0 × 0,40` | `0,0%` | **`2,9 g`** sólido (**−83%**) | [`10_disco_v1__gabarito_audit_2x2.png`](renders/10_disco_v1__gabarito_audit_2x2.png) |
| `gabarito_inferior_imp` *(✅ `gabarito_disco_inf_imp.stl` — esquelético `0,40 mm` / 19 furos)* | `SCAD/11_pedestal_v1.scad` (v4.5) | `224,0 × 224,0 × 0,40` | `0,0%` | **`3,9 g`** sólido (**−79%**) | [`11_pedestal_v1__gabarito_inferior_imp_audit_2x2.png`](renders/11_pedestal_v1__gabarito_inferior_imp_audit_2x2.png) |
| `gabarito_mdf_fundo_imp` *(✅ `gabarito_mdf_fundo_imp.stl` — esquelético `0,40 mm` / `Ø 214` + 8 furos)* | `SCAD/17_pes_cesto_v1.scad` (v1.2) | `214,0 × 214,0 × 0,40` | `0,0%` | **`3,7 g`** sólido (**−80%**) | [`17_pes_cesto_v1__gabarito_mdf_fundo_imp_audit_2x2.png`](renders/17_pes_cesto_v1__gabarito_mdf_fundo_imp_audit_2x2.png) |
| `cupula_imp` *(100% inalterada — já impressa Placa 4)* | `SCAD/10_disco_v1.scad` | `134,0 × 134,0 × 11,5` | `0,0%` | `44,4–64,2 g` (`98,7 g` sólido) | [`10_disco_v1__cupula_imp_audit_2x2.png`](renders/10_disco_v1__cupula_imp_audit_2x2.png) |

*Todas as peças: `min_Z = 0,0 mm`, `manifold = True`, `floating_islands = 0`, 100% Zero-Suporte. Todos os testes CGAL = `PASS_VAZIO` (`10`: `teste_cupula`, `teste_bola_cavidade`; `11`: `teste_colisoes`; `12`: `t_lamina_parede`; `13`: `teste`; `17`: `t_colisao_pes` 6/6). **Promovido DEC-036 em 29/12/2026:** `SCAD/{10,11,17}*.scad` promovidos e os 5 STLs definitivos (`bandeja_4_pes_imp.stl`, `sapata_pe_imp.stl`, `gabarito_disco_sup_imp.stl`, `gabarito_disco_inf_imp.stl`, `gabarito_mdf_fundo_imp.stl`) exportados em `Para impressao/`.*

---

## Boletim de Auditoria — Calços Fundo Curvo do Cesto (`17_pes_cesto_v1.scad` v2.1 — `30/12/2026` — `APROVADO` & PROMOVIDO DEC-036; `12/12` CGAL `PASS_VAZIO`, Zero-Suporte)

| Peça / Bandeja (`peca = ...`) | Arquivo | Overhang > 50° | Status malha | Massa PETG prática | Contact sheet 2×2 / Prévia |
|---|---|---:|---|---|---|
| `bandeja_8_calcos_imp` *(✅ STL Perfil A — 4× ext + 4× int juntos)* | `SCAD/17_pes_cesto_v1.scad` | `0,0%` | `min_Z = 0,0 mm`, `manifold`, `flut = 0` | **`40,4–58,3 g`** | [`bandeja_8_calcos_imp_audit_2x2.png`](renders/17_pes_cesto_v1__bandeja_8_calcos_imp_audit_2x2.png) |
| `calco_ext_imp` *(✅ STL avulso)* / `bandeja_4_calcos_ext_imp` *(chaveta 42°, gota 40°)* | `SCAD/17_pes_cesto_v1.scad` | `0,0%` | `min_Z = 0,0 mm`, `manifold`, `flut = 0` | *(incluído nos 8 calços)* | [`calco_ext_imp_audit_2x2.png`](renders/17_pes_cesto_v1__calco_ext_imp_audit_2x2.png) · [`bandeja_4_calcos_ext_imp_audit_2x2.png`](renders/17_pes_cesto_v1__bandeja_4_calcos_ext_imp_audit_2x2.png) |
| `calco_int_imp` *(✅ STL avulso)* / `bandeja_4_calcos_int_imp` *(nivelador cone PP → MDF)* | `SCAD/17_pes_cesto_v1.scad` | `0,0%` | `min_Z = 0,0 mm`, `manifold`, `flut = 0` | *(incluído nos 8 calços)* | [`calco_int_imp_audit_2x2.png`](renders/17_pes_cesto_v1__calco_int_imp_audit_2x2.png) · [`bandeja_4_calcos_int_imp_audit_2x2.png`](renders/17_pes_cesto_v1__bandeja_4_calcos_int_imp_audit_2x2.png) |
| Montagem / Explodido / Corte `y = -18` | `SCAD/17_pes_cesto_v1.scad` | — | `12/12` CGAL `PASS_VAZIO` | — | [`montagem.png`](renders/17_pes_cesto_v1__montagem.png) · [`explodido.png`](renders/17_pes_cesto_v1__explodido.png) · [`corte.png`](renders/17_pes_cesto_v1__corte.png) |

- **Preservação total:** as 4 sapatas (`sapata_pe_imp` / `bandeja_4_pes_imp`) já impressas e o gabarito `gabarito_mdf_fundo_imp` permanecem **100% inalterados**.
- **Fixação no MDF naval 15 mm (`h = 15,5..30,5 mm`):** `8×` parafuso madeira/chipboard `Ø 4,5–5,0 × 40 mm` (sem rebaixo nem porca) **OU** fazer **rebaixo superior `Ø 16 × 6,5 mm`** nos 8 furos (broca Forstner/chata `Ø 16 mm`) para embutir `8× M5 × 40 mm` + arruela + porca M5 abaixo do topo do MDF.
- **⚠️ Atenção de montagem e impressão:** deslocar a porta traseira `180°` **`+15,5 mm` para cima** (`h = 33,5..185,5 mm`) para livrar o MDF elevado e manter `+3,5 mm` abaixo do suporte de parede; na impressão dos calços externos (`calco_ext_imp`, `bandeja_4_calcos_ext_imp` ou `bandeja_8_calcos_imp`), ativar **`brim` de 3–5 mm** no fatiador para garantir adesão da base estreita.
- **Promovido DEC-036 em 30/12/2026:** `SCAD/17_pes_cesto_v1.scad` v2.1 promovido e os 3 STLs finais dos calcos (`bandeja_8_calcos_imp.stl`, `calco_ext_imp.stl`, `calco_int_imp.stl`) exportados em `Para impressao/`.

