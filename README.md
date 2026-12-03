# Robô Lançador de Bolas de Tênis de Mesa (TT-Robot DIY)

Ponto de partida único do projeto. **Atualizado em 02/12/2026.**

## Padrão de trabalho (governança)

- **Toda decisão fechada ou pendente é registrada em [`docs/decisoes.md`](docs/decisoes.md)** com data, justificativa e impacto nos demais documentos.
- **Todo documento leva versão e data no cabeçalho.** Nenhum documento deve contradizer outro; quando uma decisão muda algo, a fonte da verdade é atualizada imediatamente.
- **Fluxo por fases:** avançamos sem pular etapas; decisões que surgirem fora de hora entram como **pendentes** com o gatilho exato de quando decidir.
- **Parametrização total no CAD:** todas as medidas de peças compradas ficam como parâmetros em `SCAD/` e mapeadas em [`docs/medicoes-reais.md`](docs/medicoes-reais.md) para ajuste fino após conferência com paquímetro.
- **Fluxo de peças 3D (`DEC-036`):** peças novas/revisadas entram primeiro em [`revisao/`](revisao/) (STLs + renders) e só são promovidas para [`Para impressao/`](Para%20impressao/) após aprovação explícita do Allan.

## Status atual (02/12/2026)

- **Fase 0 — Definições:** concluída (exceto instalação local de OpenSCAD e PlatformIO pelo Allan, quando retornar de viagem).
- **Fase 1 — Lançador (prova de conceito):** em andamento.
  - **1.1 Compras:** itens maiores e pedido AliExpress de 22/11 comprados; faltam impressora Bambu Lab A1 + PETG, cabo C13 (confirmar), 2 patch cords de 1 m, fusíveis T2A, capacitores 100 nF, Lote 2 (após chegada dos motores A2212) e compras locais — ver [`docs/compras-e-recebimento.md`](docs/compras-e-recebimento.md).
  - **1.2 e 1.3 Geometria e encaixe:** concluídos (`L = 125 mm`, Mira B com `683ZZ`, trilhos em U com cunha, `H = 155 mm` no modo mesa).
  - **1.4 Desenho CAD:** peças da Etapa B exportadas em [`revisao/`](revisao/) para conferência do Allan (câmara beta com flange Ø 71, capa frontal inteira + disco LED + difusor, colar com furos radiais + tampa rente, suporte XL4015 + 3 ESCs, Item 4 definitivo + adaptador `U → PVC 50`, braçadeira dupla da mesa).
  - **Medições físicas:** pendentes até o retorno do Allan (~09/12/2026) — ficha pronta em [`docs/medicoes-reais.md`](docs/medicoes-reais.md).

## Índice da documentação

| Documento | Conteúdo | Versão |
|---|---|---|
| [`docs/decisoes.md`](docs/decisoes.md) | **Registro oficial de decisões** (fechadas em ordem cronológica e pendentes) | v1.1 — 02/12/2026 |
| [`docs/plano-macro.md`](docs/plano-macro.md) | **Fonte da verdade de escopo:** requisitos, arquitetura, metas, fases 0–7, riscos e viabilidade | v4.0 — 02/12/2026 |
| [`docs/geometria-cabeca.md`](docs/geometria-cabeca.md) | Geometria da cabeça (`L = 125 mm`), rodas, câmara beta, mira B, capas e conferência AIMY/Rhea | v1.5 — 02/12/2026 |
| [`docs/alimentador.md`](docs/alimentador.md) | Disco dosador em MDF 5 mm, pedestais `683ZZ` (`H = 155 mm`), acoplamento, lâmina e defletor | v1.1 — 02/12/2026 |
| [`docs/eletrica-e-pinagem.md`](docs/eletrica-e-pinagem.md) | Diagrama de blocos, energia, 2 cabos RJ45, `74AHCT125`, mapa de GPIOs ESP32 e segurança | v8.0 — 02/12/2026 |
| [`docs/roteiro-bancada.md`](docs/roteiro-bancada.md) | Roteiro seguro de bancada (1.5), validação Bluejay/DSHOT (1.6) e testes físicos (1.7) | v1.0 — 02/12/2026 |
| [`docs/compras-e-recebimento.md`](docs/compras-e-recebimento.md) | Checklist completo de compras, impressões 3D e notas de montagem | v1.0 — 02/12/2026 |
| [`docs/medicoes-reais.md`](docs/medicoes-reais.md) | Ficha de medições com paquímetro mapeada aos parâmetros OpenSCAD | v1.0 — 02/12/2026 |
| [`docs/cad-status.md`](docs/cad-status.md) | Andamento detalhado do CAD (1.4 e Fase 2), inventário `SCAD/` e regras de impressão | v1.1 — 02/12/2026 |
| [`docs/referencias.md`](docs/referencias.md) | Referências de mercado, TT-Robot (com fotos), projetos caseiros, open source e capas/LED | v1.0 — 02/12/2026 |

## Estrutura do repositório

- `docs/` — documentação ativa e modular do projeto (`docs/imagens/referencias/` e `docs/arquivo/`)
- `SCAD/` — arquivos OpenSCAD paramétricos ativos (`SCAD/arquivo/` para histórico e `SCAD/Utils/`)
- `revisao/` — **peças STL e renders em revisão pelo Allan** antes de aprovar (**DEC-036**)
- `Para impressao/` — **peças STL finais aprovadas** para fatiamento no Bambu Studio (**DEC-036**)
- `STL/` — cache interno de STLs usados pelo OpenSCAD (ex.: `STL/mira/` e `STL/nariz/`)
