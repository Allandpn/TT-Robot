# Alimentador e Disco Dosador — Fase 2

Versão 1.2 — 04/12/2026 · Consolida o projeto do disco dosador atualizado para **Kit c/ 2 tabuleiros MDF 6 mm × 25 cm** (**DEC-029 / DEC-044**) e altura **`H = 155 mm`** (**DEC-034**, centro do furo de saída a `180 mm` do fundo do cesto para suportar o Modo Mesa sobre o tampo).

Arquivos em revisão (`revisao/`): [`10_disco_v1.scad`](../revisao/10_disco_v1.scad), [`11_pedestal_v1.scad`](../revisao/11_pedestal_v1.scad), [`12_lamina_v1.scad`](../revisao/12_lamina_v1.scad) e [`13_defletor_v1.scad`](../revisao/13_defletor_v1.scad). Desenho técnico e molde 1:1 do disco superior em [`revisao/gabaritos/`](../revisao/gabaritos/). Histórico descartado (`saida_v1.scad`, `coletor_v1.scad`) arquivado em `SCAD/arquivo/`.

> **Atenção:** o diâmetro do cesto (`R_cesto = 117 mm` → disco `Ø 230 mm`) ainda é nominal. Conferir o diâmetro interno real do cesto a `180 mm` de altura em [`docs/medicoes-reais.md`](medicoes-reais.md) **antes de cortar o MDF**.

---

## 1. Conceito funcional (modelo TT-Robot)

- **Dois discos finos (MDF 6 mm):** anel de base fixa embaixo (piso da bola, `z = -6..0 mm`) + disco giratório em cima na meia altura da bola (`z = 17,0..23,0 mm`), com **2 cavidades opostas (180°)** cuja face em espiral logarítmica (30°) faz empurrão positivo da bola para o furo de saída Ø 50.
- **Cadência:** 2 bolas por volta (`cadência = 2 × rpm` → 20–90 bolas/min = 10–45 rpm). A 45 rpm o empurrão leva ~0,17 s dentro da janela de 0,67 s (trecho curto para maximizar a janela livre da mira).
- **Duas peças fixas acima do disco:**
  - **Lâmina de saída** (logo após o furo, `z_l0 = 24,5 mm`): desvia para o centro as bolas que estão *em cima* do disco, impedindo entalamento na parte superior do furo.
  - **Defletor de alimentação** (lado oposto, 180°, opcional nos testes): leva bolas soltas sobre a cúpula para a faixa da cavidade.
- **Sentido de giro assumido:** **anti-horário visto de cima** (`+ângulo`). Se o motor girar ao contrário, espelhar cavidades, estrias, lâmina e defletor.

## 2. Material — Kit c/ 2 tabuleiros MDF 6 mm × 25 cm (DEC-029 / DEC-044)

- **Base fixa (1º tabuleiro cortado em 2 peças):**
  - **Anel de piso (`r 65–115 mm`):** faixa de 5 cm onde a bola rola (centro da bola entre `r 95` e `115`; fundo da cavidade começa em `r 73`). O corte de 2–3 mm não deixa bola passar e o disco superior tampa o centro.
  - **Círculo interno (`Ø ~127–130 mm`):** fixado no fundo do cesto como base do copo do motorredutor.
- **Disco giratório (2º tabuleiro — versão mista MDF 6 mm + cúpula PETG):**
  - **MDF 6 mm (`Ø 230 mm` recortado do tabuleiro de `Ø 250 mm`):** recorte 2D das 2 cavidades em espiral (serra copo Ø 44 mm em `r = 95` + tico-tico + lima usando o **molde em papel 1:1** em [`revisao/gabaritos/disco_superior_mdf6mm_molde_1_1.pdf`](../revisao/gabaritos/disco_superior_mdf6mm_molde_1_1.pdf), ou corte a laser via `.dxf`/`.svg`). Ponta da cunha com ~3 mm de largura, endurecida com cola branca ou cianoacrilato.
  - **PETG (A1 — única peça do arquivo `10`):** **cúpula raiada `cupula_imp`** (`r ≤ 70`, altura 9 mm + mini-cone central anti-estagnação `+2,5 mm`, borda `1,2 mm`, platô `r 26`, 12 estrias curvas a 20° de `3 × 2,5 mm` começando em `r = 26` deslocadas `+15°`, base 100% plana em `z = 0` e **zero suporte**) por cima + **cubo** (`11_pedestal_v1.scad`) por baixo, unidos em sanduíche por **3 × `M3 × 20–22 mm` escareados** (`r = 20 mm`, `30° / 150° / 270°`) atravessando o MDF 6 mm.
- **Acabamento obrigatório no MDF:** conferir planicidade antes de cortar e **selar todas as faces e bordas cortadas** com seladora/verniz antes da montagem.

## 3. Altura da saída (`H = 155 mm`) e 4 pedestais com `683ZZ` (DEC-028 / DEC-034)

- **Nova cota de referência (`z = 0` = face superior do anel de piso):**
  - **`H = 155 mm`** (antes 90 mm) entre a face superior do anel e o fundo interno do cesto → **centro do furo de saída Ø 50 em `z = +25 mm`**, ou seja, a **`180 mm` acima do fundo do cesto**.
  - Garante folga completa da cabeça inclinada a −30° e do painel frontal (`XT60 + 2×RJ45`) com o cesto apoiado direto no tampo da mesa.
  - Capacidade útil restante acima do disco num cesto de 50 cm: ~32 cm → **~210 bolas**.
- **4 pedestais impressos em PETG a `45°, 135°, 225°, 315°`** (furo de saída em `0°`):
  - Pé no fundo do cesto (`r 66–92`, 2 insertos M3, parafusado por baixo atravessando o PP com arruela larga) → coluna (`r 66–76`) → prateleira sob a borda interna do anel (`r 66–80`, inserto M3, parafuso escareado por cima) → braço interno → garfo em **`r ≈ 57 mm`** com 1 rolamento **`683ZZ`** (eixo radial M3 + porca, `z_eixo = 12,0 mm` para MDF 6 mm).
  - *Nota para `H = 155 mm`:* como as colunas ficaram 65 mm mais altas, na Etapa D avaliar travamento cruzado/nervura ou anel intermediário ligando os 4 pedestais para garantir rigidez lateral.
- **Pista de rolamento:** anel de PETG (`r 51–63`, espessura `1,5 mm`) colado sob o disco de MDF → os `683ZZ` rolam no PETG (não marcam o MDF) e sustentam o peso das bolas (~300 g ≈ 75 g/rolamento) fora do redutor do motor.

## 4. Acoplamento com folga vertical e fixação do motor (DEC-027)

- **Motorredutor `JGB37-520` 12 V / 60 rpm com encoder Hall:** preso **pela face do redutor** (furos M3) em um copo/torre impresso apoiado no círculo interno do fundo, eixo 6 mm para cima.
- **Acoplamento deslizante:** flange rígida de alumínio 6 mm (já comprada) no eixo do motor + **2 parafusos `M3 × 20`** montados de baixo para cima em 2 furos opostos da flange (sobrando ~14 mm).
- **Cubo do disco (PETG):** `Ø 30` (aba `Ø 50`, 3 furos M3 em sanduíche com a cúpula) com **2 furos `Ø 3,6 mm`** onde os pinos deslizam verticalmente (folga 2 mm abaixo, 12 mm acima).
  - Permite sacar o disco levantando (limpeza/destravamento) e transmite torque em metal sem gastar PETG nas reversões.
  - **Ponto a observar nos testes (Fase 2):** verificar se em travamento ou reversão brusca a cunha gera força axial para cima que levante o disco em direção à lâmina (folga de apenas `1,5 mm`). Se ocorrer, adicionar um limitador axial removível no centro.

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
