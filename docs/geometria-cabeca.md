# Geometria da Cabeça — Item 1.3

Versão 1.6 — 28/12/2026 · Consolidado com medições reais (`PEND-01` encerrada em [`docs/medicoes-reais.md`](medicoes-reais.md)), **DEC-047** (simetria 90°), **DEC-048** (Mira B v3.2, batentes 100% PETG e convenção `-26°` cima / `+33°` baixo) e **DEC-052** (`H = 231,3 mm` / saída `256 mm`).

---

## 1. Parâmetros de entrada (medidos em `PEND-01` ✅)

| Item | Valor real consolidado no CAD | Origem |
|---|---|---|
| Bola | Ø 40,0 mm (40+ ≈ 40,0–40,6 mm) | ITTF |
| Roda `Kyosho 36237-42B` | **`Ø 64,5 × 26,0 mm`** (3 rodas pareadas: `64,3 / 64,5 / 64,6`), espuma Shore 42, Opção B (`hex 12 mm`, furo `Ø 5,2 mm`) | `medicoes-reais.md` (24/12) |
| Motor `A2212 1000KV` | **`Ø 27,6 × 27,6 mm`**, mini-rasgo M3 `16..19 mm` (**parafusos `M3 × 6 mm`** p/ não tocar bobina!) | `medicoes-reais.md` (24/12) |
| Tubo guia | DI 42 mm ("folga solta", referência Rhea) | Item 1.2 |
| Encaixe padrão | Trilhos em U com cunha 1:20 (+ trava M3 no topo) no cesto e na ponta do cano; placa fixa com funil 47,5 → 42 | DEC-012 / DEC-032 / DEC-045 |
| Mira B (v3.2) | 2 × `DS3218 PRO` (`6,50 V`, braço `25T` **`alav = 20,0 mm`**) + 4 × `608ZZ` + 4 × `683ZZ` + batentes **100% PETG** | DEC-019 / DEC-048 |
| Altura da cabeça | Modo chão: fixa ~20 cm acima do tampo · Modo mesa: saída a **`256 mm`** acima do fundo (`H = 231,3 mm`) | DEC-052 |
| Faixa da mira (**DEC-048**) | **Inclinação:** batentes PETG **`-26,0°` (cima)** a **`+33,0°` (baixo)** (faixa firmware `-24°..+30°`) · **Giro:** batentes PETG **`±32,5°`** (faixa firmware `±28°..±30°`; combinado `≤ 30°`) | DEC-048 |
| Velocidade alvo | 2–15 m/s (~4.480 rpm na roda a 15 m/s) | Plano Macro |

*(Convenção unificada OpenSCAD + Firmware (**DEC-048**): `tilt < 0` aponta **para CIMA** até `-26°` e `tilt > 0` aponta **para BAIXO** até `+33°`.)*

## 2. Rodas e regulagem radial

- **Arranjo a 120° simétrico (DEC-047):** originalmente em `90° / 210° / 330°`, o conjunto interno foi girado em `ang_sim = -atan2(24, 52,25) ≈ -24,67°` → rodas em **`65,33°`, `185,33°` e `305,33°`** para que os 3 vértices da capa triangular (deslocados pelos motores "em catavento") fiquem exatamente em **`90°` (topo), `210°` e `330°`**, com a base inferior 100% horizontal (`270°`) e `+16,5 mm` extras de folga sobre a mesa no Modo Mesa. A decomposição vetorial de efeito 360° no firmware projeta o spin desejado sobre `roda_ang = [65,33°, 185,33°, 305,33°]`.
- **Distância eixo da bola → eixo da roda:** `R = 20 + 32,25 − δ` (`diâmetro de aperto = 40 − 2δ`).
  - **Nominal inicial:** `δ = 1,25 mm` → aperto **Ø 37,5 mm** → **`R = 50,75 mm`** (calibrado pelo paper do AIMY, que testou Ø 35,3–38,6 mm e observou maior dispersão no mais apertado).
  - **Regulagem direta nas placas:** curso radial `±3 mm` (`R = 47,75..53,75 mm`), dispensando os gabaritos avulsos.
  - A bola entra em contato com a espuma ~11 mm antes do plano das rodas (para `δ = 1,25 mm`).
- **Motores "em catavento":** cada motor do mesmo lado da respectiva roda → torques de reação se anulam em rotação igual. Envelope das rodas ≈ Ø 165–170 mm; com capa ≈ `207,6 × 193,6 mm`.
- **Regulagem radial:** cada motor vai numa **placa separada** (`34 × 42 × 7 mm`) deslizando num trilho da aba (`curso = ±3 mm`), presa por 2 parafusos **M3** em rasgos + 1 parafuso **M3** de ajuste no batente (1 volta = 0,5 mm). Tudo com **insertos M3** (`Ø 4,6 × 5,7` → furo `Ø 4,0 × 6,7 mm`).

## 3. Câmara de transferência e distância pivô–rodas (`L = 125 mm`)

- **Pivô no centro da bola dentro da câmara:** tudo antes é fixo (placa nos trilhos + funil + nariz), tudo depois gira (tubo móvel + corpo + rodas + motores + ESCs).
- **Regra da bolha e `L = 125 mm`:** base do corpo fica a ~84 mm do pivô (tubo móvel com ~75 mm de comprimento). Simulações com `L = 105–115 mm` colidiram a capa da frente com os servos nos extremos; `L = 120` ganhou só ~4% de torque → mantido `L = 125 mm`.
- **Câmara beta (`SCAD/02_camara_beta.scad` / `SCAD/06_mira_b.scad` — DEC-024/025):**
  - Substitui as calotas esféricas da `camara_v1` por **chanfro duplo de 45°**, reduzindo o vão no piso do canal de **16,5 para 13,9 mm** (`c_nariz = 4,9`, `c_tubo = 9,0`).
  - Lábio do nariz arredondado (`R 0,5`); tubo móvel com flange `Ø 71 mm` (`flange_r = 35,5`, furos em `r = 30,5` — **DEC-024** já aplicado em `06_mira_b.scad`).
  - Validado sem colisão em 58 poses até **35°** combinado (nariz × tubo só toca em ~37–40°).
  - **Ponto de atenção (inclinação para cima `-24°..-26°`):** validar passagem física da bola (planos B guardados: lingueta flexível ou pivô deslocado `SCAD/arquivo/camara_piso.scad`).

## 4. Mira B v3.2, mancais e carga de inclinação (**DEC-048**)

- **Mancais (`608ZZ`):**
  - **Giro em cima (ponte da placa fixa):** 2 × `608ZZ` afastados (`y = 50–76`, 19 mm entre centros), garfo pendurado em parafuso **`M8 × 40`** (porca presa no cubo do garfo) + buchas de anel interno (`b_buchas_imp`).
  - **Inclinação (braços do garfo):** 1 × `608ZZ` de cada lado; eixos = 2 × **`M8 × 30`** (pivôs puros sem torque na rosca — `alavanca_incl` aparafusada com `2× M3 × 16` na orelha `+x`).
- **Acionamento Mira B (`SCAD/06_mira_b.scad` v3.2 — DEC-016 / DEC-041 / DEC-048):**
  - Servos fora dos eixos, ligados por **bielas impressas com 2 × `683ZZ` cada** (paralelogramo 1:1, **`alav = 20,0 mm`** medido no braço 25T real, $\mu \ge 60°$, folga zero).
  - **Batentes 100% PETG integrados (zero cola, zero TPU):** giro travado por sulco em arco curvo no garfo + pino vertical `M3 × 16` com bucha sob a ponte (`±32,5°`); inclinação travada por dedo integrado na orelha `−x` contra 2 faces planas chanfradas no garfo (**`-26,0°` cima** / **`+33,0°` baixo**).
  - **Zero mecânico:** acertado no estriado `25T` com os servos em `90°` **antes de acoplar as bielas** + offset fino no firmware.
- **Torque e massa:**
  - Parte móvel na inclinação: ~0,8 kg com CG a ~11,5 cm → ~9 kgf·cm contra ≥ 20 kgf·cm do `DS3218 PRO` a `6,50 V` (margem > 2×). Se o servo aquecer/tremer na Fase 3: adicionar mola de compensação.
  - Conjunto completo pendurado no suporte em U: ~1,2–1,4 kg → usar a trava `M3 × 12` no topo da cunha (**DEC-032**) e contra-chapas internas (`contra_chapas_imp`).

## 5. Capas, passagem de cabos e folgas no Modo Mesa (**DEC-037 / DEC-039 / DEC-042 / DEC-052**)

- **Capa frontal (`SCAD/05_capa_frontal_v2.scad` v2.4):** simétrica 90° (**DEC-047**), 100% Zero-Suporte, fixada por **6 M3 escareados pelo fundo** (`corpo_v4_imp`), **`disco_imp` v2.4** (3 M3 ocultos no canal LED, anel `WS2812B` `72,7/52,8 mm`, rasgo `266°..302°`, **`difusor_imp`** `1,6 mm` em PETG translúcido) e clipe interno para capacitor `1000 µF / 25 V` em `270°`.
- **Capa traseira (`SCAD/07_mira_b125r.scad` Híbrido B v2.1 — DEC-042):** colar recuado com moldura frontal usinada 45° (`Ø 218 mm`, 4 furos radiais escareados M3 — **DEC-038**), **`b_tampa_rente_imp`** contínua e cone turbina traseiro **`tampa_tras_imp`** (`11 mm`) sobre os 3 ESCs.
- **Eletrônica na cabeça (validada em CGAL = VAZIO):**
  - **3 ESCs `LittleBee 30A-S`** (`38 × 18 × 5,5 mm`) nos berços traseiros de `corpo_v4_imp` (`5,3°/125,3°/220,3°`) sob `tampa_tras_imp`.
  - **Buck `XL4015`** (`51,5 × 27,0 × 13,6 mm`) fixado horizontalmente no lado **`−x` da ponte fixa** (`DEC-037`), com 2 abraçadeiras **DEC-040** e acesso fácil ao trimpot pela tampa rente.
  - **Sensor IR de chegada:** par `5 mm` (`ir_d = 5,1 mm`) atravessando o tubo guia de `corpo_v4_imp` com blindagem óptica contra o anel LED.
- **Folgas nos extremos e Modo Mesa (`H = 231,3 mm` — DEC-052):**
  - Todos os testes CGAL em `04`, `05`, `06` e `07` retornaram `PASS_VAZIO` (folga mínima `≥ 1,4–2,0 mm`; movimentar manualmente giro e inclinação sem servos ligados antes da energização para conferir laços dos cabos).
  - Com a saída elevada para **`256 mm`** acima do fundo do cesto (`H = 231,3 mm` — **DEC-052**), toda a faixa de inclinação (`-26°..+33°`) opera com folga ampla sobre o tampo da mesa (`> 80 mm` livres mesmo a `+33°`).

## 6. Referências de projeto validadas

- **AIMY (Max Planck, ICRA 2023, BSD-3):** 3 rodas a 120°, aperto ótimo em Ø 35,3–38,6 mm (usado Ø 36,0), módulos de motor em placas com rasgos, pivô no eixo da bola, servo de giro fora do eixo com haste/rótulas, rampa das rodas ≥ 0,5 s, espera ~3 s após religar, curvas por motor sem leitura de rpm (15,4 m/s, 192 r/s, σ = 0,7–2,3 cm).
- **Rhea (TCC Tartu 2024, CC BY-NC-ND — só estudo):** 3 BLDC a 120°, tubo da bola 42 mm, roda mais firme (Shore A 22) mais precisa que macia (Shore A 5), proteção obrigatória das rodas, atenção à bola rolando para trás em inclinação positiva.
- **TT-Robot by CBTM:** corpo com 3 abas oblongas, rodas de espuma, suporte U + conector abaixo + adaptador `U → PVC 50`, braçadeira dupla na mesa, cabeça fixa a ~20 cm do tampo.
