# Compras, Recebimento e Impressões 3D

Versão 1.2 — 28/12/2026 · Atualizada na transição para montagem de bancada (A1 e impressões quase 100%, Lote 2 e miúdos de bancada OK; restam apenas **capacitores `1000 µF / 25 V`** e **fusível `T2A` / máx. `F2,5A–3A`** em loja local).

> Conferência dimensional no recebimento: `PEND-01` 100% encerrada em [`docs/medicoes-reais.md`](medicoes-reais.md).

---

## 1. Já comprado / disponível

### Fase 1 (conferido em 21/11/2026)
- **Mercado Livre:** rodas `Kyosho 36237-42B` (`4 un.` recebidas ✅), `ESP32 DevKit V1 30P`, fonte colmeia `12 V / 10 A`, 2 × buck `LM2596`, 2 × botoeira Metaltex CP1-E (uso na oficina, fora do robô), jumpers (120), paquímetro digital, protoboard 830, 10 conectores de alavanca 4 vias, testador de servo, 10 pares bullet `3,5 mm`.
- **AliExpress:** 4 × motores `A2212 1000KV`, 4 × ESCs `LittleBee 30A-S DSHOT`.
- **Shopee:** fusível lâmina `15 A` com porta-fusível.
- **Amazon:** insertos térmicos M3 `Ø 4,6 × 5,7 mm` (50 un.), Durepoxi.
- **Magazine Luiza:** cesto plástico (medido na **DEC-052**).
- **Já tinha:** bolas (60 + 50), rolamentos `608ZZ` (4 un.), buchas americanas M6 (100), fita de feltro adesiva, parafusos `M6 × 40`, rebitador, grampos sargento, interruptor, cabo de força de bancada, ferro de solda, multímetro, óculos de proteção.

### Fase 2 e Mira (21/11/2026)
- **AliExpress:** motorredutor `JGB37-520` 12 V 60 rpm com encoder Hall e suporte, 2 × flanges rígidas `6 mm`, LEDs IR 5 mm 940 nm (10 pares), placa de expansão ESP32 30P (S/V/G), 3 × servos `DS3218 PRO 20 kg 180°` (com braço alumínio 25T `alav = 20,0 mm`), 2 × buck `XL4015 CC/CV`, `XT60H` (5 pares), `MT60` (2 pares — reserva), emendas RJ45 keystone (3 un.), tomada IEC C14 com interruptor e porta-fusível.
- **Mercado Livre:** ponte H `BTS7960`, 2 × manípulos `M6 × 110 mm` (braçadeira da mesa), caixa de passagem termoplástica `25 × 19,6 × 10 cm` *(dispensada do robô pela **DEC-053** — eletrônica vai no fundo interno do cesto)*.
- **Cabos de rede prontos (21/11 — serão cortados ao meio):** 1 de `2 m` + 3 de `1 m` (quantidade informada pelo Allan em 31/12). Dois de `1 m` são cortados ao meio (rabichos da cabeça e cabos internos); o terceiro e o de `2 m` ficam inteiros para o Modo Chão.

### Pedido AliExpress (22/11/2026 — Black Friday)
- **Anel de LED `WS2812B`** 24 LEDs, White PCB, `Ø 72,7 / 52,8 mm` — 2 un. (1 + reserva).
- **Kit resistores 1/4 W 1% metal film DIYGBA** (300 pcs, 30 valores — inclui `150 Ω, 330 Ω, 3,3 kΩ, 10 kΩ`).
- **Cabos `JST XH 2,54 mm` 30 cm:** 1 pack 2P + 1 pack 3P (5 conjuntos cada).
- **`SN74AHCT125N` DIP-14** — 5 un.
- **Rolamentos `683ZZ` (3 × 7 × 3 mm) Standard** — pacote de 10.
- **Acopladores keystone RJ45 Cat6 fêmea-fêmea** — 3 un. brancos (total 6 emendas disponíveis; precisa de 4 com a **DEC-053**).
- **Fio de silicone paralelo (vermelho + preto) `16 AWG`** — 3 m (12 V da cabeça + extensor modo chão).
- **Extensões de servo JR fêmea → macho, 30 cm, 22 AWG** — 5 un.
- **Pontas para inserto térmico (adaptador + 6 pontas M2–M6, padrão 900M)** — testadas ✅.
- **Rótulas Mibidao M3 27 mm** — 4 un. (**reserva / plano B da mira**).
- **Organizador de cabos em velcro 5 m (preto)**.

---

## 2. Status — Impressão / Online / Bancada (28/12/2026)

- [x] **Impressora `Bambu Lab A1` + filamentos PETG (incl. translúcido)** — comprada e em uso ✅ (últimas 6 peças finais em impressão).
- [x] **Capacitor cerâmico `100 nF`** — recebido ✅ (confirmado na foto `104`, `Ø 5,6 mm`, p/ desacoplamento do `74AHCT125`).
- [ ] **Fusíveis de vidro `5 × 20 mm`, `2 A` retardado (`T2A`, 250 V)** — comprar na loja local junto com os capacitores *(atenção: `F12AL250V` é `12 A` rápido e não protege a fonte de `120 W`; na falta de `T2A`, pedir no máximo `F2,5A` ou `F3A` 250 V)*.
- [ ] **Soquete DIP-14 (`7,62 mm`)** — 1 un. (melhor 2), para a plaquinha do `SN74AHCT125N`. Comprar junto com os fusíveis, se o Allan não tiver.
- [ ] **2 patch cords de `1 m` ou `1,5 m`** (para Modo Chão), cores diferentes, Cat5e/Cat6 redondo **cobre puro (evitar CCA)**.
- [ ] **Cabo de força C13** (`≥ 3 × 0,75 mm²`, plugue NBR 14136 10 A) e **cabo micro-USB de dados** — conferir se já tem disponível na bancada.

## 3. Lote 2 — Rodas Opção B + Capacitores (28/12/2026)

- [x] **Sextavados `12 mm` alumínio com aperto, furo `5 mm`, espessura `5–6 mm` (kit 4)** — OK ✅.
- [x] **Porcas `M5` autotravantes** (+ trava-rosca azul) — OK ✅.
- [ ] **Capacitores eletrolíticos radiais `1000 µF / 25 V` corpo `Ø 10 mm` (`~4–5 un.`)** — compra em loja local de eletrônica (clipe interno da `capa_imp` modelado p/ padrão `Ø 10 × 17–20 mm`).

## 4. Compras locais

### Bancada / Fase 1
- [x] **Fio flexível de cobre (`2,5 mm²` e `1,0–1,5 mm²`) + termorretrátil + estanho + plaquinha perfurada pequena** — tudo certo ✅ (confirmado pelo Allan em 28/12).
- [ ] **Kit de parafusos M3** (6–30 mm) + porcas + arruelas + chave Allen `2,5 mm` (cabeça é toda M3: **12 × `M3 × 6 mm`** prendendo os 3 motores `A2212` na `placa` — respeitar prof. máx. segura `4,0 mm` da bobina!, **6 × `M3 × 10–12 mm` escareados** capa frontal pelo fundo, **3 × `M3 × 20–22 mm` escareados** prendendo o `disco_led` nas orelhas `42,7°` da capa, **3 × `M3 × 12–14 mm`** na `tampa_tras_escs` `h = 11 mm`, 8 × `M3 × 8` servos, 4 × `M3 × 12–16` bielas, 2 porcas M3 braços servos, 2 × `M3 × 14` tampa rente, 3 × `M3 × 12` tubo móvel, 4 M3 escareados colar).

### Fases 2 e 3
- [ ] **Kit c/ 2 tabuleiros em MDF `6 mm × 25 cm`** (conferir espessura real e planicidade) + seladora/verniz + cola branca/CA (**DEC-029 / DEC-044**).
- [ ] **Cano PVC esgoto `DN 50` + 2 curvas longas 90° DN 50**.
- [ ] **Parafusos M8 sextavados da mira:** **1 × `M8 × 40`** (giro — ponte alta) + **2 × `M8 × 25`** (inclinação) + 3 porcas M8 + arruelas M8.
- [ ] **Porcas e arruelas M6 da braçadeira da mesa (DEC-043):** **3 porcas sextavadas M6** (chave 10 mm — 2 capturadas dos manípulos + 1 do aperto traseiro `M6 × 40`) + **3 arruelas lisas M6**.
- [ ] **Fixação no cesto (`u_cesto` + suportes de parede — DEC-045/051/052):** **4 × `M5 × 20–25` escareados (DIN 7991) + 4 porcas sextavadas M5** (chave 8 mm, capturadas nas contra-chapas internas) + **6 × `M3 × 10–12` cabeça flangeada (ISO 7380-2)** para os 3 suportes curvos de parede (`90/180/270°`, +3 × p/ lâmina de saída) + **`5 × M3 × 14` escareados** prendendo o tabuleiro inferior MDF nos 3 suportes e na aba frontal da `contra_chapa_inf` (`11` insertos M3 extras) + demais M3 do kit (`4 × M3 × 16` escareados + 4 porcas M3 no painel frontal; `2 × M3 × 14` na trava `XT60H`; `4 × M3 × 14` escareados na união de `u_cano_trilho` + `u_cano_espiga`; `1 × M3 × 12` escareado na trava de segurança **DEC-032**) + **cola estrutural (epóxi bicomponente / cola PU / Durepoxi)** para fixar permanentemente as 2 curvas 90° PVC DN 50 nas espigas internas (`adaptador_pvc` e `u_cano_espiga`).
- [ ] **Pés de borracha antiderrapantes** para o fundo do cesto.
- [ ] **Passa-fios de borracha** (ou imprimir em TPU) para furos caixa ↔ cesto.
- [ ] **Compensado 15 mm** — somente se o fundo falso/contrapeso precisar.

## 5. Itens condicionais e opcionais (só comprar se os testes pedirem)

- **Condicionais:** ventoinha `40 × 40 × 10 mm 12 V` (se caixa aquecer); `Arduino Nano` (ponte USB para gravar Bluejay caso o ESP32 não sirva); tacômetro laser `DT-2234C+` (se Bluejay não rodar na LittleBee); motorredutor reserva `JGB37-520`; mola de compensação da inclinação; serra copo `50 mm` (se não tiver); placas de motor em ASA/nylon-CF por serviço ou alumínio (se PETG amolecer).
- **Opcionais:** buzzer ativo `5 V`; malha trançada ~10 mm (o velcro comprado pode bastar); botão de parada remoto NF (se fizer falta do lado do jogador).
- **Itens descartados definitivamente:** NEMA17, TMC2209, correias/polias, fins de curso, ventosas, conector GX16, insertos M4, adaptadores de hélice de reserva, alicate de crimpar RJ45, manípulo/alavanca de trava da cabeça.

## 6. Estimativa de impressões 3D (Bambu Lab A1, PETG)

Massa estimada de peças prontas: **~1,7–2,0 kg** (consumo total **2–3 kg** com testes, protótipos e suportes):
1. **Testes iniciais (rolo barato):** `cupom_teste`, `nariz_beta` + `tubo_beta` (~100 g), calços de teste angular, gabaritos de aperto (`δ = 0,75–2,25`).
2. **Cabeça e capa (~450 g):** corpo, 3 placas de motor M3, capa frontal inteira + disco Ø 84 + berço LED + difusor (PETG translúcido) + aro da boca + suportes ESC/IR.
3. **Mira e interface (~420 g):** placa fixa com ponte + suporte XL4015, garfo, mesas dos servos, alavanca, 2 bielas (`683ZZ`), colar `r 104` (~216 g), tampa rente (~26 g), batentes (TPU), `u_cesto`, `u_cano`, adaptador `U → PVC 50`.
4. **Cesto e coluna (~650 g):** 4 pedestais `H = 155 mm` (`683ZZ`), pista de rolamento, cúpula com estrias, cubo, copo/torre do motor, gabarito MDF (PLA), 3 lâminas (30°/40°/50°), defletor + braço, painel frontal, suportes curvos da caixa elétrica, braçadeira dupla da mesa, tampa isolante 220 V e buchas/passa-fios (TPU).
