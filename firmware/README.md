# Firmware v0.2 — Bancada do Lançador + Diagnóstico IR (Fases 1.5 / 1.6)

Versão 0.2 — 29/12/2026 · Controle seguro dos 3 ESCs (`LittleBee 30A-S`) + diagnóstico em tempo real dos **2 pares IR (`GPIO 34` cesto e `GPIO 35` cabeça)** via página web no celular (Wi-Fi AP do ESP32) e Monitor Serial (`115200`).

> **Antes de ligar qualquer ESC (bloco E8):** a v0.2 tem defeitos conhecidos na parada por perda de Wi-Fi, na espera de 3 s, na partida escalonada e na rampa. Serve para os blocos E1 a E3. Lista em [`docs/plano-eletronica.md`](../docs/plano-eletronica.md), seção 5.

## Segurança e recursos implementados
- **Pinos livres no boot:** `GPIO 16` (ESC 1 — sup. 65,3°), `GPIO 17` (ESC 2 — esq. 185,3°), `GPIO 18` (ESC 3 — inf. 305,3°, conforme **DEC-047**), de acordo com [`docs/eletrica-e-pinagem.md`](../docs/eletrica-e-pinagem.md) (v9.0).
- **Diagnóstico dos 2 pares IR (ADC1 `3,3 V`, amostragem ~200 Hz):** leitura ao vivo de tensão (`V`), ADC bruto (`0–4095`), mínimo/máximo registrados, estado (`LIVRE` / `BLOQUEADO` com histerese `1,50–1,80 V`) e contador de detecções para `GPIO 34` (IR saída cesto) e `GPIO 35` (IR chegada cabeça), com botão **Zerar Min/Max** e log a cada 1 s no Monitor Serial.
- **Nunca arma sozinho no boot:** os 3 ESCs iniciam em `1000 µs` (desarmado/parado) até comando explícito na interface.
- **Rampa suave ≥ 0,5 s:** variação máxima de `100%` em `0,8 s` (referência AIMY), evitando picos de corrente na fonte colmeia `12 V / 10 A`.
- **Partida escalonada:** ao sair de `0%`, os motores sobem com defasagem de `400 ms` entre si para proteger o OCP da fonte.
- **Espera de estabilização de 3 s** após armar/religar antes de sinalizar estado `PRONTO`.
- **Limite padrão de segurança em 60%:** exige confirmação explícita na interface para liberar até 100% (lembrando que 15 m/s ≈ 4.500 rpm ≈ ~38–45% do A2212 1000KV em 12 V).

## Como gravar e testar (PlatformIO)
1. Abrir a pasta `firmware/` no **VS Code + PlatformIO**.
2. **Fonte desligada (`IEC C14` OFF):** conectar o `ESP32 DevKit V1` por cabo micro-USB de dados e clicar em **Upload** (manter jumper da fileira `V` do shield `30P` em `3,3 V`).
3. No celular Android, conectar na rede Wi-Fi **`TT-Robot-Bancada`** (senha `ttrobot123`) e abrir **`http://192.168.4.1`** (ou acompanhar os IRs também no Monitor Serial em `115200`).
4. Seguir o passo a passo de segurança em [`docs/roteiro-bancada.md`](../docs/roteiro-bancada.md).
