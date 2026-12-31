# Plano Completo de Cortes, Furações e Montagem do Cesto — TT-Robot

Versão 1.3 — 31/12/2026 · Consolidado a partir dos arquivos definitivos promovidos em [`SCAD/`](../SCAD/) (**DEC-052 / DEC-053**): [`09_item4_interface.scad`](../SCAD/09_item4_interface.scad), [`10_disco_v1.scad`](../SCAD/10_disco_v1.scad) (v3.4), [`11_pedestal_v1.scad`](../SCAD/11_pedestal_v1.scad) (v4.5), [`12_lamina_v1.scad`](../revisao/12_lamina_v1.scad), [`14_eletronica_fundo_v1.scad`](../SCAD/14_eletronica_fundo_v1.scad) (**v1.2 — 2× orelhas em L coláveis na `tampa_220v_imp`**), [`15_porta_traseira_cesto_v1.scad`](../SCAD/15_porta_traseira_cesto_v1.scad) e [`17_pes_cesto_v1.scad`](../SCAD/17_pes_cesto_v1.scad) (**v2.1 — fundo curvo real + calços externo/interno**).

> **Desenhos Técnicos 2D e Moldes 1:1 prontos para imprimir / consultar na bancada:**
> - **PDF Completo (5 páginas — A3 planificação 360° + A3 vistas cotadas + 3× A4 moldes 1:1 para colar por fora do cesto):** [`revisao/gabaritos/cesto_plano_cortes_2d.pdf`](../revisao/gabaritos/cesto_plano_cortes_2d.pdf)
> - **Prévias rápidas em PNG:** [`cesto_planificacao_2d.png`](../revisao/renders/cesto_planificacao_2d.png) · [`cesto_detalhes_faces_2d.png`](../revisao/renders/cesto_detalhes_faces_2d.png)

---

## 0. Ferramentas e Regras de Ouro na Bancada

### Ferramentas necessárias
- **Furadeira** + brocas **`Ø 2,5` / `Ø 3,4` / `Ø 4,0` / `Ø 5,4` / `Ø 8,0 mm`** + **escareador `90°`** (cabeças escareadas M3 no MDF) + **broca chata/Forstner `Ø 16 mm`** *(opcional — apenas se usar porcas M5 embutidas no topo do MDF naval `15 mm`)*.
- **Serras copo:** **`Ø 24 mm`** (`3× 608ZZ`), **`Ø 28 mm`** (centro tabuleiro inferior), **`Ø 44 mm`** (2 cavidades do disco superior — 1-3/4"), **`Ø 50 mm`** (saída de bolas na parede PP do cesto).
- **Serra tico-tico** com lâmina de dente fino (plástico/MDF) + lima meia-cana/lixa `180–220`.
- **Fita crepe larga** (colar sobre o plástico PP antes de riscar e cortar — evita riscar o cesto e reduz rebarba/trinca), **fita métrica flexível** (costura) e **esquadro/régua**.
- **Acabamento do MDF:** cola branca ou cianoacrilato (endurecer pontas da cunha do disco superior) + seladora/verniz nas bordas cortadas (**preservar a face laminada lisa** onde rolam os `608ZZ`).

### Regras de ouro para cortar o cesto de polipropileno (`2,1 mm`) sem trincar
1. **Sempre furar os 4 cantos de qualquer janela retangular com broca `Ø 8 mm` (`R = 4 mm`) ANTES de passar o tico-tico** — cantos vivos no PP propagam trinca.
2. **Baixa rotação na serra copo e tico-tico:** velocidade alta derrete o PP e empasta a lâmina.
3. **Referência de altura `h`:** todas as alturas `h` deste guia são medidas **a partir do fundo interno de referência (`h = 0 mm` = `+2,1 mm` acima do aro externo que apoia na mesa)** para cima.
   - Se medir **por fora** com o cesto apoiado numa mesa plana (sem os pés), **some `+2,1 mm`**, **OU** use o **topo dos 4 ressaltos internos ("dentes")** como referência absoluta de **`h = 225,0 mm`**!
4. **Use as peças impressas como gabarito físico final:** depois de riscar os eixos e alturas com a fita métrica, encoste a própria peça (`u_cesto_imp`, `contra_chapa_painel_imp`, `contra_moldura_imp`, `grade_vent_imp`) para confirmar visualmente os centros dos furos antes de furar.

---

## 1. Etapa 1 — Corte e Furação dos 3 Discos de MDF (com os 3 Gabaritos Esqueléticos `0,40 mm`)

Imprima antes os **3 gabaritos esqueléticos `0,40 mm`** de [`Para impressao/`](../Para%20impressao/) (Perfil E, camada `0,20 mm` = 2 camadas sólidas, **apenas `10,5 g` no total**):

| Disco de MDF | Material bruto | Gabarito 3D (`0,40 mm`) | Corte externo | Furações e cortes internos | Acabamento obrigatório |
|---|---|---|---|---|---|
| **1. Fundo interno (base eletrônica + pés)** ⚠️ *DEC-054: furos `Ø 6,6` e rebaixo `Ø 16 × 8`, ver Passo 3.1* | **MDF naval `15 mm`** | [`gabarito_mdf_fundo_imp.stl`](../Para%20impressao/gabarito_mdf_fundo_imp.stl) (`3,7 g`) | **`Ø 214,0 mm`** *(entra liso dentro dos 4 dentes `Ø 215,9`!)* | `1× Ø 4 mm` centro + **`8× Ø 5,4 mm`** em `(±94, ±18)` e `(±18, ±94)` *(se usar M5×40 + porca, abrir rebaixo superior `Ø 16 × 6,5 mm`; se usar chipboard `Ø 4,5–5 × 40`, apenas pré-furar `Ø 3 mm` por baixo sem varar!)* | Selar bordas; apoia no pico central do fundo curvo + `4× calco_int_imp` (`h = 15,5..30,5 mm`) |
| **2. Tabuleiro inferior fixo (piso das bolas)** | **1º tabuleiro MDF `6,3 mm` × `25 cm`** | [`gabarito_disco_inf_imp.stl`](../Para%20impressao/gabarito_disco_inf_imp.stl) (`3,9 g`) | **`Ø 224,0 mm`** *(folga `2,1 mm` nos dentes em `h = 225`)* | **19 furos redondos:** `1× Ø 28 mm` centro (serra copo); `3× Ø 24 mm` em `r = 60` (`60°/180°/300°`, serra copo); `4× Ø 3,4` motor (`r = 31`); `6× Ø 3,4` mancais (`±18` de cada `Ø 24`); `3× Ø 3,4` parede (`r = 102`, `90°/180°/270°`); `2× Ø 3,4` frontal (`+102; ±22`) | **Escarear por CIMA (`90°`)** os `4×` motor + `3×` parede + `2×` frontal para cabeça M3 ficar 100% rente no piso das bolas! Selar bordas. |
| **3. Disco superior dosador giratório** | **2º tabuleiro MDF `6,3 mm` × `25 cm`** | [`gabarito_disco_sup_imp.stl`](../Para%20impressao/gabarito_disco_sup_imp.stl) (`2,9 g`) | **`Ø 224,0 mm`** *(folga `2,4 mm`/lado na saída)* | `1× Ø 8 mm` centro; `3× Ø 3,4` (`r = 20`, `30°/150°/270°`); puncionar os **2 centros piloto `(±91,5; 0)`** pelos anéis `Ø 2,5 mm` do gabarito → furar com **serra copo `Ø 44 mm`** (sai **100% tangente C1**!) → abrir as 2 espirais e o perímetro no tico-tico + lima | Conferir que uma **bola `Ø 40 mm` cai livre** em cada cavidade; endurecer as 2 pontas da cunha com cola branca/CA; selar bordas **preservando a face laminada inferior** (`608ZZ`)! |

*(Moldes 1:1 em papel/PDF de backup também disponíveis em [`revisao/gabaritos/`](../revisao/gabaritos/).)*

---

## 2. Etapa 2 — Marcação dos 4 Eixos Mestres no Cesto PP (**DEC-052**)

1. Olhe dentro do cesto e localize os **4 ressaltos verticais internos ("dentes", `h = 0..225 mm`)**.
2. Marque a **Frente (`0°`) EXATAMENTE no MEIO entre 2 dentes** → os 4 dentes ficam em **`45° / 135° / 225° / 315°`** e todos os 4 eixos principais (**`0°` Frente · `90°` Direita de quem olha de frente · `180°` Traseira · `270°` Esquerda de quem olha de frente**) caem em **parede 100% lisa**.
3. Envolva o cesto por fora com fita métrica flexível nas alturas abaixo para riscar as **4 linhas verticais (`0° / 90° / 180° / 270°`)** bem no prumo:

| Altura `h` (do fundo interno) | Altura medida por fora (`h + 2,1`) | Referência | `Ø ext` | Circunferência `C` | Distância `90°` (`C/4`) | Distância `45°` (`C/8`) |
|---:|---:|---|---:|---:|---:|---:|
| **`0,0 mm`** | `2,1 mm` | Fundo interno / base MDF naval `15 mm` | `227,1 mm` | `713,4 mm` | `178,4 mm` | `89,2 mm` |
| **`90,0 mm`** | `92,1 mm` | Centro do painel frontal (`0°`) | `229,2 mm` | `720,0 mm` | `180,0 mm` | `90,0 mm` |
| **`135,0 mm`** | `137,1 mm` | Centro das 2 grades laterais (`90°/270°`) | `230,2 mm` | `723,2 mm` | `180,8 mm` | `90,4 mm` |
| **`203,0 mm`** | `205,1 mm` | Linha dos 6 furos dos 3 suportes de parede | `231,8 mm` | `728,1 mm` | `182,0 mm` | `91,0 mm` |
| **`225,0 mm`** | `227,1 mm` | **Topo dos 4 dentes** = base do piso MDF `6,3 mm` | `232,3 mm` | `729,7 mm` | `182,4 mm` | `91,2 mm` |
| **`256,0 mm`** | `258,1 mm` | **Centro do furo de saída `Ø 50 mm`** (`0°`) | `233,0 mm` | `732,0 mm` | `183,0 mm` | `91,5 mm` |
| **`294,0 mm`** | `296,1 mm` | Furos superiores `u_cesto` (`0°`) | `233,9 mm` | `734,7 mm` | `183,7 mm` | `91,8 mm` |

---

## 3. Etapa 3 — Sequência Prática de Cortes e Furações no Cesto PP (Passo a Passo)

> **Por que seguir esta ordem?** Fazer primeiro os **furos estruturais** (fundo/pés, `u_cesto`, suportes de parede e lâmina) e deixar os **cortes grandes de janela** (painel frontal, porta traseira e grades laterais) por último mantém o cesto 100% rígido e redondo durante toda a marcação!

> **⚠️ Passo 3.1 em mudança (DEC-054, 31/12/2026): não fure nem imprima pelos valores da v2.1 abaixo.** A v3.3 (`revisao/17_pes_cesto_v1.scad`) usa `8×` sextavado **M6 × 40**, furos **`Ø 6,6 mm`** no fundo PP e no MDF (mesmas posições) e rebaixo **`Ø 16 × 8 mm`** no topo do MDF. O calço externo deixa de existir. Este passo será reescrito quando o ângulo for aprovado no cesto real com o `cupom_angulo_imp`.

### Passo 3.1 — Fundo Curvo PP (`h = 0`) · 4 Sapatas + 8 Calços + MDF Naval `15 mm` (`SCAD/17` v2.1)
- **Perfil real medido do fundo PP (30/12/2026):** aro periférico toca a mesa em `z = 0`, degrau sobe **`+5,5 mm`** a `8,0 mm` da borda externa, sobe para **`+6,5 mm`** na linha dos parafusos (`r = 95,7 mm`) e chega a **`+15,5 mm`** no centro.
- Imprima a bandeja única dos **8 calços** ([`bandeja_8_calcos_imp.stl`](../Para%20impressao/bandeja_8_calcos_imp.stl), Perfil A PETG, **`40,4–58,3 g`**, `0,0%` overhang — ativar **`brim` de 3–5 mm** no Bambu Studio por causa da base estreita dos calços externos!):
  - **`4×` Calços Externos (`calco_ext_imp`):** encaixam com chaveta `42°` dentro do canal de alívio das 4 sapatas já impressas, apoiam o aro periférico no nível original e acompanham a inclinação do fundo curvo (`+6,5 mm` nos furos).
  - **`4×` Calços Internos (`calco_int_imp`):** assentam por dentro do fundo PP na linha dos parafusos preenchendo o vão em cunha de `9,0 mm` até nivelar com o pico central (`h = 15,5 mm`), formando um apoio 100% plano e rígido para o MDF naval `15 mm`.
- Fure os **`8× Ø 5,4 mm`** no fundo PP nas coordenadas `(±94, ±18)` e `(±18, ±94)` (`r = 95,7 mm`), alinhando os 4 pares com **`0° / 90° / 180° / 270°`**.
- **Fixação do sanduíche completo (`Sapata → Calço Ext → PP Curvo → Calço Int → MDF 15 mm`, `h = 15,5..30,5 mm`):**
  - **Opção A (mais rápida — sem rebaixo e sem porca):** `8×` parafuso madeira/chipboard cabeça chata **`Ø 4,5–5,0 × 40 mm`** entrando de baixo para cima — atravessa todo o conjunto e crava `~12 mm` no MDF naval `15 mm` sem varar por cima!
  - **Opção B (com porca M5 embutida):** abrir `8×` rebaixos superiores **`Ø 16,0 × 6,5 mm`** no topo do MDF naval `15 mm` (broca chata/Forstner — sobram `8,5 mm` de MDF estrutural) e usar **`8× M5 × 40 mm`** *(ou `45 mm` conforme a cabeça)* + arruela/porca M5 embutidos abaixo de `h = 30,5 mm` (`+3,0 mm` livres sob a contra-moldura!).
- Cole `4×` pads antiderrapantes de **EVA / borracha / feltro `Ø 28–30 mm`** centrados nos anéis gravados da sola de cada sapata.

### Passo 3.2 — Frente `0°` Superior · Saída `Ø 50 mm` + `u_cesto` + `contra_chapas` (`SCAD/09`)
- **Corte 1 (Saída das bolas):** marque o centro exato em **`0°`, `h = 256,0 mm`** (borda inferior em `231 mm`, borda superior em `281 mm`) e abra com **serra copo `Ø 50 mm`** em baixa rotação.
- **4 furos M5 (`Ø 5,4 mm`):** encoste `u_cesto_imp` por fora alinhado no furo `Ø 50 mm` e na linha de `0°` e confira com a fita métrica:
  - `2×` inferiores: **`h = 198,0 mm`**, **arco externo `±31,4 mm`** de `0°` (`62,8 mm` em arco entre centros).
  - `2×` superiores: **`h = 294,0 mm`**, **arco externo `±20,1 mm`** de `0°` (`40,2 mm` em arco entre centros).
- Fure `4× Ø 5,4 mm` e faça pré-montagem com `contra_chapa_sup` + `contra_chapa_inf` usando **`4× M5 × 20 mm` escareados** + `4×` porcas M5.
- **Conferência obrigatória:** verifique por dentro que a **prateleira horizontal integrada em `contra_chapa_inf`** ficou exatamente nivelada com o topo dos 4 dentes (**`h = 225,0 mm`**)!

### Passo 3.3 — 3 Suportes de Parede do Piso MDF · `90° / 180° / 270°` (`SCAD/11`)
- Em cada um dos 3 eixos (**`90°`**, **`180°`** e **`270°`**), marque a linha horizontal **`h = 203,0 mm`** e `2` furos a **`±10,5 mm` de arco externo** do eixo (`21,0 mm` entre centros em cada par).
- **Dica de nivelamento perfeito:** apoie o tabuleiro inferior MDF `6,3 mm` sobre os 4 dentes (`h = 225,0 mm`) + `contra_chapa_inf`, encoste cada `suporte_parede_imp` rente por baixo do MDF e confira se os furos dos insertos M3 casam com suas marcas em `h = 203,0 mm`.
- Fure **`6× Ø 3,4 mm`** (`2` por eixo) e fixe de fora para dentro com **`6× M3 × 10–12 mm` flangeados** nos insertos M3 dos 3 suportes.
- *(Depois que montar o motor `JGB37-520` + 3 mancais `608ZZ` no tabuleiro inferior MDF `6,3 mm`, desça o tabuleiro por cima e trave com **`5× M3 × 14 mm` escareados**: `3×` nos suportes `90°/180°/270°` + `2×` na prateleira frontal de `contra_chapa_inf`!)*

### Passo 3.4 — Lâmina de Saída · `+13°..+38°` (`revisao/12_lamina_v1.scad`)
> **ATENÇÃO AO LADO CORRETO!** O disco gira no sentido **anti-horário visto de cima (`+ângulo`)**: a bola vem de `270°` (esquerda de quem olha a frente por fora), passa pelo furo `0°` e segue para `+90°` (**DIREITA** de quem olha a frente por fora!). Portanto, olhando o cesto **DE FRENTE por fora (`0°`)**, a lâmina fica à **DIREITA** do furo de saída `Ø 50 mm` (logo depois da `contra_chapa_sup`, que termina em `12,6°`).

- Marque os **`3` furos `Ø 3,4 mm`** a partir da linha vertical de `0°` (para a **DIREITA** olhando de frente):
  - **Furo 1:** `22°` → **arco externo `44,9 mm`** de `0°`, altura **`h = 299,3 mm`**
  - **Furo 2:** `33°` → **arco externo `67,2 mm`** de `0°`, altura **`h = 273,3 mm`**
  - **Furo 3:** `33°` → **arco externo `67,4 mm`** de `0°`, altura **`h = 299,3 mm`**
- Encoste `lamina_40_imp` por dentro (com o disco superior montado para conferir a folga de **`1,5 mm`** acima do disco!), fure `3× Ø 3,4 mm` e fixe com **`3× M3 × 12 mm` flangeados** + porcas/arruelas M3.

### Passo 3.5 — Frente `0°` Inferior · Janela do Painel Frontal `XT60 + 2× RJ45` (`SCAD/09`)
- Marque o centro em **`0°`, `h = 90,0 mm`** (fita crepe por fora).
- **Corte 2 (Janela `79 × 28 mm`):** na casca curva externa, marque **largura em arco `80,7 mm` (`±40,3 mm` de `0°`) × altura `28,0 mm`**, de **`h = 76,0` até `104,0 mm`**.
  - Fure os 4 cantos internos com broca `Ø 6–8 mm` e recorte com tico-tico + lima até a torre traseira de `painel_imp` entrar com folga livre.
- **4 furos M3 (`Ø 3,4 mm`):**
  - `2×` inferiores: **`h = 77,0 mm`**, **arco externo `±45,7 mm`** (`91,4 mm` entre colunas).
  - `2×` superiores: **`h = 103,0 mm`**, **arco externo `±45,7 mm`** (`91,4 mm` entre colunas).
- Fixe `painel_imp` (v3.8) + `contra_chapa_painel_imp` com **`4× M3 × 25 mm` escareados** + `4×` porcas M3.

### Passo 3.6 — Traseira `180°` · Porta de Manutenção + `IEC C14` (`SCAD/15` — deslocada `+15,5 mm` p/ domo do fundo!)
- Marque o centro em **`180°`, `h = 109,5 mm`** (fita crepe larga por fora — já atualizado na **Pág. 5** do PDF 1:1!).
- **Corte 3 (Janela única `96 × 128 mm`, `R 4 mm`):** na casca curva externa, marque **largura em arco `99,1 mm` (`±49,5 mm` de `180°`) × altura `128,0 mm`**, de **`h = 45,5` até `173,5 mm`**.
  - **Obrigatório:** fure os 4 cantos internos com **broca `Ø 8 mm` (`R 4 mm`)** antes de recortar com tico-tico!
- **6 furos M3 (`Ø 3,4 mm` — 3 esq. + 3 dir.):**
  - **Arco externo `±55,1 mm`** (`110,2 mm` entre colunas) nas 3 alturas: **`h = 43,5 mm`**, **`h = 109,5 mm`** e **`h = 175,5 mm`**.
- Fixe `moldura_traseira_imp` + `contra_moldura_imp` em sanduíche com **`6× M3 × 25 mm` escareados** + `6×` porcas M3 capturadas.
- **Conferência de folgas garantidas pelo CAD (`12/12` CGAL `PASS_VAZIO`):**
  - Sapata traseira `180°` termina em `h = 14,0 mm` → **`+19,5 mm` livres** abaixo da moldura (`h = 33,5 mm`).
  - MDF naval interno `15 mm` sobre o domo (`h = 15,5..30,5 mm`) → **`+3,0 mm` livres** abaixo da `contra_moldura_imp` (`h = 33,5 mm`), com parafusos/porcas embutidos `≤ 30,5 mm`.
  - Topo da moldura em `h = 185,5 mm` → **`+3,5 mm` livres** abaixo do `suporte_parede_imp` em `180°` (`h = 189,0 mm`).

### Passo 3.7 — Laterais `90°` e `270°` · 2× Grades de Ventilação Cruzada (`SCAD/15`)
- Em **ambas as laterais (`90°` e `270°`)**, marque o centro em **`h = 135,0 mm`**.
- **Cortes 4 e 5 (`2×` janelas `52 × 38 mm`, `R 4 mm`):** na casca curva externa, marque **largura em arco `52,5 mm` (`±26,2 mm` do eixo) × altura `38,0 mm`**, de **`h = 116,0` até `154,0 mm`**.
  - Fure os 4 cantos com **broca `Ø 8 mm` (`R 4 mm`)** e recorte com tico-tico.
- **8 furos M3 (`Ø 3,4 mm` — 4 por lado):**
  - Em cada lado (`90°` e `270°`): **arco externo `±29,8 mm`** (`59,7 mm` entre colunas) nas alturas **`h = 112,5 mm`** e **`h = 157,5 mm`**.
- Fixe as `2× grade_vent_imp` com **`8× M3 × 12–14 mm` escareados** + `8×` porcas/arruelas M3 por dentro *(sobram **`+27,0 mm` livres** abaixo dos suportes de parede `90°/270°`!)*.

### Passo 3.8 — Eletrônica no Fundo (`SCAD/14` v1.2) e Defletor Opcional (`revisao/13`)
- **Fonte `12 V / 10 A` (`berco_fonte_imp` + `tampa_220v_imp` + `par_orelhas_tampa_220v_imp`):** centralizada sobre o MDF naval `15 mm` (`h = 30,5..69,5 mm`, sobram `155 mm` livres até o piso MDF em `h = 225 mm`; raio máx. `81,5 mm` → `+14,2 mm` livres dos parafusos dos pés e `+22 mm` livres da `contra_moldura_imp`). Parafuse as 4 orelhas do berço direto no MDF naval `15 mm` com **`4×` parafuso madeira `Ø 3,0–3,5 × 12 mm`** (não atravessa o MDF!) + fita VHB opcional. Prenda a fonte no berço com **`2× M3 × 6 mm` escareados** (fundo), cole as **2 orelhas em L ambidestras (`par_orelhas_tampa_220v_imp.stl`)** nas laterais externas da `tampa_220v_imp` apoiando o degrau de `2,9 mm` sob a parede lateral para alinhamento automático e parafuse-as no MDF naval `15 mm` com **`+ 2×` parafuso madeira `Ø 3,0–3,5 × 12 mm`** (além dos `2× M3 × 6 mm` opcionais nas laterais frontais da fonte).
- **Defletor de alimentação (`13_defletor_v1.scad` — OPCIONAL):** **NÃO furar agora!** Só instalar se os testes físicos com bolas pedirem (`3× Ø 3,4 mm` em `180° ± 8°` em `h = 301,3 mm` e `180°` em `h = 324,3 mm`).

---

## 4. Tabela-Resumo de Bolso (Todos os Cortes, Furos e Ferragens do Cesto — v2.1)

| Zona | Recorte no PP | Furos no PP | Ferragens totais |
|---|---|---|---|
| **Fundo curvo (4 Pés + 8 Calços + MDF `15 mm`)** | — | `8× Ø 5,4 mm` (`r = 95,7`) | `8×` madeira `Ø 4,5–5 × 40` **OU** `8× M5 × 40` + arruelas/porcas (em rebaixo `Ø 16 × 6,5` no MDF) + `4×` pads EVA `Ø 28–30` |
| **Frente `0°` — `u_cesto` + saída** | `1× Ø 50 mm` (`h = 256`) | `4× Ø 5,4 mm` (`h = 198 / 294`) | `4× M5 × 20` escareados + `4×` porcas M5 |
| **Frente `0°` — Painel frontal** | `79 × 28 mm` (arco `80,7`, `h = 76..104`) | `4× Ø 3,4 mm` (`h = 77 / 103`, arco `±45,7`) | `4× M3 × 25` escareados + `4×` porcas M3 *(+ `2×` insertos M3 + `2× M3 × 12` na `trava_xt60`)* |
| **Lâmina (`+13°..+38°`, à dir. da frente)** | — | `3× Ø 3,4 mm` (`22°/33°`, `h = 273,3 / 299,3`) | `3× M3 × 12` flangeados + `3×` porcas/arruelas M3 |
| **3 Suportes de Parede (`90/180/270°`)** | — | `6× Ø 3,4 mm` (`h = 203`, arco `±10,5`) | `6× M3 × 10–12` flangeados (nos `6×` insertos M3 dos suportes) + `5× M3 × 14` escareados no piso MDF |
| **Traseira `180°` — Porta + `IEC C14` (`+15,5 mm`)** | `96 × 128 mm`, `R 4` (arco `99,1`, `h = 45,5..173,5`) | `6× Ø 3,4 mm` (`h = 43,5/109,5/175,5`, arco `±55,1`) | `6× M3 × 25` escareados + `6×` porcas M3 *(+ `4×` insertos M3 + `4× M3 × 10` escareados na tampa)* |
| **Laterais `90°/270°` — 2× Grades** | `2× 52 × 38 mm`, `R 4` (arco `52,5`, `h = 116..154`) | `8× Ø 3,4 mm` (`h = 112,5/157,5`, arco `±29,8`) | `8× M3 × 12–14` escareados + `8×` porcas/arruelas M3 |
| **Fundo interno — Fonte `12 V / 10 A`** | — | *(parafusa no MDF `15 mm` em `h = 30,5`)* | `4× M3 × 6` (fonte/tampa) + `4×` madeira `Ø 3–3,5 × 12` (orelhas do berço no MDF `15 mm`) + **`2×` madeira `Ø 3–3,5 × 12`** (2 orelhas em L `par_orelhas_tampa_220v_imp.stl` coladas na `tampa_220v_imp`) |
| **TOTAL NO CESTO PP** | **5 recortes** (`1× Ø 50` + `4` janelas) | **39 furos** (`12× Ø 5,4` + `27× Ø 3,4`) | **Zero colisão entre zonas (`12/12` CGAL `PASS_VAZIO`, folgas mínimas `≥ 3,0 mm`!)** |
