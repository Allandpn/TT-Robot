# Plano da Eletrônica em Blocos

Versão 2.0 — 31/12/2026 (7 blocos divididos em etapas) · Ordem de trabalho da parte elétrica e do firmware (**DEC-057**). Este arquivo diz **o que fazer e em que ordem**. A pinagem continua em [`eletrica-e-pinagem.md`](eletrica-e-pinagem.md), o detalhe dos estágios em [`roteiro-bancada.md`](roteiro-bancada.md) (se a ordem ou um valor divergir, **vale este plano**) e as medidas em [`diario-bancada.md`](diario-bancada.md).

## Visão geral (aprovada pelo Allan em 31/12/2026)

Parte dos estágios do [`roteiro-bancada.md`](roteiro-bancada.md).

| Bloco | Etapas | Quando |
|---|---|---|
| **1. Soldas e cabos, sem energia** | 1.1 Treino de solda · 1.2 Conectores de força XT60 · 1.3 Cabos de rede RJ45 · 1.4 Plaquinha `SN74AHCT125N` · 1.5 Fios dos conversores e da ponte H · 1.6 Conectores dos motores e ESCs | agora |
| **2. ESP32 e sensores, só no USB** | 2.1 Gravar e testar o ESP32 · 2.2 Testar a plaquinha · 2.3 Testar os sensores IR | **concluído** em 01/01/2027 |
| **3. Fonte e conversores** | 3.1 Ligar tomada e fonte e conferir desligado · 3.2 Primeira ligação e ajuste em 12 V · 3.3 Ajustar os 3 conversores · 3.4 Anel de LED | 3.1 agora; o resto espera fusíveis e capacitores |
| **4. Motor do disco, na bancada** | 4.1 Encoder · 4.2 Ponte H e motor nos 2 sentidos | depois do bloco 3 |
| **5. Motores do lançador, sem rodas** | 5.1 Corrigir o firmware (Claude) · 5.2 Testar cada ESC e motor · 5.3 Os 3 motores juntos | 5.1 agora; o resto depois do bloco 3, com capacitores |
| **6. Mira** | 6.1 Servos soltos · 6.2 Bielas e limites | depois do bloco 3 |
| **7. Montagem no cesto e testes finais** | 7.1 Eletrônica no fundo do cesto · 7.2 Cabeça e cabos · 7.3 Disco com bolas · 7.4 Lançador com rodas e bola | depois dos blocos 1 a 6 |

## 1. Como cada bloco funciona

1. **Passo.** O Claude entrega um por vez, dizendo o bloco e a etapa: o que ligar, o que medir e o valor esperado.
2. **Montagem desligada.** O Allan monta e manda foto.
3. **Conferência a frio.** Multímetro com tudo desligado: sem curto entre `+` e `GND`, polaridade certa.
4. **Revisão independente.** O `auditor-bancada` responde `LIBERADO` ou `BLOQUEADO`. Sem `LIBERADO`, não energiza.
5. **Primeira energização com corrente limitada**, usando antes a peça reserva quando existir.
6. **Medidas no diário** e commit. Só então abre o próximo bloco.

Papéis: `eletronica-projetista` prepara, `robotica-firmware` cuida do código e do movimento, `auditor-bancada` tenta reprovar. Quem prepara nunca aprova.

## 2. Regras que valem sempre

1. **Mexeu em fio, está desligado.** Tomada fora, e barramento abaixo de `1 V` no multímetro.
2. **Nada novo direto na fonte de 10 A.** Ela entrega corrente para queimar qualquer placa. Primeiro na fonte de treino (etapa 3.3).
3. **PC nunca conectado com 12 V presente.** Para gravar: fonte colmeia fora da tomada. Depois solte o PC e use a página Wi-Fi. Nos testes, o ESP32 fica num carregador de celular de 2 pinos. Nunca USB e `BUCK1-ESP` ao mesmo tempo.
4. **Regular em vazio, medir, etiquetar, só depois ligar carga.**
5. **`GND` primeiro ao ligar, por último ao soltar.**
6. **Um componente novo por vez.**
7. **Ponta do multímetro sempre volta para `V`.** Esquecida em `10 A`, ela vira um curto na próxima medida.
8. **Jumper `V` da placa de expansão nunca sai de `3,3 V`**, e nenhum plugue de servo ou ESC encaixa nela: só o fio de sinal.
9. **Desligue na hora** se: cheiro, fumaça, estalo, placa quente demais para manter o dedo, tensão fora da faixa ou limite de corrente atuando sem motivo.
10. **Estática, sem pulseira nem manta:** antes de pegar chip ou placa, tocar no metal sem pintura de um aparelho aterrado; segurar o chip pelo corpo e a placa pelas bordas; guardar os chips no saco antiestático ou com os pinos em papel-alumínio. Nunca energizar em cima desses dois, porque conduzem. Álcool isopropílico só com tudo desligado e longe do ferro quente: limpa, mas não tira estática.

## 3. Etapas e passos

O Claude envia um passo por vez, dizendo o bloco e a etapa. O texto abaixo é a referência técnica de cada etapa.

### Bloco 1 — Soldas e cabos, sem energia
Nada é energizado neste bloco. Solde os fios **antes** de encaixar o conector no plástico do cesto, porque o PETG amolece perto de `70 °C`.

Aprovação de cada solda: brilhante e em cone, fio não se move ao puxar, bipe toca de ponta a ponta (menos de `0,5 Ω`) e **não** toca com o vizinho.

**1.1 Treino de solda**
Dispensado em 31/12/2026: o Allan já sabe soldar. As fichas explicam o porquê de cada ligação e o que pode queimar, não a técnica de solda.

**1.2 Conectores de força XT60**
1. **Painel:** `XT60` fêmea (bico com 2 furos), fio `2,5 mm²`, 50 cm. Fêmea do lado que tem energia, porque os contatos ficam escondidos. Ponta livre sem terminal, para passar depois pela `trava_xt60`. A trava v3.9 foi feita para o conector **sem** a capinha preta: retirá-la pela ponta livre na etapa 7.1.
2. **Rabicho da cabeça:** `XT60` macho, 60 cm de fio de silicone `16 AWG`, vermelho no lado reto e preto no chanfrado.
3. **Conferência do par encaixado:** `+` com `+`, `−` com `−`, sem curto entre os dois.

Polaridade: **lado reto = `+`, lado chanfrado = `−`** em todos os XT60 do robô (**DEC-059**). Conferir sempre no bipe. Os conectores do Allan não têm marca visível, e as fontes divergem ([uma](https://flymod.net/en/txt/power_connector_faq), [outra](https://www.cloudynights.com/forums/topic/991960-paramount-xt60-details/)). Polaridade trocada aqui queima os 3 ESCs e o `XL4015` de uma vez. Encaixar macho e fêmea durante a solda, para o plástico não entortar os pinos, mas soldar um conector por vez.

**1.3 Cabos de rede RJ45**
0. **Separadores (DEC-061):** no total, 2 × `bloco_rj45_esp_imp` e 1 × `moldura_emenda_imp`. Normal: `CABEÇA` e ponta da extensão no painel. Espelhado: `CESTO` (atrás do painel) e ponta da extensão na emenda. Cada bloco leva 3 parafusos `M3 × 12` e 3 porcas. Aprovado pelo Allan em 31/12: agora só 1 espelhado (`CESTO`); a moldura e o outro espelhado ficam para o Modo Chão, quando se decide se a emenda fica solta no cabo ou presa no cano de PVC.
1. **Cortar e identificar:** um cabo de 1 m ao meio (`CABEÇA SINAL` e `CABEÇA LED`) e outro de 1 m ao meio (`CESTO SINAL` e `CESTO LED`). Sobram inteiros um de 1 m e um de 2 m para as extensões do Modo Chão. Os plugues fotografados são T568B.
2. **Bipe:** cada pino do plugue com a cor certa, e nenhum pino com o vizinho. Contatos para cima, trava para baixo e cabo na sua direção: o pino 1 é o da esquerda ([figura](img/pino1-rj45.png)).
3. **Preparar as pontas** para a solda na plaquinha (etapa 1.4) e na cabeça. `SINAL`: 8 fios estanhados, todos separados. `LED`: 3 pontas, `+5 V` (pinos 3, 4, 5 e 6 juntos), `GND` (pinos 2, 7 e 8 juntos) e `DADOS` (pino 1). No bipe, nenhuma das 3 pontas pode ter continuidade com outra. Isolar e não soldar ainda.

**1.4 Plaquinha `SN74AHCT125N`**
Passos com o Allan: (1) separar e medir as peças, com foto da placa; (2) montar os 3 canais do chip na protoboard MB-102 ([desenho](img/protoboard.png), conferido por [`img/protoboard.py`](img/protoboard.py)), a pedido do Allan, e testar como na etapa 2.2; (3) ensinar a solda em placa perfurada, com treino num canto livre ([desenho](img/treino-solda.png): resistor em `Q2`–`U2` e depois fio nu em `Q4`–`T4`), e soldar os 16 resistores (medir cada um no multímetro antes, porque as cores de `150 Ω` e `10 kΩ` se confundem) e o capacitor; (4) fazer as ligações que não chegam no chip nem terminam em furo de fio externo ([desenho](img/plaquinha-ligacoes-1.png)); as curtas que terminam nesses furos são feitas depois, com a ponta do próprio fio, e a coluna `K` é feita junto com o chip, para não entupir furos. **Lição para a próxima placa (Allan, 01/01/2027):** não cortar todas as pernas dos resistores; deixar compridas as que alcançam o furo seguinte e dobrá-las como ligação. Nos trechos longos, usar fiozinhos de cabo flexível torcidos e estanhados, sem emenda; soldar o **chip direto, sem soquete**, fazer as 13 ligações dele e conferir no bipe; (5) ligar os fios e conferir de novo. Decisão de 01/01/2027: o soquete só é vendido em kit e não compensa, porque há 5 chips. Usar o chip já testado na protoboard, com cerca de 2 s de ferro por pino, alternando os lados. No robô vai a placa soldada, porque a vibração solta os fios da protoboard. Desenho furo a furo: [peças](img/plaquinha-pecas.png), [cobre](img/plaquinha-cobre.png) e [medidas antes das ligações](img/plaquinha-soldas.png). A pedido do Allan, os desenhos usam **números nos dois eixos**, e o furo se escreve coluna/linha (`14/9`). Neste texto e no script, a coluna é letra (`A` = 1 … `U` = 21, então `N9` = `14/9`). Vista pelo cobre, a coluna 1 fica na direita. Arquivos gerados e conferidos por [`img/plaquinha.py`](img/plaquinha.py). As 13 ligações que chegam nos furos do chip só podem ser feitas depois dele, para o estanho não entupir os furos. Bipe obrigatório entre furos vizinhos que não se ligam: J9/K9, J10/K10, J12/K12, J13/K13, H9/H10, J9/J10, J12/J13, M8/M9, M12/M13, M13/M14 e N8/N9. Uma ponte em H9/H10 põe `5 V` no `GPIO 22`. Nunca ligar `VIN` do ESP32 e `BUCK2-LED` juntos no pino 14. Peças: 6 × `330 Ω`, 8 × `10 kΩ` (6 para `GND`, 2 de pull-up dos sensores IR), 2 × `150 Ω` e 1 × `1 kΩ`. Requisitos do circuito:

1. Chip soldado direto, `100 nF` entre os pinos 14 e 7, e pinos 1, 4, 10, 12 e 13 em `GND`.
2. **`10 kΩ` para `GND`** nas entradas 2, 5 e 9 e nos `GPIOs 16, 17 e 18`. Seguram tudo parado enquanto o ESP32 inicia.
3. **`330 Ω` em série** nas saídas 6 e 8 (servos) e nos 3 sinais dos ESCs. Limitam a corrente se os cabos RJ45 forem trocados.
4. **`150 Ω` do emissor IR da cabeça antes do pino 7 do cabo**, e não na cabeça. Sem isso, cabos trocados põem o `3,3 V` do ESP32 em curto. No pino 8, `10 kΩ` para `3,3 V` e `1 kΩ` em série até o `GPIO 35`.
5. Sem energia, conferir no bipe cada pino e a ausência de curto entre 14 e 7.

**1.5 Fios dos conversores e da ponte H**
Fios de entrada e saída dos `LM2596` e `XL4015`, e fios da `BTS7960`.

**1.6 Conectores dos motores e ESCs**
Conectores bullet dos motores e ESCs, começando pelo conjunto **reserva**. Conferir antes se os motores já vieram com eles.

### Bloco 2 — ESP32 e sensores, só no USB

**2.1 Gravar e testar o ESP32**
1. Testar o multímetro: pilha nova (`~1,5 V`), bipe e escala `10 A` (conferir o fusível interno).
2. Instalar VS Code + PlatformIO, abrir a pasta `firmware/` e compilar.
3. Placa conferida em 01/01/2027: o componente pequeno ao lado do `EN` está firme e sem curto ([diário](diario-bancada.md)).
4. Fora da placa de expansão, sem nenhum fio. Conferir que `3V3` e `GND` não estão em curto.
5. Primeira ligação com a placa sozinha, sobre madeira, num carregador de celular de 5 V, e não no PC. Observar 10 s, desligar e sentir se esquentou. Religar e medir em `V⎓ 20`, uma medida por vez: `3V3` (`3,2 a 3,4 V`) com o preto no `GND` ao lado do `VIN`; `VIN` (`4,5 a 5,25 V`) com o preto no `GND` ao lado do `3V3`. Assim as pontas não ficam em pinos vizinhos. Nunca alimentar por USB e `VIN` ao mesmo tempo.
6. Gravar o firmware v0.2 e abrir `http://192.168.4.1`. Não há motor ligado, então os botões são inofensivos.
7. Nesta placa, `GPIO 16` está escrito `RX2`, `GPIO 17` está `TX2`, `GPIO 36` está `VP` e `GPIO 39` está `VN`. Os demais são `D` + número.
8. Expansão com jumper em `3.3V`–`V`. Bipe antes do encaixe: `V`/`G`, `5V`/`G` e `5V`/`V` sem apito contínuo. Encaixar desligado, USB do ESP32 para o lado dos conectores, `D23` na linha `D23` e `EN` na última. **Um furo de deslocamento põe `5 V` no `3V3`.** Bipe depois: `GND`/`G` e `3V3`/`V` apitam; `3V3`/`G` e `VIN`/`3V3` não. Alimentar só pelo USB do ESP32 e medir `V`/`G` nas linhas `D22` e `VN` (`3,2 a 3,4 V`) antes de ligar qualquer sensor. De fora para dentro, a ordem é `S`, `V`, `G` nos dois lados. Não usar os blocos de cima: o direito tem `5V` sempre vivo, e o esquerdo (`VCC`) não foi medido.

**2.2 Testar a plaquinha**
1. Energizar o pino 14 pelo **pino `VIN` do ESP32** ligado no USB. O jumper continua em `3,3 V`. Com os GPIOs soltos, levar cada entrada a `3,3 V` por um jumper → saída no máximo `0,2 V` abaixo da tensão medida no pino 14. Entrada em `GND` → menos de `0,2 V`.

Roteiro na protoboard ([desenho](img/protoboard-teste.png)), só com carregador USB, nunca no PC:
- Ligar `GND`, `VIN` e `3V3` nesta ordem e retirar ao contrário. O `3V3` passa por `1 kΩ` antes do fio de teste, e a saída 3 ganha `330 Ω`. **`3V3` na trilha `+` queima o ESP32**, e o `1 kΩ` não protege disso.
- Antes de ligar, bipe: `+`/`−`, `j4`/`−` e `j4`/`+` sem apito contínuo.
- Ligado, medir primeiro `+` (`4,5 a 5,25 V`) e `j4` (`3,2 a 3,4 V`). Depois as saídas: todas abaixo de `0,2 V` com o fio de teste retirado. Com ele em cada entrada, só a saída daquele canal sobe até no máximo `0,2 V` abaixo do `+`.
- Trocar o fio de teste só 10 s depois de tirar o carregador da tomada.

**2.3 Testar os sensores IR**
1. Medir de novo a fileira `V`: `3,2 a 3,4 V`.
2. Identificar emissor e receptor fora do circuito, na escala de diodo, nos dois sentidos: emissor com cerca de `1,0 a 1,2` em um sentido só; receptor muda com a luz (fototransistor) ou mostra cerca de `0,6` (fotodiodo). Só depois montar. Emissor com `150 Ω` em `3,3 V`; receptor com `10 kΩ` para `3,3 V`.
3. Medir o nó do sinal **antes** de ligar nos `GPIOs 34 e 35`: abaixo de `1,5 V` com o feixe livre, acima de `1,8 V` bloqueado, nunca acima de `3,3 V`.
   Roteiro na protoboard ([desenho](img/protoboard-ir.png), conferido por [`img/protoboard_ir.py`](img/protoboard_ir.py)). Emissor: perna longa = `+`. Receptor: perna **curta** = `+` (coletor).
   - A frio, com `V` e `G` soltos da expansão e nada do circuito do chip ligado ao ESP32: resistores medidos (`150 Ω` e `10 kΩ`). Receptor tapado, escala de diodo, vermelho → preto: `c32`→`d44` cerca de `1650` ou `1`; `c40`→`d44` `1`; `c32`→`c36` cerca de `150`; `c36`→`d44` cerca de `1500`. Perto de `0` em qualquer uma reprova.
   - Ligar `V` e `G` da linha `D34` com o `S` vazio, só no carregador USB. Medir primeiro `c32`/`b44` (`3,2 a 3,4 V`), desligar, e só então o sinal em `a40`/`b44`. Longe do sol e de lâmpada que emite infravermelho.
   - O sinal só vai ao `S` da `D34` depois de aprovado, desligado e por `1 kΩ` de `c40` a `c34`, com jumper de `e34` ao `S` ([desenho](img/protoboard-ir-sinal.png)). O 2º par repete o mesmo roteiro.
4. Passar a bola 20 vezes devagar e conferir 20 detecções. Isso não prova a bola rápida, que será testada na etapa 7.4.

### Bloco 3 — Fonte e conversores

**3.1 Ligar tomada e fonte e conferir desligado**
1. Tirar o fusível de `10 A` da `IEC`, para ninguém ligá-la por engano. Ligar `L`, `N` e `PE` conforme o Estágio 1 do [`roteiro-bancada.md`](roteiro-bancada.md).
2. Primeira conferência a frio, sem fusível e com o cabo fora da tomada: `L` e `N` sem contato com `PE`, carcaça ou saída de 12 V; `PE` com menos de `1 Ω` até a carcaça.

**3.2 Primeira ligação e ajuste em 12 V** (precisa dos fusíveis `T2A`)
1. Conferir a frio, com **cabo fora da tomada, `T2A` instalado e chave `IEC` ligada**: `L` e `N` sem contato com `PE`, carcaça ou saída de 12 V; `PE` com menos de `1 Ω` até a carcaça. Repetir depois da última ligação.
2. Tampa de 220 V encaixada. **Procurar a chave seletora 110/220 e deixar em `220 V` antes de ligar:** a etiqueta da fonte (`TH-12V10A`) traz duas faixas separadas, `100–120 V` e `200–220 V`, sinal de que ela pode ter seletora. Em `110`, ligada em 220 V, a fonte queima. Se não achar a chave, não energizar até confirmar. Conferir também a ordem gravada nos 5 bornes.
3. Ligar sem nenhuma carga e regular em `12,0 V` com chave de cabo isolado, longe dos bornes de 220 V.
4. Desligar, esperar zerar e só então pôr o capacitor no barramento, com a polaridade conferida duas vezes.

**3.3 Ajustar os 3 conversores** (precisa do fusível de `3 A`)
A colmeia aprovada na etapa 3.2, um fusível lâmina de `3 A` e o segundo `XL4015` viram uma fonte de bancada com limite de corrente. Tampa de 220 V sempre encaixada.

1. Colmeia desligada: medir se o `−` da saída tem continuidade com o terra (`PE`) e anotar. Se tiver, nenhum outro aparelho aterrado, como o PC, encosta no circuito.
2. Ligar a colmeia, pelo fusível de `3 A`, na entrada do `XL4015` nº 2 sem carga e regular a saída em `10,5 V`. Ele só abaixa a tensão, e a saída máxima fica cerca de 1 V abaixo da entrada.
3. Limite de corrente: girar o trimpot de corrente ao **mínimo**, pôr o multímetro em `10 A` na saída e subir devagar até `0,5 A`, por menos de 10 s de cada vez. **Esse curto pelo multímetro só vale na saída do `XL4015`**, nunca nos `LM2596` ou na colmeia. Conferir de novo os `10,5 V`.
4. **O `−` da saída não é o mesmo `−` da entrada.** Há um resistor de medição entre eles. Só o `−` da saída vai para o circuito. Juntar os dois desliga o limite sem aviso.
5. Alimentar um buck por vez e regular em vazio: `BUCK1-ESP` `5,05 V`, `BUCK2-LED` `5,05 V`, `XL-SERVOS` `6,50 V`. No `XL-SERVOS`, ajustar também o limite em `1,5 A` pelo método do passo 3. Os `3,0 a 3,5 A` finais ficam para a etapa 6.2.
6. Testar os dois de 5 V com resistor de `10 Ω / 10 W` (`~0,5 A`, esquenta), com o limite de treino em `1 A`: a tensão deve ficar acima de `4,9 V`. **Não usar os resistores do kit**, que são de 1/4 W. Travar o trimpot.
7. O `BUCK1-ESP` alimenta o ESP32 pelo pino `VIN`, e não pelo jack da expansão.

**3.4 Anel de LED** (precisa dos capacitores)
1. Desligado, **remover o fio `VIN` → pino 14** da etapa 2.2 e conferir no bipe que não há mais continuidade. Só então ligar o pino 14 ao `BUCK2-LED`. Dois 5 V em paralelo queimam um dos lados.
2. Capacitor `1000 µF` no anel, `330 Ω` no `DIN`, `GND` primeiro. Começar pelo anel reserva a `20%`.

### Bloco 4 — Motor do disco, na bancada

**4.1 Encoder**
1. **Ler a serigrafia do motor.** Em motores desse tipo o fio vermelho pode ser `M+` e o preto o `GND` do encoder. Trocar põe 12 V no encoder.
2. Encoder em `3,3 V`. Girar à mão o **ímã traseiro**, não o eixo de saída, e ver A e B alternarem entre `0` e `3,3 V` antes de ligar nos `GPIOs 32/33`.

**4.2 Ponte H e motor nos dois sentidos**
1. **`VCC` lógico da `BTS7960` em `3,3 V` desde o início.** Em 5 V, a entrada da placa pede cerca de `3,5 V`, e o ESP32 só entrega `3,3 V`.
2. **`10 kΩ` de `GPIO 27` para `GND`**: ponte desligada enquanto o ESP32 inicia. Não ligar os pinos `IS`.
3. `B+` e `B−` conferidos duas vezes. `GND` do ESP32 no `−` de **saída** da fonte de treino.
4. Limite em `1 A`. Motor solto, `20%` de PWM, subir aos poucos. Marcar o sentido **anti-horário visto de cima**. Anotar a corrente.

### Bloco 5 — Motores do lançador, sem rodas

**5.1 Corrigir o firmware**
Trabalho do Claude: os seis defeitos da seção 4.

**5.2 Testar um ESC e motor por vez** (precisa dos capacitores)
1. **Óculos já neste bloco.** Capacitor `1000 µF` nos terminais do ESC, polaridade conferida duas vezes: esse ESC não tem capacitor eletrolítico próprio, e capacitor invertido pode estourar.
2. Começar por ESC e motor **reservas**, na **fonte de treino a `0,5 A`**, motor parado: só ouvir os bipes. Isso prova a polaridade sem risco.
3. Passar para a colmeia com fusível lâmina de `5 A` no lugar do de `15 A`.
4. O testador de servo precisa de `5 V` próprios: esse ESC não fornece. Usar o `BUCK2-LED`. Potenciômetro no mínimo antes de energizar. **Testador e ESP32 nunca juntos no mesmo sinal**, porque o pulso do testador é de `5 V`: com o testador, o fio da plaquinha fica solto e só `S` + `GND` vão ao ESC.
5. Motor preso na bancada, **sem adaptador e sem roda**. Subir pouco, 10 s, parar. Motor e ESC abaixo de `55 °C`.
6. Medir o pico do barramento ao desacelerar antes de testar a parada de emergência.

**5.3 Os três motores juntos**
Sem rodas, comandados pelo ESP32. Conferir partida escalonada, rampa, parada por perda de Wi-Fi e tensão do barramento.

### Bloco 6 — Mira

**6.1 Servos soltos**
1. Limite da fonte de treino em `2 A`. Começar pelo **servo reserva**, sem braço, um por vez.
2. Saída do `XL-SERVOS` em `6,50 V`, medida de novo antes de encostar no servo. O máximo do servo é `6,8 V`.
3. `+` e `−` do servo vão direto ao `XL-SERVOS`; da plaquinha vem **só o fio de sinal**. O `GND` do sinal vai ao `−` de **entrada** do `XL-SERVOS`, nunca ao de saída, pelo mesmo motivo da etapa 3.3.
4. O primeiro movimento pode ser brusco: servo preso e mãos longe. Comandar o centro (`1500 µs`), depois passos de `5°`. Conferir os sentidos da **DEC-048** e se o servo é de 180° ou 270°.
5. Desligar se tremer ou esquentar parado.

**6.2 Bielas e limites** (precisa dos capacitores)
1. Desligado, pôr o capacitor `1000 µF` entre `OUT+` e `OUT−` do `XL-SERVOS`, nunca no `GND` da cabeça. Na etapa 6.1 ele não é necessário, porque é um servo só, sem braço.
2. Com os servos soltos, subir o limite do `XL-SERVOS` para `3,0 a 3,5 A` pelo método da etapa 3.3. Acima de `3 A` só em pico.
3. Seguir o Estágio 6, passo 4, do roteiro. Zero de cada servo, relação entre pulso e ângulo medida, passos de `5°`, limites `−24°/+30°` na inclinação, `±28°` no giro e `30°` combinados.

### Bloco 7 — Montagem no cesto e testes finais

**7.1 Eletrônica no fundo do cesto**
1. Fixar e religar um módulo por vez, medindo os 12 V a cada um.

**7.2 Cabeça e cabos**
1. Tabela de continuidade dos 8 pinos de cada cabo RJ45, inclusive entre pinos vizinhos.
2. Com a cabeça desconectada, energizar e medir os keystones: `LED` pinos 3 a 6 = `5,05 V`; `SINAL` pino 7 = `3,3 V`; pinos de `GND` = `0 V`; nenhum outro acima de `3,3 V`, fora os servos (4 e 5) e o `DIN`.
3. Desligar tudo. Ligar o XT60 e conferir `−` da cabeça até o barramento: menos de `0,2 Ω`. Só então encaixar os RJ45, `SINAL` em `SINAL` e `LED` em `LED`.
4. Conferir cor com cor antes de cada energização.

**7.3 Disco com bolas**
Sem bolas, depois com 5, depois cheio. Provocar um travamento com a mão **fora** do cesto e conferir a parada e a reversão.

**7.4 Lançador com rodas e bola**
Rodas a baixa rotação com capa e óculos → bola à mão. Segue a Fase 1.7 do roteiro.

## 4. Firmware exigido por etapa

A v0.2 serve para o bloco 2. Ela não controla disco, servos nem LED.

| Antes de | Correção ou recurso |
|---|---|
| 4.2 | Disco desligado no boot; `RPWM` e `LPWM` nunca juntos; pausa ao inverter; parada se o encoder não contar; **parada em ~1 s se o celular sumir** |
| 6.1 | Servos sem pulso até o comando, limites da DEC-048, passos de `5°`. Se o celular sumir, manter a posição |
| 3.4 | Anel com brilho máximo de `20%` |
| 7.4 | Leitura IR em até `0,5 ms`. Hoje lê a cada `5 ms`, e uma bola a 15 m/s passa em cerca de `2,7 ms` |

Defeitos da v0.2 que **bloqueiam a etapa 5.2**, vistos na leitura do código:

1. Se o celular sai da página ou do Wi-Fi, os motores **continuam girando**. A verificação precisa de sinal próprio e tarefa separada, porque o servidor web pode travar por segundos. Isso também pode atrasar o botão PARAR em até 5 s.
2. Os motores já aceitam comando durante a espera de 3 s.
3. A partida escalonada conta a partir do botão ARMAR. Depois de `0,8 s`, os 3 motores partem juntos.
4. Um atraso no programa anula a rampa e permite salto de `0` a `100%`.
5. A liberação acima de `60%` continua ativa depois de PARAR.
6. Falta um modo de bancada com um só motor e teto de `20%`.

Canais PWM: ESCs 0 a 2, servos 4 e 5, disco 6 e 7. **Não usar o canal 3**, que divide o timer com o ESC 3.

## 5. O que mais custa perder

| Componente | O que queima | Barreiras |
|---|---|---|
| ESP32 | `5 V` em qualquer pino; USB junto com buck; cabos RJ45 trocados | Medir o sinal antes de ligar; regras 3 e 8; resistores em série; cores e bloco duplo |
| ESCs | Polaridade; pico ao frear; motor travado | Primeiro na fonte de treino; `1000 µF`; fusível de `5 A`; rampa |
| Servos `DS3218` | Acima de `6,8 V`; forçar no batente | Medir antes de ligar; limite de `1,5 A`; limites no firmware; sem biela no início |
| Motor do disco | `12 V` no encoder; travamento | Serigrafia; limite de `1 A`; parada pelo encoder |
| Bucks | Polaridade; curto na saída | Fonte de treino; etiqueta |

## 6. Compras pequenas

- **Necessário para a etapa 3.3 e a etapa 5.2:** fusíveis lâmina de `3 A` e de `5 A`. O de `15 A` não protege as placas, porque a fonte entrega só `10 A`.
- **Necessário para a etapa 3.3, passo 6:** 1 resistor de `10 Ω / 10 W`.
- **Recomendado:** soquete DIP-14.
- Os resistores de `10 kΩ` ficam justos: o plano usa 10, e o kit deve trazer cerca de 10 por valor.

## 7. Fontes conferidas em 31/12/2026

- [ESC LittleBee 30A Spring](https://www.progressiverc.com/products/fvt-littlebee-30a-spring-blheli_s-esc): 2S a 6S, sem BEC, sem capacitor eletrolítico.
- [Módulo XL4015 CC/CV](https://protosupplies.com/product/5a-adjustable-step-down-cc-cv-module/): resistor de `0,05 Ω` entre os dois `−`; ajuste do limite. [Confirmação](https://www.tinytronics.nl/shop/en/power/voltage-converters/buck-(step-down)-converters/dc-dc-adjustable-step-down-buck-converter-xl4015-5a-with-current-limiter).
- [DS3218 PRO](https://aifitlab.com/products/dsservo-ds3218-pro-servo-motor): `4,8 a 6,8 V`, travado `2,9 A` a `6,8 V`.
- [JGB37-520 com encoder](https://rcdrone.top/products/jgb37-520-dc-gear-motor-with-encoder): encoder `3,3 a 5 V`, travado `1,2 A`, cores dos fios.
- [Anel WS2812B](https://learn.adafruit.com/adafruit-neopixel-uberguide/best-practices): capacitor, resistor e ordem de ligação.
- Nível de entrada da `BTS7960` (`74HC244`): regra de `0,7 × VCC` da família HC; **não confirmado na placa do Allan**, medir na etapa 4.2.
- A versão 1.0 foi revisada por três especialistas independentes (eletrônica, robótica e auditoria), e as correções deles já estão neste texto. Nada foi medido no hardware ainda.
- A versão 1.1 mudou a alimentação dos blocos 3 a 6. **Essa mudança ainda passa pelo auditor antes da etapa 3.3.**
