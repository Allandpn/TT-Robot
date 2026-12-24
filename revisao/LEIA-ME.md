# Pasta `revisao` — Arquivos `.scad` em Revisão (Numerados na Ordem de Revisão/Impressão)

Atualizado em **24/12/2026** · Conforme **DEC-036**, a revisão acontece diretamente nos arquivos **`.scad`** desta pasta (acompanhados das imagens de prévia em [`renders/`](renders/)).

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
| 04 | [`04_cabeca_v2.scad`](04_cabeca_v2.scad) | **Revisado v2.3 (24/12 — Seção 3 real + Opção B + Zero-Suporte):** `Kyosho` `roda_d = 64,5` (`64,3/64,5/64,6`), `A2212` `27,6 × 27,6`, `folga_adaptador = 12,0` (pinça M5 + hex 12 mm esp. `5–6` − rebaixo `4,5`), `furo_centro = 9,0`, mini-rasgos `16..19 mm` na `placa` (**usar `M3 × 6 mm`**), `ir_d = 5,1`, `u_flange = 84,0` e `lobo_c` 100% preservados + **Customizer *select* c/ 16 seletores** (`placa` auditada **`APROVADO`**, `0,0%` overhang — aguardando aprovação DEC-036) | `"montagem"` \| `"explodido"` \| `"ajuste"` \| `"corpo"` \| `"placa"` \| `"gabarito"` \| `"colisao"` \| `"trilho"` \| `"capa"` \| `"capa_explodida"` \| `"capa_lateral"` \| `"capa_frente"` \| `"colisao_capa"` \| `"teste_contorno"` \| `"teste_corte"` \| `"corpo_contorno"` |
| 05 | [`05_capa_frontal_v2.scad`](05_capa_frontal_v2.scad) | **Revisado v2.3 (24/12 — Seção 3 real + 100% Zero-Suporte + 100% Manifold):** `corpo_v4_imp` (IR `5,1 mm` rampa `42°`, base plana `z = -41,0`), `capa_imp` (simetria 90° DEC-047, chanfro `C1 44°` + torres/orelhas `42,7°` zero suporte, clipe cap. `Ø 10 mm`), `disco_imp` (`WS2812B` real `72,7/52,8/3,0` → canal `73,2/52,3`, bocal `46,6→48,6`, rasgo `264°..276°`, **`3× M3 × 20–22 mm`**), `difusor_imp` (`1,6 mm` PETG translúcido) e `tampa_tras_imp` (cone `11 mm` `43,7°`, pods alargados `LittleBee-Spring 30A` `38,0 × 18,0 × 5,5`, torres `43,2°`, **`3× M3 × 12–14 mm`**) + **Customizer *select* c/ 12 seletores** (**33/33 CGAL `PASS_VAZIO`**, auditadas **`APROVADO`** — aguardando aprovação DEC-036) | `"montagem"` \| `"explodido"` \| `"corte_capa"` \| `"capa_imp"` \| `"disco_imp"` \| `"difusor_imp"` \| `"tampa_tras_imp"` \| `"corpo_v4_imp"` \| `"t_colisao_capa"` \| `"t_colisao_disco"` \| `"t_colisao_escs"` \| `"t_colisao_tampa_tras"` |

### Etapa 3 — Mira B e colar traseiro
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 06 | [`06_mira_b.scad`](06_mira_b.scad) | **✅ Aprovado v3.2 (23/12 — 100% dos STLs exportados Placas 9A/9C; `b_buchas` impressas 24/12):** `DS3218 PRO`, braço `25T` (`alav = 20,0`), `XL4015`, `b_garfo_imp` v3.2 (`38,86°` zero suporte); *envelope fantasma `escs_ref` sincronizado em 24/12 com `LittleBee 38×18×5,5` (nenhuma peça imprimível da Mira B alterada!)* + **Customizer *select* c/ 35 seletores** | `"b_montagem"` \| `"b_zoom"` \| `"b_cabos"` \| `"b_explodido"` \| `"b_explodido_pecas"` \| `"b_placa_cunha_imp"` \| `"b_nariz_imp"` \| `"b_ponte_imp"` \| `"b_garfo_imp"` \| `"b_suporte_incl_imp"` \| `"b_tubo_orelhas_imp"` \| `"b_biela_giro_imp"` \| `"b_haste_incl_imp"` \| `"b_alavanca_incl_imp"` \| `"b_buchas_imp"` \| `"b_t_sgiro_ponte"` \| `"b_t_xl_ponte"` \| `"b_t_sincl_suporte"` \| `"b_t_sgiro_garfo"` \| `"b_t_sgiro_cabeca"` \| `"b_t_biela"` \| `"b_t_sincl_cabeca"` \| `"b_t_alav_garfo"` \| `"b_t_sincl_fixo"` \| `"b_t_haste"` \| `"b_t_haste_fixo"` \| `"b_t_garfo_cabeca"` \| `"b_t_fixob_cabeca"` \| `"b_t_garfo_fixo"` \| `"bt_giro"` \| `"bt_incl"` \| `"b_t_caboF"` \| `"b_t_caboG"` \| `"b_t_caboH"` \| `"b_t_caboH_fixo"` |
| 07 | [`07_mira_b125r.scad`](07_mira_b125r.scad) | **✅ Aprovado Híbrido B v2.1 (23/12 — 100% dos STLs exportados Placa 10B):** colar traseiro recuado (`Ø 218 mm`, `colar_boca_ri = 103,5`, `colar_ombro_z = 21,2`) + `tampa_rente()` (`y = 72`); *envelope fantasma `tampa_tras_env` sincronizado em 24/12 com `tampa_tras_escs 11 mm` (regressão CGAL 100% `PASS_VAZIO`, nenhuma peça imprimível alterada!)* + **Customizer *select* c/ 19 seletores** | `"b_montagem"` \| `"b_cabos_colar"` \| `"b_explodido_completo"` \| `"b_bandeja_tudo"` \| `"x_colar_imp"` \| `"b_tampa_rente_imp"` \| `"x_colar"` \| `"b_tampa_rente"` \| `"b_t_colar_cabeca"` \| `"b_t_colar_garfo"` \| `"b_t_colar_fixo"` \| `"b_t_colar_mov"` \| `"b_t_biela_colar"` \| `"b_t_tampa_colar"` \| `"b_t_tampa_cabeca"` \| `"b_t_tampa_garfo"` \| `"b_t_tampa_fixo"` \| `"b_t_domo_garfo"` \| `"b_t_incl_fora"` |

### Etapa 4 — Fixação na mesa e Interface (Modo Mesa / Modo Chão)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 08 | [`08_bracadeira_mesa.scad`](08_bracadeira_mesa.scad) | **Revisado v2 (DEC-043/051):** braçadeira dupla plana (sem "bico de pato", `h = 24 / 20 mm`, zero suporte), PVC DN 50 NBR 5688 (`cano_de = 50,8` / deslizável `51,4 mm`), 2 × manípulos `M6 × 110 mm` **por cima** (`x = ±46 mm`, folga Ø 44 até o PVC) + 2 porcas M6 capturadas em fenda lateral embaixo + aperto traseiro `1 × M6 × 40` com porca M6 embutida + 2 calhas **meia-cana Ø 14 mm** com orifícios p/ abraçadeira (**DEC-040**) | `"montagem"` \| `"explodido"` \| `"corte"` \| `"cima"` \| `"baixo"` \| `"bandeja"` |
| 09 | [`09_item4_interface.scad`](09_item4_interface.scad) | **✅ Aprovado v3.5 (23/12 — 100% dos STLs exportados; promover p/ `SCAD/` junto c/ `06`/`07`):** atualizado p/ cesto real (`R_ext = 116,5`, `cesto_par = 2,1`, `cone = 0,66°`, `H_piso = 231` / saída `256 mm`), `u_cano_luva_imp.stl` + `adaptador_pvc_imp.stl` (✅ Placa 7A), e **`painel_imp.stl` + `trava_xt60_imp.stl` exportados em `Para impressao/` (Placa 8, `0,16 mm`)** p/ `XT60H-F`, `RJ45` chapa `1,2 mm` e porcas `M3 = 5,3 / M5 = 7,7 mm` + **Customizer *select* c/ 42 seletores** | `"montagem_mesa"` \| `"montagem_chao"` \| `"montagem_cano"` \| `"explodido_item4"` \| `"corte_mesa"` \| `"corte_chao"` \| `"corte_cano"` \| `"corte_painel"` \| `"u_cesto"` \| `"contra_chapas"` \| `"u_cano"` \| `"u_cano_trilho"` \| `"u_cano_luva"` \| `"adaptador_pvc"` \| `"painel"` \| `"trava_xt60"` \| `"contra_chapa_painel"` \| `"u_cesto_imp"` \| `"contra_chapas_imp"` \| `"u_cano_trilho_imp"` \| `"u_cano_luva_imp"` \| `"adaptador_pvc_imp"` \| `"painel_imp"` \| `"trava_xt60_imp"` \| `"contra_chapa_painel_imp"` \| `"bandeja_cesto"` \| `"bandeja_chao"` \| `"t_placa_u"` \| `"t_adaptador_u"` \| `"t_curva_u_cesto"` \| `"t_curva_adaptador"` \| `"t_curva_u_cano"` \| `"t_colar_u_cesto"` \| `"t_colar_u_cano"` \| `"t_colar_painel"` \| `"t_cabeca_mesa"` \| `"t_caboF_u_cesto"` \| `"t_lamina_contra"` \| `"t_u_cano_pecas"` \| `"t_trava_painel"` \| `"t_dentes_contra"` \| `"t_contra_painel_cesto"` |

### Etapa 5 — Alimentador (Fase 2)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 10 | [`10_disco_v1.scad`](10_disco_v1.scad) | **✅ Aprovado v3.1 (promovido p/ `SCAD/` + STLs prontos — 22/12):** disco superior em **MDF `6,3 mm` × 25 cm** recortado p/ **`Ø 224 mm`** (`R_cesto = 114,4`, `xc = 92,5`, `gap = 16,85 mm`, `H = 231,3 mm`) + `cupula_imp` (`r_dome = 67 mm`, já impressa Placa 4 — 100% compatível) + **Customizer *select* c/ 7 seletores** + molde 1:1 em [`gabaritos/`](gabaritos/) | `"montagem"` \| `"disco"` \| `"cupula_imp"` \| `"gabarito"` \| `"dxf2d"` \| `"cupula"` \| `"teste_cupula"` |
| 11 | [`11_pedestal_v1.scad`](11_pedestal_v1.scad) | **✅ Aprovado v4.3 (promovido p/ `SCAD/` + `bucha_608_imp.stl` exportado — 23/12):** calibra **`bucha_608_imp.stl` (`Ø 8,10 × Ø 3,30 × 6,75 mm`, chanfro `0,3 mm` — pronta p/ 3× Perfil C)** compensando contração empírica de `−0,35 mm` na A1 (alvo `~7,75 mm` p/ `608ZZ Ø 7,8 mm`, altura `6,7 mm` validada p/ vão `6,9 mm` dos mancais da Placa 7C — **SEM reimprimir mancais!**) + `manc_folga_ax = 0,15 mm`/lado + 17/17 CGAL `PASS_VAZIO` + **Customizer *select* c/ 14 seletores** | `"pedestal_montagem"` \| `"aberta"` \| `"corte"` \| `"centro"` \| `"explodido"` \| `"suporte_parede_imp"` \| `"mancal_608_imp"` \| `"bucha_608_imp"` \| `"suporte_motor_imp"` \| `"cubo_imp"` \| `"bandeja_imp"` \| `"dxf2d_inferior"` \| `"pedestal"` \| `"teste_colisoes"` |
| 12 | [`12_lamina_v1.scad`](12_lamina_v1.scad) | Lâmina de saída em espiral (30°/40°/50°, `R_cesto = 114,4`, `r_ponta = 75,5`, aba cônica `0,66°` recortada rente em `cesto_int_cone(dr=0)` — **DEC-052**) | `"lamina"` \| `"peca"` \| `"pecas"` \| `"topo"` \| `"t_lamina_parede"` |
| 13 | [`13_defletor_v1.scad`](13_defletor_v1.scad) | Defletor de alimentação em 180° *(opcional — `d_r1 = 67`, aba cônica `0,66°` — **DEC-052**)* | `"montagem"` \| `"defletor"` \| `"pecas_defletor"` \| `"vista_topo"` \| `"teste"` |

---

## Visualização geral e dependências internas (`90–94`, não imprimem diretamente)
| # | Arquivo `.scad` | Papel |
|---|---|---|
| 90 | [`90_estetica.scad`](90_estetica.scad) | Montagem visual completa **Híbrido B (DEC-042)** com cores PETG grafite + preto fosco (`peca = "est"` \| `"est_tilt"`) |
| 91 | [`91_camara_v1.scad`](91_camara_v1.scad) | Base geométrica da câmara (`flange_r = 35,5`, `corpo_v3`) — incluído por `02` e `05` |
| 92–94 | `92_mira_v1.scad` / `93_capa_servos_v2.scad` / `94_capa_servos_v3.scad` | Legado histórico (substituídos por `06_mira_b.scad` + `07_mira_b125r.scad` na **DEC-041**; não são mais incluídos) |

---

## Boletim de Auditoria — Cabeça Lançadora v2.3 (`24/12/2026` — `APROVADO`, `33/33` CGAL `PASS_VAZIO`, Zero-Suporte)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 |
|---|---|---|---:|---|---|
| `placa` *(3×)* | `04_cabeca_v2.scad` | `34,0 × 42,0 × 7,0` | `0,0%` | `4,8–7,0 g`/un. (`10,7 g`) | [`04_cabeca_v2__placa_audit_2x2.png`](renders/04_cabeca_v2__placa_audit_2x2.png) |
| `corpo_v4_imp` | `05_capa_frontal_v2.scad` | `200,8 × 186,8 × 68,0` | `1,8%` | `119,7–172,8 g` (`265,9 g`) | [`05_capa_frontal_v2__corpo_v4_imp_audit_2x2.png`](renders/05_capa_frontal_v2__corpo_v4_imp_audit_2x2.png) |
| `capa_imp` | `05_capa_frontal_v2.scad` | `207,6 × 193,6 × 86,5` | `0,1%` | `114,1–164,8 g` (`253,6 g`) | [`05_capa_frontal_v2__capa_imp_audit_2x2.png`](renders/05_capa_frontal_v2__capa_imp_audit_2x2.png) |
| `disco_imp` | `05_capa_frontal_v2.scad` | `84,0 × 84,0 × 17,5` | `0,01%` | `14,0–20,3 g` (`31,2 g`) | [`05_capa_frontal_v2__disco_imp_audit_2x2.png`](renders/05_capa_frontal_v2__disco_imp_audit_2x2.png) |
| `difusor_imp` | `05_capa_frontal_v2.scad` | `74,5 × 74,5 × 1,6` | `0,0%` | `2,1–3,0 g` (`4,6 g` sólido) | [`05_capa_frontal_v2__difusor_imp_audit_2x2.png`](renders/05_capa_frontal_v2__difusor_imp_audit_2x2.png) |
| `tampa_tras_imp` | `05_capa_frontal_v2.scad` | `141,5 × 143,5 × 11,0` | `0,1%` | `12,6–18,3 g` (`28,1 g`) | [`05_capa_frontal_v2__tampa_tras_imp_audit_2x2.png`](renders/05_capa_frontal_v2__tampa_tras_imp_audit_2x2.png) |

*Todas as 6 peças: `min_Z = 0,0 mm`, `manifold = True`, `floating_islands = 0`, envelope `≤ 207,6 mm < 240 mm`, 100% Zero-Suporte; regressão CGAL `07_mira_b125r.scad` = `PASS_VAZIO`. Total prático (c/ 3× `placa`): **`~276,9–400,2 g`** (`615,5 g` 100%).*
