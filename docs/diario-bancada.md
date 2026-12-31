# Diário de Bancada

Versão 1.0 — 31/12/2026 · Registro do que foi **medido de verdade** em cada bloco de [`plano-eletronica.md`](plano-eletronica.md). Uma etapa só conta como aprovada quando as medidas estão aqui (**DEC-057**).

O Allan manda as medidas e fotos na conversa, e o Claude preenche este arquivo.

## Situação dos blocos

| Bloco | Situação | Data | Observação |
|---|---|---|---|
| E0 a E13 | não iniciado | — | O que já estiver pronto na bancada entra aqui depois que o Allan informar |

## Identificação das placas

| Etiqueta | Componente | Ajuste travado em | Medido em vazio | Medido com carga | Data |
|---|---|---|---|---|---|
| `TREINO` | `XL4015` nº 2 | `12,0 V`, limite por bloco | | | |
| `BUCK1-ESP` | `LM2596` nº 1 | `5,05 V` | | | |
| `BUCK2-LED` | `LM2596` nº 2 | `5,05 V` | | | |
| `XL-SERVOS` | `XL4015` nº 1 | `6,50 V`, limite `1,5 A` até o E10; `3,0–3,5 A` no E11 | | | |

## Modelo de registro

```
### Bloco Ex, passo n — data
Desligado: (medida → esperado)
Ligado:    (medida → esperado)
Corrente:
Aquecimento após 5 min:
Fotos:
Auditor: LIBERADO / BLOQUEADO
Resultado: APROVADO / REPROVADO, e o que mudou
```
