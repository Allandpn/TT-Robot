# Plano Macro — Robô de Tênis de Mesa

Versão 4.0 — 02/12/2026 · Consolida `plano-macro.md` (v3.9) e `visao-geral-etapas.md` (removendo duplicações e referências antigas a NEMA17/impressão por serviço) + decisões de 02/12/2026 (`H = 155 mm`, adaptador `U → PVC 50`, furo de segurança na cunha, `74AHCT125` nos servos).

---

## 1. Visão e viabilidade

Robô lançador de 3 rodas com controle de efeito 360°, mira automática em 2 eixos (servos), coleta automática em ciclo fechado (rede + cesto + coluna de bolas em PVC DN 50) e controle via app no celular Android (Web Bluetooth).

- **Veredito técnico:** viável. Cada subsistema tem referência comprovada fora da indústria (3 rodas no AIMY/Max Planck e Rhea; coluna PVC + cesto + disco no TT-Robot by CBTM; eletrônica em ESP32/A2212/ESC/servos). A formação em eletrotécnica e a oficina do Allan reduzem muito o risco elétrico/mecânico.
- **Maior risco técnico próprio:** alimentador do fundo do cesto + subida da coluna sem travar (Fase 2), seguido por consistência de efeito/velocidade (Fase 1) e concentricidade/aperto das rodas (Fase 1).
- **Custo estimado do projeto completo:** ~R\$ 1.950–2.550 (sem condicionais/opcionais e sem a impressora; a Bambu Lab A1 custa ~R\$ 2.530–2.700 à parte e serve a outros projetos; filamento PETG ~R\$ 300–400).
- **Esforço estimado:** ~5–6 meses em ritmo de hobby.

## 2. Requisitos de ambiente e uso (Fase 0.1)

- **Mesa:** Klopf 1084 — medidas oficiais ITTF (2,74 × 1,525 m; 76 cm de altura), tampo MDF 18 mm, dobrável com função paredão.
  - **Borda/saia da cabeceira (medida em 19/11/2026):** ~42 mm de altura × ~30 mm de espessura.
- **Espaço:** até 1 m livre atrás da cabeceira do robô.
- **Aparador/rede:** construção própria do Allan; furo central despejando diretamente no cesto posicionado atrás da mesa.
- **Energia:** tomada 220 V disponível perto da mesa.
- **Usuário e celular:** apenas o Allan treina (sem perfis; "espelhar" prioridade baixa); celular Android → **Web Bluetooth** no Chrome.
- **Perfil técnico e ferramentas do Allan:** curso de eletrotécnica; possui ferro de solda, multímetro, óculos de proteção, paquímetro digital, rebitador, grampos sargento, oficina (policorte, furadeira de bancada).
- **Bolas disponíveis:** 60 bolas 3 estrelas + 50 Huieson 3 estrelas (110 bolas).

## 3. Arquitetura geral (inspirada no TT-Robot by CBTM)

- **Reservatório e alimentador:** cesto cilíndrico (Ø ~23,5 cm internos × ~50 cm — confirmar medição real) com **disco dosador em 2 níveis** (anel de piso fixo + disco giratório com 2 cavidades opostas em cunha em MDF 5 mm + cúpula com estrias e cubo em PETG + lâmina de saída + defletor opcional), apoiado em 4 pedestais com rolamentos `683ZZ`.
  - **Altura do piso da bola:** **`H = 155 mm`** acima do fundo do cesto → centro do furo de saída Ø 50 a **`180 mm`** do fundo (**DEC-034**).
  - **Acionamento:** motorredutor `JGB37-520` 12 V / 60 rpm com encoder Hall (3,3 V) no fundo falso, sob o disco, com acoplamento de folga vertical (flange 6 mm + 2 pinos M3). Cadência = `2 × rpm` do disco.
- **Interface mecânica padrão (`u_cesto` / `u_cano`):** suporte em U com trilhos em cunha 1:20 (+ furo opcional de pino de segurança no topo — **DEC-032**) fixo na parede do cesto em volta da saída e outro idêntico na ponta superior do cano.
  - **Modo mesa (sem retroalimentação):** cesto apoiado **diretamente sobre o tampo da mesa**; cabeça desliza direto no `u_cesto` (boca a ~18 cm do tampo, livre para inclinar até −30° sem tocar a mesa).
  - **Modo chão (com retroalimentação):** uma **placa adaptadora `U → PVC 50`** (**DEC-033**, modelo TT-Robot) desliza no `u_cesto` → curva longa 90° DN 50 → tubo vertical DN 50 (coluna de ~80 cm ≈ ~20 bolas, preso na cabeceira pela braçadeira dupla com 2 manípulos `M6 × 110 mm`) → curva longa 90° superior → `u_cano` → cabeça a ~20 cm acima do tampo. Requer rotina de **escorva** ("encher o cano") antes do 1º disparo.
- **Caixa elétrica traseira:** caixa de passagem termoplástica autoextinguível (25 × 19,6 × 10 cm, interno 24 × 19 × 9 cm) presa baixa na traseira do cesto por suportes curvos impressos, tampa para fora. Contém tomada IEC C14 (interruptor = parada + fusível T2A), fonte colmeia 12 V / 10 A deitada, fusível lâmina 15 A, 2 × buck `LM2596` (5 V ESP32/sensores e 5 V anel de LED), `SN74AHCT125N` (LED + 2 servos), `ESP32` em placa de expansão 30P e ponte H `BTS7960`. **220 V fica estritamente confinado à caixa elétrica.**
- **Passagem de cabos e painel frontal:** furos alinhados caixa ↔ cesto abaixo do fundo falso (com passa-fios) levam 12 V, 5 V (LED) e sinais até o **painel frontal** (`XT60 fêmea + 2 × RJ45 keystone`, entre 34 e 74 mm acima do fundo do cesto).
- **Cabeça lançadora (módulo destacável):** 3 motores `A2212 1000KV` + 3 rodas `Kyosho 36237-42B` + 3 ESCs `LittleBee 30A-S`, mira B com 2 servos `DS3218 PRO` a 6,5 V (`XL4015`), 4 × `608ZZ`, 4 × `683ZZ`, sensor IR de chegada e anel `WS2812B` de 24 LEDs em volta da boca. A bola chega sempre na horizontal.

## 4. Metas técnicas (niveladas aos modelos top de linha)

Referência de mercado: PongBot Nova S Pro / Omni S Pro / Halo S Pro e AIMY.

- **Velocidade da bola:** 2–15 m/s (roda Ø 64 mm a ~4.500 rpm; A2212 1000KV a 12 V chega a ~12.000 rpm sem carga).
- **Efeito máximo:** **60 r/s mínimo aceitável, 100 r/s alvo** (≈ 12,6 m/s de diferença tangencial entre roda de cima e par de baixo). Medição na Fase 1.7 com celular em 240 fps e bola marcada. Se faltar aderência: evoluir para roda côncava / TPU / silicone.
- **Efeito 360°:** eixo do efeito em qualquer direção pela combinação das 3 rodas (topspin, backspin, sidespin, sem efeito e mistos).
- **Cadência:** **20–90 bolas/min** (disco a 10–45 rpm). A cadência de 90/min vale para repetição da mesma bola; com troca de efeito/velocidade entre bolas, o firmware segura o disco durante a rampa das rodas (≥ 0,5 s).
- **Mira:** grade 3×3 de zonas; inclinação **−30° a +25°** (convenção física: para baixo a para cima); giro **±25°** (projeto testado até ±30° no giro e 35° combinado na câmara; firmware limita combinado a 30°).
- **Precisão alvo:** desvio-padrão do ponto de queda **≤ 5 cm** (referências: AIMY 0,7–2,3 cm; Amicus Prime 1,7–2,6 cm; Rhea 2,8–4,3 cm — para zonas de ~50 cm).
- **Coleta contínua:** ~60 bolas em circulação sem travamento.
- **Controle:** app Android via Web Bluetooth com controle manual, editor de sequências, aleatórios, pausa de saque e "encher o cano".

## 5. Fases do projeto (complexidade 1–5)

### Fase 0 — Definições · complexidade 1 ✅ CONCLUÍDA
- [x] 0.1 Requisitos de ambiente e uso
- [~] 0.2 Ferramentas no PC do Allan (OpenSCAD, VS Code + PlatformIO, GitHub) — concluir antes do 1.6
- [x] 0.3 Diagrama de blocos (evoluído até v8 em [`docs/eletrica-e-pinagem.md`](eletrica-e-pinagem.md))
- [x] 0.4 Lista de compras consolidada ([`docs/compras-e-recebimento.md`](compras-e-recebimento.md))
- [x] 0.5 Teste físico do cano PVC DN 50
- [x] 0.6 Estudo de viabilidade e referências

### Fase 1 — Prova de conceito do lançador (3–4 semanas) · complexidade 4 ← EM ANDAMENTO
- [~] **1.1 Compras:** online principal fechada (21–22/11); pendentes: Bambu Lab A1 + PETG, itens pequenos finais, Lote 2 (após chegada dos A2212) e compras locais.
- [x] **1.2 Encaixe padrão e passagem pela mira:** trilhos em U com cunha + funil 47,5 → 42 + câmara 35°.
- [x] **1.3 Geometria da cabeça:** consolidada em [`docs/geometria-cabeca.md`](geometria-cabeca.md) (`L = 125 mm`, `R = 50,75 mm`, Mira B).
- [~] **1.4 Desenho OpenSCAD v1 da cabeça + interface → conferência → impressão em casa na A1:**
  - Concluídos em rascunho/beta: corpo + placas M3, gabaritos, forma da capa, câmara beta, mira B, colar r 104, tampa rente, estética frontal.
  - Em fechamento agora: flange Ø 71, furos do colar, espaçadores/arruelas, alojamento de ESCs/XL4015/IR, detalhamento da capa frontal com anel de LED, Item 4 definitivo (placa fixa + `u_cesto` + `u_cano` + adaptador `U → PVC 50` + braçadeira da mesa), colisão completa e conferência de massa/CG.
- [ ] **1.5 Montagem elétrica de bancada:** fonte colmeia, IEC com T2A, fusível 15 A, bucks LM2596, ESP32; testar 1 ESC + 1 motor com testador de servo antes do firmware.
- [ ] **1.6 Firmware v0 (PlatformIO):** controle dos 3 ESCs + página web + rampa ≥ 0,5 s + espera ~3 s após religar; testar **Bluejay / DSHOT bidirecional** (inclusive com cabo de rede 2 m). Plano B: curvas calibradas por motor (AIMY).
- [ ] **1.7 Testes físicos:** velocidade, top/back/lateral, comparação dos gabaritos (`δ = 0,75–2,25`), medição de spin máximo em 240 fps (meta 60–100 r/s), queda/recuperação de rpm por bola e temperatura dos motores/placas PETG.
- **Entregável:** lançador disparando bola inserida à mão com velocidade e efeito controlados.

### Fase 2 — Alimentação, coluna e cadência (2–3 semanas) · complexidade 5
- Caixa elétrica na traseira do cesto + suportes curvos + furos abaixo do fundo falso + painel frontal (`34–74 mm` acima do fundo).
- Disco dosador MDF 5 mm + cúpula/cubo PETG + 4 pedestais `683ZZ` em `H = 155 mm` + acoplamento com folga vertical + lâmina (30°/40°/50°) + defletor opcional + `BTS7960`.
- Garantir trecho de empurrão curto na cunha para maximizar a janela livre entre bolas.
- Testes no modo mesa → depois modo chão com adaptador `U → PVC 50`, coluna de ~20 bolas, escorva e teste de cadência até 90/min (se 60 rpm não sustentar sob carga, alternativas: disco de 3 cavidades ou motor 100 rpm).
- Detecção de travamento (encoder parado como sensor primário + IR + corrente `IS` auxiliar) com reversão automática e desligamento imediato das rodas.
- **Entregável:** disparo contínuo na cadência programada nos dois modos.

### Fase 3 — Mira em 2 eixos (2 semanas) · complexidade 2 (servos)
- Montagem da Mira B (`2 × DS3218 PRO` a 6,5 V, `4 × 608ZZ`, `4 × 683ZZ`, bielas 1:1, batentes TPU, `M8 × 40` no giro e `2 × M8 × 25` na inclinação).
- Verificar se a bola rola para trás no tubo móvel com cabeça para cima (`+25°`).
- Medir tempo real de movimento + assentamento dos servos e corrente/temperatura na inclinação (avaliar mola de compensação se aquecer/tremer).
- Calibração do zero (estriado + offset no firmware) e tabela zona × efeito → ângulos e rpm.

### Fase 4 — Coleta (2 semanas) · complexidade 2
- Rede/aparador do Allan despejando no cesto; validação do ciclo fechado com ~60 bolas (ajustar inclinação da rede para evitar bolas paradas nos cantos).

### Fase 5 — Firmware integrado (paralelo às fases 2–4) · complexidade 4
- Máquina de estados (`PARADO`, `ESCORVANDO`, `TREINANDO`, `PAUSADO`, `ERRO`), protocolo BLE, treinos em JSON, FreeRTOS nos 2 núcleos do ESP32.
- Segurança: sem botoeira dedicada (parada física pelo interruptor IEC); disco só gira com as 3 rodas na rotação alvo; travamento para disco e desliga rodas; **nunca religar motores sozinho**; botão "Pausar" no app; limite de desvio combinado `≤ 30°` e limites por servo no firmware.
- Conversão de efeito 360° (velocidade, intensidade, direção) → rpm das 3 rodas via tabela calibrada na Fase 1.7.
- **Sincronismo mira × disco:** cabeça só move na janela livre entre empurrões. Tempo necessário por bola = `max(tempo_servos, tempo_rampa_rodas)`; se não couber na cadência pedida, o firmware segura o disco (encoder) até pronto e o app exibe a cadência real atingível.
- Controle do anel de LED `WS2812B` (direção/cor do efeito, modo sem dica, contagem, erro piscando em vermelho).

### Fase 6 — App no celular (3–4 semanas, pode iniciar após Fase 1) · complexidade 3
- Página web com Web Bluetooth (Android Chrome): controle manual, seletor de efeito 360° + atalhos, diagrama 3×3 da mesa, editor de sequências, aleatório/scatter, pausa de saque, "encher o cano" e botão "Pausar" grande.

### Fase 7 — Integração e testes finais (2 semanas) · complexidade 3
- Treinos reais, ajuste fino de profundidade e simetria esquerda/direita, testes de durabilidade (desgaste das rodas, aquecimento) e documentação final.

## 6. Riscos principais e mitigações

| Risco | Mitigação planejada |
|---|---|
| Travamento na saída / curvas / câmara (especialmente cabeça para cima `+25°/+30°`) | Chanfro duplo 45° (`camara_beta`), teste impresso antes do resto, limite combinado `30°`, reversão automática pelo encoder + IR, juntas PVC alisadas com Durepoxi. |
| Excentricidade / vibração das rodas a 4.500 rpm (interface adaptador pinça → hex 12 mm) | Medir adaptador real antes do Lote 2; conferir batimento e diferença de diâmetro das rodas (`< 0,3 mm`); gabaritos de aperto. |
| Calor no PETG perto dos motores (`Tg ~70 °C`) | Medir temperatura na Fase 1.7; se necessário, placas de motor (peças pequenas) em ASA/nylon-CF por serviço ou alumínio. |
| Peso em balanço na mira e no suporte U (~0,8 kg móvel na inclinação; ~1,2–1,4 kg total no U) | Calcular volume/massa/CG reais no OpenSCAD na Etapa B; parede do colar em `1,8 mm`; furo opcional de pino de segurança no topo da cunha (**DEC-032**); mola de compensação condicional na Fase 3. |
| Ruído em sinais RJ45 longos (2–3 m) e laço de terra | `74AHCT125` (5 V) no LED e nos 2 servos (**DEC-030**); testar Bluejay/DSHOT já com cabo 2 m na bancada; etiquetas claras nos dois RJ45. |
| Picos de corrente na fonte 12 V / 10 A (OCP) | Partida escalonada dos motores, rampas ≥ 0,5 s, capacitores 1000 µF nos barramentos. |
| Consistência de efeito abaixo de 100 r/s | Testar faixa de aperto `δ = 0,75–2,25`; plano B em roda côncava / TPU / silicone. |
| Segurança mecânica e elétrica | Óculos de proteção nos testes; capa protetora obrigatória em volta das rodas; esperar rodas pararem antes de tocar; 220 V isolado com bornes cobertos e carcaça aterrada. |
