# Pasta `Para impressao` — STLs Finais Aprovados para Bambu Studio

Esta pasta contém **exclusivamente** os arquivos **`.stl` definitivos** gerados após o Allan revisar, ajustar e aprovar os respectivos arquivos `.scad` na pasta [`revisao/`](../revisao/) (**DEC-036**).

## Regras
1. A revisão e os ajustes de geometria acontecem nos `.scad` dentro de [`revisao/`](../revisao/).
2. Somente quando você disser **"aprovado para impressão"** para uma peça (ou grupo de peças), eu gero o `.stl` final diretamente aqui em `Para impressao/` e promovo o `.scad` aprovado para `SCAD/`.
3. Configurações base no **Bambu Studio** (Bambu Lab A1): PETG Basic/Generic, camada `0,20 mm`, `3–4` paredes, `15–25%` gyroid, placa PEI texturizada.

## STLs gerados
| Arquivo | Origem | Dimensões (mm) | Observações de impressão |
|---|---|---|---|
| `cupom_teste.stl` | `revisao/01_cupom_teste.scad` (`tudo`) | `234 × 160 × 9` | Sem suporte; imprimir primeiro em PETG para validar folgas |

> *(Os demais STLs definitivos — começando por `b_nariz_imp` + `b_tubo_orelhas_imp` do `06_mira_b.scad` — serão exportados para esta pasta somente após o preenchimento das medidas reais com paquímetro em [`docs/medicoes-reais.md`](../docs/medicoes-reais.md).)*

