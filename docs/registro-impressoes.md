# Registro de Impressões 3D — Controle de Peças, Reimpressões e Impacto de Ajustes

Versão 1.3 — 24/12/2026 · **Fonte única de controle** de todas as peças 3D do TT-Robot: já impressas, prontas para imprimir, pendentes de medição/modelagem, reimpressões (com causa-raiz) e matriz de peças afetadas por ajustes.

> **Referências vinculadas:**
> - Regras de bico `0,4 mm`, perfis **A–E (DEC-050)** e calibração PETG A1: [`Para impressao/LEIA-ME.md`](../Para%20impressao/LEIA-ME.md)
> - Status dos arquivos `.scad` e seletores: [`revisao/LEIA-ME.md`](../revisao/LEIA-ME.md) e [`docs/cad-status.md`](cad-status.md)
> - Ficha de medições com paquímetro (gatilho para liberar os demais STLs): [`docs/medicoes-reais.md`](medicoes-reais.md)
> - Registro oficial de decisões: [`docs/decisoes.md`](decisoes.md)

---

## 1. Resumo Executivo (24/12/2026)

| Categoria | Quantidade | Observação |
|---|---|---|
| ✅ **Já impressas e aprovadas (Placas 1–7C + 9C buchas)** | **19 arquivos** *(35 sólidos)* | Placas 1–7C (18 arq./23 sól.) + **Placa 9C (`b_buchas_imp.stl` — 12 buchas impressas e medidas em 24/12: `4,5×3,1 / 5,2×3,1 / 11,6×8,4 mm`)** |
| 📦 **STL pronto em `Para impressao/` (Placas 8–13E + reimp.)** | **17 arquivos** *(21 sólidos)* | **Placa 8 (`0,16 mm`):** `painel_imp`, `trava_xt60_imp` · **Placa 9A (Perfil A):** `b_ponte`, `b_garfo` (v3.2), `b_suporte_incl`, `b_alavanca_incl` · **Placa 9C (Perfil C):** `b_biela_giro`, `b_haste_incl` · **Placa 10B (Perfil B):** `x_colar`, `b_tampa_rente` · **Placa 11A (Perfil A):** `corpo_v4_imp`, `3× placa_motor_imp` · **Placas 12B-1/12B-2 (Perfil B/D):** `capa_imp`, `tampa_tras_imp`, `disco_imp` · **Placa 13E (Translúcido):** `difusor_imp` · **Reimp. 3× (Perfil C):** `bucha_608_imp` v4.3 |
| ⏳ **Modeladas em `revisao/`, aguardando medições físicas** | **0 arquivos** | **100% das peças modeladas (`01`–`13`) já estão medidas, auditadas e com STLs exportados!** |
| ⏭️ **Opcionais / dispensadas pelo Allan** | **7** | **4× `gabarito_d*.stl` dispensados pelo Allan (22/12)** + 3 opcionais (`03_gabarito_camara_teste`, `10_disco_v1` `gabarito` PLA, `13_defletor_v1`) |
| 📝 **Ainda a modelar em `.scad`** | **2** *(+1 opcional)* | Suportes curvos da caixa elétrica, tampa isolante 220 V (+ passa-fios TPU opcional — aguardando Seção 4) |
| 🔁 **Substituídas / NÃO imprimir** | **7** | `02_camara_beta`, `04` (`corpo`/`capa_*`), pista PETG, `came_incl`, `pedestal_fundo_imp` (DEC-052), `u_cano_espiga_imp` v3.1 (STLs antigos removidos de `Para impressao/`) |

---

## 2. Peças Já Impressas / Em Impressão (Histórico de Produção)

Calibração ativa na **Bambu Lab A1** (`bico 0,4 mm`, mesa PEI texturizada, `PETG Generico 235C`): bico `235 °C`, mesa `80/75 °C`, fluxo `0,95`, vol. máx. `8 mm³/s`, **Shrinkage `99,6%`**, **Compensação de furo X-Y `+0,20 mm`**, **Pé de elefante `0,15 mm`**.

| # | Arquivo STL | Origem `.scad` (seletor) | Data | Perfil (**DEC-050**) | Resultado / Medições reais | Status atual |
|---|---|---|---|---|---|---|
| 1 | [`cupom_teste.stl`](../Para%20impressao/cupom_teste.stl) | [`01_cupom_teste.scad`](../revisao/01_cupom_teste.scad) (`tudo`) | 09/12/2026 | **E — Teste** (`0,20 mm`, 4 paredes, 20% giroide) | `234 × 160 × 9 mm`; mediu contração linear `0,40%` (`117,6/118,0` e `129,4/130,0`) e `−0,40 mm` nos furos → definiu `Shrinkage 99,6%` e `Comp. furo +0,20 mm` | ✅ Aprovado (calibração base) |
| 2 | [`b_tubo_orelhas_imp.stl`](../Para%20impressao/b_tubo_orelhas_imp.stl) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) (`b_tubo_orelhas_imp`) | 10/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, suporte só na placa 20° sob flange) | `Ø int = 42,1–42,2 mm` (nominal `42,0`), alojamento porca M8 = `13,0 mm` (porca real `12,7 mm` trava 100%) | ✅ Aprovada (definitiva) |
| 3 | [`b_placa_cunha_imp.stl`](../Para%20impressao/b_placa_cunha_imp.stl) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) (`b_placa_cunha_imp`) | 10/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim) | Medido: **lado menor `75,5 mm`** (nominal `75,45`), **lado maior `79,9 mm`** (nominal `80,00`) — erro `≤ 0,10 mm`! Rebaixo `1,5 mm` preservado (`8d8c596`) | ✅ Aprovada (**não precisa reimprimir**) |
| 4 | [`b_nariz_imp.stl`](../Para%20impressao/b_nariz_imp.stl) *(v1 — `39d1878`)* | [`06_mira_b.scad`](../revisao/06_mira_b.scad) (`b_nariz_imp`) | 10/12/2026 | **D — Brim obrigatório** (`0,20 mm`, `Arachne`, 4 paredes, brim 5 mm) | Falha geométrica de base/funil (ver Seção 3.1 abaixo) | ❌ Descartada (substituída pelo #5) |
| 5 | [`b_nariz_imp.stl`](../Para%20impressao/b_nariz_imp.stl) *(rev. 3 — `292d4ae`)* | [`06_mira_b.scad`](../revisao/06_mira_b.scad) (`b_nariz_imp`) | 10/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, **brim externo**, `100 mm/s`, zero suporte) | Reimpressão corrigida (base plana `Z=0`, flange vazado `Ø 53`, chanfro `4,2 mm`, alívio cabeça M3 `Ø 6,2`) | ✅ Impressa (Placa 2, 10/12) |
| 6 | [`bracadeira_cima.stl`](../Para%20impressao/bracadeira_cima.stl) | [`08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad) (`cima`) | 10/12/2026 | **Custom** (`0,24 mm`, **`3` paredes**, **`12%`**, sem brim, `100 mm/s`) | Placa 2 (`cano_de = 50,8`; nicho M6 `10,0 mm` vs porca `9,6 mm` → CA gel na montagem). Monitorar rigidez no aperto M6 | ✅ Impressa (Placa 2, 10/12) |
| 7 | [`bracadeira_baixo.stl`](../Para%20impressao/bracadeira_baixo.stl) | [`08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad) (`baixo`) | 10/12/2026 | **Custom** (`0,24 mm`, **`3` paredes**, **`12%`**, sem brim, `100 mm/s`) | Placa 2 (`Ø 51,4 mm` deslizável + 2 porcas M6 capturadas). Monitorar resistência no aperto M6 | ✅ Impressa (Placa 2, 10/12) |
| 8 | [`u_cano_trilho_imp.stl`](../Para%20impressao/u_cano_trilho_imp.stl) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`u_cano_trilho_imp`) | 10/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim, zero suporte) | Placa 3 — **Encaixe na `b_placa_cunha_imp.stl` validado perfeito em 11/12!** (`fol_x = 0,05 mm` aprovado) | ✅ Aprovada (definitiva) |
| 9 | [`cupula_imp.stl`](../Para%20impressao/cupula_imp.stl) | [`10_disco_v1.scad`](../revisao/10_disco_v1.scad) (`cupula_imp`) | 10/12/2026 | **B — Carenagem** (`0,20 mm`, 3 paredes, 15% giroide, sem brim) | Placa 4 — Cúpula raiada 12 estrias | ✅ Impressa (Placa 4, 10/12) |
| 10 | [`bucha_608_imp.stl`](../Para%20impressao/bucha_608_imp.stl) (**3×**) | [`11_pedestal_v1.scad`](../revisao/11_pedestal_v1.scad) (`bucha_608_imp`) | 10/12/2026 | **C — Precisão** (`0,20 mm`, `4` paredes / `100%`, brim externo, `50 mm/s`) | Placa 4 — 3 buchas `Ø 7,9 × Ø 3,3 × 8,4 mm` p/ eixo M3 nos `608ZZ` | ✅ Impressas (Placa 4, 10/12) |
| 11 | [`suporte_parede_imp.stl`](../Para%20impressao/suporte_parede_imp.stl) (**3×**) | [`11_pedestal_v1.scad`](../revisao/11_pedestal_v1.scad) (`suporte_parede_imp`) | 10–11/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim) | Placa 5 — 3 suportes curvos compactos de parede (`90/180/270°`, CGAL parede = VAZIO) | ✅ Impressos (Placa 5) |
| 12 | [`contra_chapas_imp.stl`](../Para%20impressao/contra_chapas_imp.stl) (**2×**) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`contra_chapas_imp`) | 10–11/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, brim na `sup`) | Placa 5 — `contra_chapa_sup` + `contra_chapa_inf` c/ prateleira MDF (CGAL parede = VAZIO) | ✅ Impressas (Placa 5) |
| 13 | [`lamina_40_imp.stl`](../Para%20impressao/lamina_40_imp.stl) | [`12_lamina_v1.scad`](../revisao/12_lamina_v1.scad) (`peca`, `alfa=40`) | 10–11/12/2026 | **B — Carenagem** (`0,20 mm`, 3 paredes, 15%, brim externo) | Placa 5 — **Ajuste manual:** desbastar `+3 mm` nas costas da aba (ver Seção 3.2; CAD/STL corrigido `3c32f78`) | ✅ Impressa *(c/ desbaste manual)* |
| 14 | [`contra_chapa_painel_imp.stl`](../Para%20impressao/contra_chapa_painel_imp.stl) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`contra_chapa_painel_imp`) | 10–11/12/2026 | **B — Carenagem** (`0,20 mm`, 4 paredes, 15%, suporte só placa) | Placa 5 — **Ajuste manual:** cortar 2 orelhas laterais fora da curva (ver Seção 3.2; CAD/STL corrigido `3c32f78`) | ✅ Impressa *(c/ corte das orelhas)* |
| 15 | [`u_cesto_imp.stl`](../Para%20impressao/u_cesto_imp.stl) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`u_cesto_imp`) | 22/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, suporte normal só placa, brim 5 mm) | Placa 6 — Impressa em pé (canal 100% limpo, `d_cesto_pass = 47,5 mm`); 100% compatível com `adaptador_pvc_imp` v3.4 *(os 4 `gabarito_d*.stl` foram dispensados pelo Allan)* | ✅ Impressa (Placa 6, 22/12) |
| 16 | `u_cano_espiga_imp` + `adaptador_pvc_imp` *(v3.1 — espiga interna)* | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`v3.1`) | 22/12/2026 | **A — Estrutural** | Espiga interna c/ parede `2,1 mm` considerada fina demais e folga na ponta lisa real da curva PVC DN 50 (`DI 46,4–46,5 mm`) — ver Seção 3.3 | ❌ Descartadas (migradas p/ luva externa v3.4) |
| 17 | [`u_cano_luva_imp.stl`](../Para%20impressao/u_cano_luva_imp.stl) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`u_cano_luva_imp`, v3.4) | 23/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim, zero suporte) | Placa 7A — Luva externa cônica press-fit (`DI 50,70 → 50,10 mm`, `DE 58,0 mm`, pronta p/ cola CA); impressa e aprovada | ✅ Impressa e aprovada (Placa 7A, 23/12) |
| 18 | [`adaptador_pvc_imp.stl`](../Para%20impressao/adaptador_pvc_imp.stl) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) (`adaptador_pvc_imp`, v3.4) | 23/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim, zero suporte) | Placa 7A — Cunha + luva externa cônica press-fit (`DI 50,70 → 50,10 mm`, `DE 58,0 mm`, pronta p/ cola CA); impressa e aprovada | ✅ Impressa e aprovada (Placa 7A, 23/12) |
| 19 | [`suporte_motor_imp.stl`](../Para%20impressao/suporte_motor_imp.stl) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) (`suporte_motor_imp`, v4.1) | 23/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim, zero suporte) | Placa 7A — Adaptador excêntrico `JGB37-520` (`Ø 36,4`, `mot_pcd = Ø 31,0`, `ecc = 7,0 mm`, cones `44°`); impresso e aprovado | ✅ Impressa e aprovada (Placa 7A, 23/12) |
| 20 | [`cubo_imp.stl`](../Para%20impressao/cubo_imp.stl) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) (`cubo_imp`, v4.1) | 23/12/2026 | **A — Estrutural** (`0,20 mm`, 4 paredes, 25% giroide, sem brim, zero suporte) | Placa 7A — Cubo deslizante MDF `6,3 mm` + flange passante `Ø 21,8` c/ alívio p/ 2 porcas M3; impresso e aprovado | ✅ Impressa e aprovada (Placa 7A, 23/12) |
| 21 | [`mancal_608_imp.stl`](../Para%20impressao/mancal_608_imp.stl) (**3×**) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) (`mancal_608_imp`, v4.1) | 23/12/2026 | **C — Precisão** (`0,12–0,16 mm`, `Arachne`, 4 paredes, `40–60 mm/s`, sem brim, zero suporte) | Placa 7C — 3 mancais `608ZZ` em `r = 60 mm` p/ MDF `6,3 mm` real; impressos e aprovados | ✅ Impressos e aprovados (Placa 7C, 23/12) |
| 22 | [`b_buchas_imp.stl`](../Para%20impressao/b_buchas_imp.stl) (**12 un.**) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) (`b_buchas_imp`, v3.1) | 24/12/2026 | **C — Precisão** (`0,12–0,16 mm`, `Arachne`, sólido `100%`, brim 5 mm, zero suporte) | Placa 9C — 12 buchas impressas e medidas: **`4,5×3,1 / 5,2×3,1 / 11,6×8,4 mm`** — aprovadas! | ✅ Impressas e aprovadas (Placa 9C, 24/12) |

---

## 3. Registro de Reimpressões (Causa-Raiz e Correções)

### 3.1 `b_nariz_imp.stl` (`revisao/06_mira_b.scad` → `nariz_encaixe()`)

- **Versão descartada:** v1 exportada no Lote 1 (`commit 39d1878`, 10/12/2026).
- **Por que precisou ser reimpressa:**
  1. **Base não-plana / orelhas flutuantes:** a v1 tinha uma espiga circular de centragem projetada `1,4 mm` para baixo (`z_placa - 1.4`) com parede muito fina (`1,25 mm`) em contato com a placa PEI, deixando as **3 orelhas de fixação M3 suspensas no ar a `1,4 mm` da mesa** (exigindo suporte ou gerando falha de adesão/acabamento).
  2. **Degrau indevido no funil interno da bola:** o cilindro de recorte interno (`cylinder(r=r_cano, h=12)` em `z_placa - 2`) invadia o trecho cônico do funil (`u_funil0 = -42`), cortando parte da transição suave `Ø 47,5 → Ø 42,0 mm`.
- **Sequência de correções aplicadas no CAD (10/12/2026):**
  1. **Rev. 1 (`commit 4299423`):** removeu a espiga saliente de `1,4 mm`, tornou a base **100% plana em `Z = 0`** com flange contínuo de apoio (`Ø 53 mm`, `r = 26,5 mm`) + 3 orelhas M3 direto na PEI (**zero suporte**, ~3× mais área de contato) e restringiu o recorte interno para não invadir o funil cônico. *(Ao revisar a malha, percebeu-se que o flange maciço de `4,2 mm` e o `hull()` das orelhas invadiam o canal interno da bola — corrigido imediatamente na Rev. 2.)*
  2. **Rev. 2 (`commit 8d8c596`):** vazou internamente o flange e as 3 orelhas em `r >= 24,2 mm` (`r_nariz - 0.8`), deixando o **canal `Ø 47,5 → Ø 42,0 mm` 100% livre** e soldando o reforço apenas na parede externa; também **restaurou o rebaixo circular `1,5 mm` na `placa_cunha()`** para manter compatibilidade total com a `b_placa_cunha_imp.stl` já impressa.
  3. **Rev. 3 (`commit 292d4ae` — STL atual em `Para impressao/b_nariz_imp.stl`):** baixou o chanfro 45° da saia do flange de `4,2..5,7 mm` para **`2,7..4,2 mm`** e abriu **alívio livre `Ø 6,2 mm` (`m3_cab`) acima da face da orelha (`z_placa + 4,2`)** para assentar perfeitamente cabeças M3 DIN 912 / abauladas sem interferência com a saia.
- **Peças vizinhas verificadas após o ajuste:**
  - `b_placa_cunha_imp.stl` (já impressa): ✅ **100% compatível, sem reimpressão** — o flange `Ø 53 mm` + 3 orelhas M3 apoiam na face plana ao redor do rebaixo (`Ø 50,5 mm`) e os 3 parafusos M3 garantem a centragem.
  - `b_tubo_orelhas_imp.stl` (já impressa): ✅ **100% compatível** — o lábio frontal e o perfil beta da junta esférica não foram alterados.
  - `u_cesto_imp` / `u_cano_trilho_imp` (`09_item4_interface.scad`): ✅ **100% compatíveis** — orelhas e flange `Ø 53 mm` ficam livres das abas frontais do U (`±31,35 mm`).
- **Ação pendente:** reimprimir [`Para impressao/b_nariz_imp.stl`](../Para%20impressao/b_nariz_imp.stl) (Perfil A, `0,20 mm`, `Arachne`, `4` paredes, `25%` giroide, **zero suporte**, brim externo 5 mm opcional) e realizar o teste físico de passagem da bola com `b_tubo_orelhas_imp` (**PEND-04**).

### 3.2 Divergências detectadas na Placa 5 (11/12/2026) — **Ajuste manual simples, SEM necessidade de reimprimir**

Duas falhas geométricas de encosto na parede do cesto passaram sem teste CGAL de parede antes da exportação da Placa 5 (`fe69e68`):
1. **`lamina_40_imp.stl` (`revisao/12_lamina_v1.scad`):** o reforço superior `lab = 3 mm` da espiral saía **`+3,00 mm`** para trás da face curva de encosto na parede do cesto (`z = 52 mm`).
   - **Solução na peça já impressa:** desbastar/limar os `~3 mm` salientes rente à curva traseira da aba — a peça segue 100% estrutural e utilizável.
   - **Correção no CAD (11/12):** `lamina()` passou a ser recortada dentro de `cesto_int_cone(dr = 0)` + criado teste CGAL `t_lamina_parede` (= **VAZIO**); STL atualizado em `Para impressao/lamina_40_imp.stl` *(e `braco()` em `13_defletor_v1.scad` também recebeu o mesmo recorte preventivo)*.
2. **`contra_chapa_painel_imp.stl` (`revisao/09_item4_interface.scad`):** as 2 orelhas laterais (alças internas DEC-040 para abraçadeira) foram modeladas planas em `±X` sem acompanhar o raio do cesto, invadindo **`+2,64 mm`** para dentro da parede PP.
   - **Solução na peça já impressa:** cortar as 2 orelhas rente às laterais (`x = ±50 mm`) com alicate/estilete — não fazem falta porque os cabos já correm livres dentro do caixão morto (`h = 70..110 mm`), bem abaixo do disco (`225 mm`). Os 4 nichos M3 e a janela `79 × 28 mm` estão 100% intactos.
   - **Correção no CAD (11/12):** removidas as 2 orelhas salientes de `contra_chapa_painel()` + criado teste CGAL `t_contra_painel_cesto` (= **VAZIO**); STL atualizado em `Para impressao/contra_chapa_painel_imp.stl`.
3. **Demais peças da Placa 5 verificadas no CGAL contra a parede do cesto:** `suporte_parede_imp` (`3×`), `contra_chapa_sup` e `contra_chapa_inf` retornaram **VAZIO (0,00 mm de colisão)**.

### 3.3 `u_cano_espiga_imp` e `adaptador_pvc_imp` v3.1 → Migração para Luva Externa Cônica Press-Fit (`u_cano_luva_imp` e `adaptador_pvc_imp` v3.4, 22/12/2026)

- **Versões descartadas:** impressões anteriores da espiga interna (`u_cano_espiga_imp` e `adaptador_pvc_imp` v3.1 em `revisao/09_item4_interface.scad`).
- **Por que foram descartadas:**
  1. **Parede estrutural fina (`2,1 mm`):** na prática, a parede da espiga interna foi considerada fina demais para sustentar o conjunto da coluna/cabeça lançadora com segurança mecânica.
  2. **Folga dimensional na curva PVC real:** medição real com paquímetro pelo Allan em 22/12/2026 confirmou ponta lisa da curva 90° PVC DN 50 com **`DE = 50,6 mm`** e **`DI = 46,4–46,5 mm`** (`di_cano = 46,45 mm`), diferente do nominal anterior (`47,5 mm`), inviabilizando o encaixe interno firme da espiga v3.1.
- **Correção aplicada no CAD (`revisao/09_item4_interface.scad` v3.2 → v3.4, 22/12/2026):**
  - Substituída a espiga interna pela **luva externa cônica lisa press-fit** abraçando a ponta lisa por fora (**furo interno cônico justo `50,70 → 50,10 mm`** ao longo de `22 mm` + chanfro largo `2,0 mm` na boca, parede externa cilíndrica lisa `luva_de = 58,0 mm` com espessura **`3,65 → 3,95 mm`**, `luva_flange_t = 8,0 mm`, funil interno contínuo a `45°` sem degrau nem teto `90°`).
  - Removidos todos os ressaltos e parafusos radiais M3 das luvas (zero risco de parafuso encostar na bola), deixando a luva limpa e pronta para **cola rápida CA**, e adicionado dropdown (`select`) no OpenSCAD Customizer com todos os 42 seletores.
  - Seletor `u_cano_espiga` / `u_cano_espiga_imp` renomeado para **`u_cano_luva` / `u_cano_luva_imp`**.
- **Peças vizinhas preservadas (100% compatíveis — SEM reimpressão):**
  - `u_cesto_imp.stl` (Placa 6, `d_cesto_pass = 47,5 mm`): ✅ **100% compatível** — funil interno de `adaptador_pvc_imp` casa suavemente `Ø 47,5 → 46,45 mm` e a luva externa fica livre das abas frontais do U.
  - `u_cano_trilho_imp.stl` (Placa 3, `d_trilho_pass = 43,0 mm`): ✅ **100% compatível** — espiga cônica `45°` e funil interno no flange de `u_cano_luva_imp` casam exatamente `Ø 46,45 → 43,0 mm`.
- **Auditoria e promoção final (22/12/2026):** ambas auditadas **`APROVADO`** na **v3.4** (`cad-auditor`: 8/8 testes CGAL `PASS_VAZIO` incluindo `t_colar_u_cano` em `giro = 0 / +30 / -30`; `min_Z = 0,0`, `manifold = True`, `flut = 0`; `u_cano_luva_imp` overhangs `0,5%`, PETG `33,3–48,0 g` / `73,9 g` 100%; `adaptador_pvc_imp` overhangs `0,1%`, PETG `36,8–53,2 g` / `81,8 g` 100%), aprovadas pelo Allan e **exportadas como STLs definitivos em `Para impressao/` (Placa 7A — removidos os antigos `adaptador_pvc.stl` e `adaptador_pvc_superior.stl`)**.

### 3.4 `bucha_608_imp` (3×) — Reimpressão por Folga Real no `608ZZ`, Vão do Mancal e Contração em Cilindro Pequeno (`revisao/11_pedestal_v1.scad` v4.2 → v4.3, 23/12/2026)

- **Versões descartadas:**
  1. **v1 (Placa 4, 10/12):** `Ø 7,90 × Ø 3,30 × 8,4 mm` — não entrava no furo real do `608ZZ` (`Ø 7,8 mm`) e colidia axialmente no vão real de `6,9 mm` entre os ressaltos `Ø 11,5 mm` do `mancal_608_imp` impresso na Placa 7C.
  2. **v4.2 (23/12):** CAD `Ø 7,65 × Ø 3,30 × 6,75 mm` — impressa pelo Allan e medida no paquímetro em **`7,30 × 6,70 mm`**: altura (`6,70 mm`) ficou perfeita para o vão real de `6,9 mm`, mas revelou **contração radial empírica de `−0,35 mm`** em cilindros externos pequenos de PETG (`Ø < 10 mm`) na Bambu Lab A1 (ficou folgada no `608ZZ Ø 7,8 mm`).
- **Correção aplicada no CAD (`revisao/11_pedestal_v1.scad` v4.3, 23/12/2026):**
  - `bucha_608_imp` calibrada para **`bucha_od = 8,10 mm`**, mantendo `bucha_id = 3,30 mm` e `bucha_h = 6,75 mm` com chanfro `0,3 mm` no topo (`0,0%` overhang, `0,4 g` sólido): compensando `−0,35 mm` na A1, o diâmetro físico alvo sai em **`~7,75 mm`** (encaixe justo c/ `~0,05 mm` de folga no furo real `Ø 7,8 mm` do `608ZZ`).
  - Mantida folga axial preventiva `manc_folga_ax = 0,15 mm`/lado no `mancal_608_imp` (vão nominal `7,30 mm`) para eventuais futuras impressões.
- **Peças vizinhas preservadas (SEM reimpressão):**
  - `mancal_608_imp.stl` (3× já impressos na Placa 7C): ✅ **100% utilizáveis — NÃO precisa reimprimir os 3 mancais!**
- **Auditoria e promoção final (23/12/2026):** `11_pedestal_v1.scad` v4.3 auditado **`APROVADO`** (`cad-auditor`: **17/17 testes CGAL `PASS_VAZIO`**, `8,10 × 8,10 × 6,75 mm`, `min_Z = 0,0`, `manifold = True`, `flut = 0`, `0,0%` overhang, `0,4 g` sólido), aprovado pelo Allan, promovido para `SCAD/11_pedestal_v1.scad` e **`bucha_608_imp.stl` v4.3 exportado em `Para impressao/` (pronto p/ 3× no Perfil C)**.

### 3.5 `b_garfo_imp.stl` — Cancelamento Preventivo em 16% (v3.1 → v3.2, 23/12/2026) e Regra Global Zero-Suporte

- **Versão cancelada:** `b_garfo_imp.stl` v3.1 (Placa 9A, cancelada preventivamente pelo Allan em **16%** de impressão).
- **Causa-raiz:**
  1. **Mão-francesa inclinada em `62,4°`:** o ressalto de apoio em `fix_col[3]` formava balanço excessivo no ar (marcado em azul/overhang crítico no Bambu Studio), pedindo suporte desnecessário.
  2. **Obstrução do furo de inserto M3 em `fix_col[3]`:** a geometria da rampa antiga invadia parcialmente o acesso do inserto M3.
- **Correção aplicada no CAD (`revisao/06_mira_b.scad` v3.2, 23/12/2026):**
  - Mão-francesa de `fix_col[3]` redesenhada com ângulo máximo **`38,86°`** (**`0,00 mm²`** de overhang `> 50°`, zero azul no fatiador — 100% imprimível sem suporte) e furo de inserto M3 100% desobstruído.
  - **Regra global instituída (23/12/2026 — Regra Zero-Suporte por Projeto):** `AGENTS.md`, `.agents/rules/cad-invariants.md`, `cad-modeler.md` e `cad-auditor.md` atualizados para exigir eliminação de qualquer overhang `> 45°` via inclinação/mão-francesa `≤ 42–45°` ou ajuste geométrico antes de aceitar suporte.
- **Auditoria e promoção final (23/12/2026):** auditado **`APROVADO`** (`cad-auditor`: **14/14 testes CGAL `PASS_VAZIO`** — 11 em `06_mira_b` + 3 em `07_mira_b125r`) e **`b_garfo_imp.stl` v3.2 reexportado em `Para impressao/` (pronto para reimprimir sem suporte)**.

> **Regra obrigatória instituída em 11/12/2026:** nenhuma peça pode ser exportada para `Para impressao/` nem adicionada a uma placa sem passar pelo **checklist de 4 pontos** (CGAL = VAZIO contra cesto e vizinhos + inspeção visual frente/costas + imprimibilidade `Z = 0`/overhangs + ferragens reais).

---

## 4. Lista Completa de Todas as Peças a Imprimir

> **Legenda de Status:**
> `✅ Impressa` · `🔎 Revisada/Auditada` · `🔄 Reimprimir` · `📦 STL pronto` · `⏳ Aguardando medição/revisão` · `📝 A modelar` · `⏭️ Opcional / Dispensada`

### 4.1 Testes e Gabaritos

| Peça / Seletor | Arquivo `.scad` | Qtd | Perfil (**DEC-050**) | Material | Status | Dependências / Ajustes que afetam |
|---|---|---:|---|---|---|---|
| `cupom_teste.stl` (`tudo`) | [`01_cupom_teste.scad`](../revisao/01_cupom_teste.scad) | 1 | **E — Teste** | PETG | ✅ Impressa (09/12) | Reimprimir apenas se trocar marca/tipo de filamento para recalibrar encolhimento/folgas |
| `gabarito_d38_5` / `d37_5` / `d36_5` / `d35_5.stl` (`δ = 0,75–2,25`) | [`04_cabeca_v2.scad`](../revisao/04_cabeca_v2.scad) | 4 | **E — Teste** (`0,20`, 3 paredes, 15% giroide) | PLA ou PETG barato | ⏭️ **Dispensados pelo Allan (22/12)** | STLs permanecem em `Para impressao/` caso queira testar futuramente |
| `gab_imp` (berço angular 25°/30°/0°) | [`03_gabarito_camara_teste.scad`](../revisao/03_gabarito_camara_teste.scad) | 0–1 | **E — Teste** | PLA / PETG barato | ⏭️ Opcional | Pode testar `b_nariz_imp` + `b_tubo_orelhas_imp` na mão sobre risco no papel |
| `gabarito` (molde 2 mm do disco MDF) | [`10_disco_v1.scad`](../revisao/10_disco_v1.scad) | 0 | **E — Teste** | PLA | ⏭️ Opcional | Substituído pelo molde em papel 1:1 em [`revisao/gabaritos/`](../revisao/gabaritos/) (**DEC-044**) |

### 4.2 Cabeça Lançadora (`SCAD/04_cabeca_v2.scad` + `SCAD/05_capa_frontal_v2.scad` — v2.3) — 6 arquivos (8 sólidos)

| Peça / Seletor | Arquivo `.scad` | Qtd | Perfil (**DEC-050**) | Material | Status | Dependências / Ajustes que afetam |
|---|---|---:|---|---|---|---|
| `placa_motor_imp.stl` (`placa`) | [`SCAD/04_cabeca_v2.scad`](../SCAD/04_cabeca_v2.scad) | 3 | **A — Estrutural** (`0,20`, `Arachne`, 4 paredes, `25–30%`, **ZERO suporte**) | PETG (`4,8–7,0 g`/un.) *(ASA/Al se aquecer — PEND-07)* | ✅ **STL exportado — pronto para fatiar (Placa 11A, 24/12)** | Clonar **3×**; `A2212` `27,6×27,6`, `furo_centro = 9,0`, mini-rasgos `16..19 mm` (**usar `M3 × 6 mm`** p/ prof. máx. `4,0 mm`!), `folga_adaptador = 12,0` (Opção B); `0,0%` overhang |
| `corpo_v4_imp.stl` (`corpo_v4_imp`) | [`SCAD/05_capa_frontal_v2.scad`](../SCAD/05_capa_frontal_v2.scad) | 1 | **A — Estrutural** (`0,20`, `Arachne`, 4 paredes, `25–30%`, zero suporte; *suporte mínimo opcional só no rebaixo circular `1,5 mm` da mesa*) | PETG (`126,6–182,8 g`) | ✅ **STL exportado — pronto para fatiar (v2.4, Placa 11A, 24/12)** | v2.4: **3 abas sólidas/fechadas** (zero janela p/ rigidez), `roda_d = 64,5`, `motor_l = 27,6`, `ir_d = 5,1` (rampa `42°`, 100% manifold), `u_flange = 84,0` preservado; `1,62%` overhang |
| `capa_imp.stl` (`capa_imp`) | [`SCAD/05_capa_frontal_v2.scad`](../SCAD/05_capa_frontal_v2.scad) | 1 | **B — Carenagem** (`0,20`, 3 paredes, `15–20%`, **ZERO suporte**) | PETG (`114,1–164,8 g`, cor final) | ✅ **STL exportado — pronto para fatiar (Placa 12B-1, 24/12)** | Chanfro `C1 44°` + torres/orelhas `42,7°` (zero suporte), clipe cap. `Ø 10 mm` (Lote 2), `6× M3 × 10–12` pelo fundo, `lobo_c` preservado p/ `x_colar_imp`; `0,1%` overhang |
| `disco_imp.stl` (`disco_imp`) | [`SCAD/05_capa_frontal_v2.scad`](../SCAD/05_capa_frontal_v2.scad) | 1 | **B/D — Detalhes** (`0,12–0,20` adapt., `Arachne`, 3 paredes, **ZERO suporte**) | PETG (`13,9–20,0 g`, cor final) | ✅ **STL exportado — pronto para fatiar (v2.4, Placa 12B-2, 24/12)** | v2.4: `WS2812B` real `72,7/52,8/3,0` → canal `73,2/52,3`, bocal `46,6→48,6`, **rasgo curvo ampliado `~28,1 × 8,4 mm` em `266°..302°`**, **`3× M3 × 20–22 mm` escareados**; `0,01%` overhang |
| `difusor_imp.stl` (`difusor_imp`) | [`SCAD/05_capa_frontal_v2.scad`](../SCAD/05_capa_frontal_v2.scad) | 1 | **E — Dedicado** (`0,16–0,20`, sólido/concêntrico, **ZERO suporte**) | **PETG branco/natural translúcido** (`4,6 g` sólido) | ✅ **STL exportado — pronto para fatiar (Placa 13E, 24/12)** | Rebaixo `74,8 / 51,5`, esp. `1,6 mm`, `0,0%` overhang |
| `tampa_tras_imp.stl` (`tampa_tras_imp`) | [`SCAD/05_capa_frontal_v2.scad`](../SCAD/05_capa_frontal_v2.scad) | 1 | **B — Carenagem** (`0,20`, 3 paredes, `15–20%`, **ZERO suporte**) | PETG (`12,6–18,3 g`, cor final) | ✅ **STL exportado — pronto para fatiar (Placa 12B-2, 24/12)** | Cone `11 mm` (`43,7°`) + 3 pods alargados p/ `LittleBee-Spring 30A` `38,0 × 18,0 × 5,5`, torres `43,2°`, fixado por **`3× M3 × 12–14 mm`**; `0,1%` overhang |

### 4.3 Mira B e Colar Traseiro (`06_mira_b.scad` + `07_mira_b125r.scad`) — 12 arquivos (23 sólidos)

| Peça / Seletor | Arquivo `.scad` | Qtd | Perfil (**DEC-050**) | Material | Status | Dependências / Ajustes que afetam |
|---|---|---:|---|---|---|---|
| `b_tubo_orelhas_imp.stl` | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A — Estrutural** | PETG | ✅ Impressa (10/12) | Validada (`Ø 42,1–42,2 mm`, M8 `13,0 mm`). Sujeita apenas a `PEND-04` (teste físico com bola) |
| `b_placa_cunha_imp.stl` | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A — Estrutural** | PETG | ✅ Impressa (10/12) | Mantida 100% compatível após ajuste do nariz (`8d8c596`) |
| `b_nariz_imp.stl` | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A/D** (`0,20`, `Arachne`, 4 paredes, brim opcional) | PETG | ✅ **Impressa (Placa 2, rev. 3 `292d4ae`)** | Corrigida base plana + flange vazado + alívio cabeça M3; testar passagem da bola (`PEND-04`) |
| `b_ponte_imp.stl` (ponte giro + berço XL4015) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A — Estrutural** (`0,20`, `Arachne`, 4 paredes, `25–30%`, sem brim, zero suporte) | PETG (preto fosco) | 📦 **STL pronto (Placa 9A, 23/12)** | v3.1: `DS3218 PRO` real (`48,8 × 9,6` + 2 rasgos p/ ressaltos nas abas), `XL4015` (`51,5 × 27,0 × 13,6`), `cesto_r = 116,5` |
| `b_garfo_imp.stl` (garfo + sulco giro + batentes incl.) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A — Estrutural** (`0,20`, `Arachne`, 4 paredes, `25–30%`, sem brim, zero suporte) | PETG (preto fosco) | 📦 **STL pronto — zero suporte (v3.2, Placa 9A, 23/12)** | v3.2: rampa `38,86°` em `fix_col[3]` (`0,00 mm²` overhang `> 50°`, inserto M3 livre; ver Seção 3.5), `DS3218 PRO`, `alav = 20,0 mm`, `m8_ch = 12,9` |
| `b_suporte_incl_imp.stl` (suporte servo inclinação) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A — Estrutural** (`0,20`, `Arachne`, 4 paredes, `25–30%`, sem brim, zero suporte) | PETG (preto fosco) | 📦 **STL pronto (Placa 9A, 23/12)** | v3.1: `DS3218 PRO` real (`sv_incl_x = 62,9`, `fix_col[2]` em `y = -78`, `0,0%` overhang) |
| `b_alavanca_incl_imp.stl` (alavanca c/ ponte `2× M3`) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **A — Estrutural** (`0,20`, `Arachne`, 4 paredes, `25–30%`, sem brim, zero suporte) | PETG (preto fosco) | 📦 **STL pronto (Placa 9A, 23/12)** | v3.1: calibrada p/ braço `25T` real `alav = 20,0 mm` (`fl_x = 50,0 mm` preservado) |
| `b_biela_giro_imp.stl` (biela giro `2× 683ZZ`) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **C — Precisão** (`0,12–0,16`, `Arachne`, 4 paredes, `40–60 mm/s`, sem brim, zero suporte) | PETG (preto fosco) | 📦 **STL pronto (Placa 9C, 23/12)** | v3.1: calibrada p/ `alav = 20,0 mm` e `DS3218 PRO` real |
| `b_haste_incl_imp.stl` (haste incl. `2× 683ZZ`) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 | **C — Precisão** (`0,12–0,16`, `Arachne`, 4 paredes, `40–60 mm/s`, sem brim, zero suporte) | PETG (preto fosco) | 📦 **STL pronto (Placa 9C, 23/12)** | v3.1: calibrada p/ `alav = 20,0 mm` e `arm_t = 5,9 mm` |
| `b_buchas_imp.stl` (jogo c/ **12 buchas** M8/M3/pino giro) | [`06_mira_b.scad`](../revisao/06_mira_b.scad) | 1 jogo (12 un.) | **C — Precisão** (`0,12–0,16`, sólido, **brim externo 5 mm**, imprimir juntas) | PETG | ✅ **Impressa e aprovada (Placa 9C, 24/12)** | Medido em 24/12: **`4,5×3,1 / 5,2×3,1 / 11,6×8,4 mm`** — 100% aprovadas! |
| `x_colar_imp.stl` (colar traseiro Híbrido B `Ø 218`) | [`07_mira_b125r.scad`](../revisao/07_mira_b125r.scad) | 1 | **B — Carenagem** (`0,20`, 3 paredes, `15–20%`, zero suporte) | PETG (cor final) | 📦 **STL pronto (Placa 10B, 23/12)** | v2.1: `colar_boca_ri = 103,5`, `colar_ombro_z = 21,2`; **regressão CGAL v2.3 c/ Cabeça real (`roda_d = 64,5`, `tampa_tras_escs 11 mm`) = 100% `PASS_VAZIO` — liberado p/ impressão!** |
| `b_tampa_rente_imp.stl` (tampa superior contínua) | [`07_mira_b125r.scad`](../revisao/07_mira_b125r.scad) | 1 | **B — Carenagem** (`0,20`, 3 paredes, `15–20%`, **suporte leve só na placa** sob o arco) | PETG (cor final) | 📦 **STL pronto (Placa 10B, 23/12)** | v2.1: sincronizada com `b_ponte_imp` (`y = 72`) e `x_colar_imp` (regressão v2.3 `PASS_VAZIO`) |

### 4.4 Braçadeira da Mesa e Interface U / PVC (`08_bracadeira_mesa.scad` + `09_item4_interface.scad`) — 11 peças

| Peça / Seletor | Arquivo `.scad` | Qtd | Perfil (**DEC-050**) | Material | Status | Dependências / Ajustes que afetam |
|---|---|---:|---|---|---|---|
| `bracadeira_cima.stl` (`cima`) | [`08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad) | 1 | **A — Estrutural** (sem brim) | PETG | 🖨️ **Em impressão (Lote 2, 10/12)** | Conferir encaixe no PVC DN 50 real (`cano_de = 50,8` p/ NBR 5688 `50,7 mm`) quando chegar |
| `bracadeira_baixo.stl` (`baixo`) | [`08_bracadeira_mesa.scad`](../revisao/08_bracadeira_mesa.scad) | 1 | **A — Estrutural** (sem brim) | PETG | 🖨️ **Em impressão (Lote 2, 10/12)** | Conferir deslizamento no PVC DN 50 real (`Ø 51,4 mm`) e encaixe das 2 porcas M6 |
| `u_cesto_imp.stl` (trilho U fixado no cesto) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **A — Estrutural** (`0,20`, 4 paredes, 25%, **Suporte Normal só placa**, **brim 5 mm**) | PETG | ✅ **Impressa (Placa 6, 22/12)** | Impressa em pé (`y = -65` em `Z=0`, canal 100% limpo, `d_cesto_pass = 47,5 mm`); 100% compatível com `adaptador_pvc_imp` v3.4 |
| `contra_chapas_imp.stl` (par sup. + inf. c/ prateleira MDF) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 par (2 un.) | **A — Estrutural** (`0,20`, 4 paredes, 25% giroide, zero suporte) | PETG | ✅ **Impressas (Placa 5, 10–11/12)** | Atualizada p/ cesto real (`2,1 mm`, cone `0,66°`) + prateleira MDF `2× M3` reforçando `u_cesto` |
| `u_cano_trilho_imp.stl` (trilho U do topo da coluna) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **A — Estrutural** (sem brim, zero suporte) | PETG | ✅ **Aprovada (Placa 3, 10/12)** | Encaixe na `b_placa_cunha_imp.stl` validado perfeito em 11/12 (`fol_x = 0,05 mm`); 100% compatível com `u_cano_luva_imp` v3.4 |
| `u_cano_luva_imp.stl` (luva externa cônica press-fit curva 90° sup.) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **A — Estrutural** (`0,20`, 4 paredes, 25%, sem brim, zero suporte) | PETG (`33,3–48,0 g`) | ✅ **Impressa e aprovada (Placa 7A, 23/12)** | v3.4: luva cônica press-fit `DI 50,70 → 50,10 mm`, `DE 58,0 mm` (parede `3,65–3,95 mm`), sem parafusos radiais, p/ cola rápida CA; 8/8 CGAL `PASS_VAZIO` |
| `adaptador_pvc_imp.stl` (cunha + luva externa cônica press-fit curva 90° inf.) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **A — Estrutural** (`0,20`, 4 paredes, 25%, sem brim, zero suporte) | PETG (`36,8–53,2 g`) | ✅ **Impressa e aprovada (Placa 7A, 23/12)** | v3.4: luva cônica press-fit `DI 50,70 → 50,10 mm`, `DE 58,0 mm` (parede `3,65–3,95 mm`), sem parafusos radiais, p/ cola rápida CA; 8/8 CGAL `PASS_VAZIO` |
| `painel_imp.stl` (painel `XT60H-F` + `2× RJ45`) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **D — Detalhes** (`0,16`, `Arachne`, `3–4` paredes, face na PEI, sem brim, zero suporte) | PETG (`19,6–28,3 g`) | 📦 **STL pronto (Placa 8, 23/12)** | v3.5: `XT60H-F` `13,8 × 6,3 × 8,3`, `RJ45` `14,2 × 16,2` em chapa `1,2 mm` (`106,5 × 40,0 × 18,66 mm`, overhangs `0,8%`, 6/6 CGAL `PASS_VAZIO`) |
| `trava_xt60_imp.stl` (trava traseira do `XT60H-F`) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **C — Precisão** (`0,16`, `Arachne`, `4` paredes, `40–60 mm/s`, sem brim, zero suporte) | PETG (`1,7–2,5 g`) | 📦 **STL pronto (Placa 8, 23/12)** | v3.5: anel `15,4 × 7,7`, comp. total `23,7 mm`, teto interno `44°` zero overhang (`20,8 × 27,2 × 18,7 mm`, overhangs `0,9%`, 6/6 CGAL `PASS_VAZIO`) |
| `contra_chapa_painel_imp.stl` (contra-chapa painel) | [`09_item4_interface.scad`](../revisao/09_item4_interface.scad) | 1 | **B — Carenagem** (`0,20`, 3 paredes, 15%, **suporte só na placa**) | PETG | ✅ **Impressa (Placa 5, 10–11/12)** | Atualizada p/ cesto real (`cone 0,66°`); independente dos rasgos keystone/XT60H; corte manual das 2 orelhas (Seção 3.2) |

### 4.5 Alimentador no Cesto (`SCAD/10_disco_v1.scad`–`11_pedestal_v1.scad` + `revisao/12`–`13`) — 13 peças (+1 opcional / +2 testes)

| Peça / Seletor | Arquivo `.scad` | Qtd | Perfil (**DEC-050**) | Material | Status | Dependências / Ajustes que afetam |
|---|---|---:|---|---|---|---|
| `cupula_imp.stl` (cúpula raiada 12 estrias, `r = 67`) | [`SCAD/10_disco_v1.scad`](../SCAD/10_disco_v1.scad) | 1 | **B — Carenagem** (`0,20`, 3 paredes, 15% giroide) | PETG | ✅ **Impressa (Placa 4, 10/12)** | Atualizada p/ `r_dome = 67 mm` (DEC-052); **100% compatível com MDF `6,3 mm` real (v3.1)** |
| `suporte_parede_imp.stl` (suporte curvo parede `90/180/270°`, `h = 36`) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) | 3 | **A — Estrutural** (`0,20`, 4 paredes, 25% giroide, zero suporte) | PETG | ✅ **Impressos (Placa 5, 10–11/12)** | Clonar **3×**; **100% compatível com MDF `6,3 mm` real (v4.1 — face inf. mantida em `h = 225,0 mm`)** |
| `mancal_608_imp.stl` (mancal `608ZZ` em `r = 60`) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) | 3 | **C — Precisão** (`0,12–0,16`, `Arachne`, 4 paredes, `40–60 mm/s`, sem brim, zero suporte) | PETG (`2,0–2,9 g`/un.) | ✅ **Impressos e aprovados (Placa 7C — 3×, 23/12)** | 100% utilizáveis com `bucha_608_imp` v4.2 (**NÃO reimprimir!** STL atualizado p/ v4.2 `manc_folga_ax = 0,15` só p/ futuras impressões) |
| `bucha_608_imp.stl` (bucha calibrada `Ø 8,10 × Ø 3,30 × 6,75` p/ M3) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) | 3 | **C — Precisão** (`0,12–0,16`, `4` paredes / `100%`, **brim 5 mm**, `50 mm/s`, zero suporte) | PETG (`0,4 g`/un. sólido) | 📦 **STL pronto (3× Perfil C, v4.3 — 23/12)** | v4.2 (`7,65 × 6,75`) imprimiu `7,30 × 6,70` (`−0,35 mm` radial); v4.3 calibrada `bucha_od = 8,10` (alvo `~7,75 mm` p/ `608ZZ Ø 7,8`, 17/17 CGAL `PASS_VAZIO`; ver Seção 3.4) |
| `suporte_motor_imp.stl` (adaptador excêntrico `JGB37-520`) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) | 1 | **A — Estrutural** (`0,20`, 4 paredes, 25%, sem brim, zero suporte) | PETG (`19,3–27,9 g`) | ✅ **Impressa e aprovada (Placa 7A, 23/12)** | v4.1: `JGB37-520` `Ø 36,4 × 62,7`, **`mot_pcd = Ø 31,0 mm`** e **`ecc = 7,0 mm`** confirmados em 22/12, cones `44°` zero overhang (`72 × 72 × 18 mm`) |
| `cubo_imp.stl` (cubo deslizante c/ 3 porcas M3 + alívio flange) | [`SCAD/11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) | 1 | **A — Estrutural** (`0,20`, 4 paredes, 25%, sem brim, zero suporte) | PETG (`5,4–7,9 g`) | ✅ **Impressa e aprovada (Placa 7A, 23/12)** | v4.1: flange `Ø 21,8 × 11,9` passante + 2 porcas M3 por cima da aba, MDF `6,3 mm` (`50 × 50 × 9,15 mm`, overhangs `0,0%`, 16/16 CGAL `PASS_VAZIO`) |
| `lamina_40_imp.stl` (lâmina de saída espiral `40°`, aba cônica `0,66°`) | [`12_lamina_v1.scad`](../revisao/12_lamina_v1.scad) | 1 *(30°/50° só se testar)* | **B — Carenagem** (`0,20`, 3 paredes, 15%, **brim externo 5 mm**) | PETG | 📦 **STL pronto (Placa 5, 10/12 — DEC-052)** | Atualizada p/ cesto real `R_cesto = 114,4`, cone `0,66°`; altura ajustável na fixação na parede |
| `pecas_defletor` (defletor 180° + braço cônico `0,66°`) | [`13_defletor_v1.scad`](../revisao/13_defletor_v1.scad) | 0–1 | **B — Carenagem** | PETG | ⏭️ Opcional | Só imprimir se testes físicos no cesto cheio pedirem (`PEND-09`); atualizado p/ `d_r1 = 67` (**DEC-052**) |

### 4.6 Caixa Elétrica e Acabamentos (Ainda a modelar em `.scad`)

| Peça prevista | Origem | Qtd | Perfil (**DEC-050**) | Material | Status | Dependências / Ajustes que afetam |
|---|---|---:|---|---|---|---|
| Suportes curvos da caixa elétrica no cesto | *A criar `.scad`* | 2–4 | **A — Estrutural** | PETG | 📝 A modelar | `cesto_r_ext`, `cesto_cone_deg`, dimensões/furação reais da caixa `25 × 19,6 × 10 cm` |
| Tampa isolante 220 V (bornes da fonte colmeia) | *A criar `.scad`* | 1 | **B — Carenagem** | PETG | 📝 A modelar | Dimensões reais da fonte colmeia `12 V / 10 A` e posição dos bornes AC |
| Passa-fios caixa ↔ cesto | *A criar `.scad`* | 0–2 | **E — Dedicado** | TPU 95A | ⏭️ Opcional | Apenas se não usar passa-fios de borracha comprados |

> **Nota (utilitário fora do robô):** existe também [`SCAD/Utils/Caixa Filamento/caixa_seca_eixo_m8.scad`](../SCAD/Utils/Caixa%20Filamento/caixa_seca_eixo_m8.scad) (`caixa_seca_pecas.stl` — 7 peças do eixo telescópico M8 para caixa seca de filamento), que é um acessório da impressora e não integra a lista de peças do TT-Robot.

---

## 5. Matriz de Peças Afetadas por Ajustes

### 5.1 Ajustes já aplicados (impacto cruzado e peças substituídas)

| Ajuste / Decisão | O que mudou | Peças diretamente afetadas | Situação / Ação necessária |
|---|---|---|---|
| **Porcas reais M6 (`9,6 mm`) e M8 (`12,7 mm`) medidas no paquímetro (10/12)** | Ajustado `m8_ch = 12,9` em `06_mira_b.scad` (nicho vertical `b_garfo_imp` entra justo sob pressão) e `porca_m6_ch = 10,15` em `08_bracadeira_mesa.scad` | `b_garfo_imp` *(próxima impressão já sai justa)*; `b_tubo_orelhas_imp.stl` (`13,0 mm`) e `bracadeira_cima/baixo` (`10,0 mm`) já impressas | ✅ **Não precisa reimprimir** `b_tubo_orelhas_imp` nem braçadeiras — travam mecanicamente; usar micro-gota de CA em gel só para a porca não cair na montagem |
| **DEC-052 (10/12) — Cesto real medido (Opção A: `H = 231 mm`, `Ø disco 224 mm`, `cone 0,66°`)** | Piso subido acima dos 4 ressaltos (`225 mm`), parede `2,1 mm`, `R_cesto = 114,4`, `cesto_r_ext = 116,5`; `pedestal_fundo_imp` substituído por `3× suporte_parede_imp`; `contra_chapa_inf` ganhou prateleira MDF `2× M3`; `cupula_imp` reduzida p/ `Ø 134 mm` (`r = 67`) | `cupula_imp.stl` *(se `Ø 140` já foi p/ Placa 4, ainda cabe c/ `0,5 mm`)*; `suporte_parede_imp` (`3×`), `contra_chapas_imp`, `contra_chapa_painel_imp`, `u_cesto_imp`, `painel_imp`, `lamina`, `defletor` | ✅ **Cesto concluído (`PEND-01` parcial)!** Libera **Placa 5** (`suporte_parede_imp` ×3 + `contra_chapas_imp`) e **Placa 6** (gabaritos + `lamina` 40° + `contra_chapa_painel_imp`); `u_cesto_imp` liberada após testar cunha na Placa 3 |
| **Revisão do nariz (`4299423` → `8d8c596` → `292d4ae`, 10/12)** | Removida espiga `1,4 mm`; base plana `Z = 0` com flange anelar oco `Ø 53 mm` (`h = 2,7 + chanfro até 4,2 mm`); canal `Ø 47,5→42,0` 100% vazado; alívio `Ø 6,2 mm` para cabeças M3 | `b_nariz_imp` *(reimpressa na Placa 2)*; `b_placa_cunha_imp` *(rebaixo `1,5 mm` mantido → compatível)*; `b_tubo_orelhas_imp` *(compatível)*; `u_cesto_imp` / `u_cano_trilho_imp` *(livres)* | ✅ **Não** reimprimir `b_placa_cunha_imp` nem `b_tubo_orelhas_imp` |
| **Calibração PETG no `cupom_teste.stl` (09/12)** | `Shrinkage = 99,6%`, `Compensação de furo X-Y = +0,20 mm`, `Pé de elefante = 0,15 mm` no Bambu Studio | **Todas as peças em PETG** (mantém `.scad` no nominal) | Ao trocar para o rolo final de PETG (branco/grafite/preto fosco), conferir novamente no cupom antes de imprimir sedes `608ZZ`/`683ZZ` e cunha 1:20 |
| **Seção 3 promovida — Cabeça Lançadora v2.3/v2.4 + Cadeia `SCAD/` (`24/12`)** | `Kyosho` `roda_d = 64,5`, `A2212` `27,6 × 27,6`, `folga_adaptador = 12,0` (Opção B pinça M5), `furo_centro = 9,0`, mini-rasgos `16..19 mm` (`M3 × 6 mm`), `LittleBee-Spring 30A` `38,0 × 18,0 × 5,5`, `WS2812B` `72,7/52,8/3,0` → canal `73,2/52,3`, `ir_d = 5,1`; **v2.4 fechou janela central das 3 abas em `corpo_v4_imp` (`1,62%` overhang) e ampliou rasgo de saída de cabos em `disco_imp` p/ `~28,1 × 8,4 mm` em `266°..302°` (`13,9–20,0 g`)**; cadeia `02/04/05/06/07/09/91` promovida para `SCAD/` | Os 6 STLs da Cabeça (`3× placa_motor_imp.stl`, `corpo_v4_imp.stl` v2.4, `capa_imp.stl`, `disco_imp.stl` v2.4, `difusor_imp.stl`, `tampa_tras_imp.stl` — Placas 11A/12B/13E); **`b_tubo_orelhas_imp.stl`, `x_colar_imp.stl` e toda a Mira B *(100% compatíveis!)*** | ✅ **Promovido p/ `SCAD/` + 6 STLs finais exportados em `Para impressao/` (24/12 — 100% `PASS_VAZIO`, Zero-Suporte)!** **NÃO** reimprimir nenhuma peça da Mira B! |
| **Seção 2 medida e exportada (23/12 — `06_mira_b.scad` v3.1 + `07_mira_b125r.scad` v2.1)** | `DS3218 PRO` (`40,0 × 20,4 × 40,5`, abas `3,0` em `h = 27,6`, furos `48,8 × 9,6`, 2 rasgos de alívio p/ ressaltos nas abas), braço `25T` (`alav = 20,0`, `arm_t = 5,9`, buchas pino B `1,5/2,2`), `XL4015` (`51,5 × 27,0 × 13,6`), `colar_boca_ri = 103,5`, `cesto_r = 116,5` | Os 9 STLs novos de `06` + `07` (Placas 9A/9C/10B, ~146–211 g PETG); **`b_placa_cunha_imp.stl`, `b_nariz_imp.stl` e `b_tubo_orelhas_imp.stl` *(já impressas — 100% preservadas!)*** | ✅ **100% dos STLs de `06` e `07` exportados em `Para impressao/` (23/12 — 54/54 CGAL `PASS_VAZIO`)!** **NÃO** reimprimir `b_placa_cunha`, `b_nariz` nem `b_tubo_orelhas` |
| **Revisão `09_item4_interface.scad` v3.5 (23/12) — Painel frontal (`XT60H-F` + `RJ45` + porcas `M3/M5` reais)** | `XT60H-F` (`13,8 × 6,3 × 8,3`, anel `15,4 × 7,7`, comp. `23,7`), `RJ45` (`14,2 × 16,2`, chapa `1,2 mm`, gancho `22,1`), porcas reais **`M3 = 5,3 mm`** (`m3_porca_ch = 5,55`) e **`M5 = 7,7 mm`** (`m5_porca_ch = 7,95`) | `painel_imp.stl`, `trava_xt60_imp.stl` (Placa 8); `contra_chapas_imp.stl` e `contra_chapa_painel_imp.stl` *(já impressas na Placa 5 — seguem compatíveis!)* | ✅ **STLs exportados em `Para impressao/` (Placa 8, 23/12 — 100% do `09` exportado!)**; **NÃO** reimprimir contra-chapas |
| **Bloco 4 medido e promovido (22/12 — `SCAD/10_disco_v1.scad` v3.1 + `SCAD/11_pedestal_v1.scad` v4.1)** | MDF real **`6,3 mm`** (`H = 231,3 mm`, face inf. em `225,0 mm`), `JGB37-520` `Ø 36,4 × 62,7` (`mot_pcd = Ø 31,0 mm` e `ecc = 7,0 mm` 100% confirmados, cones `44°`), flange `6 mm` passante (`Ø 21,8 × 11,9`) + 2 porcas M3 por cima da aba | `mancal_608_imp.stl` (3×, Placa 7C), `cubo_imp.stl`, `suporte_motor_imp.stl` (Placa 7A); **`cupula_imp.stl`, `bucha_608_imp.stl`, `suporte_parede_imp.stl` e `lamina_40_imp.stl` *(100% compatíveis)*** | ✅ **Promovido para `SCAD/` + STLs exportados (22/12)!** **NÃO** reimprimir `cupula_imp`, `bucha_608_imp`, `suporte_parede_imp` nem `lamina_40_imp` |
| **Revisão `09_item4_interface.scad` v3.4 (22/12) — Luva externa cônica press-fit p/ curva 90° PVC DN 50 real (`DE 50,6 / DI 46,45 mm`)** | Descartada espiga interna `2,1 mm` (v3.1); migrado para luva externa cônica press-fit (`DI 50,70 → 50,10 mm`, `DE 58,0 mm`, parede `3,65–3,95 mm`, `22 mm`, sem parafusos radiais, p/ cola rápida CA) + funil `45°` contínuo | `u_cano_luva_imp.stl`, `adaptador_pvc_imp.stl` (Placa 7A); `u_cesto_imp.stl` e `u_cano_trilho_imp.stl` *(100% compatíveis)* | ✅ **STLs exportados em `Para impressao/` (Placa 7A, 22/12)!** STLs antigos `adaptador_pvc*.stl` removidos; **NÃO** reimprimir `u_cesto_imp` nem `u_cano_trilho_imp` |
| **DEC-051 (08/12) — Espiga interna curva 90° PVC DN 50 (NBR 5688)** *(superada p/ luva externa cônica v3.4 em 22/12)* | Espiga interna `DE 47,2 / DI 43,0 × 22 mm` (v3.1) substituída pela luva externa cônica press-fit `3,65–3,95 mm` (v3.4) após medição real `DE 50,6 / DI 46,45 mm` | `u_cano_espiga_imp` *(substituída)*, `adaptador_pvc_imp`, `bracadeira_cima.stl`, `bracadeira_baixo.stl` | Braçadeiras (`cano_de = 50,8`) compatíveis com `DE = 50,6 mm`; peças de `09` atualizadas na v3.4 |
| **DEC-049 (04/12) — Alimentador v3** | 3× `608ZZ` direto na lâmina MDF (sem pista PETG); atualizado p/ `r = 60` + `suporte_parede_imp` na **DEC-052** | `suporte_parede_imp`, `mancal_608_imp`, `bucha_608_imp`, `suporte_motor_imp`, `cubo_imp` | Já atualizado em `SCAD/11_pedestal_v1.scad`; eliminou pista PETG e `pedestal_fundo_imp` |
| **DEC-048 (04/12) — Mira B v3 (100% PETG, zero cola/TPU)** | Acionamento positivo `2× M3` na inclinação, sulco em arco no garfo + pino M3 na ponte, batentes integrados chanfrados, viga reforçada `30 × 22` | Todas as 10 peças de `06_mira_b.scad` + `b_tampa_rente_imp` (`07_mira_b125r.scad`, `ponte_topo_y = 72`) | Já atualizado em `06` e `07`; eliminou `came_incl` e batentes TPU |
| **DEC-047 + DEC-042 (04/12) — Simetria 90° + Híbrido B v2** | Rotação interna `ang_sim = -24,67°`, colar limpo `Ø 218` + cone turbina `15 mm` | `placa` (`04`), todas as 5 peças de `05_capa_frontal_v2.scad`, `x_colar_imp` e `b_tampa_rente_imp` (`07`) | Já sincronizado entre `04`, `05`, `06` e `07` |
| **DEC-024 + Substituições de legado** | Flange `Ø 71 mm` + unificação de arquivos imprimíveis | **NÃO imprimir:** `02_camara_beta` (`nariz_imp`/`tubo_imp`), `04_cabeca_v2` (`corpo`/`capa_lateral`/`capa_frente`), `pedestal_fundo_imp`, `u_cano_espiga_imp` (v3.1), nem qualquer arquivo em `revisao/92–94` ou `SCAD/arquivo/` | Sempre exportar a câmara pelo `06`, corpo/capa/disco pelo `05`, suportes de parede pelo `11` e luva PVC v3.4 pelo `09` |

### 5.2 Ajustes pendentes (medições físicas e testes) → Peças afetadas

> **Regra de ouro:** não exportar nem imprimir as peças abaixo antes de preencher a medição correspondente em [`docs/medicoes-reais.md`](medicoes-reais.md) e atualizar os parâmetros `.scad`.

| Origem do ajuste pendente | Parâmetros `.scad` controlados | Peças afetadas (se houver desvio) | Criticidade |
|---|---|---|---|
| **Teste físico da bola na câmara** (`PEND-04`) | Perfil do funil/chanfro `45°` ou limite de inclinação | `b_nariz_imp.stl`, `b_tubo_orelhas_imp.stl` *(plano B: `camara_piso.scad`)* | 🔴 **Alta** — validar assim que testar com bola |
| **Caixa elétrica `25 × 19,6 × 10` + fonte colmeia `12 V / 10 A`** (`PEND-01` — Seção 4) | Dimensões internas/externas e posição dos bornes 220 V | Suportes curvos da caixa elétrica, tampa isolante 220 V | 🟠 **Média** — únicas 2 peças ainda a modelar |
| **Testes físicos do alimentador no cesto cheio** (`PEND-09`) | Ângulo da lâmina (`30°/40°/50°`), necessidade do defletor, retenção axial do cubo | `lamina` (`12` — 30°/50° se 40° precisar ajuste), `defletor` (`13`), `cubo_imp` (`11`) | 🟡 **Condicional** — avaliado na Fase 2 |
| **Aquecimento das placas de motor `A2212`** (`PEND-07`) | Troca de material (PETG → ASA/Al) se amolecer sob carga contínua | `placa` (3× — imprimir 1 de teste + confirmar Lote 2 Opção B) | 🟡 **Condicional** — avaliado em bancada |

---

## 6. Protocolo de Atualização deste Registro

Sempre que uma peça for impressa, ajustada ou precisar de reimpressão:
1. Atualizar o status na **Seção 4** e os contadores na **Seção 1**.
2. Se impressa, registrar data, perfil e medições reais (paquímetro) na **Seção 2**.
3. Se precisou reimprimir, documentar **versão anterior, causa-raiz, correção e peças vizinhas afetadas** na **Seção 3**.
4. Se um parâmetro `.scad` mudar após medição física, registrar na **Seção 5** quais peças já impressas continuam compatíveis e quais precisam ser reexportadas/reimpressas.
