# Caixa do ESP32 e da plaquinha: estudo

01/01/2027. Pedido do Allan. **Proposta, ainda não aprovada.** A prévia em CAD é `revisao/18_caixa_eletronica_v1.scad`, no PR 5 (DEC-062, proposta). Desenho: [`caixa-eletronica.png`](img/caixa-eletronica.png), conferido por [`caixa_eletronica.py`](img/caixa_eletronica.py).

## Proposta
- **Local:** fundo do cesto, sobre o MDF de `15 mm` (DEC-053), em pé, do lado dos 12 V da fonte (`270°`, com os bornes da fonte virados para a traseira).
- **Uma caixa para as duas placas**, ESP32 em cima e plaquinha embaixo: dos 20 fios da plaquinha, 10 vão ao ESP32 e ficam dentro da caixa.
- Não fica deitada: entre a fonte e a borda do MDF sobram cerca de `51 mm` no ponto mais largo, e a plaquinha tem cerca de `65 mm`. Não fica sobre a fonte, para não receber o calor dela nem tapar a ventilação.
- Tampa removível com ventilação, acesso ao USB, saída de fios com abraçadeira (DEC-040), folga atrás das soldas da plaquinha.
- Envelope provisório: `82 × 43 × 145 mm`, abaixo do suporte de parede (`h = 189 mm`).

## Medidas que faltam (trava `PEND-01`)
| # | Medida |
|---|---|
| 1 | Expansão: comprimento × largura |
| 2 | Expansão: pino ou peça a menos de `3 mm` das bordas compridas (a caixa segura a placa pela borda) |
| 3 | Altura total: de baixo da expansão ao topo do ESP32 encaixado, e ao topo de um jumper encaixado nos pinos |
| 4 | USB do ESP32: em qual lado da expansão sai, e distância até a borda |
| 5 | Plaquinha: comprimento × largura × espessura |
| 6 | Plaquinha pronta: altura da ponta das soldas ao topo da peça mais alta |

## A conferir no CAD
Colisão com o motor do disco, orelhas do berço e da tampa da fonte, parafusos do MDF em `(±18, −94)` e grade de ventilação em `270°`. Lugar da `BTS7960` e dos 2 `LM2596` ainda sem definição.
