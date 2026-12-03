# Roteiro de Bancada e Testes — Fases 1.5, 1.6 e 1.7

Versão 1.0 — 02/12/2026 · Guia passo a passo para a primeira energização segura, calibração dos conversores buck, teste dos ESCs/motores e medição de desempenho do lançador.

> **Segurança obrigatória:** usar **óculos de proteção** sempre que houver roda girando; 220 V apenas com bornes cobertos e carcaça da fonte no terra; **esperar as rodas pararem completamente** antes de aproximar a mão.

---

## 1. Fase 1.5 — Montagem elétrica de bancada (sem firmware ainda)

### Passo 1 — Conferência a frio (tudo desligado da tomada)
1. Conferir continuidade e isolamento entre fase/neutro/terra na tomada IEC C14 (trocar o fusível de 10 A por **T2A 5 × 20 mm**).
2. Confirmar polaridade dos conectores **XT60** (lado reto = `−` / GND; lado chanfrado = `+` / +12 V) e capacitores eletrolíticos `1000 µF / 25 V` (faixa clara = `−`).
3. Conferir que o **jumper `V` da placa de expansão ESP32 30P (S/V/G)** está em **`3,3 V`** e que nenhum fio de alimentação de servo ou ESC está plugado na fileira `V`.

### Passo 2 — Energização da fonte e regulagem dos conversores (SEM cargas conectadas!)
1. Ligar apenas: **IEC C14 (T2A) → Fonte colmeia 12 V / 10 A → Fusível lâmina 15 A → barramento +12 V / GND**.
2. Medir no multímetro: confirmar `12,0 ± 0,2 V` (ajustar trimpot da colmeia se necessário).
3. Conectar os **2 × `LM2596`** e o **`XL4015`** sem nenhuma carga na saída e ajustar com o multímetro:
   - **`LM2596 nº 1` (ESP32 + sensores):** **`5,05 V`** (`5,0–5,1 V`).
   - **`LM2596 nº 2` (anel de LED + `74AHCT125`):** **`5,05 V`** (`5,0–5,1 V`).
   - **`XL4015` (servos `DS3218 PRO`):** **`6,50 V`** e limite de corrente **`~3,5 A`** (**DEC-019**).
4. Desligar o interruptor IEC e confirmar queda de tensão a 0 V.

### Passo 3 — Teste de 1 motor + 1 ESC com testador de servo (SEM roda montada!)
1. Soldar bullets `3,5 mm` em 1 motor `A2212 1000KV` e 1 ESC `LittleBee 30A-S` (fios de energia no barramento 12 V pós-fusível 15 A com capacitor `1000 µF`).
2. Ligar o sinal do ESC (S + GND) no **testador de servo** em modo manual (`0%` / pulso mínimo).
3. Fixar o motor firmemente na bancada (sem adaptador/roda!).
4. Energizar pela IEC, aguardar os bipes de inicialização do ESC e subir devagar o potenciômetro do testador.
5. Conferir sentido de giro (inverter quaisquer 2 dos 3 fios fase do motor para inverter o sentido) e aquecimento em vazio.
6. Repetir o teste rápido nos 4 motores e 4 ESCs (identificando o par mais silencioso/suave e separando o 4º conjunto como reserva).

### Passo 4 — Teste do conversor `SN74AHCT125N` e anel de LED
1. Montar o `SN74AHCT125N` na placa perfurada com capacitor cerâmico **`100 nF`** entre pino 14 (`5 V` do `LM2596 nº 2`) e pino 7 (`GND`) conforme [`docs/eletrica-e-pinagem.md`](eletrica-e-pinagem.md).
2. Testar os 3 canais ativos (LED + 2 servos) medindo saída de `~5,0 V` quando a entrada recebe `3,3 V` (e `0 V` quando recebe `GND`).
3. No anel de LED: conectar **GND antes do +5 V**, resistor **`330 Ω`** no `DIN` e capacitor **`1000 µF`** junto ao anel; limitar brilho a **30%** no firmware.

---

## 2. Fase 1.6 — Validação de firmware v0 e Bluejay / DSHOT

1. Gravar o Firmware v0 (PlatformIO) no `ESP32 DevKit V1` usando o mapa de GPIOs de [`docs/eletrica-e-pinagem.md`](eletrica-e-pinagem.md) (`GPIO 16, 17, 18` para os 3 ESCs).
2. Verificar no boot/reset que nenhum ESC ou servo recebe pulso espúrio (motor permanece 100% desarmado até comando explícito).
3. **Teste do Bluejay (leitura de RPM via DSHOT bidirecional — PEND-05):**
   - Testar primeiro com ligação curta na bancada (`esc-configurator` via ESP32 ou Arduino Nano se necessário).
   - **Teste obrigatório com o cabo longo:** passar o sinal dos 3 ESCs pelo **cabo de rede de 2 m** (simulando o Modo Chão) e verificar taxa de erro de CRC / perda de pacotes DSHOT durante 5 minutos com os 3 motores rodando.
   - Se houver perda de pacotes no cabo longo ou incompatibilidade: acionar o **Plano B (AIMY)** — DSHOT/PWM unidirecional + tabela de curva calibrada (`comando → rpm`) por motor usando tacômetro laser.
4. Confirmar **rampa de aceleração ≥ 0,5 s**, **partida escalonada** (1 motor por vez para não disparar OCP da fonte 12 V / 10 A) e **espera de 3 s** após religar antes de liberar disparo.

---

## 3. Fase 1.7 — Testes físicos do lançador (com capa protetora + óculos!)

1. **Concentricidade e batimento:** montar as 3 rodas `Kyosho 36237-42B` (diferença de diâmetro `< 0,3 mm`) e subir gradualmente até ~4.500 rpm observando vibração. **Parar imediatamente se houver vibração forte.**
2. **Comparação de gabaritos de aperto (`PEND-06`):**
   - Testar os 4 gabaritos (`δ = 0,75 / 1,25 / 1,75 / 2,25 mm` → aperto Ø `38,5 / 37,5 / 36,5 / 35,5 mm`).
   - Disparar 20 bolas manuais em cada gabarito na mesma rotação e medir o desvio-padrão do ponto de queda na mesa (meta `≤ 5 cm`).
3. **Medição de efeito máximo (meta 60 r/s mín., 100 r/s alvo):**
   - Pintar uma faixa escura equatorial em 3 bolas de teste.
   - Filmar lateralmente com o celular em **câmera lenta (240 fps)** no topspin máximo e no backspin máximo; contar voltas por quadro (`r/s = 240 / quadros_por_volta`).
   - Anotar a velocidade da bola junto (tempo entre 2 marcas de 1 m no vídeo).
4. **Queda e recuperação de RPM por bola:** observar se a rotação recupera em `< 0,5 s` após passagem da bola (define o teto real de cadência consistente até 90/min).
5. **Teste térmico (`PEND-07`):** rodar 15–20 min contínuos e medir temperatura dos motores `A2212` e das placas de motor em PETG (`Tg ~70 °C`). Se passar de ~55–60 °C nas placas, encomendar as 3 placas pequenas em ASA/nylon-CF ou alumínio.
