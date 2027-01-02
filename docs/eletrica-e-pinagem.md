# Elétrica, Diagrama de Blocos e Pinagem (v9.1)

Versão 9.1 — 31/12/2026 (proteções da **DEC-058**; ordem de montagem em [`plano-eletronica.md`](plano-eletronica.md)) · **Manual elétrico oficial vigente** após **DEC-048 / DEC-052 / DEC-053** e encerramento de `PEND-01`: consolida a migração da eletrônica para o **fundo interno do cesto (`h = 0..225 mm`)** sem caixa externa (`DEC-053`), piso falso em **`H = 231,3 mm`** (`DEC-052`), painel frontal em **`h = 70..110 mm`** (`23,0 mm` entre keystones RJ45), convenção angular da Mira B (`DEC-048`), proteção física *poka-yoke* contra troca de cabos RJ45 e todas as salvaguardas de bancada.

---

## 1. Distribuição física dos módulos (**DEC-052 / DEC-053**)

| Módulo | Posição | Conteúdo |
|---|---|---|
| **Compartimento elétrico (fundo interno do cesto)** | Fundo interno do cesto plástico sob o tabuleiro MDF inferior (`h = 0..225 mm`, `Ø int ~223 mm`; **caixa externa da DEC-014 dispensada pela DEC-053**). Acesso pela **`porta_traseira_imp` em `180°`** (`4× M3 × 10` escareados) + **`2× grade_vent_imp` em `90°/270°`** (`41,95 cm²` livres em chaminé passiva cruzada) | **`moldura_traseira_imp` (`180°`):** tomada `IEC C14` (interruptor = parada + porta-fusível **`T2A` 5×20 mm**, ou máx. `F2,5A–3A` se não houver retardado — **nunca** `10 A`/`12 A`). **`berco_fonte_imp` + `tampa_220v_imp`:** fonte colmeia `12 V / 10 A` (`110,0 × 78,5 × 36,0 mm`) com divisória física de `2,0 mm` separando 100% o lado `220 V` (gravado `"220V"`) do lado `12 V`. **Demais módulos no fundo:** fusível lâmina `15 A` (barramento 12 V), buck `LM2596 nº 1` (`5,05 V` → ESP32/sensores), buck `LM2596 nº 2` (`5,05 V` → anel LED + `SN74AHCT125N`), plaquinha perfurada com **`SN74AHCT125N`** (LED + 2 servos) + cap. `100 nF` + divisores/pull-ups, `ESP32 DevKit V1 30P` em placa de expansão S/V/G (jumper travado em **`3,3 V`**), ponte H `BTS7960`, conectores de alavanca 4 vias, capacitores `1000 µF / 25 V`. |
| **Fundo falso e painel frontal do cesto** | Sob o tabuleiro MDF inferior (`H = 231,3 mm`, face inf. em `225,0 mm` — **DEC-052**); **painel frontal (`painel_imp`)** em `0°` (`h = 70..110 mm` acima do fundo, face frontal plana) | Motorredutor `JGB37-520` fixado sob o MDF (`suporte_motor_imp`, encoder Hall alimentado em **`3,3 V`**), sensor IR de saída (cesto), **`painel_imp`** com **`XT60H-F`** (`x = -23,5 mm`, `trava_xt60_imp`) + **`2× RJ45 keystone` paralelos com passo exato `23,0 mm`** (`SINAL` em `x = +3,5 mm` e `LED` em `x = +26,5 mm`). |
| **Cabeça lançadora (módulo destacável)** | Acoplada no `u_cesto` (Modo Mesa) ou `u_cano` (Modo Chão), com 2 rabichos RJ45 curtos (~0,5 m) + rabicho XT60 em fio silicone `16 AWG` | 3 × ESC `LittleBee 30A-S` (`38 × 18 × 5,5 mm` sob `tampa_tras_imp`) + 3 × brushless `A2212 1000KV` (`65,33° / 185,33° / 305,33°` — **DEC-047**), buck **`XL4015`** regulado em **`6,50 V / ~3,5 A`** fixado na ponte fixa (`-x` — **DEC-037**), 2 × servos `DS3218 PRO` (`alav = 20,0 mm`), sensor IR de chegada, anel `WS2812B` 24 LEDs (`Ø 72,7/52,8 mm`) + resistor `330 Ω` + capacitor `1000 µF / 25 V` (clipe interno em `capa_imp`). |

- **Regra absoluta de isolamento `220 V`:** `220 V` existe **apenas** no trecho curto entre os terminais traseiros da tomada `IEC C14` (`moldura_traseira_imp` em `180°`) e os bornes AC da fonte colmeia **cobertos pela `tampa_220v_imp`** (com divisória física `2,0 mm` entre AC e DC); carcaça metálica da fonte obrigatoriamente ligada ao condutor **terra (PE)** da tomada `IEC C14`.
- **Fixação mecânica de cabos (DEC-040):** toda amarração e alívio de tração usa **calha meia-cana + 2 orifícios colineares (`5,2 × 2,6 mm`)** com abraçadeira de nylon (presente inclusive nas 2 saídas separadas da `tampa_220v_imp` e em `painel_imp`, `05`, `06`, `08` e `09`).

---

## 2. Diagrama de blocos (**DEC-053**)

```text
[Tomada 220 V] ── cabo de força C13 (≥ 3 × 0,75 mm², com TERRA)
      │
[FUNDO INTERNO DO CESTO — h = 0..225 mm · DEC-053]
  IEC C14 em 180° (interruptor = parada + fusível T2A*) → Fonte colmeia 12 V / 10 A (sob tampa_220v_imp)
        │  (*ou máx. F2,5A–3A 250 V; NUNCA 10 A ou 12 A)
        ▼
  Fusível lâmina 15 A → Barramento +12 V / GND (+ cap. 1000 µF / 25 V)
    +12 V ──┬→ LM2596 nº 1 (5,05 V) ────────→ ESP32 DevKit 30P (jumper V = 3,3 V!) + sensores IR (3,3 V)
            ├→ LM2596 nº 2 (5,05 V) ────────→ SN74AHCT125N (pino 14 VCC) + 5 V linha do anel de LED
            ├→ Ponte H BTS7960 ─────────────→ Motorredutor JGB37-520 (sob MDF em H = 231,3 mm; encoder em 3,3 V!)
            └→ XT60H-F do painel (2,5 mm²) ─┐
       ESP32 → 3× ESC (3,3 V direto*) ──────┤   (*PWM 200 Hz padrão; testar Bluejay/DSHOT c/ cabo 2 m)
       ESP32 → 2× Servo → 74AHCT125 (5 V) ──┤
       ESP32 → LED DIN  → 74AHCT125 (5 V) ──┤   (cabos internos curtos dentro do fundo do cesto!)
                                            ▼
  PAINEL FRONTAL DO CESTO (0°, h = 70..110 mm):
    [ XT60H-F (12 V) ]   [ RJ45 SINAL (x=+3,5) ] ←23,0 mm→ [ RJ45 LED (x=+26,5) ]
      │  Modo mesa: rabichos curtos (~0,5 m) com bloco duplo poka-yoke (23 mm) direto no painel
      │  Modo chão: extensor XT60 (16 AWG) + 2× patch cords (~1–1,5 m, cores distintas) + emendas J
      ▼
[CABEÇA LANÇADORA]
  12 V (16 AWG) → 3× ESC LittleBee 30A-S → 3× A2212 1000KV (+ cap. 1000 µF / 25 V no barramento)
                → XL4015 na ponte (6,50 V / ~3,5 A) → 2× DS3218 PRO (sinais 5 V do RJ45 SINAL)
  IR de chegada (3,3 V + sinal + GND)
  LED: 5 V + DIN (via resistor 330 Ω junto ao anel) + GND → Anel WS2812B (+ cap. 1000 µF / 25 V)
```

---

## 3. Plano dos cabos de rede e pinagem pino-a-pino

Sem alicate de crimpar (decisão de 21/11), atualizado para **DEC-053** (sem caixa externa):
- **Cabos internos (fundo do cesto → painel frontal):** cortar ao meio **um segundo cabo pronto de 1 m** (`2 × 0,5 m`, plugues de fábrica). O de 2 m fica inteiro → plugue entra por trás nos 2 keystones do painel (`SINAL` e `LED`) e as pontas descascadas são soldadas na plaquinha perfurada / `LM2596 nº 2` no fundo do cesto.
- **Rabichos da cabeça:** **cabo pronto de 1 m** cortado ao meio → `2 × 0,5 m` (plugues RJ45 encaixados no **bloco duplo *poka-yoke* `23,0 mm`**, pontas soldadas na cabeça).
- **Extensores do Modo Chão:** **2 patch cords prontos de `1 m` ou `1,5 m`** de **cores totalmente diferentes** e cobre puro (evitar CCA).
- **Acopladores RJ45 fêmea-fêmea (keystones):** precisa de apenas **4 un.** (`2` no `painel_imp` + `2` na emenda `J` do Modo Chão; há 6 comprados — não há mais keystones em caixa externa).
- **Separadores (DEC-061):** bloco normal nas portas da frente (painel e lado `CABEÇA` da emenda); bloco espelhado nas portas de trás (dentro do cesto e lado `EXTENSÃO` da emenda). Nunca usar dois blocos iguais nos dois lados de um acoplador.

> **PERIGO CRÍTICO — TROCA DOS 2 CABOS RJ45 (`LED ↔ SINAL`) QUEIMA O ESP32:**
> No cabo do `LED`, os pinos 3–6 levam **`+5 V` de alta corrente** (buck `LM2596 nº 2`) e o pino 7 leva **`GND`**. Na tomada `SINAL`, os pinos 3 e 6 vão direto aos **`GPIOs 17 e 18`** (`3,3 V` máx.) e o pino 7 é a saída **`+3,3 V`** do ESP32. Inverter os dois cabos injeta `5 V` direto nos GPIOs e coloca `+3,3 V` em curto!
> **Proteção obrigatória em 3 camadas:** (1) **bloco unificador *poka-yoke* impresso em PETG (`passo 23,0 mm`)** travando os 2 plugues RJ45 lado a lado — como a trava do RJ45 é assimétrica, virar 180° fica fisicamente impossível; (2) **cores distintas** (ex.: termorretrátil/fita **VERMELHO = `LED`**, **AZUL = `SINAL`**) combinando com os rótulos gravados em `painel_imp`; (3) conferir visualmente `SINAL ↔ SINAL` e `LED ↔ LED` antes de acionar a chave `IEC C14`.

### Linha 1 — Cabo RJ45 do LED (fechada · keystone direito `x = +26,5 mm`)

| Pino RJ45 (T568B) | Cor T568B | Função | Observação |
|---|---|---|---|
| 1 | Branco/Laranja | **DIN** (`5 V` via `74AHCT125` + `330 Ω`) | Trançado com GND (pino 2) |
| 2 | Laranja | **GND** | Retorno do par de dados |
| 3 | Branco/Verde | **`+5 V`** (`LM2596 nº 2`) | 4 condutores em paralelo → queda ~0,1 V a 0,4 A em 3 m |
| 4 | Azul | **`+5 V`** | Paralelo |
| 5 | Branco/Azul | **`+5 V`** | Paralelo |
| 6 | Verde | **`+5 V`** | Paralelo |
| 7 | Branco/Marrom | **GND** | Paralelo |
| 8 | Marrom | **GND** | Paralelo |

### Linha 2 — Cabo RJ45 de Sinais (keystone esquerdo `x = +3,5 mm`)

| Pino RJ45 (T568B) | Cor T568B | Função | Nível / Sentido |
|---|---|---|---|
| 1 | Branco/Laranja | **ESC 1** (roda sup. `65,33°` — DEC-047) | `3,3 V` direto ESP32 (`GPIO 16`) |
| 2 | Laranja | **GND de sinal** | Referência lógica (par do ESC 1) |
| 3 | Branco/Verde | **ESC 2** (roda esq. `185,33°` — DEC-047) | `3,3 V` direto ESP32 (`GPIO 17`) |
| 4 | Azul | **Servo Giro** (PWM 50–333 Hz) | **`5 V` via `74AHCT125`** (unidirecional) |
| 5 | Branco/Azul | **Servo Inclinação** | **`5 V` via `74AHCT125`** (unidirecional) |
| 6 | Verde | **ESC 3** (roda inf. `305,33°` — DEC-047) | `3,3 V` direto ESP32 (`GPIO 18`) |
| 7 | Branco/Marrom | **Emissor IR chegada** (`+3,3 V` **através de `150 Ω` na plaquinha**) | Direto ao anodo do emissor, sem outro resistor na cabeça. Curto limitado a ~22 mA (**DEC-058**) |
| 8 | Marrom | **IR chegada (sinal)** | Retorno para ESP32 (`GPIO 35`), com pull-up `10 kΩ` e `1 kΩ` em série na plaquinha |

> **Cuidados obrigatórios nesta linha:**
> 0. **Proteções na plaquinha (DEC-058):** `330 Ω` em série nos pinos 1, 3, 4, 5 e 6. **Terra dos servos:** o negativo do servo vai só no `OUT−` do `XL4015`, e o pino 2 só no `IN−` (GND da cabeça). Unir `OUT−` ao GND contorna o resistor de medição e desliga o limite de corrente.
> 1. **Laço de terra (*ground loop*):** conectar sempre o **`XT60` (`12 V + GND 16 AWG`)** *antes* de energizar e **nunca** ligar a cabeça sem o `XT60` plugado, para evitar que correntes de motores/servos tentem retornar pelo pino 2 (`24 AWG`) do RJ45.
> 2. **Diafonia (*crosstalk*) no par Verde (pinos 3 e 6 — `ESC 2` e `ESC 3`):** como as 8 vias estão ocupadas, `ESC 2` e `ESC 3` dividem o par Verde sem GND interno ao par. Em **PWM 200 Hz** (padrão do [`firmware/src/main.cpp`](../firmware/src/main.cpp)), isso opera estável sem problema; caso teste **DSHOT bidirecional (Bluejay)** na Fase 1.6, validar obrigatoriamente **já com o extensor de 2 m conectado** — se houver perda de pacotes/erro de CRC, usar o **Plano B (PWM / DSHOT unidirecional + curvas calibradas)**.

---

## 4. Ligação do conversor de nível `SN74AHCT125N` (DIP-14) — DEC-030

Montado em pequena placa perfurada no fundo do cesto, perto do ESP32, com **capacitor cerâmico `100 nF` (amarelo `104` ✅ recebido)** soldado **colado entre o pino 14 e o pino 7** do CI:

> **ATENÇÃO À CONTAGEM DE PINOS DO DIP-14 (vista de cima, chanfro/meia-lua para cima):**
> - Lado **esquerdo** (descendo): pinos **`1, 2, 3, 4, 5, 6, 7`**
> - Lado **direito** (subindo): pinos **`8, 9, 10, 11, 12, 13, 14`**
> - **NUNCA aterre o pino 3!** O pino 3 é a **saída `1Y` do LED**; o pino de habilitação do canal 4 não usado (`/4OE`) é o **pino 13**!

- **Pino 14 (`VCC`):** `+5 V` do `LM2596 nº 2`
- **Pino 7 (`GND`):** `GND` comum
- **Canal 1 (Anel de LED):** pino 1 (`/1OE`) = `GND` · pino 2 (`1A`) = `GPIO 22` (ESP32) · **pino 3 (`1Y`)** → pino 1 do RJ45 LED → resistor `330 Ω` junto ao anel → `DIN`
- **Canal 2 (Servo Giro):** pino 4 (`/2OE`) = `GND` · pino 5 (`2A`) = `GPIO 19` (ESP32) · pino 6 (`2Y`) → pino 4 do RJ45 Sinais
- **Canal 3 (Servo Inclinação):** pino 10 (`/3OE`) = `GND` · pino 9 (`3A`) = `GPIO 21` (ESP32) · pino 8 (`3Y`) → pino 5 do RJ45 Sinais
- **Resistores (DEC-058):** `10 kΩ` para `GND` nas entradas 2, 5 e 9; `330 Ω` em série nas saídas 6 e 8 (a saída 3 já tem o `330 Ω` junto ao anel)
- **Canal 4 (não usado — travado em nível conhecido):** **pino 13 (`/4OE`) = `GND`** · **pino 12 (`4A`) = `GND`** · pino 11 (`4Y`) = **desconectado (livre)**

---

## 5. Mapa de GPIOs do `ESP32 DevKit V1 (30 pinos)` e Convenção Mira B (**DEC-048**)

Critérios de segurança aplicados:
- **Zero atuadores em pinos de boot/strap (`GPIO 0, 2, 12, 15`)** ou pinos que pulsam no reset (`GPIO 1, 3, 5, 14, 15`) — evita disparo acidental das rodas ou servos ao energizar.
- **Somente `ADC1` (`GPIO 32–39`) para entradas analógicas**, pois `ADC2` fica indisponível com Wi-Fi/BLE ativo.
- **`GPIO 34, 35, 36, 39` são somente entrada e não têm pull-up interno** — exigem pull-up/divisor externo.

| Função | GPIO | Tipo | Observação |
|---|---|---|---|
| ESC 1 (roda sup. `65,33°` — DEC-047) | `GPIO 16` | Saída (LEDC / RMT) | Livre no boot; direto `3,3 V` |
| ESC 2 (roda esq. `185,33°` — DEC-047) | `GPIO 17` | Saída (LEDC / RMT) | Livre no boot; direto `3,3 V` |
| ESC 3 (roda inf. `305,33°` — DEC-047) | `GPIO 18` | Saída (LEDC / RMT) | Livre no boot; direto `3,3 V` |
| Servo Giro (`±32,5°` batente PETG) | `GPIO 19` | PWM (LEDC) | Via `74AHCT125` canal 2 (`5 V`) |
| Servo Inclinação (`-26°` cima / `+33°` baixo — **DEC-048**) | `GPIO 21` | PWM (LEDC) | Via `74AHCT125` canal 3 (`5 V`) |
| Anel de LED `WS2812B` | `GPIO 22` | Dados (RMT) | Via `74AHCT125` canal 1 + `330 Ω` |
| Motor disco — `RPWM` (`BTS7960`) | `GPIO 25` | PWM (LEDC) | Sentido avanço (**anti-horário visto de cima**) |
| Motor disco — `LPWM` (`BTS7960`) | `GPIO 26` | PWM (LEDC) | Sentido reversão (destravar) |
| Motor disco — `R_EN / L_EN` (`BTS7960`) | `GPIO 27` | Saída digital | Unidos; `LOW` no boot/erro desabilita ponte H |
| Encoder disco — Canal A | `GPIO 32` | Entrada (PCNT/IRQ) | **Encoder alimentado em `3,3 V`!** |
| Encoder disco — Canal B | `GPIO 33` | Entrada (PCNT/IRQ) | **Encoder alimentado em `3,3 V`!** |
| Sensor IR saída (cesto) | `GPIO 34` | Entrada / ADC1 | Pull-up externo `10 kΩ` para `3,3 V` |
| Sensor IR chegada (cabeça) | `GPIO 35` | Entrada / ADC1 | Pull-up externo `10 kΩ` para `3,3 V` |
| Corrente `IS` (`BTS7960`) — auxiliar | `GPIO 36` (`VP`) | ADC1 | Apenas corte de emergência; encoder é o detector primário |
| Detecção fusível `15 A` (opcional) | `GPIO 39` (`VN`) | ADC1 / Digital | Divisor `10 kΩ + 3,3 kΩ` (`12 V → 2,98 V`) |
| **Total usado** | **15 pinos** | — | Sobram `GPIO 4, 13, 23` para buzzer/extras |

- **Convenção angular oficial da Mira B (`DEC-048` — obrigatório padronizar no firmware):**
  - **Inclinação (`tilt`):** valores **negativos apontam para CIMA** (batente PETG em **`-26,0°`**; limite seguro de firmware sugerido: `-24°`) e valores **positivos apontam para BAIXO** (batente PETG em **`+33,0°`**; limite seguro de firmware sugerido: `+30°`).
  - **Giro (`pan`):** batente mecânico PETG em **`±32,5°`** (limite seguro de firmware: `±28°..±30°`; desvio combinado `≤ 30°`).

---

## 6. Orçamento de potência, resistores e salvaguardas obrigatórias

- **Orçamento de 12 V (fonte colmeia `12 V / 10 A = 120 W`):**
  - 3 × `A2212` a ~4.500 rpm (carga leve): ~3–5 A contínuos (picos na partida/recuperação).
  - 2 × `DS3218 PRO` via `XL4015` (`6,50 V`): ~0,5–1,5 A médio em 12 V (picos de até ~2,5–3 A em movimento simultâneo).
  - `JGB37-520` disco: ~0,4–1,0 A normal (~2–3 A em travamento).
  - `ESP32` + 24 LEDs a 30% brilho (~0,4 A em 5 V): ~0,3–0,4 A em 12 V.
- **Proteção contra OCP da fonte e frenagem regenerativa (*damped light*):**
  - Como o fusível lâmina DC (`15 A`) é maior que a corrente nominal da fonte (`10 A`), picos simultâneos desarmam o OCP interno da fonte e reiniciam o ESP32. Manter **partida escalonada (`400 ms` entre motores)** e **rampa ≥ `0,8 s`** (a rampa existe em [`firmware/src/main.cpp`](../firmware/src/main.cpp), mas **o escalonamento da v0.2 tem defeito**: ver a seção 4 de [`plano-eletronica.md`](plano-eletronica.md)).
  - **Frenagem ativa (*damped light*):** diferentemente de baterias LiPo, uma fonte chaveada colmeia **não absorve energia regenerada**; frear 3 brushless bruscamente devolve pico de tensão (*back-EMF*) na linha de `12 V`, podendo disparar OVP da fonte ou estressar `LM2596` / `XL4015` / `BTS7960`. **Desativar ou suavizar *damped light* nos ESCs**, desacelerar sempre por rampa suave (exceto emergência) e **não omitir os capacitores `1000 µF / 25 V`** nos barramentos (`12 V`, `6,5 V` e `5 V` do anel LED).
- **Resistores (kit DIYGBA 1/4 W 1%):**
  - Emissores IR: `150 Ω` em `3,3 V` (~14–23 mA; se precisar mais alcance, `100 Ω`).
  - Receptores IR (testar no multímetro se fototransistor ou fotodiodo antes de ligar): pull-up `10 kΩ` para `3,3 V` + leitura ADC1 com histerese no firmware.
  - `DIN` do anel de LED: **`330 Ω`** soldado junto ao anel.
  - Divisor `12 V → 3,3 V` (fusível / `IS`): `10 kΩ` (topo) + `3,3 kΩ` (base) → `2,98 V` (na saída `IS` da `BTS7960`, a faixa normal fica baixa no ADC do ESP32; usar `IS` apenas como corte auxiliar de emergência e o encoder como detector primário).
- **Ponte H `BTS7960` (DEC-058):** alimentar o `VCC` lógico em **`3,3 V` desde o início**, com `10 kΩ` de `GPIO 27` para `GND`. Em `5 V`, a entrada da placa pede ~`3,5 V`, acima do que o ESP32 entrega. Não ligar os pinos `IS` por enquanto.
- **Checklist obrigatório antes de energizar (regras anti-queima):**
  1. **Fusível AC `IEC C14`:** instalar **`T2A` (`5 × 20 mm`, 2 A retardado, 250 V)** — ou na falta de retardado local, no máximo **`F2,5A` ou `F3A` (`250 V`)**. **Nunca** usar o `10 A` original nem `F12A` (`12 A`), pois não protegem uma fonte de `120 W` (`~0,65 A` em `220 V`).
  2. **Gravação USB no PC:** tirar **da tomada** a fonte colmeia **e** a fonte de treino, e soltar o `+5 V` do `LM2596 nº 1`, antes de conectar o cabo micro-USB ao computador.
  3. **Pré-regulagem em vazio:** regular os dois `LM2596` em **`5,05 V` (`5,0–5,1 V`)** e o `XL4015` em **`6,50 V`** (limite `1,5 A` até a etapa 6.1 e `3,0–3,5 A` na etapa 6.2, pelo método da etapa 3.3 do plano, nunca em vazio) com multímetro **antes** de conectar qualquer placa, LED ou servo (travar trimpots com gota de esmalte depois).
  4. **Encoder `JGB37-520` em `3,3 V`:** conferir a serigrafia real da placa do motor (`M+, Vcc, A, B, G, M−`) antes de plugar o cabo `PH2.0 6P` e alimentar `Vcc` **estritamente em `3,3 V`**.
  5. **Placa de expansão ESP32 30P (`S/V/G`):** manter o jumper da fileira `V` travado em **`3,3 V`** e **remover/isolar** fios centrais de energia (`5 V` / `6,5 V`) de qualquer cabo de servo ou ESC que vá à placa.
  6. **Polaridades:** **`XT60`** — **lado reto = `+`, lado chanfrado = `−`** em todos os XT60 do robô (**DEC-059**). Conferir sempre no bipe; **capacitores eletrolíticos** — faixa clara = negativo (`−`); **anel `WS2812B`** — conectar `GND` antes do `+5 V` e limitar brilho inicial a `20–30%`.
  7. **Segurança operacional:** parada física pelo interruptor da `IEC C14`; **nunca girar rodas sem a capa frontal fechada e óculos de proteção**; esperar as rodas pararem completamente antes de tocar na cabeça; firmware nunca religa motores automaticamente após boot ou erro.
