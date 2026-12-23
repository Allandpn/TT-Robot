# Pasta `revisao` — Arquivos `.scad` em Revisão (Numerados na Ordem de Revisão/Impressão)

Atualizado em **22/12/2026** · Conforme **DEC-036**, a revisão acontece diretamente nos arquivos **`.scad`** desta pasta (acompanhados das imagens de prévia em [`renders/`](renders/)).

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
| 04 | [`04_cabeca_v2.scad`](04_cabeca_v2.scad) | **Próximo passo (DEC-047 — ponta no topo 90°):** gabaritos de aperto (`δ = 0,75–2,25`) + placas de motor M3 (imprimir 1 placa + gabaritos p/ testar motor A2212 e roda Kyosho) | `"montagem"` \| `"explodido"` \| `"ajuste"` \| `"corpo"` \| `"placa"` \| `"gabarito"` \| `"colisao"` \| `"capa_montagem"` \| `"capa_explodido"` \| `"capa_lateral"` \| `"capa_frente"` \| `"colisao_capa"` \| `"teste_contorno"` \| `"teste_corte"` \| `"corpo_contorno"` |
| 05 | [`05_capa_frontal_v2.scad`](05_capa_frontal_v2.scad) | Corpo `corpo_v4` (3 ESCs + IR + 6 furos M3 pelo fundo + passadores **DEC-040**) + capa frontal lisa **simétrica 90° (DEC-047)** (sem parafusos aparentes, 6 torres traseiras + 3 orelhas internas + clipe cap. 1000 µF) + `disco_led` (3 M3 ocultos no canal de 12,2 mm, bocal cônico Ø 47,6→50,0) + `difusor_led` + **domo traseiro ventilado `tampa_tras_escs` (Híbrido B — DEC-042, zero suporte)** | `"montagem"` \| `"explodido"` \| `"corte_capa"` \| `"corpo_v4_imp"` \| `"capa_imp"` \| `"disco_imp"` \| `"difusor_imp"` \| `"tampa_tras_imp"` \| `"t_colisao_capa"` \| `"t_colisao_disco"` \| `"t_colisao_escs"` \| `"t_colisao_tampa_tras"` |

### Etapa 3 — Mira B e colar traseiro
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 06 | [`06_mira_b.scad`](06_mira_b.scad) | **Revisado v3 (DEC-048):** acionamento positivo `2× M3` na orelha `+x` (zero torque no M8), dedo batente integrado na orelha `−x` (sem `came_incl`), **batentes 100% mecânicos sem cola/TPU** (sulco em arco curvo no garfo + pino `M3 × 16` na ponte p/ giro `±32,5°`; 2 batentes integrados chanfrados no braço `−x` p/ inclinação `−26°/+33°`), viga da ponte reforçada (`30 × 22 mm`, `2,6×–3,8×`) + mãos-francesas 45° no garfo, `tubo_com_orelhas` reforçado (`4,7 mm` sob porca M8, rampa `47°`), `suporte_servo_incl` invertido (`+x` livre), sedes `608ZZ` exatas (`7,0 mm`), 12 buchas e **todas as 10 peças 100% PETG e planas na mesa A1** + passadores **DEC-040** *(conferir DS3218 / braço 25T antes dos STLs)* | `"b_montagem"` \| `"b_zoom"` \| `"b_explodido"` \| `"b_explodido_pecas"` \| `"b_cabos"` \| `"b_placa_cunha_imp"` \| `"b_nariz_imp"` \| `"b_ponte_imp"` \| `"b_garfo_imp"` \| `"b_suporte_incl_imp"` \| `"b_tubo_orelhas_imp"` \| `"b_biela_giro_imp"` \| `"b_haste_incl_imp"` \| `"b_alavanca_incl_imp"` \| `"b_buchas_imp"` \| `"b_t_sgiro_ponte"` \| `"b_t_xl_ponte"` \| `"b_t_sincl_suporte"` \| `"b_t_sgiro_garfo"` \| `"b_t_sgiro_cabeca"` \| `"b_t_biela"` \| `"b_t_sincl_cabeca"` \| `"b_t_alav_garfo"` \| `"b_t_sincl_fixo"` \| `"b_t_haste"` \| `"b_t_haste_fixo"` \| `"b_t_garfo_cabeca"` \| `"b_t_fixob_cabeca"` \| `"b_t_garfo_fixo"` \| `"bt_giro"` \| `"bt_incl"` \| `"b_t_caboF"` \| `"b_t_caboG"` \| `"b_t_caboH"` \| `"b_t_caboH_fixo"` |
| 07 | [`07_mira_b125r.scad`](07_mira_b125r.scad) | **Híbrido B v2 (DEC-042/048):** colar traseiro recuado c/ moldura frontal usinada 45° (`Ø 218 mm`, zero cortes `varre_capa`/`varre_incl`, 4 reforços internos `3,5 mm` p/ escareado M3 radial) + `tampa_rente()` contínua aparafusada por cima na ponte reforçada (`y = 72`) | `"b_montagem"` \| `"b_cabos_colar"` \| `"b_explodido_completo"` \| `"b_bandeja_tudo"` \| `"x_colar_imp"` \| `"b_tampa_rente_imp"` \| `"x_colar"` \| `"b_tampa_rente"` \| `"b_t_colar_cabeca"` \| `"b_t_colar_garfo"` \| `"b_t_colar_fixo"` \| `"b_t_colar_mov"` \| `"b_t_biela_colar"` \| `"b_t_tampa_colar"` \| `"b_t_tampa_cabeca"` \| `"b_t_tampa_garfo"` \| `"b_t_tampa_fixo"` \| `"b_t_domo_garfo"` \| `"b_t_incl_fora"` |

### Etapa 4 — Fixação na mesa e Interface (Modo Mesa / Modo Chão)
| # | Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|---|
| 08 | [`08_bracadeira_mesa.scad`](08_bracadeira_mesa.scad) | **Revisado v2 (DEC-043/051):** braçadeira dupla plana (sem "bico de pato", `h = 24 / 20 mm`, zero suporte), PVC DN 50 NBR 5688 (`cano_de = 50,8` / deslizável `51,4 mm`), 2 × manípulos `M6 × 110 mm` **por cima** (`x = ±46 mm`, folga Ø 44 até o PVC) + 2 porcas M6 capturadas em fenda lateral embaixo + aperto traseiro `1 × M6 × 40` com porca M6 embutida + 2 calhas **meia-cana Ø 14 mm** com orifícios p/ abraçadeira (**DEC-040**) | `"montagem"` \| `"explodido"` \| `"corte"` \| `"cima"` \| `"baixo"` \| `"bandeja"` |
| 09 | [`09_item4_interface.scad`](09_item4_interface.scad) | **Revisado v3.5 (23/12 — DEC-033/045/052):** atualizado p/ cesto real (`R_ext = 116,5`, `cesto_par = 2,1`, `cone = 0,66°`, `H_piso = 231` / saída `256 mm`), `u_cano_luva_imp.stl` + `adaptador_pvc_imp.stl` (luva cônica press-fit v3.4 — ✅ já impressos Placa 7A), e **`painel_imp` + `trava_xt60_imp` atualizados p/ `XT60H-F` (`13,8 × 6,3 × 8,3`, anel `15,4 × 7,7`, comp. `23,7`), `RJ45 Keystone` (`14,2 × 16,2`, chapa `1,2 mm`, gancho `22,1`) e porcas `M3 = 5,3 / M5 = 7,7 mm` reais** (6/6 CGAL `PASS_VAZIO`, auditados **`APROVADO`** em 23/12 — aguardando aprovação p/ STLs finais!) + **Customizer *select* c/ 42 seletores** | `"montagem_mesa"` \| `"montagem_chao"` \| `"montagem_cano"` \| `"explodido_item4"` \| `"corte_mesa"` \| `"corte_chao"` \| `"corte_cano"` \| `"corte_painel"` \| `"u_cesto"` \| `"contra_chapas"` \| `"u_cano"` \| `"u_cano_trilho"` \| `"u_cano_luva"` \| `"adaptador_pvc"` \| `"painel"` \| `"trava_xt60"` \| `"contra_chapa_painel"` \| `"u_cesto_imp"` \| `"contra_chapas_imp"` \| `"u_cano_trilho_imp"` \| `"u_cano_luva_imp"` \| `"adaptador_pvc_imp"` \| `"painel_imp"` \| `"trava_xt60_imp"` \| `"contra_chapa_painel_imp"` \| `"bandeja_cesto"` \| `"bandeja_chao"` \| `"t_placa_u"` \| `"t_adaptador_u"` \| `"t_curva_u_cesto"` \| `"t_curva_adaptador"` \| `"t_curva_u_cano"` \| `"t_colar_u_cesto"` \| `"t_colar_u_cano"` \| `"t_colar_painel"` \| `"t_cabeca_mesa"` \| `"t_caboF_u_cesto"` \| `"t_lamina_contra"` \| `"t_u_cano_pecas"` \| `"t_trava_painel"` \| `"t_dentes_contra"` \| `"t_contra_painel_cesto"` |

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
