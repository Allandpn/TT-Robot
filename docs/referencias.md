# Referências — Mercado, Open Source, TT-Robot e Estética

Versão 1.0 — 02/12/2026 · Consolida `referencias-mercado-e-opensource.md`, `referencias-capas.md` e as 4 fotos de referência do TT-Robot adicionadas em 02/12/2026.

---

## 1. TT-Robot by CBTM (referência arquitetural principal)

Startup nascida em universidade de Santa Catarina, licenciada pela CBTM (PVC + impressão 3D, fonte 12 V / 6 A, 4 motores independentes na v3.0, app Bluetooth, 120–150 bolas, ~R\$ 3.200–3.855).
- Links: https://www.drivett.com.br/tt-robot-by-cbtm-com-4-motores · Manual: https://www.slideshare.net/slideshow/manual-ttrobot-by-cbtmpdf/252235895

### Fotos de referência arquivadas no repositório
- [`tt_robot_modo_chao.png`](imagens/referencias/tt_robot_modo_chao.png) — Vista geral do modo chão: cesto preto no piso, curva PVC 50 saindo bem acima do fundo, tubo vertical preso na borda da mesa, cabeça a ~20 cm acima do tampo.
- [`tt_robot_encaixe_cabeca_cano.png`](imagens/referencias/tt_robot_encaixe_cabeca_cano.png) — Encaixe vertical da cabeça no suporte em U preto na ponta superior da curva PVC 50 + aba superior da braçadeira apoiada sobre o tampo.
- [`tt_robot_altura_cesto_bracadeira.png`](imagens/referencias/tt_robot_altura_cesto_bracadeira.png) — Proporção da altura da saída no cesto (~35–40% do fundo, confirmando nosso `H = 155 mm` / saída `180 mm`), conexão do cabo abaixo do suporte U e braçadeira dupla apertada sob a saia da mesa.
- [`tt_robot_adaptador_u_pvc.png`](imagens/referencias/tt_robot_adaptador_u_pvc.png) — Confirmação exata da troca Modo Mesa ↔ Modo Chão: `u_cesto` fixo no cesto com conector logo abaixo; placa macho na curva inferior do tubo PVC deslizando no `u_cesto`; `u_cano` fêmea na curva superior (sobre a mesa).

### Lições incorporadas
- Alimentador em dois discos (piso fixo + disco giratório com 2 cavidades em cunha) + lâmina de saída curva + nervuras/estrias no disco.
- Cabeça como módulo destacável com interface única em trilhos em U no cesto e no topo do cano + placa adaptadora `U → PVC 50`.
- Mira por 2 servos padrão e rodas de espuma (substituíram rodas rígidas impressas do protótipo inicial).
- Diferença intencional no nosso projeto: 220 V e fonte isolados numa caixa elétrica externa atrás do cesto (em vez de dentro do balde).

---

## 2. Projetos Open Source e CAD medido

### AIMY — Max Planck Institute (ICRA 2023, licença BSD-3) ★ base do lançador e da Mira B
- Hardware (STEP via Git LFS): https://github.com/intelligent-soft-robots/ball_launcher_hardware · Controle: https://github.com/intelligent-soft-robots/ball_launcher_beepy · Paper: https://arxiv.org/abs/2210.06048
- **Medições do `launch_unit.STEP`:** 3 rodas Butterfly Ø 99 × 22,5 mm a 120°; motores T-Motor MN5008 + ESC AIR 40A; aperto testado Ø 35,3–38,6 mm (usado Ø 36,0, `δ = 2,0 mm` — mais apertado piorou dispersão); placas separadas por motor com rasgos ±5 mm; pivô no cruzamento dos eixos no centro da bola; giro por servo fora do eixo com haste e 2 rótulas IGUS; inclinação por atuador linear.
- **Desempenho e firmware:** até 15,4 m/s e 192 r/s; dispersão σ = 0,7–2,3 cm; **sem leitura de rpm** (curvas medidas por motor); rampa das rodas ≥ 0,5 s e espera ~3 s após religar.

### Rhea — TCC Universidade de Tartu (2024, CC BY-NC-ND — apenas estudo)
- Link: https://dspace.ut.ee/items/0b823408-815c-4fba-bc23-a508f055c488
- 3 BLDC de drone a 120°, tubo da bola `Ø 42 mm`; roda mais firme (silicone Shore A 22) mais precisa que macia (Shore A 5); precisão σ = 2,8–4,3 cm (vs. Amicus Prime 1,7–2,6 cm); capa protetora adicionada após rodas soltarem; atenção à bola voltando no tubo em inclinação positiva.

### Outros projetos open source / makers
- **olevasseur/ping-pong-ball-thrower (MIT):** https://github.com/olevasseur/ping-pong-ball-thrower — referência de boas práticas em OpenSCAD paramétrico (`assert()`, seletor de peça, folga 0,2 mm).
- **MAKE 06/2022 PingpongTrainer:** https://github.com/MakeMagazinDE/PingpongTrainer — curvas trocáveis (avaliadas e descartadas no nosso projeto após Mira B cobrir toda a faixa).
- **RetroBuiltGames (YouTube):** cesto IKEA + 2 rodas RC + disco perfurado + PCB própria com ESP32.
- **Solvete / sarkeraumio:** referências menores com ESP32 + brushless.
- **Lacuna do ecossistema open source:** nenhum projeto aberto resolve a coleta + elevador em coluna → desenvolvimento próprio inspirado no TT-Robot.

---

## 3. Benchmarks comerciais (mira, desempenho e app)

| Modelo | Inclinação | Giro | Desempenho / Notas |
|---|---|---|---|
| **PongBot Nova S Pro** (~US\$ 300) | Trajetória −20° a +30° (manual) | ±22° auto | 2 rodas, 2–15 m/s, 60 r/s, 30–90/min; protocolo BLE aberto pela comunidade (https://smee.github.io/nova-s-custom-drills/index.html) |
| **PongBot Omni / Halo S Pro** (~US\$ 1.100–1.500) | −20° a +40° auto (Halo) | ±22° auto | 2–15 m/s, **100 r/s**, efeito 360°, 30–90/min, troca ~0,66 s |
| **Pusun Dora / Dora Max** | −30° a +30° | ±30° | Robô de chão |
| **Butterfly Amicus Prime** (~US\$ 2.000) | −20 a +12 (escala manual) | 17 posições | 3 rodas, 4 alturas de cabeça, 5–120/min, Scatter, Place/Type RND, pausa de saque 1,5 s, intervalado |
| **Power Pong Omega** | Contínua no app | Contínua no app | 4 alturas, 10–120/min, calibração profundidade (~40 cm da linha) + simetria E/D (≤ 5 cm) |

**Ideias para o nosso App (Fase 6):** sequência de bolas configuráveis (velocidade, efeito 360°, zona, trajetória), modos aleatórios (Scatter, Place RND, Type RND), pausa antes do saque (1–3 s), treino intervalado e rotina guiada de calibração de profundidade e simetria.

---

## 4. Referências estéticas das capas e anel de LED

- **Referências estudadas:** SkyradarPI (anel com indicador visual de orientação do efeito), PingBrothersTR (círculo laranja com ponteiro), Newgy 2050, Suzi S201, PongBot Nova S Pro (duas barras laranja) e PongBot Omni S Pro (anel de luz na boca).
- **Layout final aprovado (21–22/11/2026):**
  - **Frente:** triângulo de pontas arredondadas (`R = 48 mm`, borda `R 10`, parede `2,4 mm`, ~198 × 207 mm, impressão inteira na A1) + **disco frontal `Ø 84 mm`** com aro na boca `Ø 46 mm` + **anel `WS2812B` de 24 LEDs (`Ø 72 / 54 mm`)** atrás de difusor translúcido (`~1,5 mm`, LEDs 6–8 mm atrás para luz contínua).
  - **Traseira:** colar redondo `r = 104 mm` / parede `1,8 mm` com tampa fixa rente (`fresta 0,8 mm`) e traseira aberta virada para o cesto. Cano transparente descartado.
- **Funções do anel de LED no firmware (Fase 5 — brilho limitado a ~30% ≈ 0,4 A):**
  - **Direção do efeito:** arco aceso (~5 LEDs) apontando o eixo do efeito.
  - **Cor por tipo de efeito:** cores fixas para topspin, backspin, sidespin e sem efeito (tabela a definir — **PEND-11**). Velocidade indicada por preenchimento/intensidade (para não conflitar com a cor do efeito).
  - **Modo sem dica:** desliga antecipação do efeito (mostra apenas estado/erro).
  - **Contagem regressiva:** luz percorre o anel antes do disparo.
  - **Erro / travamento:** vermelho piscando (integrado à detecção encoder + IR).

---

## 5. Impressão 3D — Manuais e Orientações Oficiais Bambu Lab

- **Bambu Lab Academy (A1 / Bambu Studio — PT-BR):** https://bambulab.com/pt-br/support/academy/6/course/995323256069713920/chapter/98
- **Regra de consulta:** buscar sempre as orientações oficiais da Bambu Lab nos manuais e cursos da Bambu Lab Academy acima antes de definir ou ajustar procedimentos de operação, calibração, perfis de filamento/fatiamento e manutenção da **Bambu Lab A1**.

