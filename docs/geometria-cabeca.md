# Geometria da Cabeça — Item 1.3

Versão 1.5 — 02/12/2026 · Base paramétrica para o OpenSCAD (`SCAD/`). Atualiza v1.4 com `camara_beta` (chanfro duplo 45°), revisão do flange para Ø 71, verificação de altura no modo mesa (`H = 155 mm` / saída 180 mm) e furo de segurança opcional na cunha.

> Todas as medidas de componentes comprados são parâmetros no OpenSCAD e devem ser conferidas na chegada usando [`docs/medicoes-reais.md`](medicoes-reais.md).

---

## 1. Parâmetros de entrada

| Item | Valor nominal (conferir no recebimento) | Origem |
|---|---|---|
| Bola | Ø 40,0 mm (40+ ≈ 40,0–40,6 mm) | ITTF |
| Roda `Kyosho 36237-42B` | Ø 64 × 26 mm, espuma Shore 42, sextavado 12 mm | Anúncio (medir) |
| Motor `A2212 1000KV` | Ø 27,5 × 30 mm, cruzeta M3 em 16/19 mm | Anúncio (medir) |
| Tubo guia | DI 42 mm ("folga solta", referência Rhea) | Item 1.2 |
| Encaixe padrão | Trilhos em U com cunha 1:20 (+ furo opcional de segurança no topo) no cesto e na ponta do cano; placa fixa com funil 47,5 → 42 | DEC-012 / DEC-023 / DEC-032 |
| Mira B | 2 × `DS3218 PRO` (6,5 V) + 4 × `608ZZ` (8 × 22 × 7) + 4 × `683ZZ` (3 × 7 × 3) nas bielas | DEC-010 / DEC-016 / DEC-019 |
| Altura da cabeça | Modo chão: fixa ~20 cm acima do tampo · Modo mesa: ~18 cm acima do tampo (`H = 155 mm`) | DEC-012 / DEC-034 |
| Faixa da mira | Inclinação física **−30° (baixo) a +25° (cima)** · Giro **±25°** (testado até ±30°; firmware limita combinado a 30°) | DEC-012 |
| Velocidade alvo | 2–15 m/s (~4.480 rpm na roda a 15 m/s) | Plano Macro |

*(Atenção à convenção de sinal no OpenSCAD: em `camara_v1.scad` / `mira_b.scad`, `tilt > 0` aponta **para baixo** e `tilt < 0` aponta **para cima**.)*

## 2. Rodas e regulagem radial

- **Arranjo a 120° simétrico (DEC-047):** originalmente em `90° / 210° / 330°`, o conjunto interno foi girado em `ang_sim = -atan2(24, 52,25) ≈ -24,67°` → rodas em **`65,33°`, `185,33°` e `305,33°`** para que os 3 vértices da capa triangular (deslocados pelos motores "em catavento") fiquem exatamente em **`90°` (topo), `210°` e `330°`**, com a base inferior 100% horizontal (`270°`) e `+16,5 mm` extras de folga sobre a mesa no Modo Mesa. A decomposição vetorial de efeito 360° no firmware projeta o spin desejado sobre `roda_ang = [65,33°, 185,33°, 305,33°]`.
- **Distância eixo da bola → eixo da roda:** `R = 20 + 32 − δ` (`diâmetro de aperto = 40 − 2δ`).
  - **Nominal inicial:** `δ = 1,25 mm` → aperto **Ø 37,5 mm** → **`R = 50,75 mm`** (calibrado pelo paper do AIMY, que testou Ø 35,3–38,6 mm e observou maior dispersão no mais apertado).
  - **Faixa de teste (gabaritos impressos):** `δ = 0,75 / 1,25 / 1,75 / 2,25 mm` (aperto Ø 38,5 / 37,5 / 36,5 / 35,5 mm).
  - A bola entra em contato com a espuma ~11 mm antes do plano das rodas (para `δ = 1,25 mm`).
- **Motores "em catavento":** cada motor do mesmo lado da respectiva roda → torques de reação se anulam em rotação igual. Envelope das rodas ≈ Ø 165–170 mm; com capa ≈ Ø 198 × 207 mm.
- **Regulagem radial:** cada motor vai numa **placa separada** (`34 × 42 × 7 mm`) deslizando num trilho da aba (`curso = ±3 mm` → `R = 47,75..53,75 mm`), presa por 2 parafusos **M3** em rasgos + 1 parafuso **M3** de ajuste no batente (1 volta = 0,5 mm). Tudo com **insertos M3** (`Ø 4,6 × 5,7` → furo `Ø 4,0 × 6,7 mm`).

## 3. Câmara de transferência e distância pivô–rodas (`L = 125 mm`)

- **Pivô no centro da bola dentro da câmara:** tudo antes é fixo (placa nos trilhos + funil + nariz), tudo depois gira (tubo móvel + corpo + rodas + motores + ESCs).
- **Regra da bolha e `L = 125 mm`:** base do corpo fica a ~84 mm do pivô (tubo móvel com ~75 mm de comprimento). Simulações com `L = 105–115 mm` colidiram a capa da frente com os servos nos extremos; `L = 120` ganhou só ~4% de torque → mantido `L = 125 mm`.
- **Câmara beta (`SCAD/camara_beta.scad` — DEC-025):**
  - Substitui as calotas esféricas da `camara_v1` por **chanfro duplo de 45°**, reduzindo o vão no piso do canal de **16,5 para 13,9 mm** (`c_nariz = 4,9`, `c_tubo = 9,0`).
  - Lábio do nariz arredondado (`R 0,5`); tubo móvel imprimível sem suporte (faixa plana frontal `1,5 mm` + chanfro de 45° sob o flange).
  - Validado sem colisão em 58 poses até **35°** combinado (nariz × tubo só toca em ~37–40°).
  - **Ponto de atenção (inclinação para cima):** simulação 2D mostra rampa efetiva no degrau do piso de ~49° a +25°, ~55° a +30° e trava em ~70°. Primeiro teste físico será feito com `nariz_beta` + `tubo_beta` e calços de ângulo fixo; planos B guardados: lingueta flexível ou pivô deslocado (`SCAD/arquivo/camara_piso.scad`).
- **Revisão pendente no flange do tubo (DEC-024):** afastar os 3 furos M3 de `r = 29` para `r ≈ 30,5` e ampliar `flange_r` de `33` (Ø 66) para `35,5` (Ø 71) para que o poço Ø 6,2 não morda a parede externa do tubo (`r = 27`). Reajustar ressaltos do corpo e retestar colisão na mira.

## 4. Mira B, mancais e carga de inclinação

- **Mancais (`608ZZ`):**
  - **Giro em cima (ponte da placa fixa):** 2 × `608ZZ` afastados (`y = 50–76`, 19 mm entre centros), garfo pendurado em parafuso **`M8 × 40`** (porca presa no cubo do garfo).
  - **Inclinação (braços do garfo):** 1 × `608ZZ` de cada lado; eixos = 2 × **`M8 × 25`** (porcas presas nas orelhas).
- **Acionamento Mira B (`SCAD/mira_b.scad`, estilo AIMY — DEC-016):**
  - Servos fora dos eixos, ligados por **bielas impressas com 2 × `683ZZ` cada** (paralelogramo 1:1, `alav = 25 mm`, folga zero na ligação).
  - **Giro:** servo fixo ao lado da ponte (eixo vertical para baixo); biela curta (~28 mm) ligada a um pino **na barra do garfo, `25 mm` para `+x`** (corrigiu colisão da alavanca frontal com o tubo acima de 17°).
  - **Inclinação:** servo preso no garfo sob a câmara; alavanca na cabeça sextavada do M8 (`+x`) apontando para cima + 25° para frente (`phi_i = 25°`); biela ~66 mm.
  - **Batentes de TPU:** giro livre até ±30° (encosta ~±32,5°); inclinação livre de −25° a +30° (encosta −28° / +33°).
  - **Sem pré-inclinação trocável:** zero acertado no estriado 25T do servo + offset no firmware.
- **Torque e massa (confirmar por volume CAD na Etapa B):**
  - Estimativa anterior da parte móvel na inclinação: ~0,8 kg com CG a ~11,5 cm → ~9 kgf·cm contra ≥ 20 kgf·cm do `DS3218 PRO` a 6,5 V (margem > 2×). Troca canto a canto ~0,4–0,45 s (cabe na janela de 0,67 s a 90/min). Se o servo aquecer/tremer na Fase 3: adicionar mola de compensação.
  - Conjunto completo pendurado no suporte em U (incluindo garfo, colar ~216 g, 2 servos, rolamentos, ferragens e placa fixa): estimativa ~1,2–1,4 kg → justifica o furo opcional de segurança no topo da cunha (**DEC-032**).

## 5. Capas, passagem de cabos e folgas no Modo Mesa

- **Capa frontal:** triângulo de lados retos com pontas arredondadas (`R = 48 mm`, borda frontal `R 10`, parede `2,4 mm`, folga `1 mm`, ~198 × 207 mm, cabe inteira na A1), 6 parafusos M3 escareados nos insertos do topo das abas, fendas de ventilação na frente dos motores, traseira aberta.
  - **Disco frontal (`Ø 84 mm`):** boca de saída `Ø 46 mm` com aro + anel `WS2812B` de 24 LEDs (`Ø 72 / 54 mm`) em berço traseiro + difusor translúcido 6–8 mm à frente dos LEDs. *(Detalhamento + espaço do capacitor 1000 µF pendentes na Etapa B.)*
- **Capa traseira (colar `SCAD/mira_b125r.scad`):** colar redondo preso no garfo por 4 braços com insertos M3 (gira no giro, não inclina), `r = 104 mm`, parede `1,8 mm` (~212 × 208 × 113 mm, ~216 g), **tampa fixa rente** no furo superior (`fresta 0,8 mm`, ~23–26 g) e **traseira aberta** virada para o cesto. *(Falta abrir os 4 furos escareados no colar ao regenerar o STL.)*
- **Passagem do feixe de cabos (`Ø ~10 mm`):** entra por baixo do suporte U → cruza o giro sob a câmara perto do eixo (laço 1) → sobe pelo braço `−x` do garfo → cruza a inclinação perto do eixo (laço 2) → segue sob o tubo móvel → furo `Ø 11 mm` na base do corpo (270°).
- **Eletrônica na cabeça (a modelar na Etapa B):**
  - 3 ESCs `LittleBee 30A-S` na traseira do corpo (no fluxo de ar).
  - Buck `XL4015` (51 × 26 mm): testar primeiro na **placa fixa**; fallback na traseira do corpo (**DEC-031**).
  - Sensor IR de chegada: par 5 mm atravessando o tubo guia do corpo (`z = −30 mm`), com proteção contra luz ambiente/LED.
- **Folgas verificadas nos extremos (OpenSCAD, `L = 125`, colar `r = 104`, erro ~0,5 mm):**
  - Pares mais justos: `capa × colar` = 1,4 mm (`+30°` embaixo) / 2,8 mm (`−25°` em cima); `colar × servo giro` = 1,4 mm (`±30°`); `colar × tampa` = 1,8 mm; `colar × placa/U` = 2,0 mm; `cabeça × garfo` = 2,0 mm; `mesa servo inclinação × U` = 2,0 mm; `cabeça × servo inclinação` = 3,6 mm. Conferir nas peças impressas (se necessário, abrir +1 mm em `folga_m`).
- **Folga vertical no Modo Mesa (cálculo exato em 02/12/2026):**
  - Colar desce até **−105,8 mm** abaixo do eixo do furo.
  - Cabeça a `0°` = **−100,8 mm**; `+15°` = **−141,3 mm**; `+25°` = **−163,2 mm**; `+30°` = **−172,3 mm** (~−168 mm com borda R 10).
  - Com saída em **`180 mm`** acima do fundo do cesto (`H = 155 mm` — **DEC-034**), toda a faixa de inclinação opera livre sobre o tampo da mesa.

## 6. Referências de projeto validadas

- **AIMY (Max Planck, ICRA 2023, BSD-3):** 3 rodas a 120°, aperto ótimo em Ø 35,3–38,6 mm (usado Ø 36,0), módulos de motor em placas com rasgos, pivô no eixo da bola, servo de giro fora do eixo com haste/rótulas, rampa das rodas ≥ 0,5 s, espera ~3 s após religar, curvas por motor sem leitura de rpm (15,4 m/s, 192 r/s, σ = 0,7–2,3 cm).
- **Rhea (TCC Tartu 2024, CC BY-NC-ND — só estudo):** 3 BLDC a 120°, tubo da bola 42 mm, roda mais firme (Shore A 22) mais precisa que macia (Shore A 5), proteção obrigatória das rodas, atenção à bola rolando para trás em inclinação positiva.
- **TT-Robot by CBTM:** corpo com 3 abas oblongas, rodas de espuma, suporte U + conector abaixo + adaptador `U → PVC 50`, braçadeira dupla na mesa, cabeça fixa a ~20 cm do tampo.
