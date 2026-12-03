# Pasta `revisao` — Peças em Revisão (CAD Etapa B)

Atualizado em **02/12/2026** · Conforme **DEC-036**, todas as peças novas ou alteradas são exportadas aqui (`.stl` + imagens `.png` de conferência) para análise visual e validação do Allan **antes** de serem promovidas para [`Para impressao/`](../Para%20impressao/).

> **Atenção:** todas as cotas de peças compradas (cesto, motor A2212, rodas Kyosho, servos DS3218, anel de LED, XL4015) ainda estão nos valores nominais de anúncio e passarão pelo ajuste fino com [`docs/medicoes-reais.md`](../docs/medicoes-reais.md) no retorno de viagem.

## Inventário em revisão

| Arquivo STL | Origem SCAD | Observação / Status |
|---|---|---|
| `cupom_teste.stl` | `SCAD/cupom_teste.scad` | Primeira impressão na A1 (folgas de insertos M3, 608ZZ, 683ZZ, M8 e trilhos) |
| `nariz_beta.stl` | `SCAD/camara_beta.scad` | Teste físico da câmara de transferência (chanfro duplo 45°) — usar brim |
| `tubo_beta.stl` | `SCAD/camara_beta.scad` | Atualizado com flange Ø 71 / furos em `r = 30,5` (**DEC-024**) |
| `gabarito_camara_25deg.stl` | `SCAD/gabarito_camara_teste.scad` | Berço rápido em 25° para testar `nariz_beta` + `tubo_beta` com fila de bolas (**DEC-025**) |
| `u_cesto.stl` | `SCAD/item4_interface.scad` | Suporte U em cunha 1:20 + furo opcional segurança (**DEC-032**) + costas curvas |
| `contra_chapas_cesto.stl` | `SCAD/item4_interface.scad` | Contra-chapas internas divididas (livres da faixa dos discos) |
| `u_cano.stl` | `SCAD/item4_interface.scad` | Suporte U em cunha 1:20 na ponta superior do PVC DN 50 |
| `adaptador_u_pvc50.stl` | `SCAD/item4_interface.scad` | Placa macho em cunha + luva DN 50 p/ Modo Chão (**DEC-033**, modelo TT-Robot) |
| `painel_cesto.stl` | `SCAD/item4_interface.scad` | Painel frontal `XT60 + 2×RJ45` (34–74 mm acima da mesa com `H = 155 mm` — **DEC-034**) |
| `bracadeira_mesa_cima.stl` | `SCAD/bracadeira_mesa.scad` | Colar superior bipartido + aba sobre tampo Klopf 1084 |
| `bracadeira_mesa_baixo.stl` | `SCAD/bracadeira_mesa.scad` | Colar inferior deslizável p/ 2 manípulos `M6 × 110 mm` |
| `capa_frontal_inteira.stl` | `SCAD/capa_frontal_v2.scad` | Capa triangular inteira (A1) com 3 orelhas internas M3 p/ o disco frontal |
| `disco_led.stl` | `SCAD/capa_frontal_v2.scad` | Disco Ø 84 + bocal Ø 46 + berço anel `WS2812B` 72/54 + clipe cap. 1000 µF |
| `difusor_led.stl` | `SCAD/capa_frontal_v2.scad` | Anel difusor 1,6 mm (imprimir em PETG branco/natural translúcido) |
| `colar_125r.stl` | `SCAD/mira_b125r.scad` | Colar r 104 / parede 1,8 mm com 4 furos escareados radiais M3 (**DEC-038**) |
| `tampa_rente.stl` | `SCAD/mira_b125r.scad` | Tampa rente com colunas na ponte `y = 66` livres do `XL4015` (**DEC-037**) |

Imagens de conferência visual na subpasta [`revisao/renders/`](renders/).
