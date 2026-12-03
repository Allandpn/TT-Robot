# Status do CAD (OpenSCAD) — Item 1.4 e Fase 2

Versão 1.2 — 02/12/2026 · Fluxo oficial (**DEC-036**): a revisão acontece nos arquivos **`.scad`** em [`revisao/`](../revisao/) (+ prévias em `revisao/renders/`); somente após aprovação explícita do Allan geramos os **`.stl`** finais em [`Para impressao/`](../Para%20impressao/) e promovemos os `.scad` aprovados para `SCAD/`.

---

## 1. Regras de impressão (Bambu Lab A1)

- **Impressora:** Bambu Lab A1 (mesa `256 × 256 × 256 mm`; limite adotado `max_peca = 240 mm`).
- **Materiais:** **PETG** em toda a estrutura; **PETG branco/natural translúcido** no difusor do anel de LED; **TPU 95A** em batentes da mira, buchas e passa-fios; **PLA** apenas em gabaritos e testes descartáveis.
- **Perfil base no Bambu Studio:** PETG Basic/Generic, camada `0,20 mm`, `3–4` paredes, preenchimento `15–25%` gyroid, sem suporte nas peças projetadas para impressão limpa, **brim no nariz** (parede da boca com `1,25 mm`), placa PEI texturizada.
- **Padrão de fixação de cabos (DEC-040):** todo suporte ou ponto de passagem de cabos no projeto deve incorporar **alças fechadas para abraçadeira de nylon (enforca-gato)** com rasgo mínimo **`5,0 × 2,4 mm`** e parede ≥ `2,0–2,2 mm` (ponte curta imprimível sem suporte).
- **Ordem sugerida de impressão (rolo PETG barato primeiro):**
  1. `cupom_teste.scad` (validar folgas de insertos M3 `Ø 4,0 × 6,7`, `608ZZ`, `683ZZ`, M8 e trilhos).
  2. `camara_beta.scad` (`nariz_imp` + `tubo_imp`) + `gabarito_camara_teste.scad` (validar passagem da bola antes de imprimir o resto!).
  3. Gabaritos de aperto (`δ = 0,75–2,25`) + 1 placa de motor.
  4. Corpo, capa da frente, mira B, suportes em U + adaptador `U → PVC 50`, braçadeira da mesa e peças do alimentador.

## 2. Inventário de arquivos `.scad` em revisão (`revisao/`)

### Cabeça, Capa Frontal, Mira B e Interface
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`revisao/cupom_teste.scad`](../revisao/cupom_teste.scad) | Cupom de calibração de folgas e insertos | 🔎 Em revisão |
| [`revisao/cabeca_v2.scad`](../revisao/cabeca_v2.scad) | Base do corpo, placas de motor M3, gabaritos, contorno da capa | 🔎 Em revisão |
| [`revisao/05_capa_frontal_v2.scad`](../revisao/05_capa_frontal_v2.scad) | Capa frontal lisa (6 M3 pelo fundo + 3 orelhas internas + clipe cap. 1000 µF) + `disco_led` (3 M3 ocultos no canal de 12,2 mm, bocal cônico Ø 47,6→50,0) + `difusor_led` (ressaltos) + `corpo_v4` (3 ESCs + IR + 6 furos M3) (**DEC-039**) | 🔎 Em revisão |
| [`revisao/camara_v1.scad`](../revisao/camara_v1.scad) | Base geométrica da câmara (`flange_r = 35,5`, `r_furo_flange = 30,5` — **DEC-024**) | 🔎 Em revisão |
| [`revisao/camara_beta.scad`](../revisao/camara_beta.scad) | Câmara com chanfro duplo 45° (`L = 125`), flange Ø 71 / `r = 30,5` (**DEC-024**) | 🔎 Em revisão |
| [`revisao/gabarito_camara_teste.scad`](../revisao/gabarito_camara_teste.scad) | Berço angular fixo (25°/30°/0°) p/ testar `nariz_beta` + `tubo_beta` (**DEC-025**) | 🔎 Em revisão |
| [`revisao/mira_v1.scad`](../revisao/mira_v1.scad) | Base da placa fixa, ponte, garfo e orelhas | 🔎 Em revisão |
| [`revisao/capa_servos_v2.scad`](../revisao/capa_servos_v2.scad) / [`capa_servos_v3.scad`](../revisao/capa_servos_v3.scad) | Dependências internas do colar redondo (`L = 125`) | 🔎 Em revisão |
| [`revisao/mira_b.scad`](../revisao/mira_b.scad) | Mira B (bielas `683ZZ`, `608ZZ` afastados, `M8 × 40`, batentes TPU, suporte `XL4015` — **DEC-037**, 4 braços radiais — **DEC-038**, furos da tampa na ponte) | 🔎 Em revisão |
| [`revisao/mira_b125r.scad`](../revisao/mira_b125r.scad) | Colar `r = 104` / parede `1,8 mm` com 4 furos escareados radiais M3 (**DEC-038**) + `tampa_rente()` na ponte `y = 66` (**DEC-037**) | 🔎 Em revisão |
| [`revisao/estetica.scad`](../revisao/estetica.scad) | Montagem visual completa da cabeça com cores | 🔎 Em revisão |
| [`revisao/item4_interface.scad`](../revisao/item4_interface.scad) | Item 4 definitivo: `u_cesto`, `u_cano`, placa cunha 1:20 + furo segurança (**DEC-032**), adaptador `U → PVC 50` (**DEC-033**), contra-chapas divididas e painel em `H = 155 mm` (**DEC-034**) | 🔎 Em revisão |
| [`revisao/bracadeira_mesa.scad`](../revisao/bracadeira_mesa.scad) | Braçadeira dupla da mesa (modelo TT-Robot, Klopf 1084 `42 × 30 mm`, 2 × `M6 × 110 mm`) | 🔎 Em revisão |

### Alimentador (Fase 2)
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`revisao/disco_v1.scad`](../revisao/disco_v1.scad) | Disco dosador misto MDF 5 mm (`t = 5`, ponta ~3 mm, `gabarito` PLA + `cupula` PETG separada com 3 M3 — **DEC-029**) | 🔎 Em revisão |
| [`revisao/pedestal_v1.scad`](../revisao/pedestal_v1.scad) | 4 pedestais `683ZZ` em **`H = 155 mm`** (**DEC-034**) com coluna reforçada + acoplamento vertical | 🔎 Em revisão |
| [`revisao/lamina_v1.scad`](../revisao/lamina_v1.scad) | Lâmina de saída em espiral (30°/40°/50°) | 🔎 Em revisão |
| [`revisao/defletor_v1.scad`](../revisao/defletor_v1.scad) | Defletor de alimentação em 180° (opcional) | 🔎 Em revisão |

### Arquivados (`SCAD/arquivo/`)
`cabeca_v1.scad`, `capa_servos_v1.scad`, `traseira_rascunho.scad`, `saida_v1.scad`, `coletor_v1.scad`, `item4_rascunho.scad`, `u_cunha.scad`, `camara_piso.scad` (plano B guardado caso `camara_beta` trave fisicamente) e `nariz/robo_scad_beta/` (cópias antigas).

## 3. Checklist da Etapa B / C / D (consolidado em 02/12/2026)

1. **Câmara + corpo + capa frontal (`camara_beta` + `capa_frontal_v2`):**
   - [x] Ampliar flange do tubo para Ø 71 (`flange_r = 35,5`, furos em `r = 30,5`), atualizar `corpo_v3()` (`teste_ressaltos` OK) e exportar `tubo_beta.stl` (**DEC-024**).
   - [x] Modelar `capa_frontal_inteira()` lisa (fixada por 6 M3 pelo fundo + 3 orelhas internas + clipe cap. `1000 µF`), `disco_led()` (3 M3 ocultos no canal de 12,2 mm, bocal cônico `Ø 47,6 → 50,0`), `difusor_led()` com ressaltos, berços dos **3 ESCs** (`30°/150°/245°`) e blindagem óptica do **sensor IR** (`revisao/05_capa_frontal_v2.scad`, **DEC-039**).
2. **Mira B (`mira_b` + `mira_b125r`):**
   - [x] Modelar suporte definitivo do **`XL4015`** no lado `−x` da ponte fixa + realinhar colunas da `tampa_rente` sobre a ponte `y = 66` (**DEC-037**).
   - [x] Orientar os 4 braços e furos escareados M3 do colar **radialmente** (**DEC-038**) e regenerar `colar_125r.stl` e `tampa_rente.stl`.
   - [x] **Cálculo real de volume/massa no OpenSCAD:** inclinação ≈ **~870 g** (torque ~10 kgf·cm, margem ~2,0× no `DS3218 PRO` a 6,5 V); total no suporte U ≈ **~1,46 kg**.
   - [ ] Exportar peças individuais da Mira B (`placa_fixa_cunha`, `garfo`, `bielas`, `alavanca`, `came`, `batentes_tpu`) para `revisao/` após conferência das medidas reais do servo/braço 25T (`docs/medicoes-reais.md`).
3. **Item 4 definitivo + Braçadeira (`item4_interface` + `bracadeira_mesa`):**
   - [x] Todas as peças exportadas em `revisao/` (`u_cesto`, `contra_chapas_cesto`, `u_cano`, `adaptador_u_pvc50`, `painel_cesto`, `bracadeira_mesa_cima`, `bracadeira_mesa_baixo`).
4. **Etapa C (Bancada / Firmware v0) e Etapa D (Alimentador):**
   - [x] Roteiro de bancada seguro ([`docs/roteiro-bancada.md`](roteiro-bancada.md)) e **Firmware v0 PlatformIO** ([`firmware/`](../firmware/)) criados.
   - [x] `SCAD/disco_v1.scad` (MDF 5 mm + `gabarito` + `cupula`) e `SCAD/pedestal_v1.scad` (`H = 155 mm` reforçado) atualizados.

## 4. Notas técnicas de OpenSCAD

- Redefinir um módulo após `include <...>` sobrescreve o original (o último vence).
- Variáveis reatribuídas valem globalmente, mas são avaliadas na posição onde foram usadas; usar valores literais quando necessário.
- Prévia colorida da capa exige `render()` nos módulos pesados para não sumir por limite de operações CSG.
- Testes de colisão: `intersection()` entre pares de sólidos deve gerar geometria **vazia** (conferir via exportação STL ou verificação de volume/bbox).
