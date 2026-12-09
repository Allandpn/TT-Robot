# Pasta `Para impressao` — STLs Finais Aprovados para Bambu Studio

Esta pasta contém **exclusivamente** os arquivos **`.stl` definitivos** gerados após o Allan revisar, ajustar e aprovar os respectivos arquivos `.scad` na pasta [`revisao/`](../revisao/) (**DEC-036**).

## Regras
1. A revisão e os ajustes de geometria acontecem nos `.scad` dentro de [`revisao/`](../revisao/).
2. Somente quando você disser **"aprovado para impressão"** para uma peça (ou grupo de peças), eu gero o `.stl` final diretamente aqui em `Para impressao/` e promovo o `.scad` aprovado para `SCAD/`.
3. **Bico padrão e agrupamento por configuração de impressão (DEC-050):** todas as peças usam **bico `0,4 mm`** na **Bambu Lab A1** (placa PEI texturizada, PETG Basic/Generic). Ao organizar os STLs e montar as bandejas no **Bambu Studio**, **agrupar as peças conforme o perfil de impressão necessário** (e por cor/material) — não misturar na mesma bandeja peças com requisitos diferentes sem ajuste explícito por objeto:
   - **Perfil A — Estrutural reforçado:** `0,20 mm`, **`4` paredes**, **`25–30%` gyroid**, sem suporte (`b_ponte_imp`, `b_garfo_imp`, `b_placa_cunha_imp`, `b_tubo_orelhas_imp`, `b_alavanca_incl_imp`, `b_suporte_incl_imp`, `corpo_v4_imp`, placas de motor, suportes U, adaptador PVC, braçadeira, pedestais, suporte do motor, cubo).
   - **Perfil B — Carenagem / padrão:** `0,20 mm`, **`3` paredes**, **`15–20%` gyroid**, sem suporte (`capa_imp`, `x_colar_imp`, `b_tampa_rente_imp`, `tampa_tras_imp`, `cupula_imp`, contra-chapas, lâmina, defletor).
   - **Perfil C — Peças pequenas e de precisão:** **`0,12–0,16 mm`**, **`Arachne`**, `3–4` paredes (sólido nas buchas), velocidade externa `40–60 mm/s`, **brim externo** nas buchas (`b_buchas_imp` todas juntas, `b_biela_giro_imp`, `b_haste_incl_imp`, `bucha_608_imp`, `mancal_608_imp`, `trava_xt60_imp`).
   - **Perfil D — Detalhes finos / brim específico:** **`Arachne`** + ajuste dedicado (`b_nariz_imp` c/ brim obrigatório; `disco_imp` c/ camada adaptativa `0,12–0,20 mm`; `painel_imp` em `0,16 mm` c/ face gravada na PEI).
   - **Perfil E — Material dedicado:** `difusor_imp` (PETG branco/natural translúcido, sólido/concêntrico) e gabaritos/testes (PLA ou PETG barato).
4. **Manuais oficiais Bambu Lab:** para orientações de configuração, calibração, filamentos e operação da Bambu Lab A1 / Bambu Studio, consultar sempre os manuais oficiais da **Bambu Lab Academy** em https://bambulab.com/pt-br/support/academy/6/course/995323256069713920/chapter/98.

## STLs gerados
| Arquivo | Origem | Perfil (**DEC-050**) | Dimensões (mm) | Observações de impressão |
|---|---|---|---|---|
| `cupom_teste.stl` | `revisao/01_cupom_teste.scad` (`tudo`) | **E — Teste** (`0,20 mm`, `3` paredes, `15%`) | `234 × 160 × 9` | Sem suporte; imprimir primeiro em PETG (bico `0,4 mm`) para validar folgas |

> *(Os demais STLs definitivos — começando por `b_nariz_imp` + `b_tubo_orelhas_imp` do `06_mira_b.scad` — serão exportados para esta pasta já organizados por perfil **A–E** somente após o preenchimento das medidas reais com paquímetro em [`docs/medicoes-reais.md`](../docs/medicoes-reais.md).)*

