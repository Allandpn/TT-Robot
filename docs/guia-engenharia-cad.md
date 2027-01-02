# Guia Definitivo de Engenharia CAD, Auditoria e Geração de STLs — TT-Robot

> **Para agentes de IA (Claude Code, Antigravity, etc.) e colaboradores:** este documento consolida o método completo de engenharia mecânica, modelagem paramétrica em OpenSCAD, auditoria independente (CGAL + Blender headless) e exportação de STLs do projeto **TT-Robot** (Bambu Lab A1, bico `0,4 mm`, PETG).
>
> **Complementa (e não substitui):** [`AGENTS.md`](../AGENTS.md) e [`.agents/rules/cad-invariants.md`](../.agents/rules/cad-invariants.md).

---

## 0. Por que muitas peças feitas por IA falham na prática (e como evitar)

Erros recorrentes quando uma IA modela OpenSCAD "de cabeça":
1. **Assumir simetria ou furação padrão em placas chinesas:** placas de expansão (ex.: `ESP32 ESP32S 30P Expansion board`) frequentemente têm furações em **trapézio assimétrico**, não em retângulo.
2. **Espelhar furações assimétricas** ao ler fotos tiradas por baixo da placa (lado das soldas) sem aplicar a regra da mão direita.
3. **Ignorar peças vizinhas já prontas** (porcas sob o MDF, rolamentos `608ZZ`, motor, fonte, deslocamento da porta traseira, ressaltos internos do cesto em `45°/135°/225°/315°`).
4. **Confiar apenas em testes booleanos ou em "compilou sem erro":** uma malha *manifold* com 0% de overhang ainda pode ter parede-papel (`< 1,6 mm`), cone de impressão invertido que destrói o assento do parafuso, manípulo para porca onde existe inserto fêmea, ou passador de cabo bloqueado pela própria placa!
5. **Exportar STL antes da auditoria visual e da aprovação do Allan** (violando **DEC-036**).

O fluxo abaixo elimina sistematicamente **100%** dessas falhas.

---

## 1. Etapa 1 — Triagem, Medições Reais e Zero Chute (ANTES de abrir o `.scad`)

### 1.1 Leitura direcionada do contexto do projeto
Antes de escrever uma única linha de OpenSCAD, consulte **apenas os trechos relevantes** de:
- [`docs/medicoes-reais.md`](medicoes-reais.md) — trava **`PEND-01`**: nunca chute cotas de componentes físicos ainda não medidos no paquímetro; se faltar alguma cota crítica, pare e peça ao Allan.
- [`docs/decisoes.md`](decisoes.md) — decisões ativas (`DEC-036`, `DEC-040`, `DEC-050`, `DEC-052`, `DEC-053`, etc.).
- [`docs/cortes-e-furacoes-cesto.md`](cortes-e-furacoes-cesto.md) e os `.scad` vizinhos já promovidos em [`SCAD/`](../SCAD/) — extraia as coordenadas **exatas** dos obstáculos reais (ex.: motor `JGB37-520` excêntrico `-7 mm`, 3 mancais `608ZZ` em `r = 60 mm` com 2 porcas M3 em `±18 mm`, 3 suportes de parede em `90°/180°/270°`, 4 dentes internos do cesto em `45°/135°/225°/315°`, porta traseira deslocada `+15,5 mm` pelo fundo curvo v2.1, fonte `12 V / 10 A + tampa_220v` em `h = 30,5..69,5 mm`).

### 1.2 Conferência rigorosa de fotos com medidas do paquímetro
Sempre que o Allan enviar fotos cotadas à mão:
1. **Dê zoom (recorte em alta resolução)** nas regiões críticas (furos, conectores, bordas chanfradas) — nunca leia números minúsculos em miniatura.
2. **Feche as somas de cotas:** toda sequência de medidas ao longo de um lado precisa fechar com a dimensão externa total (ex.: `7,5 + 27,0 + 16,5 = 51,0 mm`; `14,5 + 49,6 + 1,9 = 66,0 mm`). Se não fechar, investigue se uma medida foi tirada borda-a-borda em vez de centro-a-centro!
3. **Validação cruzada por pixels / homografia (obrigatória em PCBs assimétricos):**
   - Em fotos quase ortogonais de placas (especialmente a vista de baixo mostrando os furos brancos no PCB preto), corrija a perspectiva com uma homografia 2D usando os 4 cantos do PCB (`C × L` reais) ou a grade CNC de pinos `2,54 mm` e confirme as coordenadas `(L, W)` de cada furo com erro `< 0,3 mm`.
   - **Meça também a distância do centro de cada furo até a solda ou componente mais próximo!** Meça até a **borda** da solda, não até o centro dela, e use a menor distância entre todos os furos. Isso define o diâmetro máximo seguro do topo da torre/standoff (ex.: se a borda da solda mais próxima está a `3,0 mm` do centro do furo, o topo da torre pode ter no máximo `2 × (3,0 - 0,5) = Ø 5,0 mm`, estreito demais para um inserto M3: use pino ou recorte a torre no lado da solda).
4. **Confirme decisões de conceito antes de modelar:** se houver ambiguidade (ex.: caixa única vs. suportes separados, local exato de fixação, método de retenção da placa), faça perguntas curtas e objetivas antes de gastar tempo modelando no lugar errado.

---

## 2. Etapa 2 — Modelagem Paramétrica em OpenSCAD (`revisao/*.scad`)

### 2.1 Prova obrigatória anti-espelhamento (Regra da Mão Direita)
Ao mapear uma placa real de coordenadas locais `(L, W)` para coordenadas da caixa `(x, y, z)`:
1. Defina explicitamente nos comentários do `.scad`:
   - `L = 0` → qual borda (ex.: conectores) até `L = esp_l` (ex.: antena).
   - `W = 0` → qual borda longa (ex.: lado DC Jack) até `W = esp_w` (ex.: lado USB-C).
   - `+Z` → sempre lado dos componentes voltado para cima.
2. Verifique em uma foto vista **por cima** (lado dos componentes) qual vetor aponta para a direita quando se olha da antena (`+L`) para os conectores (`0`), e aplique o produto vetorial:
   - Se `+L` aponta para `u_L` e os componentes apontam para `u_Z`, então `u_W = u_Z × u_L` (ou `-u_Z × u_L`, conforme a foto vista de cima).
   - **Atenção redobrada com fotos tiradas por baixo (lado das soldas):** elas são **espelhadas em um eixo** em relação à vista de topo! Sempre confira simultaneamente a foto de baixo **e** uma foto vista de cima/frente.
3. Escreva funções puras `esp_x(L)` e `esp_y(W)` e use-as **tanto** para posicionar as torres na caixa **quanto** para desenhar o PCB fantasma com seus furos — e valide com o teste CGAL `t_alinhamento_furos` (Seção 3.3).

### 2.2 Estrutura obrigatória de todo arquivo `revisao/NN_<nome>_vX.scad`
1. **Cabeçalho completo:** versão, data, origem das medidas reais, lista de ferragens exatas necessárias e **100% dos seletores `peca = ...`** (montagens, imprimíveis e testes CGAL).
2. **Bloco Customizer *select* obrigatório no topo (sem aspas nos itens e sem texto após `]`):**
   ```openscad
   /* [Visualizacao / Peca] */
   // Selecione a visualizacao, peca imprimivel ou teste CGAL
   peca = "montagem"; // [montagem, montagem_aberta, corte, explodido, peca_a_imp, peca_b_imp, bandeja_imp, t_colisao_interno, t_colisao_cesto, t_alinhamento_furos]
   ```
   **Regra:** 100% dos `if (peca == "...")` no fim do arquivo devem estar listados tanto no cabeçalho quanto dentro de `// [...]`.
3. **Separação limpa de módulos:**
   - Módulos geométricos em **coordenadas funcionais de montagem** (ex.: `caixa_esp32()`, `base_pivo()`).
   - Módulos de impressão **`*_imp()`** que apenas transladam/rotacionam a peça pronta para apoiar 100% plana em **`Z = 0`** (ex.: `base_pivo_imp()`, `bandeja_esp32_imp()`).
   - Módulos fantasma de referência fiéis ao projeto (`cesto_real()`, `mdf_inferior()`, `motor_e_mancais()`, `porta_traseira_v21()`, `fonte_12v_fundo()`, `esp32_fantasma()`, `perfurada_fantasma()`).

### 2.3 Regras de Projeto para Bambu Lab A1 (PETG, bico `0,4 mm`, máx. `240 mm`) — **Zero-Suporte por Projeto**
- **Base plana em `Z = 0`:** `|min_Z| ≤ 0,05 mm` e boa área de contato na mesa PEI; zero ilhas flutuando.
- **Folgas calibradas em PETG na A1 (cupom `01`):**
  - Alojamento de PCB/placas: **`+0,40 a +0,45 mm` por lado**.
  - Furo passante M3 livre: **`Ø 3,4–3,5 mm`**; M5 livre: **`Ø 5,4 mm`**.
  - Encaixe móvel / arruelas entre abas: **`+0,10 a +0,20 mm` de folga total** por interface.
  - Bandejas multi-peça (`bandeja_*_imp`): **`gap ≥ 10–12 mm`** entre todas as peças e envelope total **`≤ 240 × 240 mm`**.
- **Regra Zero-Suporte ativa (não aceita suporte preguiçoso!):**
  - Todo overhang/balanço `> 45°` deve ser eliminado por geometria: **mão-francesa `≤ 42–45°`**, **teto triangular `40°`** em rasgos horizontais, **cone de transição `42°`** em rebaixos que abrem para baixo (`-Z_print`), ou reorientação da peça.
  - **ARMADILHA CLÁSSICA — Sentido do rebaixo na orientação `*_imp`:** verifique para onde o rebaixo aponta **depois** da rotação de impressão! Se o rebaixo já abre para cima (`+Z_print`), o fundo plano já tem `0,0%` de overhang — **NÃO** coloque cone `42°`, pois o cone destruiria o assento plano da cabeça/arruela e afina a parede!
  - **Furos horizontais de inserto térmico M3 (`Ø 4,0 mm`):** prefira um teto plano compacto (`+0,25 mm`, ponte `< 1,5 mm` imprimível sem suporte na A1) em vez de gota alta, para preservar material fundível no topo do inserto.
- **Espessuras estruturais mínimas:**
  - Paredes estruturais externas: **`≥ 2,4–2,6 mm`** (nunca deixar "parede-papel" `< 1,6 mm` nem cortar janelas através de chanfros deixando dentes estreitos).
  - Fundo fechado sob inserto térmico M3 (`ins_p = 6,7 mm`): manter `≥ 2,4 mm` maciços abaixo do fundo do furo, **ou** adicionar furo de alívio passante `Ø 3,4 mm` atrás do inserto caso o parafuso seja mais comprido que o inserto.

### 2.4 Ferragens Reais e Padrão de Cabos (**DEC-040**)
- **Insertos térmicos M3:** furo CAD **`Ø 4,0 × 6,7 mm`** (para inserto físico `Ø 4,6 × 5,7 mm`, calibrado no cupom `01`), com chanfro de entrada `0,4 mm` no topo e parede externa radial `≥ 1,8–2,0 mm` na zona de ancoragem (torre escalonada `Ø 9,6 → 45° → Ø 7,2 mm` se houver soldas vizinhas).
- **Porcas sextavadas reais (entre faces):**
  - `M3`: físico `5,3 mm` → CAD **`5,65 mm`**
  - `M6`: físico `9,6 mm` → CAD **`10,15 mm`**
  - `M8`: físico `12,7 mm` → CAD **`12,90 mm`**
- **Compatibilidade macho × fêmea e sentido de aperto (cheque obrigatório!):**
  - Se a peça A tem **inserto fêmea M3**, a peça B (e eventual manípulo) recebe **parafuso macho M3** (ex.: `DIN 912 M3 × 16`, cabeça `Ø 5,5 × 3,0 mm`), nunca porca!
  - Em manípulos e tampas, o alojamento da cabeça do parafuso abre **para fora** (oposto à face de compressão), deixando uma base maciça (`≥ 4,5–5,8 mm`) sendo comprimida contra o apoio!
  - Calcule o **comprimento exato de engajamento** do parafuso (soma das espessuras: cabeça/base + aba + arruela + penetração no inserto) e confirme que não falta rosca (`≥ 3,5 mm` de engate) nem bate no fundo cego.
- **Passadores de cabos **DEC-040**:**
  - Calha meia-cana (`Ø 14 / 11 / 8 / 6 mm`) ou bloco guia externo com **parede da caixa 100% íntegra (`≥ 2,4 mm`)** — o passador **nunca** pode rasgar a parede interna da caixa nem desembocar atrás de uma placa montada!
  - **2 bochechas `≥ 2,4 mm`** + **ponte/parede externa de tração `≥ 2,4 mm`** + **túnel/orifícios `5,2 × 2,6 mm`** (zero overhang) 100% acessíveis para passar a abraçadeira de nylon com as placas montadas.

---

## 3. Etapa 3 — Bateria Obrigatória de Testes Booleanos CGAL (`= VAZIO`)

Todo `.scad` deve incluir **3 famílias de seletores de teste** usando `intersection()` que **DEVEM** retornar geometria vazia (`Current top level object is empty.`) no OpenSCAD CLI:

### 3.1 `t_colisao_interno` — Peças próprias × componentes fantasma
- Valida a peça contra todos os PCBs fantasma (incluindo soldas embaixo, conectores, capacitores/CI em cima), travas, arruelas, base pivô e manípulos.
- Use `cgal_eps = 0,08 mm` apenas para desencostar superfícies de contato nominal (evitando falso positivo de coplanaridade CGAL sem esconder colisões reais!).

### 3.2 `t_colisao_cesto` — Integração no robô e extremos de curso
- Se a peça for articulada/móvel, teste **múltiplos ângulos do arco de movimento** (ex.: `for (ang = [0, 15, 25, 35, 40])`) contra **todos** os obstáculos reais:
  - Parede cônica do cesto PP (`cesto_par = 2,1`, `cesto_cone_deg = 0,66°`, `R_cesto = 114,4`) + 4 ressaltos em `45°/135°/225°/315°`.
  - Tabuleiro MDF `6,3 mm`, motor `JGB37-520`, `suporte_motor`, rolamentos `608ZZ` + porcas dos mancais, 3 suportes de parede.
  - Moldura traseira aberta (incluindo os 4 blocos de canto dos insertos M3!), `contra_moldura`, `trava_iec` e fonte `12 V / 10 A + tampa_220v` no MDF `15 mm`.

### 3.3 `t_alinhamento_furos` — Prova matemática de furação e anti-espelhamento
- Crie cilindros-parafuso (`Ø 2,85 mm` p/ furos `Ø 3,0 mm`) centrados nos postes/furos **da sua peça** e faça `intersection()` contra o **PCB/peça fantasma perfurada** (com furos reais `Ø 3,0 mm`) e contra todos os furos conjugados (`base_pivo`, `arruela_pivo`, `manipulo`, `trava_perf`).
- **Por que isso é imbatível:** se um único furo estiver deslocado `0,15 mm` ou espelhado por engano, o cilindro corta a parede do furo no PCB fantasma e o CGAL **reprova imediatamente**!

### 3.4 Teste do teste — `VAZIO` só vale se o teste consegue reprovar
Um resultado vazio também aparece quando o teste não compara nada. Antes de aceitar `PASS_VAZIO`:
1. **Sabotagem:** copie a pasta inteira (`mkdir -p /tmp/sab && cp -r revisao /tmp/sab/`), por causa dos `include`. Rode o teste na cópia intacta, que deve dar `PASS_VAZIO`. Depois desloque `0,5 mm` **só um dos lados** (o fantasma ou a peça) e rode de novo: tem de dar `FAIL_COLISAO`. `FAIL_SCAD_ERROR` não conta. Exemplo de 02/01/2027: com um furo deslocado só no PCB fantasma, o `t_alinhamento_furos` da caixa `18` v1.1 reprovou, como devia.
   - **O teste não prova a medida.** Se a peça e o fantasma usam o mesmo vetor de furos (`esp_furos_lw`, na caixa `18`), uma cota errada desloca os dois juntos e o resultado continua `VAZIO`. Confira o vetor contra `docs/medicoes-reais.md` e a foto.
2. **Fantasma completo:** o CGAL só enxerga o que foi desenhado. O fantasma precisa ter barras de pinos, conectores com o plugue encaixado, **cabeças de parafuso**, arruelas, fios e espaço da chave.
3. **Seletor existente:** o `audit_pipeline.py` recusa seletores que não existem no `.scad`. Antes de 02/01/2027, um nome digitado errado saía como `PASS_VAZIO`.

---

## 4. Etapa 4 — Auditoria Independente (OpenSCAD + Blender Headless)

> **REGRA DE OURO:** Quem modelou o `.scad` **NUNCA** aprova o próprio código na mesma sessão/contexto. A auditoria deve ser executada por um **auditor independente (somente leitura em `.scad`)** focado em **encontrar defeitos reais**.

### 4.1 Execução do pipeline automatizado oficial
Sempre rode o script do projeto (que grava STLs temporários exclusivamente em `revisao/.cache_stl/` e logs em `revisao/.cache_audit/`, ambos ignorados no `.gitignore`):

```bash
python3 .agents/skills/scad-blender-audit/scripts/audit_pipeline.py \
  revisao/<arquivo>.scad \
  --parts <seletor_imp_1> <seletor_imp_2> ... \
  --tests <teste_cgal_1> <teste_cgal_2> ...
```

### 4.2 Critérios automáticos mínimos (todos obrigatórios)
- **CGAL:** 100% dos `--tests` retornam `PASS_VAZIO`. Qualquer `FAIL_COLISAO` ou erro de sintaxe/warning reprova imediatamente.
- **Malha:** `is_manifold = True`, `non_manifold_edges = 0`, `normals_inverted = False`, `floating_island_count = 0`.
- **Mesa A1:** `|min_Z| ≤ 0,05 mm`, base plana real (`base_contact_area_mm2 ≥ 4 mm²`), `max_dim_mm ≤ 240,0 mm`.
- **Overhangs `> 50°`:** ideal **`0,0%`**; qualquer valor `> 0%` precisa ser investigado no *contact sheet* e **reprovado** se puder ser eliminado por inclinação `≤ 42–45°` ou ajuste geométrico (só se tolera ponte ultracurta inevitável como teto `≤ 1,5 mm` de inserto horizontal).

### 4.3 Inspeção visual obrigatória (NUNCA pule!)
Além de abrir **todos os *contact sheets* 2×2** gerados em `revisao/renders/<arquivo>__<seletor>_audit_2x2.png` (`Topo-Esq: Isométrica | Topo-Dir: Frente | Base-Esq: Costas | Base-Dir: Base Z=0`), gere também renders das vistas de integração (`montagem`, `montagem_aberta`, `corte`, `explodido`) em `revisao/renders/` e inspecione visualmente **os 12 pontos que o código automático não detecta**:

| # | Armadilha invisível ao script automático | O que verificar visualmente e no código |
|---|---|---|
| 1 | **Passador DEC-040 rompendo parede** | A parede interna da caixa segue íntegra (`≥ 2,4 mm`)? A abraçadeira passa livre com as placas montadas? |
| 2 | **Cone `42°` invertido em rebaixo** | Na orientação `*_imp`, o rebaixo abre para cima (`+Z_print`)? Se sim, o fundo tem que ser **plano**, sem cone! |
| 3 | **Macho × fêmea / sentido de aperto** | Parafuso macho entra em inserto fêmea? A cabeça comprime a peça contra o apoio em vez de sair do nicho? |
| 4 | **Dente fino / parede-papel (`< 1,6 mm`)** | Alguma janela ou corte cruza um chanfro deixando uma lasca estreita? |
| 5 | **Parafuso batendo no fundo do inserto** | O comprimento útil do parafuso cabe na profundidade do inserto + alívio `Ø 3,4 mm`? |
| 6 | **Acesso de ferramenta e arruelas** | Cabe chave Allen/Philips? As porcas/arruelas de peças vizinhas (ex.: mancais `608ZZ`) têm janela de folga? |
| 7 | **Torres/standoffs tocando soldas** | O topo da torre tem diâmetro menor que `2 × (distância até a borda da solda mais próxima - 0,5 mm)`? |
| 8 | **Espelhamento de furação** | O lado DC Jack / USB-C na vista de topo bate com a foto vista por cima **e** com `t_alinhamento_furos = VAZIO`? |
| 9 | **Folga de montagem real em PETG** | Há `0,4 mm`/lado nas placas e `≥ 0,1 mm`/face em peças móveis? |
| 10 | **Bandeja multi-peça** | Todas as peças estão em `Z = 0` com `gap ≥ 10 mm` reais e dentro de `240 × 240 mm`? |
| 11 | **Cabeça de parafuso batendo em componente** | A cabeça (`Ø 5,5 mm` no M3) cabe em volta do furo, sem tocar barra de pinos ou conector? O fantasma tem essas peças? |
| 12 | **Teste que não consegue reprovar** | A sabotagem da Seção 3.4 foi feita e reprovou? |

### 4.4 Ciclo de correção
- Se **REPROVADO**, liste cada falha com **causa-raiz exata** (arquivo, módulo, linhas e valores) e **instrução objetiva de correção**, devolva ao modelador e **reaudite tudo do zero** (CGAL + Blender + renders).
- Limite de **2 ciclos automáticos**; se persistir falha bloqueante, escalar ao Allan com diagnóstico objetivo.

---

## 5. Etapa 5 — Fluxo DEC-036: Revisão Local vs. Promoção Final e STLs

### 5.1 Fase A — Checkpoint de Revisão (após `APROVADO` do auditor, ANTES do "aprovado" do Allan)
1. **Proibido** escrever em `SCAD/` ou `Para impressao/` nesta etapa!
2. Atualize [`revisao/LEIA-ME.md`](../revisao/LEIA-ME.md) registrando **100%** dos seletores `peca = ...`, cotas reais, massa PETG estimada e links para os renders em `revisao/renders/`.
3. Confira `git status` (zero arquivos de `revisao/.cache_stl/` ou `revisao/.cache_audit/`, zero alterações em `SCAD/` ou `Para impressao/`).
4. Faça `git add` seletivo, `git commit` e `git push origin main`.
5. Apresente ao Allan: resumo das cotas conferidas, tabela do boletim de auditoria, massa PETG estimada, ferragens necessárias e caminhos dos *contact sheets*, aguardando o **"aprovado"** explícito.

### 5.2 Fase B — Promoção Final e Exportação de STLs (**SOMENTE** após "aprovado" explícito do Allan)
1. **Promover o `.scad`:** copie `revisao/<arquivo>.scad` → `SCAD/<arquivo>.scad`.
2. **Exportar cada STL imprimível em `Para impressao/` via OpenSCAD CLI:**
   ```bash
   openscad -o "Para impressao/<seletor_imp>.stl" \
     -D 'peca="<seletor_imp>"' \
     SCAD/<arquivo>.scad
   ```
   Verifique que cada exportação terminou com código `0`, `Simple: yes`, zero warnings/erros e tamanho de arquivo válido.
3. **Classificar nos Perfis A–E (DEC-050)** em [`Para impressao/LEIA-ME.md`](../Para%20impressao/LEIA-ME.md):
   - **Perfil A — Estrutural reforçado:** PETG, `0,20 mm`, `4` paredes, `25–30%` gyroid (suportes de carga, pivôs, braçadeiras, placas de motor).
   - **Perfil B — Padrão / Carenagem:** PETG, `0,20 mm`, `3` paredes, `15–20%` gyroid (caixas, tampas, presilhas, carenagens).
   - **Perfil C — Peças pequenas e precisão:** PETG, `0,12–0,16 mm`, `Arachne`, `3–4` paredes / sólido nas buchas, `40–60 mm/s`, brim se base estreita (buchas, bielas, arruelas, manípulos *press-fit*).
   - **Perfil D — Detalhes finos / brim específico:** `Arachne` + camada adaptativa `0,12–0,20 mm` (nariz, painel com gravações).
   - **Perfil E — Material dedicado:** PETG translúcido (difusor LED) ou PLA/PETG barato `0,40 mm` (gabaritos).
   - **Bandeja completa A1 (`bandeja_*_imp.stl`):** documentar envelope (`≤ 240 mm`), massa PETG estimada e lista completa de ferragens.
4. **Atualizar toda a documentação:**
   - [`Para impressao/LEIA-ME.md`](../Para%20impressao/LEIA-ME.md)
   - [`docs/cad-status.md`](cad-status.md)
   - [`docs/medicoes-reais.md`](medicoes-reais.md) (registrar qualquer nova medição real recebida!)
   - [`revisao/LEIA-ME.md`](../revisao/LEIA-ME.md) (atualizar status para **Promovido DEC-036**)
5. Conferir `git status`, executar `git add` seletivo, `git commit` (`feat(stl): promover ... e exportar STLs finais (DEC-036)`) e `git push origin main`.

---

## 6. Checklist de Bolso (Conferir em 100% das Peças)

- [ ] **Medidas reais conferidas** (`docs/medicoes-reais.md` + zoom/somas/homografia nas fotos + distância livre até soldas).
- [ ] **Obstáculos vizinhos mapeados** a partir de `SCAD/` e `docs/cortes-e-furacoes-cesto.md`.
- [ ] **Anti-espelhamento provado** (regra da mão direita `u_W = u_Z × u_L` batendo com vista de topo e vista de baixo).
- [ ] **Customizer *select* completo** (`/* [Visualizacao / Peca] */`, `peca = "..."; // [...]`, 100% sincronizado com o cabeçalho e `if/else if`).
- [ ] **100% Zero-Suporte na A1** (`Z = 0`, `≤ 240 mm`, tetos `40°`, mãos-francesas `≤ 45°`, rebaixos voltados p/ `+Z_print` sem cone invertido, paredes `≥ 2,4 mm`).
- [ ] **Ferragens e DEC-040 conferidos** (insertos M3 `Ø 4,0 × 6,7`, compatibilidade macho × fêmea, sentido de compressão, engajamento de rosca, passador externo sem romper parede interna).
- [ ] **3/3 testes CGAL `PASS_VAZIO`** (`t_colisao_interno`, `t_colisao_cesto` em múltiplos ângulos, `t_alinhamento_furos`).
- [ ] **Teste do teste feito** (sabotagem reprovou; fantasma com pinos, plugues e cabeças de parafuso).
- [ ] **Auditoria independente executada** (`audit_pipeline.py` + inspeção visual de todos os *contact sheets* 2×2 e vistas de montagem/corte).
- [ ] **Checkpoint de revisão em `revisao/`** (commit + push, sem tocar em `SCAD/` ou `Para impressao/`).
- [ ] **Promoção final DEC-036** somente após `"aprovado"` explícito do Allan (`SCAD/` + `Para impressao/*.stl` + docs + commit + push).
