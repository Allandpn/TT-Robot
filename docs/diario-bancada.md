# Diário de Bancada

Versão 1.0 — 31/12/2026 · Registro do que foi **medido de verdade** em cada bloco de [`plano-eletronica.md`](plano-eletronica.md). Uma etapa só conta como aprovada quando as medidas estão aqui (**DEC-057**).

O Allan manda as medidas e fotos na conversa, e o Claude preenche este arquivo.

## Situação dos blocos

| Bloco | Situação | Data | Observação |
|---|---|---|---|
| Mecânica | cesto montado com as peças plásticas | 31/12/2026 | informado pelo Allan |
| 1.1 Treino de solda | dispensada | 31/12/2026 | o Allan já sabe soldar |
| 1.2 Conectores XT60 | **aprovada** | 31/12/2026 | Passo 1 feito: `XT60H-F` com fio verde e preto, conferido no bipe pelo Allan. Verde = `+` no lado reto, preto = `−` no chanfrado, confirmado pelo Allan (DEC-059). Verde etiquetado "POSITIVO". Passo 2 feito: `XT60H-M` com vermelho e preto, alinhado com o painel na foto. Passo 3 aprovado: continuidade nos dois polos, sem curto entre `+` e `−`, capa do fio preto íntegra (informado pelo Allan) |
| 1.3 Cabos de rede RJ45 | em andamento, passo 1 enviado | 31/12/2026 | Plugues das fotos em T568B. Dois `bloco_rj45` montados nos cabos. Bloco espelhado e moldura das emendas desenhados (DEC-060), aguardando aprovação do Allan. Proposta: imprimir agora só 1 bloco espelhado (cesto) e adiar a moldura e o segundo espelhado para a montagem do Modo Chão. Os keystones do painel foram colados pelo Allan, além do encaixe. **Corte suspenso** até ele aprovar |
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
