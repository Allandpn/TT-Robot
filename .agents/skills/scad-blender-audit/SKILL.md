---
name: scad-blender-audit
description: >-
  Executa auditoria tecnica e visual automatizada de arquivos OpenSCAD em
  revisao/*.scad usando OpenSCAD CLI -> revisao/.cache_stl/ -> Blender headless.
  Use sempre que o cad-auditor precisar validar colisoes CGAL (= VAZIO),
  integridade de malha (manifold/normais/ilhas), base plana em Z=0, limite da
  Bambu Lab A1 (240 mm), overhangs, massa estimada PETG e gerar contact sheet 2x2.
---

# Skill: Auditoria OpenSCAD → Blender Headless (`scad-blender-audit`)

Esta skill implementa o procedimento determinístico e econômico de auditoria CAD do projeto **TT-Robot** (respeitando **DEC-036**, **DEC-040**, **DEC-050** e o **Checklist de 4 pontos**).

## Pré-requisitos
- `openscad` e `blender` instalados no `PATH` (ou via `OPENSCAD_BIN` / `BLENDER_BIN`).
- **Nunca** exportar STLs de auditoria para `Para impressao/`. O script grava STLs temporários exclusivamente em `revisao/.cache_stl/` e logs brutos em `revisao/.cache_audit/`.

## Procedimento passo a passo

1. **Identificar os seletores (`peca = ...`) no `.scad` alvo:**
   - Leia o cabeçalho de `revisao/<arquivo>.scad` (ou use a lista informada pelo Orquestrador/`cad-modeler`).
   - Confirme se **100%** dos `if (peca == "...")` presentes no arquivo estão documentados no cabeçalho.

2. **Executar o pipeline automatizado (1 único comando):**
   ```bash
   python .agents/skills/scad-blender-audit/scripts/audit_pipeline.py \
     revisao/<arquivo>.scad \
     --parts <seletor_imp_1> <seletor_imp_2> \
     --tests <teste_cgal_1> <teste_cgal_2>
   ```
   *(Em ambientes Linux sem `python`, use `python3`. Opcionalmente use `--auto` para detectar seletores automaticamente ou `--no-render` para rechecagem geométrica rápida sem render.)*

3. **Interpretar o boletim enxuto do `stdout`:**
   - **Testes CGAL:** todos devem retornar `PASS | <teste>: PASS_VAZIO`. Seletor inexistente interrompe a auditoria. Qualquer `FAIL_COLISAO` ou `FAIL_SCAD_ERROR` reprova imediatamente.
   - **Malha e imprimibilidade A1:** exigir `manifold=True`, `min_Z` dentro de `±0,05 mm`, `base >= 4 mm²`, `dims <= 240 mm` e `flut=0` (zero ilhas desconexas flutuando).
   - **Avisos de overhang (`> 50°`):** verificar no *contact sheet* se correspondem a pontes curtas/rebaixos previstos (ex.: rasgos **DEC-040** `5,2 × 2,6 mm`, escareados) ou se há superfície sem apoio que exige correção.

4. **Inspeção visual econômica (Item 2 do Checklist de 4 pontos):**
   - Abra **apenas o contact sheet 2×2** gerado em `revisao/renders/<arquivo>__<seletor>_audit_2x2.png` (quadrantes: `Topo-Esq: Isométrica | Topo-Dir: Frente | Base-Esq: Costas | Base-Dir: Base Z=0`).
   - Valide visualmente: frente, costas, base plana em `Z = 0`, alívios para parafusos/porcas, passadores **DEC-040** e ausência de rebarbas/orelhas invadindo paredes.

5. **Emitir boletim estruturado ao Orquestrador:**
   - **Veredito:** `APROVADO` ou `REPROVADO`.
   - **Evidências:** tabela curta com CGAL, dimensões, `min_Z`, manifold/ilhas, overhang, massa PETG estimada e caminho do *contact sheet*.
   - Se `REPROVADO`: listar causa-raiz objetiva e ajuste exato esperado do `cad-modeler`.
   - **Se precisar investigar falha detalhada:** consulte `revisao/.cache_audit/<arquivo>/audit_summary.json` ou o `.log` específico.
