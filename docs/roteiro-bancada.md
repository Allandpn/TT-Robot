# Roteiro de Bancada e Testes — Fases 1.5, 1.6 e 1.7

Versão 2.1 — 31/12/2026 · **A ordem de trabalho agora é a de [`plano-eletronica.md`](plano-eletronica.md) (DEC-057); se houver diferença, vale o plano.** · **Guia passo a passo para iniciante em eletrônica**, sincronizado com **DEC-048 / DEC-052 / DEC-053** e [`docs/eletrica-e-pinagem.md`](eletrica-e-pinagem.md) (v9.0). Cada estágio é testado **isolado** na bancada e validado no multímetro antes de ligar o próximo módulo.

> **Segurança obrigatória em todas as etapas:**
> - **220 V:** mexer na ligação AC **sempre com o cabo fora da tomada**; usar fusível **`T2A`** (`5 × 20 mm`, ou máx. `F2,5A–3A` — **nunca** `10 A` ou `12 A`), carcaça metálica da fonte no **terra (PE)** e bornes AC protegidos sob a **`tampa_220v_imp`** (**DEC-053**).
> - **Gravação USB no ESP32:** tirar **da tomada** a fonte colmeia **e** a fonte de treino, e soltar o `+5 V` do `LM2596 nº 1`, antes de plugar o cabo micro-USB no PC.
> - **Rodas girando:** **óculos de proteção obrigatórios**, capa frontal fechada ao testar com rodas e esperar parada total antes de aproximar a mão.

---

## 1. Fase 1.5 — Montagem elétrica de bancada em 6 estágios isolados

### Estágio 1 — Conferência a frio + 220 V seguro + Fonte `12,0 V` (SEM eletrônica conectada!)
1. **Trocar o fusível da tomada `IEC C14`:** retirar o fusível original de `10 A` e instalar **`T2A` (`5 × 20 mm`, 2 A retardado, 250 V)** (ou na falta de retardado local, no máximo `F2,5A` ou `F3A` 250 V — nunca `F12A`).
2. **Conferência de continuidade (cabo fora da tomada!):** com o multímetro no bipe, confirmar que `Fase (L)` e `Neutro (N)` **não** encostam no `Terra (PE)` nem na carcaça metálica da fonte, e que o pino central do cabo C13 dá continuidade firme com o terminal terra da carcaça da fonte.
3. **Montagem segura na fonte colmeia (`DEC-053`):** ligar `L`, `N` e `PE` vindos da `IEC C14` nos bornes AC da fonte e **encaixar a `tampa_220v_imp`** (que cria barreira física de `2,0 mm` separando `220 V` de `12 V`).
4. **Barramento `12 V`:** conectar a saída `+12 V` da fonte passando pelo **fusível lâmina `15 A`** até o conector de alavanca do barramento `+12 V / GND` (observar polaridade de `XT60`: seguir as marcas `+` e `−` gravadas no próprio corpo, nunca o formato, porque as fontes divergem sobre qual lado é o positivo; capacitores `1000 µF / 25 V`: faixa clara = `−`).
5. **Primeira energização:** ligar na tomada e acionar o interruptor da `IEC C14`. Medir no multímetro DC (`20 V`) e ajustar o trimpot da fonte colmeia para **`12,00 V` (±0,1 V)**. Desligar a chave `IEC` e aguardar a tensão zerar.

### Estágio 2 — Pré-regulagem dos 3 conversores buck (EM VAZIO — nenhuma carga ligada!)
1. Com a chave `IEC` desligada, conectar a entrada `IN+ / IN−` dos **2 × `LM2596`** e do **`XL4015`** ao barramento `12 V` (saídas `OUT+ / OUT−` 100% livres!).
2. Ligar a `IEC`, medir com o multímetro na saída de cada placa e girar os trimpots com calma até travar exatamente:
   - **`LM2596 nº 1` (ESP32 + sensores):** **`5,05 V`** (`5,0–5,1 V`).
   - **`LM2596 nº 2` (anel de LED + `SN74AHCT125N`):** **`5,05 V`** (`5,0–5,1 V`).
   - **`XL4015` (servos `DS3218 PRO` na cabeça):** **`6,50 V`** (**DEC-019**). O limite de corrente **não se ajusta em vazio**: seguir a etapa 3.3 do plano.
3. Marcar cada placa com etiqueta (`BUCK1-ESP`, `BUCK2-LED`, `XL-SERVOS`), pingar uma gotinha de esmalte/cola leve nos trimpots para não desregularem com vibração e desligar a `IEC`.

### Estágio 3 — Plaquinha perfurada (`SN74AHCT125N`) + Lógica isolada (`ESP32` + LED + IR)
1. **Conferir a plaquinha do `SN74AHCT125N` (DIP-14) antes de energizar:**
   - Capacitor cerâmico **`100 nF`** (amarelo `104`) soldado **colado entre pino 14 (`+5 V` do `LM2596 nº 2`) e pino 7 (`GND`)**.
   - Canais ativos: `1 (/1OE pino 1 → GND, 1A pino 2 ← GPIO 22, 1Y pino 3 → LED DIN)`, `2 (/2OE pino 4 → GND, 2A pino 5 ← GPIO 19, 2Y pino 6 → Servo Giro)`, `3 (/3OE pino 10 → GND, 3A pino 9 ← GPIO 21, 3Y pino 8 → Servo Inclinação)`.
   - **Canal 4 não usado (CHECK DUPLO!):** **`pino 13 (/4OE) = GND`** e **`pino 12 (4A) = GND`**, pino 11 (`4Y`) livre — **JAMAIS aterrar o pino 3 (`1Y`)!**
2. **Conferir o shield 30P do ESP32 (`S/V/G`):** jumper da fileira `V` travado em **`3,3 V`**; nenhum fio de `5 V` ou `6,5 V` ligado na fileira `V`.
3. **Teste dos 3 canais do `74AHCT125N`:** alimentar `ESP32` (`LM2596 nº 1`) e `74AHCT125N` (`LM2596 nº 2`); aplicar `3,3 V` nas entradas (pinos 2, 5, 9) e confirmar **`~5,0 V`** nas saídas (pinos 3, 6, 8) com o multímetro — e `0 V` quando em `GND`.
4. **Teste do anel `WS2812B`:** conectar **`GND` antes do `+5 V`**, resistor **`330 Ω`** junto ao `DIN` e capacitor **`1000 µF / 25 V`** nos pinos de alimentação do anel; testar com brilho limitado a **`20–30%`** (~0,4 A).
5. **Teste dos 2 pares IR (`5 mm`):** confirmar no multímetro (escala de diodo/resistência sob luz) se o receptor é fototransistor ou fotodiodo; montar com emissor em `150 Ω` (`3,3 V`) e receptor com pull-up `10 kΩ` (`3,3 V`) em `GPIO 34` / `GPIO 35`, validando a variação limpa ao passar uma bola na frente.

### Estágio 4 — Alimentador fora do disco (`BTS7960` + `JGB37-520` + Encoder `3,3 V`)
1. **Conferir o cabo `PH2.0 6P` do motorredutor `JGB37-520`:** ler diretamente no **silkscreen da placa verde do motor** a ordem real de `M+, Vcc, A, B, G, M−` (nunca confiar só na cor do fio!).
2. Ligar `Vcc` do encoder **estritamente em `3,3 V`** (em `5 V` queima `GPIO 32 / 33`!) e `A/B` nos `GPIOs 32 / 33`.
3. Ligar `M+ / M−` na saída da ponte H `BTS7960` e os sinais `RPWM (GPIO 25)`, `LPWM (GPIO 26)`, `R_EN + L_EN (GPIO 27)` no ESP32.
4. Alimentar o `VCC` lógico da `BTS7960` em **`3,3 V` desde o início** e pôr `10 kΩ` de `GPIO 27` para `GND` (**DEC-058**).
5. Testar avanço, reversão e contagem de pulsos do encoder **com o motor solto na bancada**. **Confirmar qual polaridade faz o eixo girar no sentido ANTI-HORÁRIO visto de cima** (obrigatório para toda a geometria da cunha/lâmina do alimentador!).

### Estágio 5 — Motores brushless (`LittleBee 30A-S` + `A2212`) — UM POR VEZ, SEM RODAS!
1. Soldar conectores bullet `3,5 mm` nos 4 motores `A2212 1000KV` e 4 ESCs `LittleBee 30A-S`. Alimentar 1 ESC por vez no barramento `12 V` (com capacitor `1000 µF / 25 V` próximo).
2. Fixar o motor firmemente na bancada **sem adaptador e sem roda!**
3. Ligar apenas **sinal (`S`) + `GND`** do ESC no **testador de servo** em modo manual (`0%` / pulso mínimo) — isolar/não usar fio positivo se houver.
4. Energizar pela `IEC`, ouvir os bipes de inicialização e subir devagar o potenciômetro.
5. Conferir sentido de giro (inverter quaisquer 2 dos 3 fios fase do motor inverte o sentido), vibração e aquecimento em vazio. Repetir nos 4 conjuntos e **separar o motor mais ruidoso/vibrante como reserva**.
6. **Conferir frenagem ativa (*damped light*):** garantir que desacelerações sejam suaves (desativar/suavizar *damped light* se disponível no configurador BLHeli/Bluejay, para não gerar picos de retorno na fonte colmeia).

### Estágio 6 — Comissionamento dos servos da Mira B (`2 × DS3218 PRO`) — SEM BIELAS!
1. **Com os servos soltos (SEM braços 25T e SEM bielas `683ZZ` acopladas!)**, alimentar os `2 × DS3218 PRO` pelo `XL4015` já regulado em **`6,50 V`**, limite `1,5 A` (sobe para `3,0–3,5 A` na etapa 6.2) e ligar os sinais vindos do `SN74AHCT125N` (`GPIO 19` = Giro, `GPIO 21` = Inclinação). O negativo do servo vai no `OUT−` do `XL4015`; o `GND` do sinal vai no `IN−`. **Não unir os dois (DEC-058).**
2. Comandar ambos para a posição central (**`90°` = zero mecânico**).
3. Validar direção de comando conforme convenção oficial **DEC-048**:
   - **Inclinação:** comando **negativo (`-`)** move para **CIMA** (batente PETG em **`-26°`**); comando **positivo (`+`)** move para **BAIXO** (batente PETG em **`+33°`**).
   - **Giro:** batentes PETG em **`±32,5°`**.
4. Somente após conferir que o zero e os sentidos estão corretos: montar os braços de alumínio `25T` alinhados no furo **`alav = 20,0 mm`**, montar as bielas `683ZZ` (com todas as **buchas de anel interno** de `b_buchas_imp`!), e testar em passos pequenos de **`5°` em `5°`**, confirmando que os limites de software param **antes** de encostar nos batentes de PETG.

---

## 2. Fase 1.6 — Validação de Firmware v0 e Bluejay / DSHOT

1. **Tirar as duas fontes da tomada e soltar o `+5 V` do `LM2596 nº 1`** antes de conectar o USB do PC, gravar [`firmware/src/main.cpp`](../firmware/src/main.cpp) (PlatformIO) no `ESP32 DevKit V1` (`GPIO 16, 17, 18` em PWM 200 Hz com rampa `0,8 s`; **a v0.2 não pode girar motores antes das correções da seção 4 do plano**), desconectar o USB e então energizar pela `IEC`.
2. Verificar no boot/reset que nenhum ESC ou servo recebe pulso espúrio (motores 100% desarmados até comando explícito).
3. **Teste obrigatório do cabo RJ45 longo (`2 m` — simulando Modo Chão):**
   - Sempre conferir **`XT60` plugado** e **`SINAL` no `SINAL` / `LED` no `LED`** (com o bloco duplo *poka-yoke* `23,0 mm`).
   - Validar primeiro em **PWM 200 Hz** (estável mesmo com `ESC 2` e `ESC 3` dividindo o par Verde).
   - Ao testar **Bluejay / DSHOT bidirecional (`PEND-05`)**: testar primeiro curto na bancada e depois obrigatoriamente passando pelo **cabo extensor de `2 m`** por 5 minutos com os 3 motores rodando. Se houver perda de pacotes/CRC por diafonia no cabo longo, permanecer no **Plano B (AIMY: PWM / DSHOT unidirecional + tabela calibrada com tacômetro)**.
4. Confirmar **rampa de aceleração e desaceleração ≥ `0,8 s`**, **partida escalonada (`400 ms`)** e **espera de `3 s`** após armar antes de liberar disparo.

---

## 3. Fase 1.7 — Testes físicos do lançador (CAPA FRONTAL FECHADA + ÓCULOS!)

1. **Concentricidade e fixação das rodas (Opção B):** usar as 3 rodas `Kyosho 36237-42B` pareadas (`64,3 / 64,5 / 64,6 mm`; `64,9 mm` fica de reserva), furo central alargado para `Ø 5,2 mm`, sextavados `12 mm` (furo `5 mm`) + **porcas `M5` autotravantes + trava-rosca azul**. Subir gradualmente até ~4.500 rpm com a capa frontal fechada e óculos de proteção. **Parar imediatamente se houver vibração forte.**
2. **Calibração de aperto (`δ = 1,25 mm` inicial → aperto `Ø 37,5 mm`):** ajustar radialmente as 3 placas de motor (`M3 × 6 mm` nos motores — nunca mais longo que `6 mm` p/ não encostar na bobina!) e disparar 20 bolas manuais medindo o desvio-padrão do ponto de queda na mesa (meta `≤ 5 cm`).
3. **Medição de efeito máximo (meta `60 r/s` mín., `100 r/s` alvo):**
   - Pintar faixa escura equatorial em 3 bolas de teste e filmar lateralmente em **câmera lenta (`240 fps`)** no topspin e backspin máximos (`r/s = 240 / quadros_por_volta`), anotando junto a velocidade entre 2 marcas de `1 m`.
4. **Queda e recuperação de RPM por bola:** confirmar recuperação em `< 0,5 s` após passagem da bola.
5. **Teste térmico (`PEND-07`):** rodar `15–20 min` contínuos e monitorar temperatura dos `A2212`, das 3 placas de motor em PETG (`Tg ~70 °C`) e do fundo interno do cesto (`DEC-053`). Se as placas dos motores passarem de `~55–60 °C`, refazer apenas essas 3 placas pequenas em ASA/nylon-CF ou alumínio.
