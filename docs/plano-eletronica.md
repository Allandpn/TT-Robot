# Plano da Eletrônica em Blocos

Versão 1.1 — 31/12/2026 (soldas primeiro, só com a fonte colmeia) · Ordem de trabalho da parte elétrica e do firmware (**DEC-057**). Este arquivo diz **o que fazer e em que ordem**. A pinagem continua em [`eletrica-e-pinagem.md`](eletrica-e-pinagem.md), o detalhe dos estágios em [`roteiro-bancada.md`](roteiro-bancada.md) (se a ordem ou um valor divergir, **vale este plano**) e as medidas em [`diario-bancada.md`](diario-bancada.md).

## Visão geral proposta (aguarda aprovação do Allan)

Substitui a numeração `S` e `E0` a `E13` depois de aprovada. Parte dos estágios do [`roteiro-bancada.md`](roteiro-bancada.md). A última coluna aponta onde está hoje o detalhe técnico, abaixo. Nenhum passo de bancada é dado antes da aprovação.

| Bloco | Etapas | Quando | Detalhe atual |
|---|---|---|---|
| **1. Soldas e cabos, sem energia** | 1.1 Treino de solda · 1.2 Conectores de força XT60 · 1.3 Cabos de rede RJ45 · 1.4 Plaquinha `SN74AHCT125N` · 1.5 Fios dos conversores e da ponte H · 1.6 Conectores dos motores e ESCs | agora | S, E2 |
| **2. ESP32 e sensores, só no USB** | 2.1 Gravar e testar o ESP32 · 2.2 Testar a plaquinha · 2.3 Testar os sensores IR | agora | E0 a E3 |
| **3. Fonte e conversores** | 3.1 Ligar tomada e fonte e conferir desligado · 3.2 Primeira ligação e ajuste em 12 V · 3.3 Ajustar os 3 conversores · 3.4 Anel de LED | 3.1 agora; o resto espera fusíveis e capacitores | E7, E4, E9 |
| **4. Motor do disco, na bancada** | 4.1 Encoder · 4.2 Ponte H e motor nos 2 sentidos | depois do bloco 3 | E5 |
| **5. Motores do lançador, sem rodas** | 5.1 Corrigir o firmware (Claude) · 5.2 Testar cada ESC e motor · 5.3 Os 3 motores juntos | 5.1 agora; o resto depois do bloco 3, com capacitores | E8, seção 5 |
| **6. Mira** | 6.1 Servos soltos · 6.2 Bielas e limites | depois do bloco 3 | E6, E11 |
| **7. Montagem no cesto e testes finais** | 7.1 Eletrônica no fundo do cesto · 7.2 Cabeça e cabos · 7.3 Disco com bolas · 7.4 Lançador com rodas e bola | depois dos blocos 1 a 6 | E10, E12, E13 |

## 1. Como cada bloco funciona

1. **Ficha.** O Claude entrega um passo por vez: o que ligar, o que medir e o valor esperado.
2. **Montagem desligada.** O Allan monta e manda foto.
3. **Conferência a frio.** Multímetro com tudo desligado: sem curto entre `+` e `GND`, polaridade certa.
4. **Revisão independente.** O `auditor-bancada` responde `LIBERADO` ou `BLOQUEADO`. Sem `LIBERADO`, não energiza.
5. **Primeira energização com corrente limitada**, usando antes a peça reserva quando existir.
6. **Medidas no diário** e commit. Só então abre o próximo bloco.

Papéis: `eletronica-projetista` prepara, `robotica-firmware` cuida do código e do movimento, `auditor-bancada` tenta reprovar. Quem prepara nunca aprova.

## 2. Regras que valem sempre

1. **Mexeu em fio, está desligado.** Tomada fora, e barramento abaixo de `1 V` no multímetro.
2. **Nada novo direto na fonte de 10 A.** Ela entrega corrente para queimar qualquer placa. Primeiro na fonte de treino (bloco E4).
3. **PC nunca conectado com 12 V presente.** Para gravar: fonte colmeia fora da tomada. Depois solte o PC e use a página Wi-Fi. Nos testes, o ESP32 fica num carregador de celular de 2 pinos. Nunca USB e `BUCK1-ESP` ao mesmo tempo.
4. **Regular em vazio, medir, etiquetar, só depois ligar carga.**
5. **`GND` primeiro ao ligar, por último ao soltar.**
6. **Um componente novo por vez.**
7. **Ponta do multímetro sempre volta para `V`.** Esquecida em `10 A`, ela vira um curto na próxima medida.
8. **Jumper `V` da placa de expansão nunca sai de `3,3 V`**, e nenhum plugue de servo ou ESC encaixa nela: só o fio de sinal.
9. **Desligue na hora** se: cheiro, fumaça, estalo, placa quente demais para manter o dedo, tensão fora da faixa ou limite de corrente atuando sem motivo.

## 3. Blocos

| Bloco | O que fica provado | Alimentação | Precisa de | Quando |
|---|---|---|---|---|
| **E0** Inventário e ferramentas | Tudo identificado, multímetro confiável, PlatformIO instalado | nenhuma | — | **agora** |
| **S** Soldas a frio | Cada solda firme, com continuidade e sem curto | nenhuma | — | **agora, primeiro** |
| **E1** ESP32 sozinho | Placa boa, grava e abre a página | USB do PC | E0, cabo micro-USB de dados | **agora** |
| **E2** Plaquinha `SN74AHCT125N` | 3 canais convertem 3,3 V em 5 V | 5 V do pino `VIN`, via USB | E1 | **agora** |
| **E3** Sensores IR | Os 2 pares detectam a bola | 3,3 V, via USB | E1 | **agora** |
| **E7** Fonte 220 V | `12,0 V` com aterramento conferido | rede | `T2A`, 1 capacitor | semana que vem |
| **E4** Fonte de treino e bucks | `~10,5 V` com corrente limitada; 3 bucks regulados | colmeia + `XL4015` nº 2 | E7, fusível de `3 A` | semana que vem |
| **E5** Ponte H e motor do disco | Gira nos 2 sentidos e conta pulsos | treino, `1 A` | E1, E4, firmware E5 | semana que vem |
| **E6** Servos sem bielas | Centro e sentido certos | treino, `2 A` → `XL-SERVOS`, `1,5 A` | E2, E4, firmware E6 | semana que vem |
| **E8** ESCs e motores sem rodas | 4 conjuntos bons, 1 por vez | treino, depois colmeia | E7, capacitores, fusível de `5 A`, firmware E8 | semana que vem |
| **E9** Anel de LED | Acende a 20% | `BUCK2-LED` | E2, E4, capacitores, firmware E9 | semana que vem |
| **E10** Montagem no cesto | Cabos RJ45 pino a pino, módulo a módulo | colmeia | E1 a E9 | depois |
| **E11** Mira com bielas | Curso inteiro sem tocar os batentes | colmeia | E10 | depois |
| **E12** Disco montado com bolas | Avanço, travamento e reversão com carga | colmeia | E10 | depois |
| **E13** Lançador completo | 3 motores juntos, depois rodas, depois bola | colmeia | E11, E12, capa fechada, óculos | depois |

**Ordem:** S e E0 → E1 a E3 (só USB) → E7 → E4 → E5, E6, E8 e E9 → E10 a E13. Os números não mudaram para manter as referências.

Adiantar também, sem energizar: conferir no bipe a ligação `IEC` → fonte (E7) com o cabo fora da tomada. Tirar desde já o fusível de `10 A` da `IEC`, para ninguém ligá-la por engano.

## 4. Passos de cada bloco

### S — Soldas a frio, da mais simples à mais delicada
Nada é energizado neste bloco. Trabalhe em lugar ventilado, com óculos, e lave as mãos no fim. Solde os fios **antes** de encaixar o conector no plástico do cesto, porque o PETG amolece perto de `70 °C`.

| Passo | Solda | Por que nesta ordem |
|---|---|---|
| **S1** | Treino: 3 emendas de fio com termorretrátil e 3 resistores do kit na sobra da placa perfurada | Só usa sobra |
| **S2** | `XT60` do painel e do rabicho da cabeça | Barato, solda grossa. Encaixar macho e fêmea durante a solda, para o plástico não entortar os pinos |
| **S3** | Rabichos RJ45, com continuidade dos 8 fios | Fio fino, ainda barato |
| **S4** | Plaquinha do `SN74AHCT125N` com soquete (passos 1 a 5 do E2) | Primeira placa |
| **S5** | Fios de entrada e saída dos `LM2596` e `XL4015` | Placa pronta, trilhas maiores |
| **S6** | Conectores bullet dos motores e ESCs, começando pelo conjunto **reserva** | Mais caro, por último |

Aprovação de cada solda: brilhante e em cone, fio não se move ao puxar, bipe toca de ponta a ponta (menos de `0,5 Ω`) e **não** toca com o vizinho.

### E0 — Inventário e ferramentas
1. Fotografar frente e verso de cada placa, com o texto legível.
2. Testar o multímetro: pilha nova (`~1,5 V`), bipe e escala `10 A` (conferir o fusível interno).
3. Instalar VS Code + PlatformIO, abrir a pasta `firmware/` e compilar.
4. Dizer o que já está montado ou soldado. O que já foi ligado entra no diário como "a conferir".

### E1 — ESP32 sozinho
0. **Bloqueado até conferir a placa:** na foto de 31/12, um componente pequeno ao lado do botão `EN`, perto do `VIN`, parece solto de um lado.
1. Fora da placa de expansão, sem nenhum fio. Conferir que `3V3` e `GND` não estão em curto.
2. Ligar no USB. Medir `3V3`: `3,2 a 3,4 V`. Medir e anotar `VIN`.
3. Gravar o firmware v0.2 e abrir `http://192.168.4.1`. Não há motor ligado, então os botões são inofensivos.
4. Nesta placa, `GPIO 16` está escrito `RX2`, `GPIO 17` está `TX2`, `GPIO 36` está `VP` e `GPIO 39` está `VN`. Os demais são `D` + número.
5. Encaixar na expansão desligada, jumper `V` em `3,3 V`, e medir a fileira `V` (`3,2 a 3,4 V`) antes de ligar qualquer sensor.

### E2 — Plaquinha `SN74AHCT125N`
1. Soldar com **soquete** se houver, `100 nF` entre os pinos 14 e 7, e pinos 1, 4, 10, 12 e 13 em `GND`.
2. **`10 kΩ` para `GND`** nas entradas 2, 5 e 9 e nos `GPIOs 16, 17 e 18`. Seguram tudo parado enquanto o ESP32 inicia.
3. **`330 Ω` em série** nas saídas 6 e 8 (servos) e nos 3 sinais dos ESCs. Limitam a corrente se os cabos RJ45 forem trocados.
4. **`150 Ω` do emissor IR da cabeça antes do pino 7 do cabo**, e não na cabeça. Sem isso, cabos trocados põem o `3,3 V` do ESP32 em curto. No pino 8, `10 kΩ` para `3,3 V` e `1 kΩ` em série até o `GPIO 35`.
5. Sem o CI no soquete, conferir no bipe cada pino e a ausência de curto entre 14 e 7.
6. Energizar o pino 14 pelo **pino `VIN` do ESP32** ligado no USB. O jumper continua em `3,3 V`. Com os GPIOs soltos, levar cada entrada a `3,3 V` por um jumper → saída no máximo `0,2 V` abaixo da tensão medida no pino 14. Entrada em `GND` → menos de `0,2 V`.

### E3 — Sensores IR
1. Medir de novo a fileira `V`: `3,2 a 3,4 V`.
2. Identificar emissor e receptor. Emissor com `150 Ω` em `3,3 V`; receptor com `10 kΩ` para `3,3 V`.
3. Medir o nó do sinal **antes** de ligar nos `GPIOs 34 e 35`: abaixo de `1,5 V` com o feixe livre, acima de `1,8 V` bloqueado, nunca acima de `3,3 V`.
4. Passar a bola 20 vezes devagar e conferir 20 detecções. Isso não prova a bola rápida, que será testada no E13.

### E4 — Fonte de treino e bucks
A colmeia aprovada no E7, um fusível lâmina de `3 A` e o segundo `XL4015` viram uma fonte de bancada com limite de corrente. Tampa de 220 V sempre encaixada.

1. Colmeia desligada: medir se o `−` da saída tem continuidade com o terra (`PE`) e anotar. Se tiver, nenhum outro aparelho aterrado, como o PC, encosta no circuito.
2. Ligar a colmeia, pelo fusível de `3 A`, na entrada do `XL4015` nº 2 sem carga e regular a saída em `10,5 V`. Ele só abaixa a tensão, e a saída máxima fica cerca de 1 V abaixo da entrada.
3. Limite de corrente: girar o trimpot de corrente ao **mínimo**, pôr o multímetro em `10 A` na saída e subir devagar até `0,5 A`, por menos de 10 s de cada vez. **Esse curto pelo multímetro só vale na saída do `XL4015`**, nunca nos `LM2596` ou na colmeia. Conferir de novo os `10,5 V`.
4. **O `−` da saída não é o mesmo `−` da entrada.** Há um resistor de medição entre eles. Só o `−` da saída vai para o circuito. Juntar os dois desliga o limite sem aviso.
5. Alimentar um buck por vez e regular em vazio: `BUCK1-ESP` `5,05 V`, `BUCK2-LED` `5,05 V`, `XL-SERVOS` `6,50 V`. No `XL-SERVOS`, ajustar também o limite em `1,5 A` pelo método do passo 3. Os `3,0 a 3,5 A` finais ficam para o E11.
6. Testar os dois de 5 V com resistor de `10 Ω / 10 W` (`~0,5 A`, esquenta), com o limite de treino em `1 A`: a tensão deve ficar acima de `4,9 V`. **Não usar os resistores do kit**, que são de 1/4 W. Travar o trimpot.
7. O `BUCK1-ESP` alimenta o ESP32 pelo pino `VIN`, e não pelo jack da expansão.

### E5 — Ponte H e motor do disco
1. **Ler a serigrafia do motor.** Em motores desse tipo o fio vermelho pode ser `M+` e o preto o `GND` do encoder. Trocar põe 12 V no encoder.
2. Encoder em `3,3 V`. Girar à mão o **ímã traseiro**, não o eixo de saída, e ver A e B alternarem entre `0` e `3,3 V` antes de ligar nos `GPIOs 32/33`.
3. **`VCC` lógico da `BTS7960` em `3,3 V` desde o início.** Em 5 V, a entrada da placa pede cerca de `3,5 V`, e o ESP32 só entrega `3,3 V`.
4. **`10 kΩ` de `GPIO 27` para `GND`**: ponte desligada enquanto o ESP32 inicia. Não ligar os pinos `IS`.
5. `B+` e `B−` conferidos duas vezes. `GND` do ESP32 no `−` de **saída** da fonte de treino.
6. Limite em `1 A`. Motor solto, `20%` de PWM, subir aos poucos. Marcar o sentido **anti-horário visto de cima**. Anotar a corrente.

### E6 — Servos sem bielas
1. Limite da fonte de treino em `2 A`. Começar pelo **servo reserva**, sem braço, um por vez.
2. Saída do `XL-SERVOS` em `6,50 V`, medida de novo antes de encostar no servo. O máximo do servo é `6,8 V`.
3. `+` e `−` do servo vão direto ao `XL-SERVOS`; da plaquinha vem **só o fio de sinal**. O `GND` do sinal vai ao `−` de **entrada** do `XL-SERVOS`, nunca ao de saída, pelo mesmo motivo do E4.
4. O primeiro movimento pode ser brusco: servo preso e mãos longe. Comandar o centro (`1500 µs`), depois passos de `5°`. Conferir os sentidos da **DEC-048** e se o servo é de 180° ou 270°.
5. Desligar se tremer ou esquentar parado.

### E7 — Fonte 220 V
Segue o Estágio 1 do [`roteiro-bancada.md`](roteiro-bancada.md).
1. Conferir a frio, com **cabo fora da tomada, `T2A` instalado e chave `IEC` ligada**: `L` e `N` sem contato com `PE`, carcaça ou saída de 12 V; `PE` com menos de `1 Ω` até a carcaça. Repetir depois da última ligação.
2. Tampa de 220 V encaixada. **Procurar a chave seletora 110/220 e deixar em `220 V` antes de ligar:** a etiqueta da fonte (`TH-12V10A`) traz duas faixas separadas, `100–120 V` e `200–220 V`, sinal de que ela pode ter seletora. Em `110`, ligada em 220 V, a fonte queima. Se não achar a chave, não energizar até confirmar. Conferir também a ordem gravada nos 5 bornes.
3. Ligar sem nenhuma carga e regular em `12,0 V` com chave de cabo isolado, longe dos bornes de 220 V.
4. Desligar, esperar zerar e só então pôr o capacitor no barramento, com a polaridade conferida duas vezes.

### E8 — ESCs e motores, um por vez, sem rodas
1. **Óculos já neste bloco.** Capacitor `1000 µF` nos terminais do ESC, polaridade conferida duas vezes: esse ESC não tem capacitor eletrolítico próprio, e capacitor invertido pode estourar.
2. Começar por ESC e motor **reservas**, na **fonte de treino a `0,5 A`**, motor parado: só ouvir os bipes. Isso prova a polaridade sem risco.
3. Passar para a colmeia com fusível lâmina de `5 A` no lugar do de `15 A`.
4. O testador de servo precisa de `5 V` próprios: esse ESC não fornece. Usar o `BUCK2-LED`. Potenciômetro no mínimo antes de energizar. **Testador e ESP32 nunca juntos no mesmo sinal**, porque o pulso do testador é de `5 V`: com o testador, o fio da plaquinha fica solto e só `S` + `GND` vão ao ESC.
5. Motor preso na bancada, **sem adaptador e sem roda**. Subir pouco, 10 s, parar. Motor e ESC abaixo de `55 °C`.
6. Medir o pico do barramento ao desacelerar antes de testar a parada de emergência.

### E9 — Anel de LED
1. Desligado, **remover o fio `VIN` → pino 14** do E2 e conferir no bipe que não há mais continuidade. Só então ligar o pino 14 ao `BUCK2-LED`. Dois 5 V em paralelo queimam um dos lados.
2. Capacitor `1000 µF` no anel, `330 Ω` no `DIN`, `GND` primeiro. Começar pelo anel reserva a `20%`.

### E10 — Montagem no cesto
1. Tabela de continuidade dos 8 pinos de cada cabo RJ45, inclusive entre pinos vizinhos.
2. Com a cabeça desconectada, energizar e medir os keystones: `LED` pinos 3 a 6 = `5,05 V`; `SINAL` pino 7 = `3,3 V`; pinos de `GND` = `0 V`; nenhum outro acima de `3,3 V`, fora os servos (4 e 5) e o `DIN`.
3. Desligar tudo. Ligar o XT60 e conferir `−` da cabeça até o barramento: menos de `0,2 Ω`. Só então encaixar os RJ45, `SINAL` em `SINAL` e `LED` em `LED`.
4. Religar um módulo por vez, medindo os 12 V a cada um. Conferir cor com cor antes de cada energização.

### E11 — Mira com bielas
1. Desligado, pôr o capacitor `1000 µF` entre `OUT+` e `OUT−` do `XL-SERVOS`, nunca no `GND` da cabeça. No E6 ele não é necessário, porque é um servo só, sem braço.
2. Com os servos soltos, subir o limite do `XL-SERVOS` para `3,0 a 3,5 A` pelo método do E4. Acima de `3 A` só em pico.
3. Seguir o Estágio 6, passo 4, do roteiro. Zero de cada servo, relação entre pulso e ângulo medida, passos de `5°`, limites `−24°/+30°` na inclinação, `±28°` no giro e `30°` combinados.

### E12 — Disco montado
Sem bolas, depois com 5, depois cheio. Provocar um travamento com a mão **fora** do cesto e conferir a parada e a reversão.

### E13 — Lançador completo
3 motores sem rodas → rodas a baixa rotação com capa e óculos → bola à mão. Segue a Fase 1.7 do roteiro.

## 5. Firmware exigido por bloco

A v0.2 serve para E1 a E3. Ela não controla disco, servos nem LED.

| Antes de | Correção ou recurso |
|---|---|
| E5 | Disco desligado no boot; `RPWM` e `LPWM` nunca juntos; pausa ao inverter; parada se o encoder não contar; **parada em ~1 s se o celular sumir** |
| E6 | Servos sem pulso até o comando, limites da DEC-048, passos de `5°`. Se o celular sumir, manter a posição |
| E9 | Anel com brilho máximo de `20%` |
| E13 | Leitura IR em até `0,5 ms`. Hoje lê a cada `5 ms`, e uma bola a 15 m/s passa em cerca de `2,7 ms` |

Defeitos da v0.2 que **bloqueiam o E8**, vistos na leitura do código:

1. Se o celular sai da página ou do Wi-Fi, os motores **continuam girando**. A verificação precisa de sinal próprio e tarefa separada, porque o servidor web pode travar por segundos. Isso também pode atrasar o botão PARAR em até 5 s.
2. Os motores já aceitam comando durante a espera de 3 s.
3. A partida escalonada conta a partir do botão ARMAR. Depois de `0,8 s`, os 3 motores partem juntos.
4. Um atraso no programa anula a rampa e permite salto de `0` a `100%`.
5. A liberação acima de `60%` continua ativa depois de PARAR.
6. Falta um modo de bancada com um só motor e teto de `20%`.

Canais PWM: ESCs 0 a 2, servos 4 e 5, disco 6 e 7. **Não usar o canal 3**, que divide o timer com o ESC 3.

## 6. O que mais custa perder

| Componente | O que queima | Barreiras |
|---|---|---|
| ESP32 | `5 V` em qualquer pino; USB junto com buck; cabos RJ45 trocados | Medir o sinal antes de ligar; regras 3 e 8; resistores em série; cores e bloco duplo |
| ESCs | Polaridade; pico ao frear; motor travado | Primeiro na fonte de treino; `1000 µF`; fusível de `5 A`; rampa |
| Servos `DS3218` | Acima de `6,8 V`; forçar no batente | Medir antes de ligar; limite de `1,5 A`; limites no firmware; sem biela no início |
| Motor do disco | `12 V` no encoder; travamento | Serigrafia; limite de `1 A`; parada pelo encoder |
| Bucks | Polaridade; curto na saída | Fonte de treino; etiqueta |

## 7. Compras pequenas

- **Necessário para o E4 e o E8:** fusíveis lâmina de `3 A` e de `5 A`. O de `15 A` não protege as placas, porque a fonte entrega só `10 A`.
- **Necessário para o E4, passo 6:** 1 resistor de `10 Ω / 10 W`.
- **Recomendado:** soquete DIP-14.
- Os resistores de `10 kΩ` ficam justos: o plano usa 10, e o kit deve trazer cerca de 10 por valor.

## 8. Fontes conferidas em 31/12/2026

- [ESC LittleBee 30A Spring](https://www.progressiverc.com/products/fvt-littlebee-30a-spring-blheli_s-esc): 2S a 6S, sem BEC, sem capacitor eletrolítico.
- [Módulo XL4015 CC/CV](https://protosupplies.com/product/5a-adjustable-step-down-cc-cv-module/): resistor de `0,05 Ω` entre os dois `−`; ajuste do limite. [Confirmação](https://www.tinytronics.nl/shop/en/power/voltage-converters/buck-(step-down)-converters/dc-dc-adjustable-step-down-buck-converter-xl4015-5a-with-current-limiter).
- [DS3218 PRO](https://aifitlab.com/products/dsservo-ds3218-pro-servo-motor): `4,8 a 6,8 V`, travado `2,9 A` a `6,8 V`.
- [JGB37-520 com encoder](https://rcdrone.top/products/jgb37-520-dc-gear-motor-with-encoder): encoder `3,3 a 5 V`, travado `1,2 A`, cores dos fios.
- [Anel WS2812B](https://learn.adafruit.com/adafruit-neopixel-uberguide/best-practices): capacitor, resistor e ordem de ligação.
- Nível de entrada da `BTS7960` (`74HC244`): regra de `0,7 × VCC` da família HC; **não confirmado na placa do Allan**, medir no E5.
- A versão 1.0 foi revisada por três especialistas independentes (eletrônica, robótica e auditoria), e as correções deles já estão neste texto. Nada foi medido no hardware ainda.
- A versão 1.1 mudou a alimentação do E4 a E6. **Essa mudança ainda passa pelo auditor antes do E4.**
