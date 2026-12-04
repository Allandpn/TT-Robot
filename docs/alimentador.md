# Alimentador e Disco Dosador — Fase 2

Versão 1.3 — 04/12/2026 · Consolida o projeto do alimentador atualizado para **Kit c/ 2 tabuleiros MDF 6 mm × 25 cm**, **tabuleiro inferior inteiro em `H = 155 mm` com caixão morto livre**, **4× `608ZZ`** e **adaptador excêntrico `7,0 mm` do `JGB37-520`** (**DEC-029 / DEC-034 / DEC-044 / DEC-046**).

Arquivos em revisão (`revisao/`): [`10_disco_v1.scad`](../revisao/10_disco_v1.scad), [`11_pedestal_v1.scad`](../revisao/11_pedestal_v1.scad), [`12_lamina_v1.scad`](../revisao/12_lamina_v1.scad) e [`13_defletor_v1.scad`](../revisao/13_defletor_v1.scad). Desenhos técnicos e moldes 1:1 dos dois tabuleiros (superior e inferior) em [`revisao/gabaritos/`](../revisao/gabaritos/). Histórico descartado (`saida_v1.scad`, `coletor_v1.scad`) arquivado em `SCAD/arquivo/`.

> **Atenção:** o diâmetro do cesto (`R_cesto = 117 mm` → discos `Ø 230 mm`) ainda é nominal. Conferir o diâmetro interno real do cesto a `180 mm` de altura em [`docs/medicoes-reais.md`](medicoes-reais.md) **antes de cortar o perímetro externo do MDF**.

---

## 1. Conceito funcional (modelo TT-Robot)

- **Dois discos em MDF 6 mm:** tabuleiro inferior **inteiro** fixo embaixo (piso da bola, `z = -6..0 mm`) + disco giratório em cima na meia altura da bola (`z = 17,0..23,0 mm`), com **2 cavidades opostas (180°)** cuja face em espiral logarítmica (30°) faz empurrão positivo da bola para o furo de saída Ø 50.
- **Cadência:** 2 bolas por volta (`cadência = 2 × rpm` → 20–90 bolas/min = 10–45 rpm). A 45 rpm o empurrão leva ~0,17 s dentro da janela de 0,67 s (trecho curto para maximizar a janela livre da mira).
- **Duas peças fixas acima do disco:**
  - **Lâmina de saída** (logo após o furo, `z_l0 = 24,5 mm`): desvia para o centro as bolas que estão *em cima* do disco, impedindo entalamento na parte superior do furo.
  - **Defletor de alimentação** (lado oposto, 180°, opcional nos testes): leva bolas soltas sobre a cúpula para a faixa da cavidade.
- **Sentido de giro assumido:** **anti-horário visto de cima** (`+ângulo`). Se o motor girar ao contrário, espelhar cavidades, estrias, lâmina e defletor.

## 2. Material — Kit c/ 2 tabuleiros MDF 6 mm × 25 cm (DEC-029 / DEC-044 / DEC-046)

- **Tabuleiro inferior fixo (1º tabuleiro — INTEIRO, só furos redondos!):**
  - Recortado externamente de `Ø 250` para `Ø 230 mm` (sem abrir anel interno com tico-tico!), mantendo rigidez máxima e vedando o piso das bolas acima do caixão morto.
  - Furos redondos segundo o molde 1:1 [`revisao/gabaritos/disco_inferior_mdf6mm_molde_1_1.pdf`](../revisao/gabaritos/disco_inferior_mdf6mm_molde_1_1.pdf): `1 × Ø 28 mm` central (passagem da flange `Ø 22`), `4 × Ø 24 mm` em `r = 52 mm` (`45°/135°/225°/315°`, passagem da base dos `608ZZ`), `4 × M3` escareados em `r = 31 mm` (`0°/90°/180°/270°`, adaptador do motor), `8 × M3` (`±18 mm` tangenciais dos mancais `608ZZ`) e `4 × M3` escareados em `r = 104 mm` (suportes de parede).
- **Disco giratório superior (2º tabuleiro — versão mista MDF 6 mm + cúpula PETG):**
  - **MDF 6 mm (`Ø 230 mm`):** recorte 2D das 2 cavidades em espiral (serra copo Ø 44 mm em `r = 95` + tico-tico + lima usando [`revisao/gabaritos/disco_superior_mdf6mm_molde_1_1.pdf`](../revisao/gabaritos/disco_superior_mdf6mm_molde_1_1.pdf), ou laser via `.dxf`/`.svg`). Ponta da cunha com ~3 mm de largura, endurecida com cola branca ou cianoacrilato.
  - **PETG (A1 — única peça do arquivo `10`):** **cúpula raiada `cupula_imp`** (`r ≤ 70`, altura 9 mm + mini-cone central `+2,5 mm`, borda `1,2 mm`, platô `r 26`, 12 estrias curvas a 20° começando em `r = 26` deslocadas `+15°`, base plana `z = 0` e **zero suporte**) por cima + **`cubo_imp`** (`11_pedestal_v1.scad`) por baixo, unidos em sanduíche por **3 × `M3 × 20–22 mm` escareados** (`r = 20 mm`, `30° / 150° / 270°`) com porcas M3 capturadas no cubo.
- **Acabamento obrigatório no MDF:** conferir planicidade antes de cortar e **selar todas as faces, bordas e furos** com seladora/verniz antes da montagem.

## 3. Altura da saída (`H = 155 mm`), Caixão Morto e Apoio em 4× `608ZZ` (DEC-034 / DEC-046)

- **Cota de referência (`z = 0` = face superior do tabuleiro inferior):**
  - **`H = 155 mm`** até o fundo interno do cesto → **centro do furo de saída Ø 50 em `z = +25 mm` (`180 mm` do fundo)** → libera inclinação `-30°` no Modo Mesa e cria um **caixão morto de `149 mm` totalmente aberto** abaixo do tabuleiro inferior (`z = -155..-6 mm`) para o motor, encoder Hall, chicotes e painel frontal (`XT60 + 2×RJ45`).
  - Capacidade útil restante acima do disco num cesto de 50 cm: ~32 cm → **~210 bolas**.
- **4 suportes curvos de parede (`suporte_parede_imp`, `45°/135°/225°/315°`, zero suporte):**
  - Fixados na parede interna do cesto (`2 × M4` com arruela larga ou rebites `4 mm` cada, `z = -56..-6 mm`), com prateleira `25 mm` + inserto M3 em `r = 104 mm` para prender o tabuleiro inferior por cima e rasgos `5,2 × 2,6 mm` (**DEC-040**) para organizar a fiação no caixão morto. Eliminam furos no fundo do cesto.
- **4 mancais com rolamento `608ZZ` (`mancal_608_imp` + `bucha_608_imp`, `r = 52 mm`, zero suporte):**
  - Aparafusados sobre o tabuleiro inferior em `45°/135°/225°/315°` sobre os furos `Ø 24 mm`, com eixo em **`z_eixo = +4,5 mm`** usando **`M3 × 20–25` + porca capturada + bucha PETG (`Ø 7,9 × Ø 3,3`)** (evita colisão da cabeça M8 com o MDF `z = 0`).
  - **Pista de rolamento (`pista_imp`):** anel PETG (`r = 46..58 mm`, espessura `1,5 mm`) colado sob o disco superior → os 4 `608ZZ` sustentam **100% do peso (~820 g = ~205 g/rolamento)** com rodagem muito mais macia que o `683ZZ`.

## 4. Fixação excêntrica do `JGB37-520` e acoplamento com folga vertical (DEC-027 / DEC-046)

- **Adaptador excêntrico sob o tabuleiro inferior (`suporte_motor_imp`, `8 mm` placa + `10 mm` colar, zero suporte):**
  - Aparafusado na face inferior do MDF 6 mm (`4 × M3` concêntricos em `r = 31 mm`, `0°/90°/180°/270°` com insertos M3).
  - Absorve com precisão de impressão 3D a **excentricidade de `7,0 mm`** do eixo `Ø 6 mm` do `JGB37-520` e seus **`6 × M3` em `Ø 31 mm`** (`30°..330°` + alívio p/ os 3 rebites da caixa), centralizando o eixo exatamente em `(0, 0)` sem exigir furação excêntrica manual no MDF.
- **Acoplamento deslizante com a flange rígida real `6 mm` (`Ø 22`, `h = 12 mm`, furos M3 em `Ø 16 mm`):**
  - Monta-se a flange + **2 parafusos `M3 × 12 mm`** (de baixo para cima) no eixo do motor ainda na bancada; o conjunto sobe pelo furo central `Ø 28 mm` do tabuleiro inferior (`Ø 22 < Ø 28`).
  - **Cubo do disco (`cubo_imp`, `z = 8..17 mm`):** folga vertical de **`2,0 mm`** acima da flange (`z = 6 mm`), `2 × Ø 3,6 mm` deslizantes (com alívio inferior caso use porca trava), alívio central `Ø 8 mm` p/ ponta do eixo (`z = 7 mm`) e 3 nichos sextavados de porca M3 em `30°/150°/270°` (`r = 20 mm`).
  - **Zero carga axial ou radial no redutor** e saque vertical rápido do disco superior para limpeza. Todas as 15 peças do arquivo `11` cabem numa única bandeja da A1 (`bandeja_imp`: `223 × 212 mm`).

## 5. Lâmina de saída e defletor de alimentação (DEC-026)

### Lâmina de saída (`SCAD/lamina_v1.scad`)
- Espiral logarítmica com ângulo constante `alfa` (testar **30°, 40° padrão e 50°**), começando na parede em `14°` (borda do furo ~12,3°) até a ponta interna em `r = 78 mm`.
- PETG `4 mm`, `z = 24..52 mm` (`1,5 mm` acima do disco superior), reforço superior +3 mm para trás com chanfro de 45° (imprime em pé sem suporte).
- Fixada por aba curva na parede (`13°..38°`, `z = 24..78`, 3 furos M3 + mão-francesa).
- **Importante:** a `moldura_dentro()` do suporte U **não cabe** abaixo de `z ≈ 24` por causa dos discos. Para evitar flexão da parede fina de PP sob o peso da cabeça (~1,2–1,4 kg no Modo Mesa), na Etapa B/D prever reforço externo maior no `u_cesto` ou contra-chapa interna restrita às zonas livres (acima de `z = 55` e abaixo de `z = −5`).

### Defletor de alimentação (`SCAD/defletor_v1.scad`) — opcional
- Espiral invertida (empurra para fora), `beta = 35°`, `r = 35..70 mm` (nunca passar de ~72 mm para não tocar a bola na cavidade em `r ≥ 76`), centrada em `180°`, folga `1,5 mm` sobre a cúpula/estrias (`z_topo = 58 mm`).
- Preso por haste `Ø 10` (inserto M3 no topo) + braço em `z = 72–80` (acima da 1ª camada de bolas) + aba curva na parede (`180° ± 12°`, `z = 62–100`, 3 furos M3). Imprime em 2 peças sem suporte; permite girar para ajuste fino.

## 6. Medidas de rascunho e ferragens do alimentador

- **Cesto assumido:** `R_cesto = 117 mm` (`Ø 234 mm` interno — **conferir conicidade e diâmetro real**); discos `R = 115 mm` (folga 2 mm).
- **Cavidade:** largura 44 mm, fundo `R 22` centrado em `r = 95`, bola inicial em `r = 97`, recuo ~45°, termina em `r ≈ 133` dentro do furo Ø 50.
- **Ferragens:** 2 pratos MDF 25 cm × 5–6 mm; flange 6 mm; 4 × `683ZZ`; 4 × `M3 × 20` + porcas (eixos dos rolamentos); 2 × `M3 × 20` (pinos do acoplamento); 3 × M3 (sanduíche cúpula/MDF/cubo); 4 × M3 escareados (anel nos pedestais); 8 × M3 + arruelas largas (pés); parafusos M3 do motor no copo; 3 × M3 + porcas (lâmina); 3 × M3 + porcas + 1 × M3 (defletor); 13+ insertos M3.

## 7. Pendências da Fase 2 (Etapa D + retorno de viagem)

- [ ] Atualizar `disco_v1.scad` para versão MDF 5 mm (gabarito de corte, cúpula separada com furos, ponta 3 mm).
- [ ] Atualizar `pedestal_v1.scad` para `H = 155 mm` (incluindo reforço de rigidez das colunas altas e torre do motor).
- [ ] Conferir medidas reais do cesto (diâmetro em 3 alturas para checar conicidade), motorredutor e flange em [`docs/medicoes-reais.md`](medicoes-reais.md).
- [ ] Testes físicos: setor de 90° girado à mão com bolas, 1 pedestal de conferência, 3 lâminas (30°/40°/50°) com cesto cheio, teste com/sem defletor e teste de reversão.
