# Elétrica, Diagrama de Blocos e Pinagem (v8.0)

Versão 8.0 — 02/12/2026 · Consolida `diagrama-de-blocos.md` (v7) e elimina contradições anteriores (servos padronizados em **6,5 V**, resistor do DIN em **330 Ω**, painel frontal na cota corrigida `34–74 mm` acima do fundo do cesto, uso de 2 canais livres do **`SN74AHCT125N`** nos 2 servos conforme **DEC-030**, e proposta inicial do mapa de GPIOs do ESP32 e pinagem do RJ45 de sinais).

---

## 1. Distribuição física dos módulos

| Módulo | Posição | Conteúdo |
|---|---|---|
| **Caixa elétrica** | Caixa termoplástica autoextinguível `25 × 19,6 × 10 cm` (interno `24 × 19 × 9 cm`), presa **baixa na traseira do cesto** por suportes curvos impressos, tampa voltada para fora | Tomada IEC C14 (interruptor = parada + fusível **T2A** 5×20 mm), fonte colmeia `12 V / 10 A` deitada, fusível lâmina `15 A` (barramento 12 V), buck `LM2596 nº 1` (5,0–5,1 V → ESP32/sensores), buck `LM2596 nº 2` (5,0–5,1 V → anel LED + `74AHCT125`), conversor de nível `SN74AHCT125N` (LED + 2 servos), `ESP32 DevKit 30P` em placa de expansão S/V/G, ponte H `BTS7960`, conectores de alavanca 4 vias. Frestas de ventilação embaixo/alto (ventoinha 40 mm condicional). |
| **Cesto (fundo falso)** | Espaço sob o disco dosador (`0..155 mm` acima do fundo; **DEC-034**) | Motorredutor `JGB37-520` (com encoder Hall 3,3 V), sensor IR de saída, cabos internos fixados por clipes longe do motor/disco, **painel frontal de conexão** (`XT60 fêmea + 2 × RJ45 keystone`: sinais e LED) entre `34 e 74 mm` acima do fundo. |
| **Cabeça** | Módulo destacável com 2 rabichos curtos (~0,5 m) + rabicho XT60 em fio silicone 16 AWG | 3 × ESC `LittleBee 30A-S` + 3 × brushless `A2212 1000KV`, buck `XL4015` regulado em **6,5 V / ~3,5 A** (posição validada na Etapa B: placa fixa ou traseira do corpo — **DEC-031**), 2 × servos `DS3218 PRO`, sensor IR de chegada, anel `WS2812B` 24 LEDs (`Ø 72/54`) + resistor `330 Ω` + capacitor `1000 µF`. |

- **Regra de isolamento:** **220 V existe apenas dentro da caixa elétrica** (bornes da fonte cobertos por tampa impressa isolante; carcaça da fonte ligada ao terra). Para o cesto passam apenas 12 V, 5 V (LED) e sinais, por furos alinhados abaixo do fundo falso com passa-fios impressos/borracha.
- **Fixação mecânica de cabos (DEC-040):** toda amarração e alívio de tração de cabos no projeto usa **abraçadeira de nylon (enforca-gato)** em alças integradas nos suportes impressos (`5,0 × 2,4 mm`).

## 2. Diagrama de blocos

```text
[Tomada 220 V] ── cabo de força C13 (≥ 3 × 0,75 mm²)
      │
[CAIXA ELÉTRICA — traseira baixa do cesto]
  IEC C14 (interruptor + fusível T2A) → Fonte colmeia 12 V / 10 A → Fusível lâmina 15 A → +12 V / GND
    +12 V ──┬→ LM2596 nº 1 (5,0 V) ────────→ ESP32 (placa 30P) + sensores IR (3,3 V do ESP32)
            ├→ LM2596 nº 2 (5,0 V) ────────→ SN74AHCT125N (VCC) + 5 V linha do anel de LED
            ├→ Ponte H BTS7960 ────────────┐
            └→ 12 V da cabeça (2,5 mm²) ───┤   (furos alinhados abaixo do fundo falso)
       ESP32 → 3× ESC (3,3 V direto*) ─────┤   (*permite testar Bluejay / DSHOT bidirecional)
       ESP32 → 2× Servo → 74AHCT125 (5 V) ─┤
       ESP32 → LED DIN  → 74AHCT125 (5 V) ─┤
                                           ▼
[CESTO — fundo falso sob o disco (H = 155 mm)]
  Motorredutor JGB37-520 (encoder em 3,3 V → ESP32) · Sensor IR de saída
  Painel frontal (34–74 mm do fundo): XT60 fêmea (12 V) + RJ45 (Sinais) + RJ45 (LED)
      │  Modo mesa: rabichos direto no painel (~0,5 m)
      │  Modo chão: extensor XT60 (16 AWG) + 2× patch cords (~1 m, cores diferentes) + emendas J
      ▼
[CABEÇA]
  12 V (16 AWG) → 3× ESC LittleBee 30A-S → 3× A2212 1000KV
                → XL4015 (6,5 V / 3,5 A) → 2× DS3218 PRO (sinais 5 V do RJ45)
  IR de chegada (3,3 V + sinal + GND)
  LED: 5 V + DIN (via 330 Ω) + GND → Anel WS2812B (cap. 1000 µF junto ao anel)
```

## 3. Plano dos cabos de rede e pinagem pino-a-pino

Sem alicate de crimpar (decisão de 21/11):
- **Cabo de 2 m (já comprado):** cortado ao meio → `2 × 1 m` (**cabos internos** caixa → painel, plugue no painel e pontas soldadas na caixa).
- **Cabo de 1 m (já comprado):** cortado ao meio → `2 × 0,5 m` (**rabichos da cabeça**, plugue no painel e pontas soldadas na cabeça).
- **2 patch cords prontos de 1 m (ou 1,5 m — confirmar no CAD do modo chão)**, de **cores diferentes** e cobre puro (evitar CCA) → **extensores**.
- **4 emendas RJ45 fêmea-fêmea** (2 no painel `P` + 2 na junção `J` do modo chão; há 6 compradas).
- **OBRIGATÓRIO etiquetar as duas pontas de cada cabo:** plugar a linha do LED (5 V nos pinos 3–6) na tomada de sinais leva 5 V aos pinos de sinal do ESP32/ESCs.

### Linha 1 — Cabo RJ45 do LED (fechada)

| Pino RJ45 (T568B) | Cor T568B | Função | Observação |
|---|---|---|---|
| 1 | Branco/Laranja | **DIN** (5 V via `74AHCT125` + `330 Ω`) | Trançado com GND (pino 2) |
| 2 | Laranja | **GND** | Retorno do par de dados |
| 3 | Branco/Verde | **+5 V** (LM2596 nº 2) | 4 condutores em paralelo → queda ~0,1 V a 0,4 A em 3 m |
| 4 | Azul | **+5 V** | Paralelo |
| 5 | Branco/Azul | **+5 V** | Paralelo |
| 6 | Verde | **+5 V** | Paralelo |
| 7 | Branco/Marrom | **GND** | Paralelo |
| 8 | Marrom | **GND** | Paralelo |

### Linha 2 — Cabo RJ45 de Sinais (proposta v1 — para validação)

Como as 8 vias ficam 100% ocupadas, agrupamos os sinais mais ruidosos/críticos nos pares trançados com cautela:

| Pino RJ45 (T568B) | Cor T568B | Função | Nível / Sentido |
|---|---|---|---|
| 1 | Branco/Laranja | **ESC 1** (roda sup. 65,3° — DEC-047) | 3,3 V direto ESP32 (suporta DSHOT bidir.) |
| 2 | Laranja | **GND de sinal** | Referência lógica (par do ESC 1) |
| 3 | Branco/Verde | **ESC 2** (roda esq. 185,3° — DEC-047) | 3,3 V direto ESP32 |
| 4 | Azul | **Servo Giro** (PWM 50–333 Hz) | **5 V via `74AHCT125`** (unidirecional) |
| 5 | Branco/Azul | **Servo Inclinação** | **5 V via `74AHCT125`** (unidirecional) |
| 6 | Verde | **ESC 3** (roda inf. 305,3° — DEC-047) | 3,3 V direto ESP32 |
| 7 | Branco/Marrom | **+3,3 V** (alimentação IR chegada) | Baixa corrente (~25 mA) |
| 8 | Marrom | **IR chegada (sinal)** | Retorno para ESP32 |

> **Cuidado com laço de terra (ground loop):** sempre conectar o **XT60 (12 V + GND 16 AWG)** *antes* de energizar e nunca operar a cabeça sem o XT60 plugado, para evitar que correntes de potência tentem retornar pelo pino 2 (24 AWG) do RJ45. Na Fase 1.6, testar a integridade do DSHOT bidirecional passando pelo cabo de 2 m na bancada; se houver perda de pacotes, alternar para DSHOT/PWM unidirecional.

## 4. Ligação do conversor de nível `SN74AHCT125N` (DIP-14) — DEC-030

Montado em pequena placa perfurada dentro da caixa elétrica, perto do ESP32, com **capacitor cerâmico `100 nF`** entre pino 14 e pino 7 bem junto ao CI:

- **Pino 14 (VCC):** `+5 V` do `LM2596 nº 2`
- **Pino 7 (GND):** `GND` comum
- **Canal 1 (Anel de LED):** pino 1 (`/1OE`) = `GND` · pino 2 (`1A`) = GPIO LED do ESP32 · pino 3 (`1Y`) → pino 1 do RJ45 LED → resistor `330 Ω` junto ao anel → `DIN`
- **Canal 2 (Servo Giro):** pino 4 (`/2OE`) = `GND` · pino 5 (`2A`) = GPIO Servo Giro · pino 6 (`2Y`) → pino 4 do RJ45 Sinais
- **Canal 3 (Servo Inclinação):** pino 10 (`/3OE`) = `GND` · pino 9 (`3A`) = GPIO Servo Inclinação · pino 8 (`3Y`) → pino 5 do RJ45 Sinais
- **Canal 4 (não usado):** pino 13 (`/4OE`) = `GND` · pino 12 (`4A`) = `GND` · pino 11 (`4Y`) = desconectado

## 5. Mapa proposto de GPIOs do `ESP32 DevKit V1 (30 pinos)`

Critérios de segurança aplicados:
- **Zero atuadores em pinos de boot/strap (`GPIO 0, 2, 12, 15`)** ou pinos que pulsam no reset (`GPIO 1, 3, 5, 14, 15`) — evita disparo acidental das rodas ou servos ao energizar.
- **Somente `ADC1` (`GPIO 32–39`) para entradas analógicas**, pois `ADC2` fica indisponível com Bluetooth/BLE ativo.
- **`GPIO 34, 35, 36, 39` são somente entrada e não têm pull-up interno** — ideais para sensores com pull-up/divisor externo.

| Função | GPIO sugerido | Tipo | Observação |
|---|---|---|---|
| ESC 1 (sup. 65,3°) | `GPIO 16` | Saída / Bidir. (RMT) | Livre no boot; direto 3,3 V |
| ESC 2 (esq. 185,3°) | `GPIO 17` | Saída / Bidir. (RMT) | Livre no boot; direto 3,3 V |
| ESC 3 (inf. 305,3°) | `GPIO 18` | Saída / Bidir. (RMT) | Livre no boot; direto 3,3 V |
| Servo Giro | `GPIO 19` | PWM (LEDC) | Via `74AHCT125` canal 2 |
| Servo Inclinação | `GPIO 21` | PWM (LEDC) | Via `74AHCT125` canal 3 |
| Anel de LED `WS2812B` | `GPIO 22` | Dados (RMT) | Via `74AHCT125` canal 1 + `330 Ω` |
| Motor disco — `RPWM` (BTS7960) | `GPIO 25` | PWM (LEDC) | Sentido avanço |
| Motor disco — `LPWM` (BTS7960) | `GPIO 26` | PWM (LEDC) | Sentido reversão (destravar) |
| Motor disco — `R_EN / L_EN` | `GPIO 27` | Saída digital | Unidos; `LOW` no boot/erro desabilita ponte H |
| Encoder disco — Canal A | `GPIO 32` | Entrada (PCNT/IRQ) | **Encoder alimentado em 3,3 V!** |
| Encoder disco — Canal B | `GPIO 33` | Entrada (PCNT/IRQ) | **Encoder alimentado em 3,3 V!** |
| Sensor IR saída (cesto) | `GPIO 34` | Entrada / ADC1 | Pull-up externo `10 kΩ` para 3,3 V |
| Sensor IR chegada (cabeça) | `GPIO 35` | Entrada / ADC1 | Pull-up externo `10 kΩ` para 3,3 V |
| Corrente `IS` (BTS7960) — auxiliar | `GPIO 36` (`VP`) | ADC1 | Sensor auxiliar; encoder é o detector primário |
| Detecção fusível 15 A (opcional) | `GPIO 39` (`VN`) | ADC1 / Digital | Divisor `10 kΩ + 3,3 kΩ` (`12 V → 2,98 V`) |
| **Total usado** | **15 pinos** | — | Sobram `GPIO 4, 13, 23` para buzzer/extras |

## 6. Orçamento de potência, resistores e cuidados críticos

- **Orçamento de 12 V (fonte colmeia 12 V / 10 A = 120 W):**
  - 3 × `A2212` a ~4.500 rpm (carga leve): ~3–5 A contínuos (picos na partida/recuperação).
  - 2 × `DS3218 PRO` via `XL4015` (6,5 V): ~0,5–1,5 A médio em 12 V (picos de até ~2,5–3 A em movimento simultâneo).
  - `JGB37-520` disco: ~0,4–1,0 A normal (~2–3 A em travamento).
  - `ESP32` + 24 LEDs a 30% brilho (~0,4 A em 5 V): ~0,3–0,4 A em 12 V.
  - **Proteção contra OCP da fonte:** firmware deve fazer **partida escalonada** (1 ESC por vez), rampa ≥ 0,5 s, e manter capacitores `1000 µF / 25 V` nos barramentos de 12 V, 6,5 V e 5 V (LED).
- **Resistores (kit DIYGBA 1/4 W 1%):**
  - Emissores IR: `150 Ω` em 3,3 V (~14–23 mA; se precisar mais alcance, `100 Ω`).
  - Receptores IR (confirmar no recebimento se são fototransistores de 2 pinos): pull-up `10 kΩ` para 3,3 V. Usar leitura ADC1 com histerese no firmware para imune a variação de luz ambiente/anel de LED.
  - DIN anel de LED: `330 Ω`.
  - Divisor 12 V → 3,3 V (fusível / IS): `10 kΩ` (topo) + `3,3 kΩ` (embaixo) → `2,98 V`.
- **Cuidados obrigatórios antes de energizar:**
  1. Regular os dois `LM2596` em **`5,0–5,1 V`** com multímetro **antes** de conectar ESP32 ou anel de LED.
  2. Regular o `XL4015` em **`6,5 V`** e limite de corrente **`~3,5 A`** com multímetro **antes** de conectar os servos.
  3. **Encoder do `JGB37-520` sempre em `3,3 V`** (em 5 V queima os pinos do ESP32). Conferir cores do cabo PH2.0 6P no silkscreen da placa (`M+, Vcc, A, B, G, M−`).
  4. **Placa de expansão 30P (S/V/G):** manter jumper em `3,3 V` e **nunca** ligar fios de alimentação 5 V / 6,5 V dos servos ou ESCs na fileira `V` do shield.
  5. **XT60:** lado reto = negativo (`−`), lado chanfrado = positivo (`+`). Capacitores eletrolíticos: faixa clara = negativo.
  6. **Segurança operacional:** parada pelo interruptor da IEC C14; esperar as rodas pararem completamente antes de tocar na cabeça; firmware nunca religa motores automaticamente após erro ou energização.
