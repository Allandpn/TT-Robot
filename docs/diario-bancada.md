# Diário de Bancada

Versão 1.0 — 31/12/2026 · Registro do que foi **medido de verdade** em cada bloco de [`plano-eletronica.md`](plano-eletronica.md). Uma etapa só conta como aprovada quando as medidas estão aqui (**DEC-057**).

O Allan manda as medidas e fotos na conversa, e o Claude preenche este arquivo.

## Situação dos blocos

| Bloco | Situação | Data | Observação |
|---|---|---|---|
| Mecânica | cesto montado com as peças plásticas | 31/12/2026 | informado pelo Allan |
| 1.1 Treino de solda | dispensada | 31/12/2026 | o Allan já sabe soldar |
| 1.2 Conectores XT60 | **aprovada** | 31/12/2026 | Passo 1 feito: `XT60H-F` com fio verde e preto, conferido no bipe pelo Allan. Verde = `+` no lado reto, preto = `−` no chanfrado, confirmado pelo Allan (DEC-059). Verde etiquetado "POSITIVO". Passo 2 feito: `XT60H-M` com vermelho e preto, alinhado com o painel na foto. Passo 3 aprovado: continuidade nos dois polos, sem curto entre `+` e `−`, capa do fio preto íntegra (informado pelo Allan) |
| 1.3 Cabos de rede RJ45 | **aprovada**, falta só montar os blocos | 31/12/2026 | Plugues das fotos em T568B. Dois `bloco_rj45` montados nos cabos. Bloco espelhado e moldura das emendas desenhados (DEC-061), aprovado pelo Allan: 1 bloco espelhado (cesto) na fila de impressão; moldura e segundo espelhado adiados para o Modo Chão. Os keystones do painel foram colados pelo Allan, além do encaixe. Os dois cabos de 1 m já foram cortados em 4 pedaços de 50 cm, com 4 cm de fios livres na ponta. Passo 2: o Allan informou os cabos testados no bipe. Passo 3: pontas prontas, com o teste de continuidade confirmado pelo Allan |
| 1.4 Plaquinha `SN74AHCT125N` | circuito **aprovado** na protoboard em 01/01/2027; passo 3, treino de solda em `Q2`–`U2` ([desenho](img/treino-solda.png)): `U2` boa, `Q2` enrugada (refazer), sem pontes na foto. Pelas cores, o resistor do treino é de `150 Ω` e não de `10 kΩ`: **medir cada resistor antes de soldar**. Passo 4, fio nu de `Q4` a `T4`: bom pela foto; medidas não informadas. **Treino aprovado.** A placa veio com uma sobra de cobre de fábrica unindo `S4` e `S5` (visível antes da solda, furos não usados); linhas 1 a 11 sem outro defeito visível, linhas 12 a 21 por conferir em foto. Passo 5 em andamento: `R1` (`C1`–`G1`) e `R4` (`C5`–`G5`) soldados, furos e soldas bons pela foto, valores ainda não informados; retirar pingo de estanho junto ao `D2`. Os 8 de `10 kΩ` (`R2`, `R5`, `R6`, `R7`, `R9`, `R11`, `R13`, `R15`) estão encaixados nos furos certos, conferidos na foto e medidos antes pelo Allan; soldados, sem pontes nas fotos; valores depois da solda ainda não informados. Linhas 12 a 21 sem defeito de fábrica visível. Passo 6: `R8`, `R10`, `R12`, `R14` e `R16` (`330 Ω`) nos furos certos, conferidos na foto e liberados para solda. Passo 7: `R3` (`1 kΩ`) em `I3`–`M3` e capacitor `104` conferidos na foto (perna em `N9` visível; `N8` encoberta, a confirmar pelo Allan), liberados para solda. Passo 8 enviado: medir os 16 resistores soldados e bipe do capacitor e dos pontos próximos, antes das ligações no cobre ([desenho](img/plaquinha-soldas.png), com números nos dois eixos a pedido do Allan): o Allan informou tudo testado, sem escrever os valores. Passo 9 enviado: 8 primeiras ligações com fio nu ([desenho](img/plaquinha-ligacoes-1.png)) | 31/12/2026 | Foto: placa de 21 × 21 ilhas isoladas (contagem pela foto), 5 chips, capacitor `104`, resistores de `150 Ω`, `330 Ω`, `1 kΩ` e `10 kΩ`, protoboard MB-102. Nenhum soquete na foto. Corrigidos o GND do pino 1 (`a11` para `a10`) e o do pino 4 (`a13`, faltava). Teste de continuidade informado pelo Allan como todo correto. Teste com 5 V depende do ESP32 liberado. O Allan nunca soldou em placa perfurada e preferiu começar pela protoboard. Desenho da placa soldada liberado pelo auditor; o chip será soldado direto, sem soquete |
| 2.1 ESP32 | **aprovada**. Primeira ligação: `VIN` `5,01 V`, `3V3` `3,28 V`. Firmware v0.2 compilado sem erro no PC do Allan em 01/01/2027 (`espressif32@6.9.0`). Passo 5: o Allan informou que a gravação deu certo e a página `192.168.4.1` abriu. Passo 6: jumper da expansão em `3.3V`–`V`, conferido na foto. Passo 7: encaixado, sentido certo na foto; resultado do bipe não informado. Passo 8: `V`/`G` em `D22` `3,28 V` e em `VN` `3,28 V`, com o ESP32 na expansão. O resultado do bipe do encaixe não foi escrito | 01/01/2027 | Bipe `3V3`/`GND` e `VIN`/`GND` sem curto (informado pelo Allan). Fotos de perto: a peça junto ao `EN` parece um capacitor `EN`–`GND` posto em diagonal (hipótese, não confirmada). Passo 2: o Allan informou que tudo passou (peça firme; `EN`/`GND`, `VIN`/`3V3`, `VIN`/`EN` e `3V3`/`EN` sem curto; `EN`/`GND` apita com o botão apertado). Verso sem defeito visível na foto. Condições do auditor cumpridas: **LIBERADO** para USB, placa sozinha. Carregador: Samsung `EP-TA200`, `5 V / 2 A` (`9 V` só quando o aparelho pede); medir `VIN` primeiro |
| 2.2 Chip na protoboard | **aprovada**, circuito do chip validado | 01/01/2027 | Alimentado pelo ESP32 no carregador USB ([desenho](img/protoboard-teste.png)). Fotos: `VIN` no `+`, `GND` no `−` e `3V3` no `j4`, conferidos. Primeira ligação em 01/01/2027: `+` `5,01 V`, `j4` `3,28 V`, saídas `c18`, `d21` e `g22` em `0 V` com as entradas soltas. O Allan não escreveu o resultado do bipe, mas as tensões mostram que não há curto. Teste dos 3 canais (`c18`/`d21`/`g22`): `a11` → `5,01`/`0`/`0 V`; `a14` → `0`/`5,01`/`0 V`; `j15` → `0`/`0`/`5,1 V` (como escrito pelo Allan). Só o canal testado sobe |
| 2.3 Sensores IR | **aprovada**, os 2 pares; Bloco 2 concluído | 01/01/2027 | Passo 1, escala de diodo: transparente `1513` com o vermelho na perna longa e `1` ao contrário (emissor, perna longa = `+`; valor acima do esperado, conferir se não é LED visível); escura `1` nos dois sentidos (receptor, provável fototransistor). Passo 2: a transparente não mostra luz visível no escuro (`1513` confirmado); a escura dá `1` com o vermelho na perna longa e valores que variam com a inclinação à luz com o vermelho na **curta**: fototransistor, coletor (`+`) = perna curta. Auditor: montagem desligada **LIBERADA**; energizar **BLOQUEADO** até as medidas a frio. Passo 3, um par montado na protoboard, escala de diodo: `c36`→`d44` `1516`, `c32`→`c36` `148`, `c40`→`d44` `1`, `c32`→`d44` `1749`; tudo dentro do esperado. Resistor de `10 kΩ` medido: `9,77 kΩ`. Passo 4: `V` em `a32` e `G` em `a44`, bipes informados pelo Allan como todos certos (`c32`/`3V3`, `d44`/`GND`, `c32`/`VIN`), sem fotos. Auditor: os bipes dispensam a foto; `c32`→`d44` `796` já com o ESP32 junto. Fotos: `V` e `G` parecem certos e `S` vazio, mas há fio preto do teste do chip encostado nos pinos do ESP32, fio vermelho solto, pernas do emissor e do receptor quase se tocando junto ao `e40` e sensores apontados para cima. Energizar segue **BLOQUEADO**; passo 5 enviado: retirar os fios, usar jumpers nas pernas, pôr os sensores frente a frente e repetir `c36`→`d44` e `c40`→`d44` (refeitas: `1516` e `1`, corretas). Fotos novas conferidas: nada toca o ESP32, só `V` e `G` na expansão, `S` vazio, furos iguais ao desenho. **LIBERADO** pela condição do auditor, desde que `c32`→`d44` fique perto de `796` e `c32`/`VIN` não apite logo antes de ligar. Passo 6, ligado em 01/01/2027: antes, `c32`→`d44` `820` e `c32`/`VIN` sem apito; `c32`/`b44` `3,28 V`; sinal `0,8 V` livre, `3,22 V` com dedo ou papelão e `2,95 V` com a bola, a 5 cm. **Aprovado**, com folga para os limites de `1,5` e `1,8 V`. Passo 7 enviado: sinal ao `S` da `D34` por `1 kΩ` ([desenho](img/protoboard-ir-sinal.png)), página web e 20 passagens da bola Resultado: página mostra `0,14 V` (ADC `0`, piso de leitura do ESP32) livre, máximo `3,15 V`, e contagem certa segundo o Allan (tela conferida: IR 1 `LIVRE`, `71` detecções no total). **Par 1 aprovado** no `GPIO 34`. Passo 8 enviado: par 2 na mesma montagem, com o sinal no `S` da `D35` (`GPIO 35`) Resultado: `0,14 V` livre, máximo `3,15 V`, mas o Allan viu contagem **dobrada** a cada bola (`20` detecções na tela). Causa ainda não confirmada: mão ou volta da bola, luz atravessando o centro da bola, ou mira. Passo 9 enviado: bola parada no meio, movimento lento, uma passagem única com bola e com papelão. Resultado: com a bola presa numa haste a contagem ficou certa; a contagem a mais vinha da mão no feixe. **Par 2 aprovado** no `GPIO 35` |
| Demais etapas | não iniciado | — | nada soldado nem ligado, informado pelo Allan em 31/12/2026 |

## Inspeção por foto (31/12/2026)

| Item | O que a foto mostra | Situação |
|---|---|---|
| Fonte colmeia `TH-12V10A` | Entrada `100–120 V 60 Hz` / `200–220 V 50 Hz`, saída `12 V 10 A`, 5 bornes, trimpot `VR1`. Não se vê chave seletora nem a gravação dos bornes. Peça torcida junto ao `LED1` | conferir antes da etapa 3.2 |
| ESP32 30 pinos | Pinos já soldados, regulador `1117` de 3,3 V, micro-USB. Componente ao lado do botão `EN` parece levantado de um lado | **não ligar** até foto de perto |

## Identificação das placas

| Etiqueta | Componente | Ajuste travado em | Medido em vazio | Medido com carga | Data |
|---|---|---|---|---|---|
| `TREINO` | `XL4015` nº 2 | `10,5 V`, limite por bloco | | | |
| `BUCK1-ESP` | `LM2596` nº 1 | `5,05 V` | | | |
| `BUCK2-LED` | `LM2596` nº 2 | `5,05 V` | | | |
| `XL-SERVOS` | `XL4015` nº 1 | `6,50 V`, limite `1,5 A` até a etapa 6.1; `3,0–3,5 A` na etapa 6.2 | | | |

## Modelo de registro

```
### Bloco x, etapa x.y, passo n — data
Desligado: (medida → esperado)
Ligado:    (medida → esperado)
Corrente:
Aquecimento após 5 min:
Fotos:
Auditor: LIBERADO / BLOQUEADO
Resultado: APROVADO / REPROVADO, e o que mudou
```
