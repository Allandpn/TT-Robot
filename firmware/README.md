# Firmware v0 — Bancada do Lançador (Fase 1.6)

Versão 0.1 — 02/12/2026 · Controle seguro dos 3 ESCs (`LittleBee 30A-S`) via página web no celular (Wi-Fi AP do ESP32) para os testes de bancada da Fase 1.6 e 1.7.

## Segurança implementada
- **Pinos livres no boot:** `GPIO 16` (ESC 1 — sup. 65,3°), `GPIO 17` (ESC 2 — esq. 185,3°), `GPIO 18` (ESC 3 — inf. 305,3°, conforme **DEC-047**), de acordo com [`docs/eletrica-e-pinagem.md`](../docs/eletrica-e-pinagem.md).
- **Nunca arma sozinho no boot:** os 3 ESCs iniciam em `1000 µs` (desarmado/parado) até comando explícito na interface.
- **Rampa suave ≥ 0,5 s:** variação máxima de `100%` em `0,8 s` (referência AIMY), evitando picos de corrente na fonte colmeia `12 V / 10 A`.
- **Partida escalonada:** ao sair de `0%`, os motores sobem com defasagem de `400 ms` entre si para proteger o OCP da fonte.
- **Espera de estabilização de 3 s** após armar/religar antes de sinalizar estado `PRONTO`.
- **Limite padrão de segurança em 60%:** exige confirmação explícita na interface para liberar até 100% (lembrando que 15 m/s ≈ 4.500 rpm ≈ ~38–45% do A2212 1000KV em 12 V).

## Como gravar e testar (PlatformIO)
1. Abrir a pasta `firmware/` no **VS Code + PlatformIO**.
2. Conectar o `ESP32 DevKit V1` por cabo micro-USB de dados e clicar em **Upload**.
3. No celular Android, conectar na rede Wi-Fi **`TT-Robot-Bancada`** (senha `ttrobot123`) e abrir **`http://192.168.4.1`**.
4. Seguir o passo a passo de segurança em [`docs/roteiro-bancada.md`](../docs/roteiro-bancada.md).
