# Robô Lançador de Bolas de Tênis de Mesa (TT-Robot DIY)

Ponto de partida único do projeto. **Atualizado em 11/12/2026.**

## Padrão de trabalho (governança)

- **Toda decisão fechada ou pendente é registrada em [`docs/decisoes.md`](docs/decisoes.md)** com data, justificativa e impacto nos demais documentos.
- **Todo documento leva versão e data no cabeçalho.** Nenhum documento deve contradizer outro; quando uma decisão muda algo, a fonte da verdade é atualizada imediatamente.
- **Fluxo por fases:** avançamos sem pular etapas; decisões que surgirem fora de hora entram como **pendentes** com o gatilho exato de quando decidir.
- **Parametrização total no CAD:** todas as medidas de peças compradas ficam como parâmetros nos `.scad` e mapeadas em [`docs/medicoes-reais.md`](docs/medicoes-reais.md) para ajuste fino após conferência com paquímetro.
- **Fluxo de peças 3D (`DEC-036`):** a revisão acontece nos arquivos **`.scad`** em [`revisao/`](revisao/) (com prévias em `revisao/renders/`); só depois de aprovado o `.scad`, geramos o **`.stl`** final em [`Para impressao/`](Para%20impressao/) e promovemos o `.scad` para [`SCAD/`](SCAD/).
- **Auditoria obrigatória pré-exportação e pré-mesa (regra de 11/12/2026):** **antes** de exportar qualquer `.stl` para `Para impressao/` ou montar qualquer placa de impressão, é obrigatório conferir 4 pontos em **cada peça**: (1) **colisão CGAL = VAZIO** contra a parede real do cesto (`cesto_solido`/`cesto_int_cone`), contra peças vizinhas e no curso móvel (garantindo zero ressalto/orelha fora da curva ou invadindo a face de montagem); (2) **inspeção visual da peça isolada (frente, costas e corte)**; (3) **imprimibilidade real** (base `Z = 0`, área de apoio, overhangs e suporte/brim); (4) **ferragens reais** de [`docs/medicoes-reais.md`](docs/medicoes-reais.md).
- **Padrão global de passagem de cabos (`DEC-040`, referência [`08_bracadeira_mesa.scad`](revisao/08_bracadeira_mesa.scad)):** todos os pontos de roteamento de cabos do projeto devem usar **calha meia-cana** (`Ø 14 mm` chicote externo, `Ø 11 mm` feixe principal, `Ø 6 mm` fios finos) com **2 orifícios colineares (`5,2 × 2,6 mm`, parede externa ≥ `2,4 mm`, zero suporte)** atravessando as bochechas para a abraçadeira de nylon entrar reta por trás do cabo.
- **Listagem obrigatória de todas as views/seletores (`peca = ...`) nos `.scad`:** ao criar ou editar qualquer `.scad`, **todas** as views e seletores de impressão/teste do parâmetro `peca` (montagens, `*_imp` e testes de colisão) devem estar listados no cabeçalho do próprio arquivo `.scad`, em [`revisao/LEIA-ME.md`](revisao/LEIA-ME.md) e na resposta da sessão.
- **Commit e `git push` obrigatórios após cada alteração:** sempre que uma alteração em arquivos `.scad` ou na documentação for concluída e validada, a sessão deve fazer **`git commit` e `git push`** para `origin/main` imediatamente, permitindo que o Allan dê `git pull` e abra tudo direto no OpenSCAD local.

## Status atual (10/12/2026)

- **Fase 0 — Definições:** concluída (exceto instalação local de OpenSCAD e PlatformIO pelo Allan, quando retornar de viagem).
- **Fase 1 — Lançador (prova de conceito):** em andamento.
  - **1.1 Compras:** itens maiores e pedido AliExpress de 22/11 comprados; faltam impressora Bambu Lab A1 + PETG, cabo C13 (confirmar), 2 patch cords de 1 m, fusíveis T2A, capacitores 100 nF, Lote 2 (após chegada dos motores A2212) e compras locais — ver [`docs/compras-e-recebimento.md`](docs/compras-e-recebimento.md).
  - **1.2 e 1.3 Geometria e encaixe:** concluídos (`L = 125 mm`, Mira B v2 **DEC-041** com bielas $\mu = 60°–90°$ e estética Híbrido B **DEC-042**, trilhos em U com cunha, `H = 155 mm` no modo mesa).
  - **1.4 Desenho CAD:** arquivos `.scad` atualizados organizados em [`revisao/`](revisao/) para conferência e ajustes do Allan antes de gerar os `.stl` finais em `Para impressao/`.
  - **Impressões 3D iniciais:** calibração PETG A1 validada no `cupom_teste.stl` (09/12), Lote 1/2 iniciado (`b_tubo_orelhas_imp` e `b_placa_cunha_imp` aprovadas; `b_nariz_imp` rev. 3 pronta para reimpressão) — acompanhar em [`docs/registro-impressoes.md`](docs/registro-impressoes.md).
  - **1.5 / 1.6 Bancada e Firmware v0:** roteiro pronto em [`docs/roteiro-bancada.md`](docs/roteiro-bancada.md) e Firmware v0 PlatformIO em [`firmware/`](firmware/).
  - **Medições físicas:** pendentes até o retorno do Allan (~09/12/2026) — ficha pronta em [`docs/medicoes-reais.md`](docs/medicoes-reais.md).

## Índice da documentação

| Documento | Conteúdo | Versão |
|---|---|---|
| [`docs/decisoes.md`](docs/decisoes.md) | **Registro oficial de decisões** (fechadas em ordem cronológica e pendentes) | v2.4 — 08/12/2026 |
| [`docs/plano-macro.md`](docs/plano-macro.md) | **Fonte da verdade de escopo:** requisitos, arquitetura, metas, fases 0–7, riscos e viabilidade | v4.0 — 02/12/2026 |
| [`docs/geometria-cabeca.md`](docs/geometria-cabeca.md) | Geometria da cabeça (`L = 125 mm`), rodas, câmara beta, mira B, capas e conferência AIMY/Rhea | v1.5 — 02/12/2026 |
| [`docs/alimentador.md`](docs/alimentador.md) | Alimentador MDF 6 mm (25 cm), 3× `608ZZ` em `r = 63` sem pista, 3 pedestais no fundo, motor `JGB37-520` excêntrico, lâmina e defletor | v1.4 — 04/12/2026 |
| [`docs/eletrica-e-pinagem.md`](docs/eletrica-e-pinagem.md) | Diagrama de blocos, energia, 2 cabos RJ45, `74AHCT125`, mapa de GPIOs ESP32 e segurança | v8.0 — 02/12/2026 |
| [`docs/plano-eletronica.md`](docs/plano-eletronica.md) | **Eletrônica em blocos `E0` a `E13`:** ordem, testes antes de energizar e o que dá para adiantar | v1.0 — 31/12/2026 |
| [`docs/diario-bancada.md`](docs/diario-bancada.md) | Medidas reais e situação de cada bloco | v1.0 — 31/12/2026 |
| [`docs/roteiro-bancada.md`](docs/roteiro-bancada.md) | Roteiro seguro de bancada (1.5), validação Bluejay/DSHOT (1.6) e testes físicos (1.7) | v1.0 — 02/12/2026 |
| [`docs/compras-e-recebimento.md`](docs/compras-e-recebimento.md) | Checklist completo de compras, impressões 3D e notas de montagem | v1.0 — 02/12/2026 |
| [`docs/medicoes-reais.md`](docs/medicoes-reais.md) | Ficha de medições com paquímetro mapeada aos parâmetros OpenSCAD | v1.0 — 02/12/2026 |
| [`docs/cad-status.md`](docs/cad-status.md) | Andamento detalhado do CAD (1.4 e Fase 2), inventário de arquivos e regras de impressão | v1.4 — 08/12/2026 |
| [`docs/registro-impressoes.md`](docs/registro-impressoes.md) | **Controle completo de impressões 3D:** peças a imprimir, já impressas, reimpressões (com causa-raiz) e matriz de peças afetadas por ajustes | v1.0 — 10/12/2026 |
| [`docs/referencias.md`](docs/referencias.md) | Referências de mercado, TT-Robot (com fotos), projetos caseiros, open source e capas/LED | v1.0 — 02/12/2026 |

## Estrutura do repositório

- `docs/` — documentação ativa e modular do projeto (`docs/imagens/referencias/` e `docs/arquivo/`)
- `revisao/` — **arquivos `.scad` em revisão pelo Allan** + `revisao/renders/*.png` (**DEC-036**)
- `Para impressao/` — **arquivos `.stl` finais gerados após aprovação dos `.scad`** (**DEC-036**)
- `SCAD/` — biblioteca de `.scad` aprovados (`SCAD/arquivo/` para histórico e `SCAD/Utils/`)
- `firmware/` — Firmware v0 (PlatformIO) para testes de bancada dos 3 ESCs (Fase 1.6)
- `STL/` — cache interno de STLs auxiliares do OpenSCAD (`STL/mira/` e `STL/nariz/`)
