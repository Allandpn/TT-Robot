---
trigger: always_on
description: "Invariantes obrigatorios de CAD, auditoria, impressao Bambu Lab A1 e fluxo Git/DEC-036 do projeto TT-Robot."
---
# Invariantes do Projeto TT-Robot (Regras Invioláveis)

Estas regras aplicam-se a todos os agentes em qualquer tarefa envolvendo CAD, revisão, documentação ou impressão 3D.

## 1. Fluxo DEC-036 (Revisão vs. Promoção Final)
- Toda modelagem e revisão ocorre exclusivamente em `revisao/*.scad` + prévias em `revisao/renders/`.
- **Proibido** gerar/atualizar `.stl` em `Para impressao/` ou promover `.scad` para `SCAD/` sem aprovação explícita do Allan.
- STLs temporários gerados para auditoria no Blender ficam **exclusivamente** em `revisao/.cache_stl/` e logs temporários em `revisao/.cache_audit/` (ambos ignorados no `.gitignore`).

## 2. Checklist Obrigatório de 4 Pontos (Pré-Aprovação)
Nenhum `.scad` pode receber parecer `APROVADO` sem evidência real de execução dos 4 itens:
1. **Colisão CGAL = VAZIO:** todos os testes booleanos (`intersection()`) contra parede do cesto (`cesto_par = 2,1 mm`, `cesto_cone_deg = 0,66°`, `R_cesto = 114,4 mm`, 4 ressaltos em `45°/135°/225°/315°` — **DEC-052**), peças vizinhas e extremos de curso devem retornar geometria vazia.
2. **Inspeção visual frente e costas:** validar renders padronizados gerados pelo Blender (isométrica, frente, costas, base `Z = 0` e cortes quando aplicável).
3. **Imprimibilidade na Bambu Lab A1 (DEC-050) — Regra Zero-Suporte por Projeto:**
   - Base plana apoiada em `Z = 0` (`|min_Z| ≤ 0,05 mm` e área real de apoio), dentro de `max_peca = 240 mm`, bico único `0,4 mm`.
   - **Substituir suporte por geometria sempre que possível:** antes de aceitar qualquer suporte, tanto o `cad-modeler` quanto o `cad-auditor` devem verificar se todo overhang/balanço `> 45°` (especialmente cantilevers abertos no ar) pode ser eliminado com uma **inclinação/mão-francesa `≤ 42–45°`**, chanfro, cone contínuo ou ajuste de orientação/geometria. Suporte só é aceito em último caso quando geometricamente inevitável e com justificativa explícita.
   - Malha *watertight/manifold*, sem normais invertidas e sem ilhas desconexas flutuando.
   - Material padrão: PETG estrutural (PETG translúcido apenas no difusor LED; PLA apenas em gabaritos).
4. **Ferragens reais e passagens de cabos (DEC-040):**
   - Furo de inserto M3 no CAD: `Ø 4,0 × 6,7 mm` (para inserto físico `Ø 4,6 × 5,7 mm` calibrado no cupom `01`).
   - Porcas sextavadas reais entre faces: `M6 = 9,6 mm`, `M8 = 12,7 mm`; alívio real para cabeças de parafuso e acesso de chave.
   - Padrão global de cabos **DEC-040**: calha meia-cana (`Ø 14 mm` externo/cano, `Ø 11 mm` feixe principal, `Ø 6 mm` fios finos) com bochechas de parede externa `≥ 2,4 mm` e **2 orifícios colineares `5,2 × 2,6 mm`** (zero suporte) para abraçadeira de nylon.

## 3. Trava de Medições Físicas (`PEND-01`)
- Antes de liberar/exportar qualquer peça dependente de componentes comprados (`DS3218 PRO`, braço 25T, `A2212`, rodas Kyosho, ESCs, `XL4015`, `JGB37-520`, PVC DN 50 NBR 5688, porcas/parafusos), conferir se a cota correspondente está preenchida em `docs/medicoes-reais.md` e sinalizar pendências ao Allan.

## 4. Rastreabilidade de Seletores, Perfis e Git
- **Seletores `peca = ...` + Customizer *select* obrigatório:** toda criação ou edição de `.scad` deve (1) declarar `peca = "<padrao>"; // [sel1, sel2, ...]` dentro de um bloco `/* [Visualizacao / Peca] */` no topo do arquivo (sem texto após `]`) para gerar um **dropdown (`select`) no Customizer do OpenSCAD** contendo **100% dos seletores aceitos** (montagens, peças imprimíveis e testes de colisão), e (2) mantê-los listados no cabeçalho do arquivo `.scad` e na tabela de `revisao/LEIA-ME.md`.
- **Registro obrigatório (DEC-055):** toda decisão vai para `docs/decisoes.md` (e para os documentos afetados) e toda alteração é commitada e enviada ao GitHub na mesma entrega.
- **Checkpoint de revisão:** ao concluir a entrega de qualquer artefato revisado em `revisao/`, manter `git commit` + `git push` para `origin/main` (para inspeção imediata no OpenSCAD local no Windows 11), sem tocar em `SCAD/` ou `Para impressao/`.
- **Promoção final (pós-aprovação):** ao exportar STLs aprovados para `Para impressao/`, organizar segundo os perfis **A–E (DEC-050)**, promover o `.scad` para `SCAD/`, atualizar a documentação (`docs/`) e sincronizar via `git commit` + `git push`.
