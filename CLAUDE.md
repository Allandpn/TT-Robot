# Instruções Obrigatórias para o Claude — Projeto TT-Robot

Ao trabalhar em qualquer peça CAD (OpenSCAD), revisão, auditoria ou exportação STL neste repositório, **leia e siga estritamente** os 3 documentos normativos do projeto:

1. [`docs/guia-engenharia-cad.md`](docs/guia-engenharia-cad.md) — **Manual completo passo a passo** de como conferir fotos/medidas, modelar sem espelhamento, testar no CGAL, auditar visualmente no Blender e exportar STLs.
2. [`AGENTS.md`](AGENTS.md) — Protocolo multiagente (separação estrita entre modelagem, auditoria independente e documentação/Git).
3. [`.agents/rules/cad-invariants.md`](.agents/rules/cad-invariants.md) — Invariantes invioláveis (`DEC-036`, `DEC-040`, `DEC-050`, `DEC-052`, trava `PEND-01`).

---

## Regras Inegociáveis (Resumo Rápido)

1. **Zero chute em medidas e furações:**
   - Sempre confira [`docs/medicoes-reais.md`](docs/medicoes-reais.md) e os `.scad` vizinhos em [`SCAD/`](SCAD/) antes de modelar.
   - Em fotos com cotas à mão, dê zoom, feche todas as somas de cotas, valide assimetrias por pixels/homografia e meça a distância livre até soldas/componentes vizinhos.
   - Aplique a **regra da mão direita** ao transpor fotos tiradas por baixo da placa (lado das soldas é espelhado!).

2. **Padrão de modelagem OpenSCAD (`revisao/*.scad`):**
   - Toda modelagem ocorre **somente** em `revisao/*.scad`. Nunca escreva em `SCAD/` nem em `Para impressao/` antes da aprovação explícita do Allan (**DEC-036**).
   - Inclua no topo `/* [Visualizacao / Peca] */` com `peca = "montagem"; // [sel1, sel2, ...]` (100% dos seletores, sem texto após `]`) e liste todos no cabeçalho.
   - **100% Zero-Suporte na Bambu Lab A1** (`bico 0,4 mm`, PETG, `Z = 0`, `≤ 240 mm`): substitua overhangs `> 45°` por tetos `40°`, mãos-francesas `≤ 45°` ou reorientação; rebaixos que na orientação `*_imp` já abrem para cima (`+Z_print`) devem ter fundo **plano** (sem cone invertido!).
   - **Ferragens reais:** insertos térmicos M3 `Ø 4,0 × 6,7 mm`, porcas `M3 = 5,65 / M6 = 10,15 / M8 = 12,9 mm` CAD. Confira compatibilidade macho × fêmea, sentido de compressão em manípulos e comprimento de rosca/alívio.
   - **Passadores DEC-040:** nunca rompa a parede interna da caixa (`≥ 2,4 mm` íntegros) nem bloqueie a abraçadeira atrás de uma placa; bochechas e ponte externa `≥ 2,4 mm`, túnel `5,2 × 2,6 mm` sem suporte.

3. **3 Testes Booleanos CGAL obrigatórios (`intersection() = VAZIO`):**
   - `t_colisao_interno` (peça × PCBs/soldas/conectores fantasma × travas/arruelas/manípulo).
   - `t_colisao_cesto` (múltiplos ângulos de curso × cesto `DEC-052` c/ 4 dentes, MDF, motor, mancais `608ZZ` + porcas, suportes parede, porta traseira v2.1, fonte 12 V).
   - `t_alinhamento_furos` (cilindros-parafuso `Ø 2,85 mm` centrados na peça × PCB/peça fantasma perfurada `Ø 3,0 mm` = **VAZIO**, provando matematicamente zero desalinhamento e zero espelhamento).

4. **Auditoria independente obrigatória (OpenSCAD → Blender headless):**
   - Nunca aprove o próprio `.scad` sem rodar o pipeline oficial e inspecionar visualmente **todos os *contact sheets* 2×2** + vistas de `montagem` / `corte` / `explodido`:
     ```bash
     python3 .agents/skills/scad-blender-audit/scripts/audit_pipeline.py \
       revisao/<arquivo>.scad \
       --parts <seletor_imp_1> <seletor_imp_2> ... \
       --tests <teste_cgal_1> <teste_cgal_2> ...
     ```
   - Exija `PASS_VAZIO` em 100% dos testes CGAL, `manifold = True`, `min_Z = 0`, `flut = 0`, e confira manualmente os 12 pontos críticos da Seção 4.3 de [`docs/guia-engenharia-cad.md`](docs/guia-engenharia-cad.md) antes de emitir `APROVADO`.

5. **Fluxo DEC-036 (Revisão → Aprovação do Allan → STLs Finais):**
   - **Antes do "aprovado" do Allan:** atualize `revisao/LEIA-ME.md`, faça `git commit` + `git push` apenas de `revisao/*.scad`, `revisao/renders/*.png` e `revisao/LEIA-ME.md`, e apresente o boletim + massa PETG + *contact sheets*.
   - **Somente após "aprovado" explícito do Allan:** promova para `SCAD/`, exporte os STLs em `Para impressao/` via OpenSCAD CLI (`Simple: yes`), classifique pelos **Perfis A–E (DEC-050)** em `Para impressao/LEIA-ME.md`, atualize `docs/cad-status.md`, `docs/medicoes-reais.md` e `revisao/LEIA-ME.md`, e finalize com `git commit` + `git push`.

---

## Organização dos agentes no Claude Code (DEC-063)

A conversa principal é o **Orquestrador** de [`AGENTS.md`](AGENTS.md). O Allan pediu o uso de agentes especializados neste projeto. Os papéis ficam em `.agents/agents/` (fonte única, compartilhada com o Gemini), e `.claude/agents/` só os registra no Claude Code.

| Área | Quem faz | Quem revisa, em contexto limpo |
|---|---|---|
| Peças 3D | `cad-modeler` | `cad-auditor` |
| Eletrônica | `eletronica-projetista` | `auditor-bancada` |
| Robótica e firmware | `robotica-firmware` | `auditor-bancada` |
| Documentação, Git e STLs finais | `doc-steward` | Orquestrador, conferindo o `git diff` |

1. **Peça nova ou alterada:** medidas → `cad-modeler` → `cad-auditor` → correção (até 2 ciclos) → `doc-steward` → Allan. O Orquestrador também abre as imagens antes de mostrar a peça.
2. **Peça que encosta em placa, fio ou motor:** o `eletronica-projetista` confere, antes do CAD, conectores, calor, passagem de fios e cabeças de parafuso.
3. **Se o agente não aparecer na lista da sessão,** use um agente geral e mande-o ler o papel em `.agents/agents/`.
4. **Ferramentas em máquina Linux nova:** `apt-get update && apt-get install -y openscad blender`. Sem as duas, não há auditoria: diga isso em vez de aprovar.
5. **Git nas conversas do Claude:** commit e push na branch da conversa, com pull request para `main`. O push direto em `main`, citado no guia, nas regras, no papel do `doc-steward` e em `docs/cad-status.md`, vale para o fluxo do Gemini. Antes de começar, rode `git fetch` e veja os pull requests abertos, para não refazer ou contradizer trabalho paralelo.
6. **Plano e diário da eletrônica:** se `docs/plano-eletronica.md` e `docs/diario-bancada.md` não estiverem em `main`, leia-os na branch `claude/project-thread-bf9vxz` (PR 3). Sem o diário, a etapa fica `BLOQUEADO`.
7. **Nome de STL em `Para impressao/` é único:** confira em `main` e nos pull requests abertos antes de criar.
