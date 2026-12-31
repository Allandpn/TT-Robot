# Status do CAD (OpenSCAD) — Item 1.4 e Fase 2

Versão 1.9 — 30/12/2026 · Fluxo oficial (**DEC-036**): a revisão acontece nos arquivos **`.scad`** em [`revisao/`](../revisao/) (+ prévias em `revisao/renders/`); somente após aprovação explícita do Allan geramos os **`.stl`** finais em [`Para impressao/`](../Para%20impressao/) e promovemos os `.scad` aprovados para `SCAD/`.

---

## 1. Regras de impressão (Bambu Lab A1)

- **Impressora e bico:** Bambu Lab A1 (mesa `256 × 256 × 256 mm`; limite adotado `max_peca = 240 mm`), **bico único `0,4 mm` em todas as peças** (**DEC-050** — sem necessidade de bico `0,2 mm`, garantindo resistência mecânica em PETG e mesma calibração dimensional do cupom `01`), placa PEI texturizada.
- **Referência oficial da impressora e fatiador:** sempre consultar os manuais e cursos oficiais da **Bambu Lab Academy** em https://bambulab.com/pt-br/support/academy/6/course/995323256069713920/chapter/98 para orientações de configuração, calibração, materiais e manutenção da Bambu Lab A1 / Bambu Studio (também listado em [`docs/referencias.md`](referencias.md)).
- **Materiais:** **PETG** em toda a estrutura; **PETG branco/natural translúcido** no difusor do anel de LED; **TPU 95A** apenas se necessário em passa-fios opcionais; **PLA** apenas em gabaritos e testes descartáveis.
- **Organização obrigatória por perfil de impressão (DEC-050):** ao preparar os STLs em [`Para impressao/`](../Para%20impressao/) e montar as bandejas no **Bambu Studio**, **agrupar as peças conforme a configuração de impressão necessária para cada grupo** (em vez de misturar peças estruturais pesadas, carenagens leves e peças pequenas de precisão na mesma bandeja; ou usar configurações por objeto quando dividirem cor/material):

| Perfil / Grupo | Configuração no Bambu Studio (bico `0,4 mm`, PETG) | Peças do projeto |
|---|---|---|
| **A — Estrutural reforçado** | Camada `0,20 mm`, **`4` paredes**, **`25–30%` gyroid**, sem suporte (`rol_furo` calibrado prensado no cupom `01`; **`brim` 3–5 mm** nos calços externos) | `b_ponte_imp`, `b_garfo_imp`, `b_placa_cunha_imp`, `b_tubo_orelhas_imp`, `b_alavanca_incl_imp`, `b_suporte_incl_imp`, `corpo_v4_imp`, `placa` (motores), `u_cesto_imp`, `u_cano_trilho_imp`, `u_cano_luva_imp`, `adaptador_pvc_imp`, braçadeira (`cima`/`baixo`), `suporte_parede_imp`, `suporte_motor_imp`, `cubo_imp`, `bandeja_4_pes_imp` / `sapata_pe_imp`, `bandeja_8_calcos_imp` / `calco_ext_imp` / `calco_int_imp` |
| **B — Carenagem / padrão** | Camada `0,20 mm`, **`3` paredes**, **`15–20%` gyroid**, sem suporte | `capa_imp`, `x_colar_imp`, `b_tampa_rente_imp`, `tampa_tras_imp`, `cupula_imp`, `contra_chapas_imp`, `contra_chapa_painel_imp`, `lamina`, `defletor` |
| **C — Peças pequenas / precisão** | Camada **`0,12–0,16 mm`**, gerador **`Arachne`**, `3–4` paredes (sólido nas buchas), parede externa lenta (`40–60 mm/s`), **brim externo** nas buchas | `b_kit_bielas_imp` (placa única 10 sólidos), `b_buchas_m3_imp`, `b_buchas_imp` (imprimir todas juntas p/ resfriamento), `b_biela_giro_imp`, `b_haste_incl_imp`, `bucha_608_imp`, `mancal_608_imp`, `trava_xt60_imp` |
| **D — Detalhes finos / brim específico** | **`Arachne`** + ajuste fino por peça: **brim obrigatório** no nariz (parede `1,25 mm`); camada adaptativa `0,12–0,20 mm` no disco LED; `0,16 mm` face frontal na PEI no painel (`12V`/`SINAL`/`LED`) | `b_nariz_imp`, `disco_imp`, `painel_imp` |
| **E — Material dedicado** | Bandeja separada por filamento: `difusor_imp` em **PETG branco/natural translúcido** (`0,16–0,20 mm`, sólido/concêntrico); gabaritos em **PLA** ou PETG barato | `difusor_imp`, `01_cupom_teste`, `gabarito` (`04_cabeca_v2.scad`) |

- **Padrão global de passagem de cabos (DEC-040 — referência [`08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad)):** todo ponto de roteamento de cabos no projeto deve usar **calha meia-cana** (`Ø 14 mm` chicote externo, `Ø 11 mm` feixe principal, `Ø 6 mm` fios finos) com bochechas laterais (parede externa ≥ `2,4 mm`) e **2 orifícios colineares (`5,2 × 2,6 mm`, zero suporte)** para a abraçadeira de nylon entrar reta por trás do cabo e fechar pela frente. *(Aplicado em `05`, `06`, `08` e `09`; replicar em futuras peças.)*
- **Ordem sugerida de impressão (rolo PETG barato primeiro):**
  1. `01_cupom_teste.scad` (validar folgas de insertos M3 `Ø 4,0 × 6,7`, `608ZZ`, `683ZZ`, M8 e trilhos).
  2. `06_mira_b.scad` (`b_nariz_imp` + `b_tubo_orelhas_imp`, que já substituem o `02_camara_beta.scad` com abas M3 e orelhas M8 definitivas!) + teste de passagem da bola (PEND-04) antes de imprimir o resto.
  3. Gabaritos de aperto (`δ = 0,75–2,25`) + 1 placa de motor.
  4. Demais peças agrupadas por perfil de impressão (**A–E**, **DEC-050**) e cor de filamento (grafite vs. preto fosco vs. translúcido).

## 2. Inventário de arquivos `.scad` em revisão (`revisao/`)

### Cabeça, Capa Frontal, Mira B e Interface
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`revisao/01_cupom_teste.scad`](../revisao/01_cupom_teste.scad) | Cupom de calibração de folgas e insertos | ✅ STL gerado |
| [`SCAD/04_cabeca_v2.scad`](../SCAD/04_cabeca_v2.scad) *(esp. em `revisao/`)* | **Aprovado v2.4 (24/12 — Seção 3 real + Opção B + abas sólidas/fechadas):** `Kyosho` `roda_d = 64,5`, `A2212` `27,6 × 27,6`, `folga_adaptador = 12,0`, `furo_centro = 9,0`, mini-rasgos `16..19 mm` na `placa` (**`M3 × 6 mm`**), `ir_d = 5,1`, janela central das 3 abas fechada (`corpo_v4_imp` `1,62%` overhang), `u_flange = 84,0` e `lobo_c` 100% preservados + **Customizer *select* c/ 16 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + `placa_motor_imp.stl` / `corpo_v4_imp.stl` v2.4 Placa 11A) |
| [`SCAD/05_capa_frontal_v2.scad`](../SCAD/05_capa_frontal_v2.scad) *(esp. em `revisao/`)* | **Aprovado v2.4 (24/12 — Seção 3 real + 100% Zero-Suporte + 100% Manifold):** `corpo_v4_imp` (v2.4 abas sólidas), `capa_imp` (90° DEC-047, `C1 44°`, torres/orelhas `42,7°`), `disco_imp` (**v2.4 rasgo `~28,1 × 8,4 mm` em `266°..302°`**, `WS2812B` `73,2/52,3`, `3× M3 × 20–22 mm`), `difusor_imp` (`1,6 mm`), `tampa_tras_imp` (cone `11 mm` `43,7°`, `LittleBee 38×18×5,5`, `3× M3 × 12–14 mm`) + **Customizer *select* c/ 12 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + 5 STLs Placas 11A/12B/13E) |
| [`SCAD/91_camara_v1.scad`](../SCAD/91_camara_v1.scad) *(esp. em `revisao/`)* | Base geométrica da câmara (`flange_r = 35,5`, `r_furo_flange = 30,5` — **DEC-024**) | ✅ Promovido p/ `SCAD/` (dependência da cadeia) |
| [`SCAD/02_camara_beta.scad`](../SCAD/02_camara_beta.scad) *(esp. em `revisao/`)* | Base geométrica da câmara (`L = 125`, chanfro 45°, flange Ø 71 — **DEC-024**); substituído p/ impressão por `06_mira_b.scad` | ✅ Promovido p/ `SCAD/` (dependência do `06`) |
| [`revisao/03_gabarito_camara_teste.scad`](../revisao/03_gabarito_camara_teste.scad) | Berço angular fixo (25°/30°/0°) p/ testar `nariz_beta` + `tubo_beta` (**DEC-025**) | ⏭️ Opcional |
| [`SCAD/06_mira_b.scad`](../SCAD/06_mira_b.scad) *(esp. em `revisao/`)* | **Aprovado v3.3 (29/12 — anti-travamento `683ZZ` + Zero-Suporte):** preserva 100% das peças grandes já impressas (`b_garfo_imp` v3.2, `b_ponte`, `b_suporte_incl`, `b_alavanca_incl`, `b_nariz`, `b_placa_cunha`, `b_tubo_orelhas`); atualiza `b_biela_giro_imp` e `b_haste_incl_imp` (borda `Ø 5,90`, sedes `2,8 mm`, `683ZZ` `+0,2 mm`), adiciona `b_buchas_m3_imp` (7 buchas escalonadas M3), `b_kit_bielas_imp` (placa única Perfil C c/ 10 sólidos, `5,0 g` sólido) e `b_buchas_imp` (15 un.); `29/29` CGAL `PASS_VAZIO`, `0,0%` overhang + **Customizer *select* c/ 37 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + STLs Placas 9A/9C e `b_kit_bielas_imp.stl` exportados) |
| [`SCAD/07_mira_b125r.scad`](../SCAD/07_mira_b125r.scad) *(esp. em `revisao/`)* | **Aprovado Híbrido B v2.1 (23–24/12 — Seção 2 real + DEC-042/048):** colar traseiro recuado (`Ø 218 mm`, `colar_boca_ri = 103,5`, `colar_ombro_z = 21,2`) + `tampa_rente()` (`y = 72`); *envelope fantasma `tampa_tras_env` sincronizado em 24/12* + **Customizer *select* c/ 19 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + 100% STLs Placa 10B) |
| [`revisao/90_estetica.scad`](../revisao/90_estetica.scad) | Montagem visual completa **Híbrido B v2 + DEC-047** (`peca = "est"` \| `"est_tilt"`) | 🔎 Visualização |
| [`SCAD/09_item4_interface.scad`](../SCAD/09_item4_interface.scad) *(esp. em `revisao/`)* | **Aprovado v3.9 (30/12 — DEC-033/045/052):** cesto real (`R_ext = 116,5`, `cesto_par = 2,1`, `cone = 0,66°`), luva cônica press-fit PVC DN 50 v3.4 (`u_cano_luva_imp.stl` + `adaptador_pvc_imp.stl` ✅ Placa 7A), **`painel_imp.stl` v3.8** (100% preservado na v3.9: poço `XT60H-M` + `2× RJ45` 100% faceados c/ torre traseira de clique oculto!) + **`trava_xt60_imp.stl` v3.9 compacta** (`21,5 × 27,2 × 11,6 mm`, `0,0%` overhang, batente `42,6°` p/ `XT60-F` sem capinha `16,1 × 7,8 × 7,6 mm`, saída oblonga `13,0 × 5,8 mm`) + **Customizer *select* c/ 47 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + `trava_xt60_imp.stl` v3.9 exportado) |
| [`revisao/08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad) | **Braçadeira dupla v2 (DEC-043/051):** corpo plano `h = 24 / 20 mm`, PVC DN 50 NBR 5688 (`cano_de = 50,8` / deslizável `51,4 mm`), manípulos `M6 × 110 mm` em cima (`x = ±46`), porcas M6 capturadas, aperto `M6 × 40` e calhas meia-cana `Ø 14 mm` (**DEC-040**) | ✅ STLs gerados (Lote 2) |

### Alimentador (Fase 2)
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`SCAD/10_disco_v1.scad`](../SCAD/10_disco_v1.scad) *(esp. em `revisao/`)* | **Aprovado v3.4 (30/12 — DEC-044/052):** disco superior MDF `6,3 mm` `Ø 224 mm` com cavidade corrigida p/ serra copo **`Ø 44 mm` em `xc = 91,5 mm`** + espiral 30° **100% tangente C1 (`alfa0 = 203,10°`)** (`Ø 42,4` disco / `Ø 44,4` cesto) + `cupula_imp` (`r_dome = 67 mm`, Placa 4 intacta) + **gabarito esquelético `0,40 mm` (`gabarito_disco_sup_imp.stl`, `2,9 g`, c/ 2 pilotos `Ø 2,5 mm`)** + **Customizer *select* c/ 8 seletores** + moldes 1:1 em [`revisao/gabaritos/`](../revisao/gabaritos/) | ✅ Aprovado (promovido p/ `SCAD/` + `gabarito_disco_sup_imp.stl`) |
| [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) *(esp. em `revisao/`)* | **Aprovado v4.5 (30/12 — DEC-049/052 — Bloco 4 real + `608ZZ`):** tabuleiro inferior inteiro `Ø 224 mm` em **MDF real `6,3 mm`** (`H = 231,3 mm`), **`JGB37-520` real**, **`bucha_608_imp` v4.3 calibrada** + **gabarito esquelético `0,40 mm` (`gabarito_disco_inf_imp.stl`, `3,9 g`, 19 furos)** (17/17 CGAL `PASS_VAZIO`) + **Customizer *select* c/ 15 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + `gabarito_disco_inf_imp.stl`) |
| [`revisao/12_lamina_v1.scad`](../revisao/12_lamina_v1.scad) | Lâmina de saída em espiral (30°/40°/50°, `R_cesto = 114,4`, `r_ponta = 75,5`, aba cônica `0,66°` — **DEC-052**) | 🔎 Em revisão |
| [`revisao/13_defletor_v1.scad`](../revisao/13_defletor_v1.scad) | Defletor de alimentação em 180° *(opcional — `d_r1 = 67`, aba cônica `0,66°` — **DEC-052**)* | 🔎 Em revisão |

### Eletrônica no Fundo do Cesto, Porta Traseira e Pés (**DEC-053**)
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`SCAD/14_eletronica_fundo_v1.scad`](../SCAD/14_eletronica_fundo_v1.scad) *(esp. em `revisao/`)* | **Aprovado v1.1 (28/12 — DEC-053, 100% Zero-Suporte):** `berco_fonte_imp.stl` + `tampa_220v_imp.stl` (divisória `220 V × 12 V`, gravação `"220V"`, 2 calhas **DEC-040**) p/ fonte `12 V / 10 A` real (`110,0 × 78,5 × 36,0 mm`) + **Customizer *select* c/ 5 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + STLs Placa 14A exportados) |
| [`SCAD/15_porta_traseira_cesto_v1.scad`](../SCAD/15_porta_traseira_cesto_v1.scad) *(esp. em `revisao/`)* | **Aprovado v1.3 (30/12 — DEC-053, 100% Zero-Suporte):** `moldura_traseira_imp.stl` (`180°`, **sanduíche `IEC C14` entrando por trás** — aba real `50,2 × 30,8 × 3,3 mm` presa atrás de parede frontal `2,0 mm` c/ janela `46,8 × 27,2` + bolso/colar `50,8 × 31,6` + `2×` insertos M3 traseiros), **`trava_iec_imp.stl`** (`33,0 × 71,6 × 8,8 mm`, **janela livre `42,6 × 23,6 mm`**, `2× M3 × 12 DIN 912`, `0,01%` overhang, `3,0–4,4 g`), `contra_moldura_imp.stl`, `porta_traseira_imp.stl` e `2× grade_vent_imp.stl` *(3 peças preservadas `EXACT_TRI_SET_MATCH`! `38,56 cm²` livres)* + **Customizer *select* c/ 9 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + `moldura_traseira_imp.stl` e `trava_iec_imp.stl` v1.3 exportados) |
| [`SCAD/16_adaptador_rj45_v1.scad`](../SCAD/16_adaptador_rj45_v1.scad) *(esp. em `revisao/`)* | **Aprovado v1.1 (29/12 — 8/8 CGAL `PASS_VAZIO`, 100% Zero-Suporte):** `bloco_rj45_imp.stl` (bloco duplo *poka-yoke* `passo 23,0 mm`, `3× M3 × 12` + porcas M3, gravações `"SINAL"`/`"LED"` na PEI, capuz *snagless* `-Y` 100% livre); *(luvas `op1`/`op2` substituídas definitivamente por `painel_imp` v3.8 faceado + snap-in oculto)* + **Customizer *select* c/ 24 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + `bloco_rj45_imp.stl` exportado) |
| [`SCAD/17_pes_cesto_v1.scad`](../SCAD/17_pes_cesto_v1.scad) *(esp. em `revisao/`)* | **Aprovado v2.1 (30/12 — `12/12` CGAL `PASS_VAZIO`, `0,0%` overhang, 100% Zero-Suporte):** mantém intactas as **4 Sapatas Robóticas ("Patas Híbrido B")** já impressas (`bandeja_4_pes_imp.stl` / `sapata_pe_imp.stl`) e o gabarito esquelético (`gabarito_mdf_fundo_imp.stl`, `3,7 g`) e adiciona **calços externo (`calco_ext_imp.stl`, chaveta `42°`, `brim` 3–5 mm) e interno (`calco_int_imp.stl`) + bandeja conjunta (`bandeja_8_calcos_imp.stl`, `40,4–58,3 g` PETG Perfil A)** para o fundo curvo real do cesto PP; MDF naval `15 mm` em `h = 15,5..30,5 mm` (fixação `8×` chipboard `Ø 4,5–5,0 × 40` ou `8× M5 × 40` em rebaixo `Ø 16 × 6,5 mm`; porta traseira `180°` deslocada `+15,5 mm` p/ `h = 33,5..185,5 mm`) + **Customizer *select* c/ 13 seletores** | ✅ Aprovado (promovido p/ `SCAD/` + 6 STLs em `Para impressao/`: `bandeja_8_calcos_imp.stl`, `calco_ext_imp.stl`, `calco_int_imp.stl` + sapatas/gabarito preservados) |

### Arquivados (`SCAD/arquivo/` e legado `92–94`)
`cabeca_v1.scad`, `capa_servos_v1.scad`, `traseira_rascunho.scad`, `saida_v1.scad`, `coletor_v1.scad`, `item4_rascunho.scad`, `u_cunha.scad`, `camara_piso.scad` (plano B guardado caso `camara_beta` trave fisicamente), `nariz/robo_scad_beta/` e `revisao/92–94` (substituídos por `06_mira_b.scad` + `07_mira_b125r.scad` na **DEC-041**).

## 3. Checklist da Etapa B / C / D (consolidado em 04/12/2026)

1. **Câmara + corpo + capa frontal (`02_camara_beta` + `05_capa_frontal_v2`):**
   - [x] Ampliar flange do tubo para Ø 71 (`flange_r = 35,5`, furos em `r = 30,5`), atualizar `corpo_v3()` (`teste_ressaltos` OK) (**DEC-024**).
   - [x] Modelar `capa_frontal_inteira()` lisa **simétrica 90° (DEC-047)** (6 M3 pelo fundo + 3 orelhas internas + clipe cap. `1000 µF`), `disco_led()`, `difusor_led()`, berços dos **3 ESCs** (`5,3°/125,3°/220,3°`), blindagem óptica **IR** (**DEC-039/040**) e **cone turbina traseiro `tampa_tras_escs()` (`tampa_tras_imp`, 15 mm, zero suporte — DEC-042)**.
2. **Mira B (`06_mira_b` + `07_mira_b125r`):**
   - [x] Revisão mecânica v3 (**DEC-048**): acionamento positivo `2× M3` na inclinação (zero torque no M8), dedo batente integrado na orelha `−x`, **batentes 100% mecânicos sem cola/TPU** (sulco em arco curvo no garfo + pino `M3 × 16` na ponte p/ giro `±32,5°`; 2 batentes integrados chanfrados no ângulo exato `−26°/+33°` p/ inclinação), viga da ponte reforçada (`30 × 22 mm`) + mãos-francesas 45° no garfo, `suporte_servo_incl` invertido (`+x` livre), sedes `608ZZ` exatas e todas as 10 peças 100% PETG e planas na mesa.
   - [x] Estética Híbrido B v2 (**DEC-042**) + simetria vertical 90° (**DEC-047**): colar recuado c/ moldura frontal usinada 45° (`Ø 218 mm`) + `tampa_rente()` contínua, **100% testes de colisão OpenSCAD = VAZIO**.
   - [x] Exportar STLs finais da Mira B em `Para impressao/` após conferência das medidas reais do servo/braço 25T (`docs/medicoes-reais.md`) — incluindo atualização v3.3 anti-travamento `683ZZ` + `b_kit_bielas_imp.stl` (29/12/2026).
3. **Item 4 definitivo + Braçadeira (`09_item4_interface` + `08_bracadeira_mesa`):**
   - [x] Todas as peças modeladas em `revisao/`.
4. **Etapa C (Bancada / Firmware v0) e Etapa D (Alimentador):**
   - [x] Roteiro de bancada seguro ([`docs/roteiro-bancada.md`](roteiro-bancada.md)) e **Firmware v0 PlatformIO** ([`firmware/`](../firmware/)) criados.
   - [x] `10_disco_v1.scad` (MDF 5 mm + `gabarito` + `cupula`) e `11_pedestal_v1.scad` (`H = 155 mm` reforçado) atualizados.

## 4. Notas técnicas e regras de sessão (OpenSCAD + Git)

- **Seletores `peca = ...` + Customizer *select* obrigatório:** sempre que criar ou editar qualquer `.scad`, (1) declarar `peca = "<padrao>"; // [sel1, sel2, ...]` dentro de `/* [Visualizacao / Peca] */` no topo do arquivo (sem aspas nos itens e sem texto após `]`) para gerar o dropdown (`select`) no Customizer do OpenSCAD com **100% dos seletores** (montagens, `*_imp` e testes de colisão), e (2) mantê-los listados no cabeçalho do arquivo `.scad`, em [`revisao/LEIA-ME.md`](../revisao/LEIA-ME.md) e na resposta da sessão.
- **Push obrigatório após alterações:** sempre fazer `git commit` e `git push` para `origin/main` ao concluir qualquer edição de `.scad` ou documentação, para que o Allan consiga dar `git pull` e abrir no OpenSCAD local imediatamente.
- Redefinir um módulo após `include <...>` sobrescreve o original (o último vence).
- Variáveis reatribuídas valem globalmente, mas são avaliadas na posição onde foram usadas; usar valores literais quando necessário.
- Prévia colorida da capa exige `render()` nos módulos pesados para não sumir por limite de operações CSG.
- Testes de colisão: `intersection()` entre pares de sólidos deve gerar geometria **vazia** (conferir via exportação STL ou verificação de volume/bbox).

## 5. Auditoria v2.3 / v2.4 — Cabeça Lançadora (`24/12/2026` — `APROVADO`, CGAL `PASS_VAZIO`, Zero-Suporte)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 |
|---|---|---|---:|---|---|
| `placa` *(3×)* | `SCAD/04_cabeca_v2.scad` | `34,0 × 42,0 × 7,0` | `0,0%` | `4,8–7,0 g`/un. (`10,7 g`) | [`04_cabeca_v2__placa_audit_2x2.png`](../revisao/renders/04_cabeca_v2__placa_audit_2x2.png) |
| `corpo_v4_imp` *(v2.4 — abas sólidas)* | `SCAD/05_capa_frontal_v2.scad` | `200,8 × 186,8 × 68,0` | `1,62%` | `126,6–182,8 g` (`281,2 g`) | [`05_capa_frontal_v2__corpo_v4_imp_audit_2x2.png`](../revisao/renders/05_capa_frontal_v2__corpo_v4_imp_audit_2x2.png) |
| `capa_imp` | `SCAD/05_capa_frontal_v2.scad` | `207,6 × 193,6 × 86,5` | `0,1%` | `114,1–164,8 g` (`253,6 g`) | [`05_capa_frontal_v2__capa_imp_audit_2x2.png`](../revisao/renders/05_capa_frontal_v2__capa_imp_audit_2x2.png) |
| `disco_imp` *(v2.4 — rasgo `266°..302°`)* | `SCAD/05_capa_frontal_v2.scad` | `84,0 × 84,0 × 17,5` | `0,01%` | `13,9–20,0 g` (`30,8 g`) | [`05_capa_frontal_v2__disco_imp_audit_2x2.png`](../revisao/renders/05_capa_frontal_v2__disco_imp_audit_2x2.png) |
| `difusor_imp` | `SCAD/05_capa_frontal_v2.scad` | `74,5 × 74,5 × 1,6` | `0,0%` | `2,1–3,0 g` (`4,6 g` sólido) | [`05_capa_frontal_v2__difusor_imp_audit_2x2.png`](../revisao/renders/05_capa_frontal_v2__difusor_imp_audit_2x2.png) |
| `tampa_tras_imp` | `SCAD/05_capa_frontal_v2.scad` | `141,5 × 143,5 × 11,0` | `0,1%` | `12,6–18,3 g` (`28,1 g`) | [`05_capa_frontal_v2__tampa_tras_imp_audit_2x2.png`](../revisao/renders/05_capa_frontal_v2__tampa_tras_imp_audit_2x2.png) |

*Total estimado prático (c/ 3× `placa` + `corpo_v4_imp` v2.4 + `disco_imp` v2.4): **`~283,7–409,9 g`** (`630,4 g` 100%). Todas `min_Z = 0,0`, `manifold = True`, `floating_islands = 0`, 100% Zero-Suporte; CGAL v2.4 + regressão em `07_mira_b125r.scad` = `PASS_VAZIO`.*

## 6. Auditoria — Eletrônica no Fundo v1.1 & Porta Traseira v1.3 (`30/12/2026` — `APROVADO`, `2/2` CGAL `PASS_VAZIO`, Zero-Suporte — **DEC-053**)

| Peça (`peca = ...`) | Arquivo | Dimensões (mm) | Overhang > 50° | Massa PETG prática (100%) | Contact sheet 2×2 |
|---|---|---|---:|---|---|
| `tampa_220v_imp` | `SCAD/14_eletronica_fundo_v1.scad` | `104,9 × 38,8 × 39,4` | `0,41%` | `16,5–23,8 g` (`36,6 g`) | [`14_eletronica_fundo_v1__tampa_220v_imp_audit_2x2.png`](../revisao/renders/14_eletronica_fundo_v1__tampa_220v_imp_audit_2x2.png) |
| `berco_fonte_imp` | `SCAD/14_eletronica_fundo_v1.scad` | `105,5 × 114,0 × 14,0` | `0,0%` | `18,0–26,1 g` (`40,1 g`) | [`14_eletronica_fundo_v1__berco_fonte_imp_audit_2x2.png`](../revisao/renders/14_eletronica_fundo_v1__berco_fonte_imp_audit_2x2.png) |
| `moldura_traseira_imp` *(v1.3)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `152,0 × 116,0 × 20,0` | `0,01%` | `56,6–81,8 g` (`125,8 g`) | [`15_porta_traseira_cesto_v1__moldura_traseira_imp_audit_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__moldura_traseira_imp_audit_2x2.png) · [`corte_montagem_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__corte_montagem_2x2.png) |
| `trava_iec_imp` *(v1.3)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `33,0 × 71,6 × 8,8` | `0,01%` | `3,0–4,4 g` (`6,7 g`) | [`15_porta_traseira_cesto_v1__trava_iec_imp_audit_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__trava_iec_imp_audit_2x2.png) · [`corte_montagem_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__corte_montagem_2x2.png) |
| `contra_moldura_imp` | `SCAD/15_porta_traseira_cesto_v1.scad` | `152,0 × 116,0 × 21,3` | `0,0%` | `34,2–49,3 g` (`75,9 g`) | [`15_porta_traseira_cesto_v1__contra_moldura_imp_audit_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__contra_moldura_imp_audit_2x2.png) |
| `porta_traseira_imp` | `SCAD/15_porta_traseira_cesto_v1.scad` | `88,0 × 96,0 × 5,2` | `0,0%` | `12,0–17,3 g` (`26,6 g`) | [`15_porta_traseira_cesto_v1__porta_traseira_imp_audit_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__porta_traseira_imp_audit_2x2.png) |
| `grade_vent_imp` *(2×)* | `SCAD/15_porta_traseira_cesto_v1.scad` | `54,0 × 68,0 × 8,2` | `0,0%` | `8,1–11,8 g`/un. (`18,1 g`) | [`15_porta_traseira_cesto_v1__grade_vent_imp_audit_2x2.png`](../revisao/renders/15_porta_traseira_cesto_v1__grade_vent_imp_audit_2x2.png) |

*Total estimado prático (8 sólidos com 2× `grade_vent_imp` + `trava_iec_imp` v1.3): **`~156,5–226,3 g`** (`347,9 g` 100%). Recortes PP: traseiro `180°` `96 × 128 mm` (`h = 30..158`, `R 4`) e 2× laterais `90°/270°` `52 × 38 mm` (`h = 116..154`, `R 4`). Ferragens: `4× M3 × 6` (fonte), `6× M3 × 25` + `6×` porcas M3 (sanduíche traseiro), `4×` insertos M3 + `4× M3 × 10` (porta), **`2×` insertos M3 + `2× M3 × 12 DIN 912` (`trava_iec_imp` v1.3)**, `8× M3 × 12–14` + porcas/arruelas M3 (grades). Ventilação livre total: **`38,56 cm²`**.*
