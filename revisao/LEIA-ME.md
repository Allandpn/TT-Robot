# Pasta `revisao` — Arquivos `.scad` em Revisão

Atualizado em **02/12/2026** · Conforme **DEC-036**, a revisão acontece diretamente nos arquivos **`.scad`** desta pasta (acompanhados das imagens de prévia em [`renders/`](renders/)).

> **Fluxo:** abra o `.scad` no OpenSCAD → peça ajustes de forma/medidas → assim que você aprovar a peça, geramos o `.stl` definitivo diretamente em [`Para impressao/`](../Para%20impressao/) e promovemos o `.scad` aprovado para [`SCAD/`](../SCAD/).

*(Todos os `.scad` em revisão ficam juntos nesta pasta para que os `include <...>` funcionem sem erro ao abrir no OpenSCAD.)*

## Arquivos `.scad` em revisão

### Testes iniciais (primeiras impressões na Bambu Lab A1)
| Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|
| [`cupom_teste.scad`](cupom_teste.scad) | Cupom de folgas rev. 2 (`234 × 160 mm` p/ A1: insertos M3, M3/M4/M6/M8, `608ZZ`/`683ZZ` c/ extração, trilhos e machos individuais) | `"tudo"` \| `"furos"` \| `"ranhuras"` \| `"chave"` |
| [`camara_beta.scad`](camara_beta.scad) | Câmara com chanfro duplo 45° + flange Ø 71 (**DEC-024**) | `"corte"` \| `"nariz_imp"` \| `"tubo_imp"` |
| [`gabarito_camara_teste.scad`](gabarito_camara_teste.scad) | Berço angular fixo (25° / 30° / 0°) p/ testar `nariz_beta` + `tubo_beta` | `"gab_montagem"` \| `"gab_imp"` (`ang_teste = -25`) |

### Cabeça, Capa Frontal e Mira B
| Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|
| [`cabeca_v2.scad`](cabeca_v2.scad) | Corpo base, placas de motor M3 e gabaritos de aperto (`δ = 0,75–2,25`) | `"montagem"` \| `"corpo"` \| `"placa"` \| `"gabarito"` |
| [`capa_frontal_v2.scad`](capa_frontal_v2.scad) | Capa inteira A1 + `disco_led` (Ø 84, anel 72/54, bocal Ø 46, cap. 1000 µF) + `difusor_led` + `corpo_v4` (3 ESCs + IR) | `"montagem"` \| `"explodido"` \| `"capa_imp"` \| `"disco_imp"` \| `"difusor_imp"` \| `"corpo_v4_imp"` |
| [`camara_v1.scad`](camara_v1.scad) | Base geométrica da câmara (`flange_r = 35,5`, `corpo_v3`) | `"corte"` \| `"corpo_v3"` |
| [`mira_v1.scad`](mira_v1.scad) | Base da placa fixa, ponte, garfo e orelhas | `"montagem"` \| `"corte_mira"` |
| [`capa_servos_v2.scad`](capa_servos_v2.scad) / [`capa_servos_v3.scad`](capa_servos_v3.scad) | Dependências internas do colar redondo | *(incluídos por `mira_b.scad`)* |
| [`mira_b.scad`](mira_b.scad) | Mira B: bielas `683ZZ`, `608ZZ` afastados, `M8 × 40`, batentes TPU, suporte `XL4015` (**DEC-037**), 4 braços radiais (**DEC-038**) | `"b_montagem"` \| `"b_zoom"` \| `"b_cabos"` |
| [`mira_b125r.scad`](mira_b125r.scad) | Colar `r 104` / parede `1,8` com 4 furos radiais + `tampa_rente()` na ponte `y = 66` | `"x_colar"` \| `"b_tampa_rente"` |
| [`estetica.scad`](estetica.scad) | Visual completo da cabeça montada com cores | `"est"` |

### Interface (Modo Mesa / Modo Chão) e Braçadeira da Mesa
| Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|
| [`item4_interface.scad`](item4_interface.scad) | `u_cesto`, `u_cano`, placa cunha 1:20 + furo segurança (**DEC-032**), adaptador `U → PVC 50` (**DEC-033**), contra-chapas e painel em `H = 155 mm` (**DEC-034**) | `"montagem_mesa"` \| `"montagem_chao"` \| `"u_cesto"` \| `"u_cano"` \| `"adaptador_pvc"` \| `"painel"` \| `"contra_chapas"` |
| [`bracadeira_mesa.scad`](bracadeira_mesa.scad) | Braçadeira dupla Klopf 1084 (`42 × 30 mm`, 2 × `M6 × 110 mm`) | `"montagem"` \| `"explodido"` \| `"cima"` \| `"baixo"` |

### Alimentador (Fase 2)
| Arquivo `.scad` | Para quê | Seletores (`peca = ...`) |
|---|---|---|
| [`disco_v1.scad`](disco_v1.scad) | Disco misto MDF 5 mm (`t = 5`, ponta ~3 mm, `gabarito` PLA + `cupula` PETG — **DEC-029**) | `"montagem"` \| `"cupula"` \| `"gabarito"` \| `"dxf2d"` |
| [`pedestal_v1.scad`](pedestal_v1.scad) | 4 pedestais `683ZZ` em **`H = 155 mm`** reforçados (**DEC-034**) + acoplamento vertical | `"pedestal_montagem"` \| `"aberta"` \| `"pedestal"` \| `"explodido"` |
| [`lamina_v1.scad`](lamina_v1.scad) | Lâmina de saída em espiral (30°/40°/50°) | `"lamina"` \| `"pecas"` \| `"topo"` |
| [`defletor_v1.scad`](defletor_v1.scad) | Defletor de alimentação em 180° (opcional) | `"montagem"` \| `"pecas_defletor"` \| `"vista_topo"` |
