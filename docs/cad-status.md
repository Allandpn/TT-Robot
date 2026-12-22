# Status do CAD (OpenSCAD) — Item 1.4 e Fase 2

Versão 1.5 — 22/12/2026 · Fluxo oficial (**DEC-036**): a revisão acontece nos arquivos **`.scad`** em [`revisao/`](../revisao/) (+ prévias em `revisao/renders/`); somente após aprovação explícita do Allan geramos os **`.stl`** finais em [`Para impressao/`](../Para%20impressao/) e promovemos os `.scad` aprovados para `SCAD/`.

---

## 1. Regras de impressão (Bambu Lab A1)

- **Impressora e bico:** Bambu Lab A1 (mesa `256 × 256 × 256 mm`; limite adotado `max_peca = 240 mm`), **bico único `0,4 mm` em todas as peças** (**DEC-050** — sem necessidade de bico `0,2 mm`, garantindo resistência mecânica em PETG e mesma calibração dimensional do cupom `01`), placa PEI texturizada.
- **Referência oficial da impressora e fatiador:** sempre consultar os manuais e cursos oficiais da **Bambu Lab Academy** em https://bambulab.com/pt-br/support/academy/6/course/995323256069713920/chapter/98 para orientações de configuração, calibração, materiais e manutenção da Bambu Lab A1 / Bambu Studio (também listado em [`docs/referencias.md`](referencias.md)).
- **Materiais:** **PETG** em toda a estrutura; **PETG branco/natural translúcido** no difusor do anel de LED; **TPU 95A** apenas se necessário em passa-fios opcionais; **PLA** apenas em gabaritos e testes descartáveis.
- **Organização obrigatória por perfil de impressão (DEC-050):** ao preparar os STLs em [`Para impressao/`](../Para%20impressao/) e montar as bandejas no **Bambu Studio**, **agrupar as peças conforme a configuração de impressão necessária para cada grupo** (em vez de misturar peças estruturais pesadas, carenagens leves e peças pequenas de precisão na mesma bandeja; ou usar configurações por objeto quando dividirem cor/material):

| Perfil / Grupo | Configuração no Bambu Studio (bico `0,4 mm`, PETG) | Peças do projeto |
|---|---|---|
| **A — Estrutural reforçado** | Camada `0,20 mm`, **`4` paredes**, **`25–30%` gyroid**, sem suporte (`rol_furo` calibrado prensado no cupom `01`) | `b_ponte_imp`, `b_garfo_imp`, `b_placa_cunha_imp`, `b_tubo_orelhas_imp`, `b_alavanca_incl_imp`, `b_suporte_incl_imp`, `corpo_v4_imp`, `placa` (motores), `u_cesto_imp`, `u_cano_trilho_imp`, `u_cano_luva_imp`, `adaptador_pvc_imp`, braçadeira (`cima`/`baixo`), `suporte_parede_imp`, `suporte_motor_imp`, `cubo_imp` |
| **B — Carenagem / padrão** | Camada `0,20 mm`, **`3` paredes**, **`15–20%` gyroid**, sem suporte | `capa_imp`, `x_colar_imp`, `b_tampa_rente_imp`, `tampa_tras_imp`, `cupula_imp`, `contra_chapas_imp`, `contra_chapa_painel_imp`, `lamina`, `defletor` |
| **C — Peças pequenas / precisão** | Camada **`0,12–0,16 mm`**, gerador **`Arachne`**, `3–4` paredes (sólido nas buchas), parede externa lenta (`40–60 mm/s`), **brim externo** nas buchas | `b_buchas_imp` (imprimir todas juntas p/ resfriamento), `b_biela_giro_imp`, `b_haste_incl_imp`, `bucha_608_imp`, `mancal_608_imp`, `trava_xt60_imp` |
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
| [`revisao/04_cabeca_v2.scad`](../revisao/04_cabeca_v2.scad) | Base do corpo, placas de motor M3, gabaritos, contorno da capa (**DEC-047**: ponta no topo `90°`, `ang_sim = -24,67°`) | 🔎 Em revisão |
| [`revisao/05_capa_frontal_v2.scad`](../revisao/05_capa_frontal_v2.scad) | Capa frontal lisa **simétrica 90° (DEC-047)** (6 M3 pelo fundo + 3 orelhas internas + clipe cap. 1000 µF) + `disco_led` (3 M3 ocultos no canal de 12,2 mm, bocal cônico Ø 47,6→50,0) + `difusor_led` + `corpo_v4` (3 ESCs + IR + 6 furos M3 — **DEC-039/040**) + **cone turbina traseiro `tampa_tras_escs` (`tampa_tras_imp`, 15 mm, zero suporte — DEC-042)** | 🔎 Em revisão |
| [`revisao/91_camara_v1.scad`](../revisao/91_camara_v1.scad) | Base geométrica da câmara (`flange_r = 35,5`, `r_furo_flange = 30,5` — **DEC-024**) | 🔎 Dependência |
| [`revisao/02_camara_beta.scad`](../revisao/02_camara_beta.scad) | Base geométrica da câmara (`L = 125`, chanfro 45°, flange Ø 71 — **DEC-024**); **não precisa imprimir separado** (substituído por `b_nariz_imp` + `b_tubo_orelhas_imp` em `06_mira_b.scad`) | 🔁 Dependência do `06` |
| [`revisao/03_gabarito_camara_teste.scad`](../revisao/03_gabarito_camara_teste.scad) | Berço angular fixo (25°/30°/0°) p/ testar `nariz_beta` + `tubo_beta` (**DEC-025**) | ⏭️ Opcional |
| [`revisao/06_mira_b.scad`](../revisao/06_mira_b.scad) | **Mira B v3 (DEC-048):** acionamento positivo `2× M3` na orelha `+x` (zero torque no M8), dedo batente integrado na orelha `−x` (sem `came_incl`), **batentes 100% mecânicos sem cola/TPU** (sulco em arco curvo no garfo + pino `M3 × 16` na ponte p/ giro `±32,5°`; 2 batentes integrados chanfrados no braço `−x` p/ inclinação `−26°/+33°`), viga da ponte reforçada (`30 × 22 mm`, `2,6×–3,8×`) + mãos-francesas 45° no garfo, `tubo_com_orelhas` reforçado (`4,7 mm` sob porca M8, rampa `47°`), `suporte_servo_incl` invertido (`+x` livre), sedes `608ZZ` exatas (`7,0 mm`), 12 buchas e **todas as 10 peças 100% PETG e planas na mesa A1** + passadores **DEC-040** | 🔎 Em revisão |
| [`revisao/07_mira_b125r.scad`](../revisao/07_mira_b125r.scad) | **Híbrido B v2 (DEC-042/048):** colar traseiro recuado c/ moldura frontal usinada 45° (`Ø 218 mm`, zero cortes `varre_capa`/`varre_incl`, 4 reforços internos `3,5 mm` p/ escareado M3 radial) + `tampa_rente()` contínua aparafusada na ponte reforçada (`y = 72`) | 🔎 Em revisão |
| [`revisao/90_estetica.scad`](../revisao/90_estetica.scad) | Montagem visual completa **Híbrido B v2 + DEC-047** (`peca = "est"` \| `"est_tilt"`) | 🔎 Visualização |
| [`revisao/09_item4_interface.scad`](../revisao/09_item4_interface.scad) | **Item 4 v3.4 (22/12 — DEC-033/045/052):** atualizado p/ cesto real (`R_ext = 116,5`, `cesto_par = 2,1`, `cone = 0,66°`, `H_piso = 231`, 4 ressaltos em `45/135/225/315°`), `contra_chapa_inf` c/ prateleira integrada p/ MDF 6 mm (`2× M3` em `[102, ±22]`), `contra_chapa_sup` `50 mm` (`±12,6° < 13°`), `painel` em `h = 70..110 mm` + `u_cano_luva`/`adaptador_pvc` com **luva externa cônica lisa press-fit (`DI 50,70 → 50,10 mm`, `DE 58,0 mm`, parede `3,65 → 3,95 mm`, prof. `22 mm`, sem parafusos radiais, pronta p/ cola rápida CA)** p/ curva 90° PVC DN 50 real (`DE 50,6 / DI 46,45 mm`) + **Customizer *select* c/ 42 seletores**, 100% sem suporte | 📦 STLs PVC exportados (`u_cano_luva_imp.stl` + `adaptador_pvc_imp.stl`, Placa 7A — restam `painel_imp` + `trava_xt60_imp`) |
| [`revisao/08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad) | **Braçadeira dupla v2 (DEC-043/051):** corpo plano `h = 24 / 20 mm`, PVC DN 50 NBR 5688 (`cano_de = 50,8` / deslizável `51,4 mm`), manípulos `M6 × 110 mm` em cima (`x = ±46`), porcas M6 capturadas, aperto `M6 × 40` e calhas meia-cana `Ø 14 mm` (**DEC-040**) | ✅ STLs gerados (Lote 2) |

### Alimentador (Fase 2)
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`SCAD/10_disco_v1.scad`](../SCAD/10_disco_v1.scad) *(esp. em `revisao/`)* | **Aprovado v3.1 (22/12 — DEC-044/052):** atualizado p/ **MDF real `6,3 mm`** (`t = 6,3`, `gap = 16,85 mm`, `H = 231,3 mm`), disco superior `Ø 224 mm` (`R_cesto = 114,4`, `xc = 92,5`) + **única peça imprimível aqui: `cupula_imp` (`r_dome = 67 mm`, já impressa Placa 4 — 100% compatível)** + **Customizer *select* c/ 7 seletores** + molde 1:1 em [`revisao/gabaritos/`](../revisao/gabaritos/) | ✅ Aprovado (promovido p/ `SCAD/` + STLs prontos) |
| [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) *(esp. em `revisao/`)* | **Aprovado v4.1 (22/12 — DEC-049/052 — Bloco 4 real):** tabuleiro inferior inteiro `Ø 224 mm` em **MDF real `6,3 mm`** (`H = 231,3 mm`, face inf. em `225,0 mm` nos 4 ressaltos) + **`JGB37-520` real** (`Ø 36,4 × 62,7`, `mot_pcd = Ø 31,0`, ressalto `Ø 11,8 × 5,5`, `ecc = 7,0 mm` 100% confirmados, cones `44°` zero overhang) + **flange `6 mm` real** (`Ø 21,8 × 11,9`, 4× M3 passantes + 2 porcas M3 por cima da aba) + 3× `608ZZ` (`r = 60 mm`) + **Customizer *select* c/ 14 seletores** (`suporte_parede_imp` e `bucha_608_imp` já impressas 100% compatíveis) | ✅ Aprovado (promovido p/ `SCAD/` + STLs Placas 7A/7C prontos) |
| [`revisao/12_lamina_v1.scad`](../revisao/12_lamina_v1.scad) | Lâmina de saída em espiral (30°/40°/50°, `R_cesto = 114,4`, `r_ponta = 75,5`, aba cônica `0,66°` — **DEC-052**) | 🔎 Em revisão |
| [`revisao/13_defletor_v1.scad`](../revisao/13_defletor_v1.scad) | Defletor de alimentação em 180° *(opcional — `d_r1 = 67`, aba cônica `0,66°` — **DEC-052**)* | 🔎 Em revisão |

### Arquivados (`SCAD/arquivo/` e legado `92–94`)
`cabeca_v1.scad`, `capa_servos_v1.scad`, `traseira_rascunho.scad`, `saida_v1.scad`, `coletor_v1.scad`, `item4_rascunho.scad`, `u_cunha.scad`, `camara_piso.scad` (plano B guardado caso `camara_beta` trave fisicamente), `nariz/robo_scad_beta/` e `revisao/92–94` (substituídos por `06_mira_b.scad` + `07_mira_b125r.scad` na **DEC-041**).

## 3. Checklist da Etapa B / C / D (consolidado em 04/12/2026)

1. **Câmara + corpo + capa frontal (`02_camara_beta` + `05_capa_frontal_v2`):**
   - [x] Ampliar flange do tubo para Ø 71 (`flange_r = 35,5`, furos em `r = 30,5`), atualizar `corpo_v3()` (`teste_ressaltos` OK) (**DEC-024**).
   - [x] Modelar `capa_frontal_inteira()` lisa **simétrica 90° (DEC-047)** (6 M3 pelo fundo + 3 orelhas internas + clipe cap. `1000 µF`), `disco_led()`, `difusor_led()`, berços dos **3 ESCs** (`5,3°/125,3°/220,3°`), blindagem óptica **IR** (**DEC-039/040**) e **cone turbina traseiro `tampa_tras_escs()` (`tampa_tras_imp`, 15 mm, zero suporte — DEC-042)**.
2. **Mira B (`06_mira_b` + `07_mira_b125r`):**
   - [x] Revisão mecânica v3 (**DEC-048**): acionamento positivo `2× M3` na inclinação (zero torque no M8), dedo batente integrado na orelha `−x`, **batentes 100% mecânicos sem cola/TPU** (sulco em arco curvo no garfo + pino `M3 × 16` na ponte p/ giro `±32,5°`; 2 batentes integrados chanfrados no ângulo exato `−26°/+33°` p/ inclinação), viga da ponte reforçada (`30 × 22 mm`) + mãos-francesas 45° no garfo, `suporte_servo_incl` invertido (`+x` livre), sedes `608ZZ` exatas e todas as 10 peças 100% PETG e planas na mesa.
   - [x] Estética Híbrido B v2 (**DEC-042**) + simetria vertical 90° (**DEC-047**): colar recuado c/ moldura frontal usinada 45° (`Ø 218 mm`) + `tampa_rente()` contínua, **100% testes de colisão OpenSCAD = VAZIO**.
   - [ ] Exportar STLs finais da Mira B em `Para impressao/` após conferência das medidas reais do servo/braço 25T (`docs/medicoes-reais.md`).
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
