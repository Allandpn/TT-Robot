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
| `nariz_beta.stl` | `revisao/02_camara_beta.scad` (`nariz_imp`) | `50,0 × 50,0 × 39,4` | Sem suporte; **usar brim** (parede da boca com `1,25 mm`) |
| `tubo_beta.stl` | `revisao/02_camara_beta.scad` (`tubo_imp`) | `71,0 × 71,0 × 76,4` | Sem suporte; face plana frontal apoiada na mesa |

