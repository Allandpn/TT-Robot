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
5. **Calibração dimensional validada no `cupom_teste.stl` (09/12/2026 — Bambu Lab A1 + PETG genérico `220–240 °C`):**
   - **Filamento (`PETG Generico 235C`):** bico **`235 °C`**, mesa PEI **`80 °C` (1ª) / `75 °C`**, taxa de fluxo **`0,95`**, velocidade volumétrica máx. **`8 mm³/s`**, ventoinha **`0%` (4 primeiras camadas) / `20–50%`**, **Encolhimento (*Shrinkage*): `99,6%`** (medido `117,6 / 118,0` e `129,4 / 130,0` = `0,40%` de contração linear).
   - **Processo (`TT-Robot Perfil A`):** `0,20 mm`, **`Arachne`**, **`4` paredes**, `5` topo / `4` base, **`20–25%` Giroide**, parede externa / topo **`100 mm/s`**, 1ª camada **`40 mm/s`**, **`Compensação de furo X-Y: +0,20 mm`** (corrige contração de `−0,40 mm` nos furos internos mantendo os `.scad` no nominal), **`Compensação pé de elefante: 0,15 mm`**.

## STLs gerados
| Arquivo | Origem | Perfil (**DEC-050**) | Lote / Observações de impressão |
|---|---|---|---|
| `cupom_teste.stl` | `revisao/01_cupom_teste.scad` (`tudo`) | **E — Teste** (`0,20 mm`, `4` paredes, `20%` giroide) | ✅ Impresso e medido em 09/12/2026 (`234 × 160 × 9 mm`) |
| `b_nariz_imp.stl` | `revisao/06_mira_b.scad` (`b_nariz_imp`) | **A — Estrutural** (`0,20 mm`, `Arachne`, `4` paredes, `25%` giroide, **brim externo 5 mm opcional**) | 🖨️ **Em impressão (rev. 3 `292d4ae`, 10/12)** — Base plana `Z=0`, canal 100% vazado (`Ø 47,5 → 42,0`), flange oco `Ø 53` + chanfro baixado p/ `4,2 mm` + alívio cabeça M3 `Ø 6,2 mm`, **zero suporte** |
| `b_tubo_orelhas_imp.stl` | `revisao/06_mira_b.scad` (`b_tubo_orelhas_imp`) | **A — Estrutural** (`0,20 mm`, `4` paredes, `25%` giroide, suporte só na placa 20° sob flange) | ✅ Impresso 10/12 (`Ø int 42,1–42,2 mm`, porca M8 `13,0 mm`) |
| `b_placa_cunha_imp.stl` | `revisao/06_mira_b.scad` (`b_placa_cunha_imp`) | **A — Estrutural** (`0,20 mm`, `4` paredes, `25%` giroide, **sem brim**) | ✅ Impressa 10/12 (medido `75,5 / 79,9 mm` vs nominal `75,45 / 80,00 mm`; 100% compatível com `b_nariz_imp.stl` plano) |
| `bracadeira_cima.stl` | `revisao/08_bracadeira_mesa.scad` (`cima`) | **A — Estrutural** (`0,20 mm`, `4` paredes, `25%` giroide, **sem brim**) | 🖨️ **Em impressão (Lote 2, 10/12)** — Braçadeira dupla superior (PVC DN 50 + `M6 × 40` + manípulos `M6 × 110`) |
| `bracadeira_baixo.stl` | `revisao/08_bracadeira_mesa.scad` (`baixo`) | **A — Estrutural** (`0,20 mm`, `4` paredes, `25%` giroide, **sem brim**) | 🖨️ **Em impressão (Lote 2, 10/12)** — Braçadeira dupla inferior deslizável (2 porcas M6 capturadas) |
| `u_cano_trilho_imp.stl` | `revisao/09_item4_interface.scad` (`u_cano_trilho_imp`) | **A — Estrutural** (`0,20 mm`, `4` paredes, `25%` giroide, **sem brim**, zero suporte) | **Lote 3A (10/12)** — Trilho U em cunha 1:20 do topo da coluna (`96 × 19,7 × 98,5 mm`, **orientado em pé no piso sólido `Z=0`** p/ eliminar ponte de 60 mm; testa travamento real com `b_placa_cunha_imp.stl`) |
| `cupula_imp.stl` | `revisao/10_disco_v1.scad` (`cupula_imp`) | **B — Carenagem** (`0,20 mm`, `3` paredes, `15–20%` giroide, **sem brim**, zero suporte) | **Lote 3B (10/12 — atualizado DEC-052)** — Cúpula raiada 12 estrias (`Ø 134 × 11,5 mm`, `r_dome = 67` p/ disco `Ø 224 mm`, base plana `Z=0`, 3× M3 escareados em `r=20`) |
| `gabarito_d38_5.stl` / `d37_5` / `d36_5` / `d35_5` | `revisao/04_cabeca_v2.scad` (`gabarito`, `δ=0,75–2,25`) | **E — Teste/Gabarito** (`0,20 mm`, `3` paredes, `15%` giroide, **sem brim**, zero suporte) | **Lote 3B (10/12)** — 4 gabaritos de aperto das rodas (`Ø 54 × 56,9 mm`, texto gravado `0,4 mm` na base `Z=0`) |
| `bucha_608_imp.stl` *(clonar **3×**)* | `revisao/11_pedestal_v1.scad` (`bucha_608_imp`) | **C — Precisão** (`0,12–0,16 mm`, `Arachne`, **sólido**, vel. externa `40–60 mm/s`, **brim externo 5 mm**) | **Lote 3C (10/12)** — Bucha `Ø 7,9 × Ø 3,3 × 8,4 mm` (eixo M3 no `608ZZ`); **imprimir 3 cópias juntas** p/ resfriamento |

> **Registro completo de todas as peças a imprimir, histórico de reimpressões e matriz de ajustes:** ver [`docs/registro-impressoes.md`](../docs/registro-impressoes.md).
> *(Os demais STLs definitivos serão exportados para esta pasta após a chegada e medição das peças importadas em [`docs/medicoes-reais.md`](../docs/medicoes-reais.md).)*

