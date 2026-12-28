# Plano Macro — Robô de Tênis de Mesa

Versão 4.1 — 28/12/2026 · Sincroniza o plano macro com as decisões definitivas **DEC-048 a DEC-053** e encerramento de `PEND-01` (`H = 231,3 mm`, MDF `6,3 mm` + `3× 608ZZ`, eletrônica no fundo interno do cesto sem caixa externa, batentes PETG integrados e 100% dos STLs definitivos exportados).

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
- **Perfil técnico e ferramentas do Allan:** curso de eletrotécnica (iniciante em eletrônica prática); possui ferro de solda, multímetro, óculos de proteção, paquímetro digital, rebitador, grampos sargento, oficina (policorte, furadeira de bancada) e Bambu Lab A1.
- **Bolas disponíveis:** 60 bolas 3 estrelas + 50 Huieson 3 estrelas (110 bolas).

## 3. Arquitetura geral (inspirada no TT-Robot by CBTM)

- **Reservatório e alimentador (DEC-049 / DEC-052):** cesto cilíndrico real medido (`H_int = 555 mm`, parede `2,1 mm`, conicidade `0,66°`, `R_cesto = 114,4 mm`, 4 ressaltos em `45°/135°/225°/315°` até `225 mm`) com **disco dosador em 2 níveis** (tabuleiro inferior inteiro + disco superior com 2 cavidades opostas em cunha em **MDF laminado `6,3 mm` Ø `224 mm`** + cúpula com estrias e cubo em PETG + lâmina de saída + defletor opcional), apoiado em **3× rolamentos `608ZZ`** em `r = 60 mm` rolando direto na lâmina (sem pista PETG) e **3 suportes curvos de parede (`suporte_parede_imp` em `90°/180°/270°`) + prateleira integrada na `contra_chapa_inf` (`0°`)**.
  - **Altura do piso da bola:** **`H = 231,3 mm`** acima do fundo do cesto (`MDF` inferior em `225,0..231,3 mm`) → centro do furo de saída Ø 50 a **`256 mm`** do fundo (**DEC-052**).
  - **Acionamento:** motorredutor `JGB37-520` 12 V / 60 rpm com encoder Hall (`3,3 V`) sob o tabuleiro inferior (`suporte_motor_imp` excêntrico `7,0 mm`), com acoplamento de folga vertical `2 mm` (flange `6 mm` + 2 pinos M3 deslizantes; giro **anti-horário visto de cima**). Cadência = `2 × rpm` do disco.
- **Interface mecânica padrão (`u_cesto` / `u_cano`):** suporte em U com trilhos em cunha 1:20 (+ trava `M3` no topo — **DEC-032**) fixo na parede do cesto em volta da saída e outro idêntico na ponta superior do cano.
  - **Modo mesa (sem retroalimentação):** cesto apoiado **diretamente sobre o tampo da mesa**; cabeça desliza direto no `u_cesto` (saída a ~25,6 cm do tampo, livre em toda a faixa de inclinação).
  - **Modo chão (com retroalimentação):** **placa adaptadora `U → PVC 50` com luva externa cônica press-fit v3.4 (`adaptador_pvc_imp`)** desliza no `u_cesto` → curva longa 90° DN 50 → tubo vertical DN 50 (coluna de ~80 cm ≈ ~20 bolas, preso na cabeceira pela braçadeira dupla com 2 manípulos `M6 × 110 mm`) → curva longa 90° superior → `u_cano_luva_imp` + `u_cano_trilho_imp` → cabeça a ~20 cm acima do tampo. Requer rotina de **escorva** ("encher o cano") antes do 1º disparo.
- **Eletrônica no fundo interno do cesto (DEC-053 — dispensa caixa externa):** todo o conjunto elétrico fica acomodado no compartimento inferior (`h = 0..225 mm`, `Ø int ~223 mm`): `moldura_traseira_imp` em `180°` (tomada `IEC C14` com interruptor = parada + fusível `T2A`, porta de manutenção removível por `4× M3`), `berco_fonte_imp` + **`tampa_220v_imp`** (divisória física `2,0 mm` isolando 100% os bornes `220 V` da fonte colmeia `12 V / 10 A`), `2× grade_vent_imp` em `90°/270°` (`41,95 cm²` livres em chaminé passiva cruzada), fusível lâmina `15 A`, 2 × buck `LM2596` (`5,05 V` ESP32/sensores e `5,05 V` LED/`74AHCT125`), `SN74AHCT125N` (LED + 2 servos), `ESP32 DevKit V1 30P` (shield S/V/G em `3,3 V`) e ponte H `BTS7960`. **220 V fica estritamente confinado à `IEC C14` + `tampa_220v_imp`, com carcaça da fonte aterrada.**
- **Painel frontal (`painel_imp`, `0°`, `h = 70..110 mm`):** face frontal plana com **`XT60H-F`** (`trava_xt60_imp`) + **`2× RJ45 keystone` paralelos (`passo 23,0 mm`: `SINAL` e `LED`)**, protegidos contra troca acidental por bloco duplo *poka-yoke* e cores distintas.
- **Cabeça lançadora (módulo destacável):** 3 motores `A2212 1000KV` + 3 rodas `Kyosho 36237-42B` (Opção B: sextavado `12 mm` furo `5 mm` + porca M5 autotravante) + 3 ESCs `LittleBee 30A-S` (sob `tampa_tras_imp`), **Mira B v3.2** com 2 servos `DS3218 PRO` a `6,50 V` (`XL4015` fixo na ponte — **DEC-037**), `4 × 608ZZ`, `4 × 683ZZ`, batentes **100% PETG integrados (DEC-048)**, sensor IR de chegada e anel `WS2812B` de 24 LEDs em volta da boca. A bola chega sempre na horizontal.

## 4. Metas técnicas (niveladas aos modelos top de linha)

Referência de mercado: PongBot Nova S Pro / Omni S Pro / Halo S Pro e AIMY.

- **Velocidade da bola:** 2–15 m/s (roda Ø 64,5 mm a ~4.500 rpm; A2212 1000KV a 12 V chega a ~12.000 rpm sem carga).
- **Efeito máximo:** **60 r/s mínimo aceitável, 100 r/s alvo** (≈ 12,6 m/s de diferença tangencial entre roda de cima e par de baixo). Medição na Fase 1.7 com celular em 240 fps e bola marcada. Se faltar aderência: evoluir para roda côncava / TPU / silicone.
- **Efeito 360°:** eixo do efeito em qualquer direção pela combinação das 3 rodas (`roda_ang = [65,33°, 185,33°, 305,33°]` — **DEC-047**).
- **Cadência:** **20–90 bolas/min** (disco a 10–45 rpm). A cadência de 90/min vale para repetição da mesma bola; com troca de efeito/velocidade entre bolas, o firmware segura o disco durante a rampa das rodas (≥ 0,8 s).
- **Mira (convenção oficial DEC-048):** grade 3×3 de zonas; inclinação com batentes PETG em **`-26°` (cima) a `+33°` (baixo)** (faixa útil firmware `-24°..+30°`); giro com batentes PETG em **`±32,5°`** (faixa útil `±28°..±30°`; firmware limita combinado a `30°`).
- **Precisão alvo:** desvio-padrão do ponto de queda **≤ 5 cm** (referências: AIMY 0,7–2,3 cm; Amicus Prime 1,7–2,6 cm; Rhea 2,8–4,3 cm — para zonas de ~50 cm).
- **Coleta contínua:** ~60 bolas em circulação sem travamento.
- **Controle:** app Android via Web Bluetooth com controle manual, editor de sequências, aleatórios, pausa de saque e "encher o cano".

## 5. Fases do projeto (complexidade 1–5)

### Fase 0 — Definições · complexidade 1 ✅ CONCLUÍDA
- [x] 0.1 Requisitos de ambiente e uso
- [~] 0.2 Ferramentas no PC do Allan (OpenSCAD, VS Code + PlatformIO, GitHub) — concluir VS Code/PlatformIO antes do 1.6
- [x] 0.3 Diagrama de blocos (evoluído até v9.0 em [`docs/eletrica-e-pinagem.md`](eletrica-e-pinagem.md))
- [x] 0.4 Lista de compras consolidada ([`docs/compras-e-recebimento.md`](compras-e-recebimento.md))
- [x] 0.5 Teste físico do cano PVC DN 50
- [x] 0.6 Estudo de viabilidade e referências

### Fase 1 — Prova de conceito do lançador (3–4 semanas) · complexidade 4 ← EM ANDAMENTO
- [x] **1.1 Compras:** Bambu Lab A1 + PETG, online principal, Lote 2 e miúdos de bancada OK (faltam apenas 2 itens locais: capacitores `1000 µF / 25 V` e fusíveis `T2A` / máx. `F2,5A–3A`).
- [x] **1.2 Encaixe padrão e passagem pela mira:** trilhos em U com cunha + funil 47,5 → 42 + câmara 35°.
- [x] **1.3 Geometria da cabeça:** consolidada em [`docs/geometria-cabeca.md`](geometria-cabeca.md) (`L = 125 mm`, `R = 50,75 mm`, Mira B).
- [x] **1.4 Desenho OpenSCAD definitivo (`01` a `15`) + impressão 3D na A1:** **100% dos STLs modelados, auditados, promovidos para `SCAD/` e exportados** (`PEND-01` encerrada em 28/12; últimas 6 peças em impressão).
- [ ] **1.5 Montagem elétrica de bancada:** seguir os 6 estágios isolados de [`docs/roteiro-bancada.md`](roteiro-bancada.md) v2.0 (220 V + `T2A`, 12,0 V, regulagem dos 3 bucks em vazio, plaquinha `74AHCT125N`, alimentador fora do disco, brushless sem rodas e servos sem bielas).
- [ ] **1.6 Firmware v0 (PlatformIO):** controle dos 3 ESCs + página web + rampa ≥ 0,8 s + partida escalonada `400 ms` + espera `3 s`; testar **Bluejay / DSHOT bidirecional** (inclusive com cabo de rede 2 m). Plano B: PWM/DSHOT unidirecional + curvas calibradas por motor (AIMY).
- [ ] **1.7 Testes físicos:** velocidade, top/back/lateral, aperto `δ = 1,25 mm` (ajustável `±3 mm`), medição de spin máximo em 240 fps (meta 60–100 r/s), queda/recuperação de rpm por bola e temperatura dos motores/placas PETG.
- **Entregável:** lançador disparando bola inserida à mão com velocidade e efeito controlados.

### Fase 2 — Alimentação, coluna e cadência (2–3 semanas) · complexidade 5
- Integração elétrica no fundo do cesto (`h = 0..225 mm` — **DEC-053**: `berco_fonte_imp`, `tampa_220v_imp`, `moldura_traseira_imp` `IEC C14`, `porta_traseira_imp`, `2× grade_vent_imp`) + painel frontal (`h = 70..110 mm`).
- Disco dosador MDF `6,3 mm` (`Ø 224 mm`) + cúpula/cubo PETG + `3× 608ZZ` em `r = 60 mm` + `3× suporte_parede_imp` em `H = 231,3 mm` + acoplamento com folga vertical `2 mm` + lâmina (`lamina_40_imp`) + defletor opcional + `BTS7960`.
- Garantir trecho de empurrão curto na cunha para maximizar a janela livre entre bolas.
- Testes no modo mesa → depois modo chão com adaptador `U → PVC 50` (luva externa press-fit v3.4), coluna de ~20 bolas, escorva e teste de cadência até 90/min (se 60 rpm não sustentar sob carga, alternativas: disco de 3 cavidades ou motor 100 rpm).
- Detecção de travamento (encoder `3,3 V` parado como sensor primário + IR + corrente `IS` auxiliar) com reversão automática e desligamento imediato das rodas.
- **Entregável:** disparo contínuo na cadência programada nos dois modos.

### Fase 3 — Mira em 2 eixos (2 semanas) · complexidade 2 (servos)
- Montagem da Mira B v3.2 (`2 × DS3218 PRO` a `6,50 V`, `alav = 20,0 mm`, `4 × 608ZZ`, `4 × 683ZZ`, bielas 1:1 com buchas `b_buchas_imp`, batentes **100% PETG** `DEC-048`, `M8 × 40` no giro e `2 × M8 × 30` na inclinação).
- Verificar se a bola rola para trás no tubo móvel com cabeça para cima (`-24°`).
- Medir tempo real de movimento + assentamento dos servos e corrente/temperatura na inclinação (avaliar mola de compensação se aquecer/tremer).
- Calibração do zero (estriado 25T + offset no firmware) e tabela zona × efeito → ângulos e rpm.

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
