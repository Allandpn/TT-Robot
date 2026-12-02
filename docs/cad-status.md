# Status do CAD (OpenSCAD) — Item 1.4 e Fase 2

Versão 1.0 — 02/12/2026 · Substitui `proxima-sessao-cad.md` e `revisao-beta` como documento vivo do andamento de modelagem.

---

## 1. Regras de impressão (Bambu Lab A1)

- **Impressora:** Bambu Lab A1 (mesa `256 × 256 × 256 mm`; limite adotado `max_peca = 240 mm`).
- **Materiais:** **PETG** em toda a estrutura; **PETG branco/natural translúcido** no difusor do anel de LED; **TPU 95A** em batentes da mira, buchas e passa-fios; **PLA** apenas em gabaritos e testes descartáveis.
- **Perfil base no Bambu Studio:** PETG Basic/Generic, camada `0,20 mm`, `3–4` paredes, preenchimento `15–25%` gyroid, sem suporte nas peças projetadas para impressão limpa, **brim no nariz** (parede da boca com `1,25 mm`), placa PEI texturizada.
- **Ordem sugerida de impressão (rolo PETG barato primeiro):**
  1. `cupom_teste.scad` (validar folgas de trilhos, insertos M3 `Ø 4,0 × 6,7`, `608ZZ`, `683ZZ` e M8).
  2. `nariz_beta.stl` + `tubo_beta.stl` + calços de ângulo fixo (validar passagem da bola antes de imprimir o resto!).
  3. Gabaritos de aperto (`δ = 0,75–2,25`) + 1 placa de motor.
  4. Corpo, capa da frente, mira B, suportes em U + adaptador `U → PVC 50`, braçadeira da mesa e peças do alimentador.

## 2. Inventário de arquivos `SCAD/`

### Ativos — Cabeça e Mira (cadeia de `include` em `SCAD/`)
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`SCAD/cupom_teste.scad`](../SCAD/cupom_teste.scad) | Cupom de calibração de folgas e insertos | ✅ Pronto |
| [`SCAD/cabeca_v2.scad`](../SCAD/cabeca_v2.scad) | Corpo, placas de motor M3, gabaritos, contorno da capa frontal | 🔄 Atualizar flange Ø 71, capa frontal (anel LED), alojamento ESCs e IR |
| [`SCAD/camara_v1.scad`](../SCAD/camara_v1.scad) | Base geométrica da câmara (`L = 100` padrão; sobrescrito por `125`) | ✅ Base para `mira_v1` e `camara_beta` |
| [`SCAD/camara_beta.scad`](../SCAD/camara_beta.scad) | Câmara com chanfro duplo 45° (`L = 125`), imprimível sem suporte | 🔄 Aplicar revisão do flange Ø 71 / furos em `r = 30,5` (**DEC-024**) |
| [`SCAD/mira_v1.scad`](../SCAD/mira_v1.scad) | Base da placa fixa, ponte, garfo e orelhas (inclui `camara_v1`) | 🔄 Integrar placa fixa em cunha + furo de segurança (**DEC-032**) |
| [`SCAD/capa_servos_v2.scad`](../SCAD/capa_servos_v2.scad) | Base geométrica da capa traseira (`L = 125`) — incluído por `v3` | ✅ Dependência interna |
| [`SCAD/capa_servos_v3.scad`](../SCAD/capa_servos_v3.scad) | Colar redondo base — incluído por `mira_b` | ✅ Dependência interna |
| [`SCAD/mira_b.scad`](../SCAD/mira_b.scad) | Mira B (bielas `683ZZ`, `608ZZ` afastados, `M8 × 40`, batentes TPU, 4 braços do colar, cabos) | 🔄 Adicionar espaçadores `608/683`, validar alojamento do `XL4015` (**DEC-031**) e retestar com flange Ø 71 |
| [`SCAD/mira_b125r.scad`](../SCAD/mira_b125r.scad) | Colar `r = 104` / parede `1,8 mm` + `tampa_rente()` | 🔄 Abrir 4 furos escareados M3 no colar e gerar STLs `colar_125r.stl` e `tampa_rente.stl` |
| [`SCAD/estetica.scad`](../SCAD/estetica.scad) | Mock visual da frente (triângulo + disco Ø 84 + anel LED 72/54 + aro) | 🔄 Consolidar geometria imprimível real do disco, berço LED, difusor e capacitor |
| [`SCAD/u_cunha.scad`](../SCAD/u_cunha.scad) | Esquema dos trilhos em cunha 1:20 | 🔄 Integrar no Item 4 definitivo (sem lingueta, com furo opcional de segurança) |
| [`SCAD/item4_rascunho.scad`](../SCAD/item4_rascunho.scad) | Rascunho do suporte U (cesto e cano) + painel | 🔄 Refazer como Item 4 definitivo: cunha + furo segurança, `H = 155 mm`, remover `moldura_dentro()` baixa e lingueta, criar **adaptador `U → PVC 50`** (**DEC-033**) e **braçadeira da mesa** |

### Ativos — Alimentador (Fase 2)
| Arquivo | Papel atual | Estado |
|---|---|---|
| [`SCAD/disco_v1.scad`](../SCAD/disco_v1.scad) | Disco dosador (ainda na versão toda impressa `t = 6`) | 🔄 Atualizar para MDF 5 mm + gabarito + cúpula/cubo separados (Etapa D) |
| [`SCAD/pedestal_v1.scad`](../SCAD/pedestal_v1.scad) | 4 pedestais `683ZZ` + acoplamento com folga vertical | 🔄 Atualizar de `H = 90` para `H = 155 mm` (**DEC-034**) + rigidez lateral (Etapa D) |
| [`SCAD/lamina_v1.scad`](../SCAD/lamina_v1.scad) | Lâmina de saída em espiral (30°/40°/50°) | ✅ Rascunho validado (depende da medição do cesto) |
| [`SCAD/defletor_v1.scad`](../SCAD/defletor_v1.scad) | Defletor de alimentação em 180° (opcional) | ✅ Rascunho validado (depende da medição do cesto) |

### Arquivados (`SCAD/arquivo/`)
`cabeca_v1.scad`, `capa_servos_v1.scad`, `traseira_rascunho.scad`, `saida_v1.scad`, `coletor_v1.scad`, `camara_piso.scad` (plano B guardado caso `camara_beta` trave fisicamente) e `nariz/robo_scad_beta/` (cópias antigas).

## 3. Checklist da Etapa B (fechamento do CAD 1.4 — próximo passo)

1. **Câmara + corpo (`camara_beta` + `cabeca_v2`):**
   - [ ] Ampliar flange do tubo para Ø 71 (`flange_r = 35,5`) com furos M3 em `r = 30,5` e ajustar os 3 ressaltos correspondentes no corpo (**DEC-024**).
   - [ ] Integrar o nariz fixo na placa fixa.
   - [ ] Modelar alojamento/fixação dos **3 ESCs `LittleBee 30A-S`** na traseira do corpo + passagem do **sensor IR** com proteção contra luz.
   - [ ] Detalhar a capa frontal imprimível inteira + fixação do disco Ø 84 + berço do anel `WS2812B` (`72/54 mm`) + encaixe do difusor + espaço do capacitor `1000 µF` + passagem dos 3 fios.
2. **Mira B (`mira_b` + `mira_b125r`):**
   - [ ] Verificar no CAD se o buck **`XL4015` (51 × 26 × 15 mm)** cabe na placa fixa sem colisão; caso contrário, alojar na traseira do corpo (**DEC-031**).
   - [ ] Adicionar espaçadores/arruelas nos anéis internos dos `608ZZ` e `683ZZ` e clipes do feixe de cabos.
   - [ ] Abrir os 4 furos escareados M3 no colar e gerar `STL/colar_125r.stl` e `STL/tampa_rente.stl`.
   - [ ] Calcular volume/massa/CG reais da cabeça móvel e do conjunto total no suporte U.
3. **Item 4 definitivo (Interface + Modo Mesa + Modo Chão):**
   - [ ] `placa_fixa` + `u_cesto` + `u_cano` com trilhos em cunha 1:20, sem lingueta e com **furo passante opcional M3/M4 no topo** (**DEC-032**).
   - [ ] **`adaptador_u_pvc50`** (placa macho em cunha + luva DN 50 de 35 mm para curva longa inferior no Modo Chão — **DEC-033**).
   - [ ] Painel frontal (`XT60 + 2×RJ45`) na cota corrigida (`H = 155 mm` → saída `180 mm` do fundo, painel `34–74 mm` do fundo — **DEC-034**).
   - [ ] **Braçadeira dupla da mesa** (modelo TT-Robot com 2 manípulos `M6 × 110 mm` + buchas americanas M6 + feltro, dimensionada para a saia de `42 × 30 mm` da Klopf 1084).
4. **Validação completa:**
   - [ ] Rodar bateria completa de testes de colisão no OpenSCAD (todo o curso `tilt −25..+30`, `giro −30..+30`, desvio combinado ≤ 30°).
   - [ ] Gerar vistas renderizadas de conferência para revisão do Allan.

## 4. Notas técnicas de OpenSCAD

- Redefinir um módulo após `include <...>` sobrescreve o original (o último vence).
- Variáveis reatribuídas valem globalmente, mas são avaliadas na posição onde foram usadas; usar valores literais quando necessário.
- Prévia colorida da capa exige `render()` nos módulos pesados para não sumir por limite de operações CSG.
- Testes de colisão: `intersection()` entre pares de sólidos deve gerar geometria **vazia** (conferir via exportação STL ou verificação de volume/bbox).
