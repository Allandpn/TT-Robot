// =====================================================================
// Robo de tenis de mesa - ADAPTADORES RJ45 KEYSTONE CAT6 + BLOCO POKA-YOKE (v1.3)
// Versao 1.3 — 31/12/2026 (bloco ESPELHADO p/ tras do painel + moldura das emendas, DEC-060)
//
// 1) Resolve o travamento dos 2 acopladores RJ45 Keystone Cat6 reais
// (medidos em 29/12/2026) no painel_imp ja impresso (09_item4_interface.scad)
// SEM reimprimir o painel_imp:
//   - Painel real medido: abertura frontal 14,7 x 16,7 mm (CAD 14,5 x 16,5)
//     em aba ks_par = 1,2 mm + bolso traseiro 18,0 x 24,6 mm (CAD 18,0 x 24,5).
//   - Keystone Cat6 real medido (a partir da face frontal CAT.6 = 0 mm):
//       * Corpo: 14,2 x 16,2 x 32,2 mm
//       * Batente fixo (-Y): face traseira travante em -8,2 mm (esp. 1,2 -> -8,2..-7,0, proj. 1,2)
//       * Gancho elastico (+Y): dobradica em -12,8..-11,4, haste elastica ate -3,0,
//         dente vertical travante em -8,2 mm (proj. 3,0 -> y=+11,1) com rampa frontal ate -3,0
//       * 2 batentes laterais (+-X): borda traseira em -11,4 mm, esp. 1,4 mm
//         -> face frontal de apoio em -10,0 mm -> vao livre real = 1,8 mm!
//
//   - OPCAO 1 (referencia/historico) — op1_calco_rj45 / op1_calco_rj45_imp:
//     Calco fino no bolso traseiro (+8,2 mm saltado na frente do painel).
//   - OPCAO 2 (v1.2 CORRIGIDA — 2 lados +Y e -Y ABERTOS!) — op2_trava_rj45 / op2_trava_rj45_imp:
//     Moldura base fechada de 1,6 mm (10 camadas em 0,16 mm, clique firme no vao 1,8 mm)
//     em Z = 0..1,60 mm + APENAS as 2 paredes laterais +-X (1,60 x 24,1 mm) em Z = 1,60..8,55 mm,
//     deixando AMBOS os lados +Y (gancho) e -Y (batente fixo) 100% ABERTOS!
//     Permite inclinar o keystone ~22° na mao p/ enganchar o batente -Y e clicar +Y,
//     depois colar somente as laterais externas (411 mm²) no bolso do painel_imp (0,0 mm RENTE!).
//
// 2) BLOCO DUPLO POKA-YOKE RJ45 (bloco_rj45_base + bloco_rj45_tampa — intacto da v1.1):
//    Clamshell em 2 metades (plano de divisao y = y_pm, fixado por 3x M3 x 12 mm
//    + porcas M3 capturadas) que trava rigidamente os 2 cabos RJ45 azuis lado a lado
//    (passo 23,0 mm: SINAL x=+3,5 / LED x=+26,5) SEM cortar conectores ja crimpados:
//      * Impossivel inverter SINAL <-> LED (virar 180° faz as travas snagless -Y
//        baterem do lado oposto ao rasgo do keystone!).
//      * Aba anti-giro frontal (3,5 mm em -Z, SOMENTE na tampa +Y): abraca o topo
//        plano do colar quadrado azul (11,4 x 4,1 mm) zerando rotacao axial e
//        criando batente frontal (11,6 -> 8,4 mm) ao plugar, deixando a parte
//        inferior (-Y, capuz snagless) 100% aberta p/ apertar com o dedao!
//      * Berco cilindrico Ø 8,4 mm p/ bota ranhurada real Ø 8,2 x 11,5 mm +
//        degrau traseiro reto Ø 8,4 -> Ø 6,4 mm (cabo Ø 5,8 mm) anti-tracao!
//      * Gravacoes permanentes "SINAL" e "LED" em baixo-relevo (0,6 mm) na face
//        superior da tampa (apoiada na PEI em Z = 0 -> ZERO suporte!).
//      * 100% ZERO-SUPORTE em ambas as metades (base em Z = 0, canais abertos
//        para cima +Z, cones M3 <= 40°, paredes >= 1,60 mm).
//
//  - BLOCO ESPELHADO (v1.3, DEC-060) — bloco_rj45_esp_imp:
//    Mesma geometria do bloco normal; so a gravacao da tampa muda: LED a esquerda,
//    SINAL a direita e "ESPELHADO" atras. Usado nas portas TRASEIRAS dos acopladores
//    (lado de dentro do painel e entrada da emenda), onde a ordem aparece invertida.
//  - MOLDURA DAS EMENDAS (v1.3, DEC-060) — moldura_emenda_imp:
//    Prende 2 acopladores keystone no mesmo passo 23,0 mm e com o mesmo snap-in da
//    torre do painel v3.8 (cotas copiadas de 09_item4_interface.scad).
//    Frente = CABECA (bloco normal); costas = EXTENSAO (bloco espelhado).
//
// Unidades: mm.
//
// Seletores completos (peca = ...):
//   Montagens / Didaticas / Comparacoes / Cortes:
//     "montagem_emenda" | "montagem_painel_costas"
//     | "passo_a_passo_op2" | "montagem_completa_op2_pokayoke" | "explodido_bloco_rj45"
//     | "corte_bloco_rj45" | "comparacao_op1_op2" | "montagem_op1_calco"
//     | "montagem_op2_rente" | "corte_op1" | "corte_op2"
//   Impressao (Z = 0, ZERO suporte):
//     "bloco_rj45_imp" | "bloco_rj45_esp_imp" | "moldura_emenda_imp"
//     | "op1_calco_rj45_imp" | "op2_trava_rj45_imp"
//   Pecas individuais (referencial do painel/pivo):
//     "bloco_rj45_base" | "bloco_rj45_tampa" | "bloco_rj45_tampa_esp"
//     | "moldura_emenda" | "op1_calco_rj45" | "op2_trava_rj45"
//   Testes CGAL (todos devem retornar VAZIO):
//     "t_bloco_painel" | "t_bloco_plugs" | "t_bloco_metades"
//     | "t_esp_painel" | "t_esp_plugs" | "t_moldura_keystone" | "t_moldura_blocos"
//   Testes que devem COLIDIR (guarda contra encaixe deslocado 23 mm):
//     "x_desloc_frente_esq" | "x_desloc_frente_dir" | "x_desloc_costas_esq" | "x_desloc_costas_dir"
//     | "t_op1_painel" | "t_op1_keystone" | "t_op2_painel"
//     | "t_op2_cesto" | "t_op2_keystone"
// =====================================================================

use <09_item4_interface.scad>

/* [Visualizacao / Peca] */
// Selecione a vista didatica, montagem, explodido, corte, peca imprimivel ou teste CGAL
peca = "montagem_emenda"; // [montagem_emenda, montagem_painel_costas, passo_a_passo_op2, montagem_completa_op2_pokayoke, explodido_bloco_rj45, corte_bloco_rj45, comparacao_op1_op2, montagem_op1_calco, montagem_op2_rente, corte_op1, corte_op2, bloco_rj45_imp, bloco_rj45_esp_imp, moldura_emenda_imp, op1_calco_rj45_imp, op2_trava_rj45_imp, bloco_rj45_base, bloco_rj45_tampa, bloco_rj45_tampa_esp, moldura_emenda, op1_calco_rj45, op2_trava_rj45, t_bloco_painel, t_bloco_plugs, t_bloco_metades, t_esp_painel, t_esp_plugs, t_moldura_keystone, t_moldura_blocos, x_desloc_frente_esq, x_desloc_frente_dir, x_desloc_costas_esq, x_desloc_costas_dir, t_op1_painel, t_op1_keystone, t_op2_painel, t_op2_cesto, t_op2_keystone]

/* [Keystone RJ45 Cat6 Real (medicao 29/12/2026)] */
ks_body_w   = 14.2;   // largura real do corpo do acoplador (X)
ks_body_h   = 16.2;   // altura real do corpo do acoplador (Y)
ks_len      = 32.2;   // comprimento total real (Z)
ks_tab_z    = 8.2;    // distancia da face frontal CAT.6 ate a face travante do clique/+batente (-Y/+Y)
ks_tab_proj = 1.2;    // projecao do batente fixo inferior (-Y) alem do corpo
ks_tab_t    = 1.2;    // espessura axial do batente fixo inferior (-Y)
ks_tab_w    = 6.0;    // largura do batente fixo (-Y)
ks_clip_proj = 3.0;   // projecao do dente do gancho elastico (+Y) alem do corpo (y = +8,1..+11,1)
ks_clip_w   = 6.0;    // largura do gancho elastico (+Y)
ks_lat_z    = 11.4;   // distancia da face frontal CAT.6 ate a borda traseira dos batentes laterais (+-X)
ks_lat_t    = 1.4;    // espessura axial dos 2 batentes laterais (+-X -> face frontal em 11,4-1,4 = 10,0 mm)
ks_lat_proj = 1.0;    // projecao lateral dos 2 batentes (+-X) alem do corpo
ks_lat_h    = 8.0;    // largura em Y dos 2 batentes laterais (+-X)

/* [Opcao 1 — Calco no Bolso Traseiro (Keystone +8,2 mm saltado)] */
// Espessura na zona de travamento (padrao 0,6 -> 1,2 + 0,6 = 1,8 mm exato p/ vao 1,8 mm; ajuste p/ 0,8 se vao real = 2,0 mm)
op1_t         = 0.6;  // [0.6:0.1:1.4]
// Altura das barras de reforco traseiras (+-Y, fora dos batentes +-X e do gancho +Y) p/ rigidez e manuseio
op1_reforco_h = 1.2;  // [0.0:0.2:2.0]

/* [Opcao 2 — Luva/Berco Recuado Rente v1.2 (2 lados +Y e -Y ABERTOS, 0,0 mm saltado)] */
// Espessura da chapa traseira de travamento (1,6 mm = 10 camadas em 0,16 mm -> clique firme no vao 1,8 mm!)
op2_chapa_t   = 1.6;  // [1.2:0.1:2.0]

/* [Ajustes Comuns de Encaixe no Painel Ja Impresso] */
// Dimensoes externas no bolso 18,0 x 24,5 mm (real medido 18,0 x 24,6 -> folga 0,2 mm/lado)
adapt_ext_w = 17.6;   // largura externa em X (parede +-X = (17,6 - 14,4)/2 = 1,60 mm!)
adapt_ext_h = 24.1;   // altura externa em Y (parede +-Y = (24,1 - 16,4)/2 = 3,85 mm!)
adapt_ch    = 0.4;    // chanfro nos 4 cantos externos p/ evitar interferencia c/ cantos da A1
furo_folga  = 0.2;    // folga total na abertura interna do corpo (+0,1 mm/lado -> 14,4 x 16,4 mm)

/* [Plugue RJ45 Azul Real (paquimetro 29/12/2026)] */
plug_w        = 11.4; // largura real da cabeca e do colar azul quadrado (X)
plug_h        = 7.7;  // altura real da cabeca transparente 8P8C (Y)
plug_colar_h  = 8.2;  // altura real do colar azul quadrado (Y)
plug_colar_l  = 8.3;  // comprimento real do colar azul quadrado (z = +1,0..+9,3)
plug_bota_d   = 8.2;  // diametro real da bota ranhurada cilindrica azul
plug_bota_l   = 11.5; // [9.0:0.5:15.0] comprimento real da bota ranhurada (z = +11,0..+22,5)
plug_cabo_d   = 5.8;  // diametro real do cabo redondo azul atras da bota

/* [Bloco Duplo Poka-Yoke RJ45 (Clamshell 2 metades + 3x M3 x 12 mm)] */
bota_folga    = 0.2;  // [0.1:0.05:0.5] folga diametral no berco cilindrico da bota (8,2 + 0,2 = 8,4 mm)
cabo_folga    = 0.6;  // [0.3:0.1:1.0] folga diametral no batente traseiro do cabo (5,8 + 0,6 = 6,4 mm)
bl_aba_l      = 3.5;  // [2.5:0.5:4.5] comprimento da aba anti-giro frontal (+Y, somente na tampa)
bl_rotulo_p   = 0.6;  // profundidade da gravacao permanente "SINAL" / "LED" na face PEI da tampa

/* [Hidden] */
// Cotas espelhadas de 09_item4_interface.scad (painel_imp ja impresso — NAO alterar!)
z_u0           = -59.0;
z_p_frente     = -54.0;
y_p0           = -186.0;
y_p1           = -146.0;
y_pm           = -166.0;
ks_xs          = [3.5, 26.5];   // SINAL (+3,5) e LED (+26,5) -> passo 23,0 mm
ks_par         = 1.2;           // aba frontal do painel_imp
cesto_r_ext    = 116.5;
cesto_par      = 2.1;
cesto_cone_deg = 0.66;
y_fundo        = -256.0;
furo_cesto_d   = 50.0;

// Derivadas Keystone / Op1 / Op2 (100% preservadas da v1.0)
ks_furo_w      = ks_body_w + furo_folga;               // 14,4 mm
ks_furo_h      = ks_body_h + furo_folga;               // 16,4 mm
ks_lat_frente  = ks_lat_z - ks_lat_t;                  // 10,0 mm da frente CAT.6
ks_vao_real    = ks_lat_frente - ks_tab_z;             // 1,8 mm

// Cotas Z globais Op1 / Op2 (referencial do painel/pivo)
z_op1_frente   = z_p_frente - ks_par;                  // -55,20 mm (encosta atras da aba 1,2 mm)
z_op2_frente   = z_p_frente - ks_par - 0.05;           // -55,25 mm (folga 0,05 mm p/ CGAL contra aba 1,2 mm)
z_op2_degrau   = z_p_frente - ks_tab_z;                // -62,20 mm (degrau 90° do clique + batente -Y)
z_op2_tras     = z_op2_degrau - op2_chapa_t;           // -63,80 mm (folga natural 0,20 mm p/ batentes +-X!)
h_op2          = z_op2_frente - z_op2_tras;            // 8,55 mm

// Cotas derivadas do Plugue RJ45 azul e do Bloco Duplo Poka-Yoke (v1.1 — intacto!)
z_plug_colar0  = z_p_frente + 1.0;                     // -53,0 mm (inicio do colar azul quadrado)
z_plug_colar1  = z_plug_colar0 + plug_colar_l;         // -44,7 mm (fim do colar azul quadrado, dz=+9,3)
z_bota0        = z_p_frente + 11.0;                    // -43,0 mm (inicio da bota ranhurada, dz=+11,0)
z_bota1        = z_bota0 + plug_bota_l;                // -31,5 mm (fim da bota ranhurada, dz=+22,5)

bl_x0          = -10.0;                                // folga >= 5,5 mm do XT60H a esquerda
bl_x1          =  40.0;                                // folga >= 4,5 mm dos M3 do painel (+44,5)
bl_w           = bl_x1 - bl_x0;                        // 50,0 mm (centrado em x = +15,0 mm)
bl_xc          = (bl_x0 + bl_x1) / 2;                  // +15,0 mm
bl_h           = 14.0;                                 // 7,0 mm cada metade (parede min 2,9 mm na bota!)
bl_metade_h    = bl_h / 2;                             // 7,0 mm
z_bl0          = z_p_frente + 10.5;                    // -43,5 mm (10,5 mm livres na frente p/ trava snagless!)
bl_bota_folga_z = 0.2;                                 // folga axial de montagem no fundo do berco da bota
z_bl_degrau    = z_bota1 + bl_bota_folga_z;            // -31,3 mm (degrau reto Ø 8,4 -> Ø 6,4 mm anti-tracao)
bl_l           = max(16.0, (z_bl_degrau - z_bl0) + 3.8); // 16,0 mm p/ bota 11,5 mm (3,8 mm batente traseiro)
z_bl1          = z_bl0 + bl_l;                         // -27,5 mm (dz = +26,5 mm)
z_bl_aba0      = z_bl0 - bl_aba_l;                     // -47,0 mm (dz = +7,0 mm -> 7,0 mm livre do painel!)
bl_ch_canto    = 1.4;                                  // chanfro vertical nos 4 cantos XxZ (0° overhang!)

bl_bota_canal_d = plug_bota_d + bota_folga;            // 8,4 mm
bl_cabo_canal_d = plug_cabo_d + cabo_folga;            // 6,4 mm
bl_colar_w     = plug_w + 0.2;                         // 11,6 mm (+0,1 mm/lado no colar quadrado)
bl_colar_h     = plug_colar_h / 2 + 0.2;               // 4,3 mm (+0,2 mm acima do topo +4,1 mm do colar)

// Ferragens M3 x 12 mm + porcas M3 capturadas (medicoes reais 09_item4_interface.scad)
// Posicoes [-5,2, +15,0, +35,2] garantem parede >= 1,60 mm ate a borda externa do escareado Ø 6,4!
bl_m3_xs       = [-5.2, 15.0, 35.2];
z_bl_m3        = z_bl0 + bl_l / 2;                     // -35,5 mm (z_bl0 + 8,0 mm, centro do bloco)
bl_m3_d        = 3.4;                                  // furo passante M3
bl_m3_cab_esc  = 6.4;                                  // rebaixo escareado DIN 7991 M3 (cone 38,3° -> 0% overhang)
bl_m3_esc_h    = 1.9;                                  // profundidade do escareado DIN 7991 M3
bl_m3_porca_ch = 5.55;                                 // chave real M3 (5,3 + 0,25 folga)
bl_m3_porca_d  = bl_m3_porca_ch / cos(30);             // ~6,41 mm (girada 30° -> 5,55 mm em X -> parede >= 2,0 mm!)
bl_m3_porca_h  = 3.6;                                  // nicho fundo p/ M3x12 engatar ~1,8 mm (4 fios) na porca
bl_m3_cone_h   = 1.8;                                  // transicao hex->furo em 39,9° (< 42° -> 0,00% overhang!)

echo(str("16_ADAPTADOR_RJ45 v1.3 | Keystone vao=", ks_vao_real,
         " mm | furo=", ks_furo_w, "x", ks_furo_h,
         " | ext=", adapt_ext_w, "x", adapt_ext_h,
         " (par +-X=", (adapt_ext_w - ks_furo_w)/2, " mm)"));
echo(str("  Op2 luva v1.2 (+Y/-Y ABERTOS): z=", z_op2_tras, "..", z_op2_frente, " (H=", h_op2,
         " mm) | chapa=", op2_chapa_t, " mm | keystone 0,0 mm saltado!"));
echo(str("  Bloco Poka-Yoke: X=", bl_x0, "..", bl_x1, " (", bl_w, " mm) | Y=y_pm+-", bl_metade_h,
         " (", bl_h, " mm) | Z=", z_bl0, "..", z_bl1, " (L=", bl_l, " mm, aba=", z_bl_aba0,
         ") | berco Ø", bl_bota_canal_d, " -> cabo Ø", bl_cabo_canal_d));

// =====================================================================
// 1. UTILITARIOS GEOMETRICOS
// =====================================================================
// Retangulo 2D centrado com chanfros de 45° nos 4 cantos
module retangulo_chanfrado_2d(w, h, c=adapt_ch) {
    hw = w / 2;
    hh = h / 2;
    polygon([
        [-hw + c, -hh],
        [ hw - c, -hh],
        [ hw,     -hh + c],
        [ hw,      hh - c],
        [ hw - c,  hh],
        [-hw + c,  hh],
        [-hw,      hh - c],
        [-hw,     -hh + c]
    ]);
}

// =====================================================================
// 2. REFERENCIA FIEL DO ACOPLADOR RJ45 KEYSTONE CAT6 REAL (v1.2 — foto real)
// =====================================================================
// Referencial local: face frontal CAT.6 em z = 0, corpo estendendo-se para -Z (-ks_len..0).
// folga_cgal (> 0 apenas nos testes CGAL): recua 0,05 mm somente os planos de encosto
// (-ks_tab_z e -ks_lat_frente) para eliminar falso positivo de faces coplanares no CGAL,
// mantendo 100% reais o corpo (14,2x16,2), o gancho (+3,0 mm) e os batentes (-Y e +-X)!
// didatico=true: destaca gancho +Y (vermelho), batente -Y (verde) e batentes +-X (azul)!
module ref_keystone(folga_cgal=0.0, didatico=false) {
    bw = ks_body_w;
    bh = ks_body_h;
    z_tab_tr  = -ks_tab_z + folga_cgal;        // face traseira travante do dente + batente -Y (-8,2 nominal)
    z_lat_fr  = -ks_lat_frente - folga_cgal;   // face frontal dos batentes +-X (-10,0 nominal)
    z_lat_tr  = -ks_lat_z;                     // face traseira dos batentes +-X (-11,4 nominal)

    // 1) Corpo principal 14,2 x 16,2 x 32,2 mm (com cavidades RJ45 8P8C e alivio sob haste do gancho)
    color("Ivory") difference() {
        translate([-bw/2, -bh/2, -ks_len])
            cube([bw, bh, ks_len]);
        // Cavidades esteticas das 2 portas RJ45 8P8C (frente e costas)
        for (zf = [-11.5, -ks_len - 0.5]) {
            translate([-5.9, -4.6, zf]) cube([11.8, 8.2, 12.0]);
            translate([-3.1,  3.2, zf]) cube([6.2,  2.8, 12.0]);
        }
        // Pequeno canal superior sob a haste elastica do gancho (visivel na foto real!)
        translate([-ks_clip_w/2 - 0.3, bh/2 - 1.1, -11.4])
            cube([ks_clip_w + 0.6, 1.3, 8.6]);
    }

    // 2) Batente fixo inferior (-Y): face traseira em -8,2 mm, esp. 1,2 (-8,2..-7,0), proj. 1,2 mm
    color(didatico ? "MediumSeaGreen" : "Ivory")
        translate([-ks_tab_w/2, -bh/2 - ks_tab_proj, z_tab_tr])
            cube([ks_tab_w, ks_tab_proj + 0.2, ks_tab_t]);

    // 3) Gancho elastico superior (+Y — fiel a foto real em zoom!):
    //    - Base/dobradica presa no corpo em z = -12,8..-11,4 (acima dos batentes laterais -11,4)
    //    - Haste elastica avancando p/ frente (-11,4..-3,0) rebaixada no vao da chapa (-10,0..-8,2)
    //    - Dente travante com face vertical reta em z = -8,2 mm voltada p/ TRAS (-Z)
    //      e rampa inclinada descendo de z = -8,2 (y = +8,1+3,0 = +11,1) ate z = -3,0 (y = +8,1+1,0)!
    color(didatico ? "Tomato" : "Ivory") union() {
        // Base/dobradica presa no corpo em z = -12,8..-11,4 + alavanca atras do vao (-10,0)
        hull() {
            translate([-ks_clip_w/2, bh/2 - 0.8, -12.8])
                cube([ks_clip_w, 1.8, 1.4]);
            translate([-ks_clip_w/2, bh/2 - 0.8, -12.2])
                cube([ks_clip_w, 2.8, 1.2]);
            translate([-ks_clip_w/2, bh/2 - 0.9, z_lat_fr - 0.2])
                cube([ks_clip_w, 0.9, 0.2]);
        }
        // Haste elastica continua de z = -11,4 ate z = -3,0 (y = +7,2..+8,1 dentro do vao 16,4!)
        translate([-ks_clip_w/2, bh/2 - 0.9, -11.4])
            cube([ks_clip_w, 0.9, 8.4]);
        // Dente travante: face vertical reta a 90° em z = -8,2 (-Z) + rampa frontal ate z = -3,0 (+Z)
        hull() {
            translate([-ks_clip_w/2, bh/2 - 0.2, z_tab_tr])
                cube([ks_clip_w, ks_clip_proj + 0.2, 0.6]);
            translate([-ks_clip_w/2, bh/2 - 0.2, -3.0 - 0.4])
                cube([ks_clip_w, 1.0 + 0.2, 0.4]);
        }
    }

    // 4) 2 batentes laterais perpendiculares (+-X): z = -11,4..-10,0 mm (vao livre 1,8 mm!), proj. 1,0 mm
    color(didatico ? "RoyalBlue" : "Ivory")
        for (sx = [-1, 1]) {
            x0 = sx > 0 ? (bw/2 - 0.2) : (-bw/2 - ks_lat_proj);
            translate([x0, -ks_lat_h/2, z_lat_tr])
                cube([ks_lat_proj + 0.2, ks_lat_h, z_lat_fr - z_lat_tr]);
        }
}

// =====================================================================
// 2B. REFERENCIA FIEL DO PLUGUE RJ45 AZUL REAL (paquimetro 29/12/2026)
// =====================================================================
// Referencial local: face frontal do keystone em z = 0, plugue saindo para +Z.
// Trava azul snagless voltada para -Y (lado oposto ao gancho CAT.6 em +Y!).
module ref_plug_rj45(cabo_len=28.0) {
    z_col0  = 1.0;
    z_col1  = z_col0 + plug_colar_l;       // +9,3 mm
    z_bot0  = 11.0;                        // +11,0 mm
    z_bot1  = z_bot0 + plug_bota_l;        // +22,5 mm

    // 1) Cabeca transparente 8P8C (entra no keystone: z = -13,5..+1,0)
    color("LightCyan", 0.72) union() {
        translate([-plug_w/2, -plug_h/2, -13.5])
            cube([plug_w, plug_h, 14.5]);
        // Lingueta plastica da trava (-Y) sob o capuz snagless
        hull() {
            translate([-3.0, -plug_h/2 - 0.2, -7.5]) cube([6.0, 0.8, 1.0]);
            translate([-3.0, -plug_h/2 - 3.6,  1.2]) cube([6.0, 0.8, 1.2]);
        }
    }

    // 2) Colar azul quadrado + pescoco de transicao + arco snagless (-Y) + bota ranhurada
    color("RoyalBlue") union() {
        // Colar azul quadrado: 11,4 x 8,2 x 8,3 mm (z = +1,0..+9,3)
        translate([-plug_w/2, -plug_colar_h/2, z_col0])
            cube([plug_w, plug_colar_h, plug_colar_l]);

        // Pescoco de transicao colar -> bota (z = +9,3..+11,0, Ø 8,2 mm)
        translate([0, 0, z_col1 - 0.05])
            cylinder(d=plug_bota_d, h=(z_bot0 - z_col1) + 0.10, $fn=36);

        // Capuz/arco snagless da trava (-Y: y = -4,1..-10,5, z = +0,5..+10,2 -> 100% livre p/ dedo!)
        hull() {
            translate([-3.6, -plug_colar_h/2 - 2.2, 0.5]) cube([7.2, 2.2, 1.0]);
            translate([-3.6, -10.5,                 3.0]) cube([7.2, 2.0, 5.2]);
            translate([-3.4, -plug_colar_h/2,       9.4]) cube([6.8, 0.4, 0.8]);
        }

        // Bota ranhurada cilindrica azul: Ø 8,2 x 11,5 mm (z = +11,0..+22,5)
        difference() {
            translate([0, 0, z_bot0])
                cylinder(d=plug_bota_d, h=plug_bota_l, $fn=36);
            // 3 ranhuras esteticas de flexao na bota (nao aumentam o Ø maximo 8,2 mm)
            for (dz = [2.6, 5.8, 9.0])
                translate([0, 0, z_bot0 + dz])
                    difference() {
                        cylinder(d=plug_bota_d + 0.6, h=1.1, $fn=36);
                        cylinder(d=plug_bota_d - 0.8, h=1.2, $fn=36);
                    }
        }
    }

    // 3) Cabo redondo azul atras da bota (Ø 5,8 mm)
    color("DodgerBlue")
        translate([0, 0, z_bot1 - 0.1])
            cylinder(d=plug_cabo_d, h=cabo_len + 0.1, $fn=28);
}

// =====================================================================
// 3. OPCAO 1 — CALCO FINO NO BOLSO TRASEIRO (KEYSTONE +8,2 mm SALTADO)
// =====================================================================
// Referencial local da unidade:
//   - Face frontal plana em z = 0 (encosta atras da aba 1,2 mm do painel_imp)
//   - Placa de travamento em z = -op1_t..0
//   - Barras de reforco traseiras (+-Y, fora dos batentes +-X e com abertura central
//     p/ alavanca +Y) em z = -(op1_t + op1_reforco_h)..-op1_t
module op1_calco_unidade() {
    y_ref_in  = 9.5;  // > 8,1 + 1,4 mm livres do corpo e 5,5 mm livres dos batentes +-X
    x_clip_cl = 4.6;  // vao central 9,2 mm livre p/ alavanca do gancho +Y (6,0 mm)

    color("MediumSeaGreen") difference() {
        union() {
            // Placa de travamento plana (17,6 x 24,1 x op1_t)
            translate([0, 0, -op1_t])
                linear_extrude(op1_t)
                    retangulo_chanfrado_2d(adapt_ext_w, adapt_ext_h, adapt_ch);

            // Barras de reforco traseiras (rigidez e pega p/ os dedos, 0% overhang!)
            if (op1_reforco_h > 0.05) {
                translate([0, 0, -(op1_t + op1_reforco_h)])
                    linear_extrude(op1_reforco_h + 0.02)
                        intersection() {
                            retangulo_chanfrado_2d(adapt_ext_w, adapt_ext_h, adapt_ch);
                            union() {
                                // Barra continua inferior (-Y: 17,6 x 2,55 mm)
                                translate([-adapt_ext_w/2, -adapt_ext_h/2])
                                    square([adapt_ext_w, adapt_ext_h/2 - y_ref_in]);
                                // 2 blocos de canto superiores (+Y: 4,2 x 2,55 mm cada, vao central 9,2 mm livre!)
                                for (sx = [-1, 1]) {
                                    x0 = sx > 0 ? x_clip_cl : -adapt_ext_w/2;
                                    w_b = adapt_ext_w/2 - x_clip_cl;
                                    translate([x0, y_ref_in])
                                        square([w_b, adapt_ext_h/2 - y_ref_in]);
                                }
                            }
                        }
            }
        }
        // Abertura interna justa p/ o corpo do keystone (14,4 x 16,4 mm -> parede +-X = 1,60 mm!)
        translate([-ks_furo_w/2, -ks_furo_h/2, -(op1_t + op1_reforco_h) - 1.0])
            cube([ks_furo_w, ks_furo_h, op1_t + op1_reforco_h + 2.0]);
    }
}

// Par de calcos Op1 posicionados nos 2 bolsos do painel_cesto() (referencial do pivo)
module op1_calco_rj45(bolsos=ks_xs) {
    for (xk = bolsos)
        translate([xk, y_pm, z_op1_frente])
            op1_calco_unidade();
}

// Impressao Op1 (PAR de 2 unidades, face frontal plana em Z = 0, ZERO suporte)
module op1_calco_rj45_imp() {
    passo_imp = 24.0; // folga 6,4 mm entre as 2 pecas
    for (sx = [-1, 1])
        translate([sx * passo_imp/2, 0, 0])
            rotate([180, 0, 0])
                op1_calco_unidade();
}

// =====================================================================
// 4. OPCAO 2 — LUVA/BERCO RECUADO RENTE v1.2 (2 LADOS +Y E -Y ABERTOS!)
// =====================================================================
// Referencial local da unidade:
//   - Base traseira fechada em z = 0 (= z_op2_tras = -63,80 mm no painel)
//   - Moldura fechada nos 4 lados em z = 0..op2_chapa_t (1,60 mm = 10 camadas 0,16 mm)
//   - Acima da chapa (z = 1,60..8,55 mm): APENAS as 2 paredes laterais +-X (1,60 x 24,1 mm)
//     -> AMBOS os lados +Y (gancho) e -Y (batente fixo) 100% ABERTOS p/ inclinar ~22° na mao!
//   - Imprime DIRETO com z = 0 na mesa PEI -> 0,00% overhang, 411 mm² area lateral p/ colar!
module op2_trava_unidade(cor="DodgerBlue") {
    color(cor) union() {
        // 1) Moldura traseira fechada nos 4 lados (z = 0..op2_chapa_t, abertura justa 14,4 x 16,4 mm)
        //    Paredes +-X = 1,60 mm; abas +-Y = 3,85 mm solidas onde clicam gancho +Y e batente -Y!
        linear_extrude(op2_chapa_t + 0.02)
            difference() {
                retangulo_chanfrado_2d(adapt_ext_w, adapt_ext_h, adapt_ch);
                square([ks_furo_w, ks_furo_h], center=true);
            }

        // 2) Apenas as 2 paredes laterais +-X (z = op2_chapa_t..h_op2):
        //    Espessura 1,60 mm x comprimento 24,1 mm (chanfros 0,4 mm nos cantos externos).
        //    Lados +Y e -Y 100% ABERTOS -> zero bloqueio ao inclinar o keystone ~22°!
        translate([0, 0, op2_chapa_t])
            linear_extrude(h_op2 - op2_chapa_t)
                intersection() {
                    retangulo_chanfrado_2d(adapt_ext_w, adapt_ext_h, adapt_ch);
                    difference() {
                        square([adapt_ext_w + 1.0, adapt_ext_h + 1.0], center=true);
                        square([ks_furo_w, adapt_ext_h + 2.0], center=true);
                    }
                }
    }
}

// Par de luvas Op2 posicionadas nos 2 bolsos do painel_cesto() (referencial do pivo)
module op2_trava_rj45(bolsos=ks_xs, cor="DodgerBlue") {
    for (xk = bolsos)
        translate([xk, y_pm, z_op2_tras])
            op2_trava_unidade(cor=cor);
}

// Impressao Op2 (PAR de 2 unidades, chapa traseira fechada em Z = 0, ZERO suporte)
module op2_trava_rj45_imp() {
    passo_imp = 24.0; // folga 6,4 mm entre as 2 pecas
    for (sx = [-1, 1])
        translate([sx * passo_imp/2, 0, 0])
            op2_trava_unidade();
}

// =====================================================================
// 4B. BLOCO DUPLO POKA-YOKE RJ45 (v1.1 — 2 METADES CLAMSHELL + 3x M3)
// =====================================================================
// Perfil externo 2D no plano X x Z_painel com chanfros nos 4 cantos + ranhuras
// ergonomicas laterais de pega (fora da zona dos M3 -> 0° overhang na mesa PEI!).
module bloco_perfil_xz_2d(z0, z1) {
    lc = z1 - z0;
    zc = (z0 + z1) / 2;
    difference() {
        translate([bl_xc, zc])
            retangulo_chanfrado_2d(bl_w, lc, bl_ch_canto);
        // Ranhuras ergonomicas de pega nas laterais +-X (longe dos M3 em z_bl_m3!)
        for (sx = [-1, 1]) {
            xe = sx < 0 ? bl_x0 : bl_x1;
            for (dz = [3.0, bl_l - 3.0])
                translate([xe, z_bl0 + dz])
                    rotate([0, 0, 45])
                        square([1.0, 1.0], center=true);
        }
    }
}

// 4B-1. Metade INFERIOR (bloco_rj45_base, y = y_pm - 7,0 .. y_pm)
//   - Abraca a metade inferior (-Y) das 2 botas Ø 8,2 mm + degrau traseiro Ø 6,4 mm.
//   - Comeca em z_bl0 = z_p_frente + 10,5 mm -> capuz snagless (-Y) 100% LIVRE!
//   - 3 nichos sextavados M3 capturados (girados 30° -> parede >= 2,0 mm) + cone 39,9°
//     de transicao ate furo Ø 3,4 mm -> 0,00% overhang na impressao!
module bloco_rj45_base() {
    color("SlateGray") difference() {
        // Corpo solido de y = y_pm - 7,0 ate y = y_pm (eixo Z = y_2d via rotate([90,0,0]))
        translate([0, y_pm, 0])
            rotate([90, 0, 0])
                linear_extrude(bl_metade_h)
                    bloco_perfil_xz_2d(z_bl0, z_bl1);

        // 2 canais (SINAL x=+3,5 e LED x=+26,5): chanfro entrada + berco bota + cabo
        for (xk = ks_xs) {
            // Chanfro frontal de entrada/folga (0,5 mm a 45° na boca da bota)
            translate([xk, y_pm, z_bl0 - 0.1])
                cylinder(d1=bl_bota_canal_d + 1.2, d2=bl_bota_canal_d, h=0.6, $fn=48);
            // Berco cilindrico da bota ranhurada (Ø 8,4 mm ate z_bl_degrau)
            translate([xk, y_pm, z_bl0 + 0.45])
                cylinder(d=bl_bota_canal_d, h=(z_bl_degrau - (z_bl0 + 0.45)), $fn=48);
            // Batente traseiro anti-tracao p/ cabo redondo (Ø 6,4 mm)
            translate([xk, y_pm, z_bl_degrau - 0.05])
                cylinder(d=bl_cabo_canal_d, h=(z_bl1 - z_bl_degrau) + 1.0, $fn=40);
            // Chanfro traseiro de alivio de dobra do cabo (0,5 mm a 45°)
            translate([xk, y_pm, z_bl1 - 0.5])
                cylinder(d1=bl_cabo_canal_d, d2=bl_cabo_canal_d + 1.2, h=0.6, $fn=40);
        }

        // 3x M3 passantes + nichos sextavados M3 capturados + cone 39,9° (ZERO overhang!)
        for (xm = bl_m3_xs) {
            // Furo passante Ø 3,4 mm
            translate([xm, y_pm - bl_metade_h - 0.5, z_bl_m3])
                rotate([-90, 0, 0])
                    cylinder(d=bl_m3_d, h=bl_metade_h + 1.0, $fn=24);
            // Nicho sextavado M3 abrindo na face externa (Z_imp = 0), lados planos paralelos a Z
            translate([xm, y_pm - bl_metade_h - 0.1, z_bl_m3])
                rotate([-90, 0, 0])
                    rotate([0, 0, 30])
                        cylinder(d=bl_m3_porca_d, h=bl_m3_porca_h + 0.1, $fn=6);
            // Cone de transicao 39,9° (hexagono -> furo Ø 3,4 -> 0,00% overhang!)
            translate([xm, y_pm - bl_metade_h, z_bl_m3])
                rotate([-90, 0, 0])
                    hull() {
                        translate([0, 0, bl_m3_porca_h - 0.02])
                            rotate([0, 0, 30])
                                cylinder(d=bl_m3_porca_d, h=0.04, $fn=6);
                        translate([0, 0, bl_m3_porca_h + bl_m3_cone_h])
                            cylinder(d=bl_m3_d, h=0.04, $fn=24);
                    }
        }
    }
}

// 4B-2. Metade SUPERIOR (bloco_rj45_tampa, y = y_pm .. y_pm + 7,0)
//   - Estende aba frontal anti-giro de 3,5 mm em -Z (z_bl_aba0..z_bl0) SOMENTE em +Y:
//       * Bolso retangular 11,6 x 4,3 mm abraca o topo plano do colar quadrado azul
//         (11,4 x 4,1 mm) zerando giro axial dos 2 plugues!
//       * Degrau interno 11,6 -> 8,4 mm logo atras do colar (z_plug_colar1 + 0,1)
//         funciona como batente frontal anti-recuo ao plugar no painel!
//       * Parte inferior (-Y) permanece 100% aberta p/ apertar o capuz snagless!
//   - 3x furos M3 escareados DIN 7991 (38,3° -> 0% overhang) + gravacoes "SINAL" e "LED".
module bloco_rj45_tampa(espelhado=false) {
    z_colar_degrau = z_plug_colar1 + 0.10; // -44,6 mm (0,1 mm atras do colar azul)
    color("SteelBlue") difference() {
        // Corpo solido de y = y_pm ate y = y_pm + 7,0 (incluindo aba frontal 3,5 mm)
        translate([0, y_pm + bl_metade_h, 0])
            rotate([90, 0, 0])
                linear_extrude(bl_metade_h)
                    bloco_perfil_xz_2d(z_bl_aba0, z_bl1);

        // 2 canais (SINAL x=+3,5 e LED x=+26,5): bolso anti-giro + berco bota + cabo
        for (xk = ks_xs) {
            // Bolso retangular anti-giro na aba frontal (11,6 x 4,3 mm sobre o colar quadrado)
            translate([xk - bl_colar_w/2, y_pm - 0.5, z_bl_aba0 - 0.5])
                cube([bl_colar_w, bl_colar_h + 0.5, (z_colar_degrau) - (z_bl_aba0 - 0.5)]);
            // Berco cilindrico da bota + pescoco (Ø 8,4 mm de z_colar_degrau ate z_bl_degrau)
            translate([xk, y_pm, z_colar_degrau - 0.05])
                cylinder(d=bl_bota_canal_d, h=(z_bl_degrau - (z_colar_degrau - 0.05)), $fn=48);
            // Batente traseiro anti-tracao p/ cabo redondo (Ø 6,4 mm)
            translate([xk, y_pm, z_bl_degrau - 0.05])
                cylinder(d=bl_cabo_canal_d, h=(z_bl1 - z_bl_degrau) + 1.0, $fn=40);
            // Chanfro traseiro de alivio de dobra do cabo (0,5 mm a 45°)
            translate([xk, y_pm, z_bl1 - 0.5])
                cylinder(d1=bl_cabo_canal_d, d2=bl_cabo_canal_d + 1.2, h=0.6, $fn=40);
        }

        // 3x furos passantes M3 + escareados DIN 7991 na face superior (+Y = Z_imp 0)
        for (xm = bl_m3_xs) {
            translate([xm, y_pm + bl_metade_h + 0.5, z_bl_m3])
                rotate([90, 0, 0])
                    cylinder(d=bl_m3_d, h=bl_metade_h + 1.0, $fn=28);
            // Cone escareado 38,3° (d1 = 6,4 na face externa, d2 = 3,4 em prof. 1,9 mm)
            translate([xm, y_pm + bl_metade_h + 0.1, z_bl_m3])
                rotate([90, 0, 0])
                    cylinder(d1=bl_m3_cab_esc + 0.16, d2=bl_m3_d, h=bl_m3_esc_h + 0.1, $fn=28);
        }

        // Gravacoes permanentes em baixo-relevo (0,6 mm) na face superior (+Y, apoiada na PEI):
        // Faixa frontal livre z_bl0 + 0,5 (-43,0 mm): >= 2,5 mm livres dos 3 escareados M3 e >= 2,2 mm da borda!
        // Orientacao conferida: visto de cima (+Y -> -Y) em frente ao painel (+Z -> -Z),
        // +x_texto = +X (esq->dir), +y_texto = -Z (em direcao ao painel), +z_texto = +Y (dextrogira!).
        // Espelhado (v1.3): visto por tras do acoplador, LED fica a esquerda e SINAL a direita.
        bloco_rotulo(espelhado ? "LED" : "SINAL", ks_xs[0], z_bl0 + 0.5, 3.5);
        bloco_rotulo(espelhado ? "SINAL" : "LED", ks_xs[1], z_bl0 + 0.5, 3.5);
        if (espelhado) bloco_rotulo("ESPELHADO", bl_xc, z_bl1 - 2.4, 2.8);
    }
}

// Helper de gravacao em baixo-relevo na face superior (+Y) da tampa (sem espelhamento!)
module bloco_rotulo(txt, x_pos, z_pos, tam=3.8) {
    translate([x_pos, y_pm + bl_metade_h - bl_rotulo_p, z_pos])
        rotate([-90, 0, 0])
            linear_extrude(bl_rotulo_p + 0.2)
                text(txt, size=tam, font="Liberation Sans:style=Bold",
                     halign="center", valign="center", $fn=8);
}

// Impressao conjunta das 2 metades (bloco_rj45_base + bloco_rj45_tampa lado a lado em Z = 0)
// Ambas apoiam a face externa 100% plana na mesa PEI com todos os canais abertos para cima (+Z)!
module bloco_rj45_imp(espelhado=false) {
    passo_x = bl_w + 8.0; // 58,0 mm (folga 8,0 mm entre as 2 metades -> 108 x 19,5 x 7,0 mm)
    z_mid_b = (z_bl0 + z_bl1) / 2;
    z_mid_t = (z_bl_aba0 + z_bl1) / 2;

    // Esquerda: bloco_rj45_base (face -Y em Z = 0, canais abertos p/ +Z)
    translate([-passo_x / 2, 0, 0])
        rotate([90, 0, 0])
            translate([-bl_xc, -(y_pm - bl_metade_h), -z_mid_b])
                bloco_rj45_base();

    // Direita: bloco_rj45_tampa (face +Y com "SINAL"/"LED" em Z = 0, canais + aba abertos p/ +Z)
    translate([+passo_x / 2, 0, 0])
        rotate([-90, 0, 0])
            translate([-bl_xc, -(y_pm + bl_metade_h), -z_mid_t])
                bloco_rj45_tampa(espelhado);
}

// =====================================================================
// 4C. MOLDURA DAS EMENDAS DO MODO CHAO (v1.3, DEC-060)
// =====================================================================
// Cotas do snap-in copiadas da torre RJ45 do painel v3.8 (09_item4_interface.scad), ja impressa.
em_ch    = 4.0;    // espessura da placa frontal (nao cobre a janela de clique, que comeca 5,5 mm atras)
em_y0    = -20.0;  // borda inferior da placa (rel. y_pm)
em_y1    =  20.0;  // borda superior da placa (rel. y_pm)
em_x0    =  -6.0;  // torre: x = -6..36 (42,0 mm)
em_x1    =  36.0;
em_h     =  27.30; // altura da torre
em_stop  = z_p_frente - 9.95;   // batente dos ressaltos +-X
em_bar0  = z_p_frente - 11.25;  // barra de trava: costas
em_bar1  = z_p_frente - 8.75;   // barra de trava: frente (face do dente)
// Guardas contra encaixe deslocado de 1 porta (23 mm), que ligaria SINAL em LED:
// a placa larga barra o plugue solto na frente e as 2 colunas barram nas costas.
em_plw   = 74.0;                // placa: x = -22..52
em_col_x = [-20.0, 44.0];       // inicio em X das 2 colunas
em_col_w = 6.0;
em_col_h = 16.0;                // altura em Y
function em_y(za) = y_pm + (za - 10.80);

module emenda_rotulo(txt, x, y, tam, costas=false) {
    z = costas ? z_p_frente - em_ch : z_p_frente;
    translate([x, y_pm + y, z]) rotate([0, costas ? 180 : 0, 0])
        translate([0, 0, -0.6]) linear_extrude(0.8)
            text(txt, size=tam, font="Liberation Sans:style=Bold", halign="center", valign="center", $fn=8);
}

module moldura_emenda() {
    color("DarkOrange") difference() {
        union() {
            translate([bl_xc, y_pm + (em_y0 + em_y1)/2, z_p_frente - em_ch])
                linear_extrude(em_ch) retangulo_chanfrado_2d(em_plw, em_y1 - em_y0, 3.0);
            for (xc = em_col_x)
                translate([xc, y_pm - em_col_h/2, z_p_frente - ks_len])
                    cube([em_col_w, em_col_h, ks_len - 0.5]);
            translate([em_x0, y_pm - em_h/2, em_stop])
                cube([em_x1 - em_x0, em_h, z_p_frente - em_stop - 0.5]);
            translate([em_x0, em_y(20.55), em_bar0])
                cube([em_x1 - em_x0, y_pm + em_h/2 - em_y(20.55), em_bar1 - em_bar0]);
        }
        for (xk = ks_xs) {
            // A) passagem do corpo | B) canal da aba fixa | C) canal da haste | D) janela do dente
            translate([xk - 7.30, em_y(0.85), em_bar0 - 2]) cube([14.60, 16.50, 15.25]);
            translate([xk - 4.00, em_y(-0.35), em_stop - 2]) cube([8.00, 1.55, 5.55]);
            translate([xk - 4.90, em_y(17.00), em_bar0 - 2]) cube([9.80, 3.55, 7.75]);
            translate([xk - 4.90, em_y(19.00), em_bar1]) cube([9.80, y_pm + 13.70 - em_y(19.00), 3.25]);
        }
        for (c = [false, true]) {
            emenda_rotulo("SINAL", ks_xs[0], 16.8, 3.5, c);
            emenda_rotulo("LED",   ks_xs[1], 16.8, 3.5, c);
            emenda_rotulo(c ? "EXTENSÃO" : "CABEÇA", bl_xc, -16.7, 3.2, c);
        }
    }
}

// Impressao: face da CABECA na mesa, torre para cima (mesma orientacao do painel_imp)
module moldura_emenda_imp()
    rotate([0, 180, 0]) translate([-bl_xc, -y_pm, -z_p_frente]) moldura_emenda();

// Leva pecas do lado da frente para a porta TRASEIRA do acoplador (giro de 180 graus em Y)
module nas_costas()
    translate([2*bl_xc, 0, 2*z_p_frente - ks_len]) rotate([0, 180, 0]) children();

// =====================================================================
// 5. AUXILIARES DE MONTAGEM, VISUALIZACAO E REFERENCIA DO CESTO
// =====================================================================
// Parede PP real do cesto (completa com furo de saida + janela 79x28 mm) p/ teste CGAL
module parede_cesto_real() {
    difference() {
        cesto_solido(dr=0, y0=y_fundo, y1=140, fn=120);
        cesto_solido(dr=-cesto_par, y0=y_fundo - 1, y1=141, fn=120);
        translate([0, 0, z_u0 - 40]) cylinder(d=furo_cesto_d, h=60, $fn=64);
        translate([-39.5, y_pm - 14.0, z_u0 - 40]) cube([79.0, 28.0, 60]);
    }
}

// Recorte local translucido da parede PP ao redor do painel (visualizacao limpa)
module parede_cesto_local(opaco=false) {
    color("WhiteSmoke", opaco ? 0.95 : 0.30)
        intersection() {
            parede_cesto_real();
            translate([-62, y_p0 - 14, z_u0 - 45])
                cube([124, (y_p1 - y_p0) + 28, 60]);
        }
}

// Coloca o conjunto do painel em pe e centralizado na origem p/ visualizacao no OpenSCAD
// (X = esq->dir, -Y = frente do painel, +Z = cima)
module vista_painel() {
    rotate([90, 0, 0])
        translate([0, -y_pm, -z_p_frente])
            children();
}

// Posiciona keystone na Opcao 1 (+8,2 mm saltado na frente do painel)
module ks_pos_op1(xk, folga_cgal=0.0) {
    translate([xk, y_pm, z_p_frente + ks_tab_z])
        ref_keystone(folga_cgal=folga_cgal);
}

// Posiciona keystone na Opcao 2 (0,0 mm saltado — 100% rente na face frontal do painel!)
module ks_pos_op2(xk, folga_cgal=0.0, didatico=false) {
    translate([xk, y_pm, z_p_frente])
        ref_keystone(folga_cgal=folga_cgal, didatico=didatico);
}

// Posiciona plugue RJ45 azul real plugado no keystone Opcao 2 (face frontal em z_p_frente)
module plug_pos(xk, cabo_len=28.0) {
    translate([xk, y_pm, z_p_frente])
        ref_plug_rj45(cabo_len=cabo_len);
}

// =====================================================================
// 6. SELETORES DE VISUALIZACAO, IMPRESSAO E TESTES CGAL
// =====================================================================

// --- v1.3: emenda do Modo Chao e lado de dentro do painel ---
module blocos_e_plugs(espelhado=false, plugs=true) {
    bloco_rj45_base();
    bloco_rj45_tampa(espelhado);
    if (plugs) for (xk = ks_xs) plug_pos(xk, cabo_len=22.0);
}
if (peca == "montagem_emenda") vista_painel() {
    moldura_emenda();
    for (xk = ks_xs) ref_keystone_v38(xk);
    blocos_e_plugs();
    nas_costas() blocos_e_plugs(espelhado=true);
}
if (peca == "montagem_painel_costas") vista_painel() {
    painel_cesto();
    trava_xt60();
    contra_chapa_painel();
    for (xk = ks_xs) ref_keystone_v38(xk);
    nas_costas() blocos_e_plugs(espelhado=true);
}

// --- 6.00 (PADRAO v1.2). Vista didatica em 3 estagios: encaixe da Opcao 2 v1.2 (+Y/-Y abertos) ---
// Cores didaticas: luva Op2 = LARANJA | corpo keystone = BRANCO | gancho +Y = VERMELHO
//                  | batente fixo -Y = VERDE | batentes laterais +-X = AZUL
if (peca == "passo_a_passo_op2") vista_painel() {
    // ESTAGIO 1 (esquerda, x = -45): keystone inclinado 22° entrando por tras pela chapa de 1,6 mm,
    // mostrando o batente fixo VERDE (-Y) passando 100% livre pelo lado aberto da luva LARANJA!
    translate([-45, 0, 0]) {
        translate([0, y_pm, z_op2_tras])
            op2_trava_unidade(cor="DarkOrange");
        translate([0, y_pm - ks_furo_h/2, z_op2_degrau])
            rotate([-22, 0, 0])
                translate([0, ks_body_h/2, ks_tab_z])
                    ref_keystone(didatico=true);
    }

    // ESTAGIO 2 (centro, x = 0): keystone ja CLICADO e travado na luva LARANJA —
    // chapa de 1,6 mm sanduichada entre gancho VERMELHO + batente VERDE (-8,2) e batentes AZUIS (-10,0..-11,4)!
    translate([0, 0, 0]) {
        translate([0, y_pm, z_op2_tras])
            op2_trava_unidade(cor="DarkOrange");
        ks_pos_op2(0, didatico=true);
    }

    // ESTAGIO 3 (direita, x = +55): conjunto clicado inserido por tras no painel_cesto() cortado ao meio
    // (x <= ks_xs[0] mostra o bolso + aba 1,2 mm e boca CAT.6 0,0 mm RENTE; x > ks_xs[0] aberto p/ ver a trava!)
    translate([55, 0, 0]) {
        translate([0, y_pm, z_op2_tras])
            op2_trava_unidade(cor="DarkOrange");
        ks_pos_op2(0, didatico=true);
        // Meio-recorte do painel_cesto() centrado no bolso ks_xs[0] (visivel no OpenSCAD e no Blender!)
        translate([-ks_xs[0], 0, 0])
            intersection() {
                painel_cesto();
                translate([ks_xs[0] - 15, y_p0 - 2, z_u0 - 20])
                    cube([15, (y_p1 - y_p0) + 4, 30]);
            }
    }
}

// --- 6.0. Montagem completa Opcao 2 + Bloco Duplo Poka-Yoke nos 2 cabos ---
if (peca == "montagem_completa_op2_pokayoke") vista_painel() {
    painel_cesto();
    trava_xt60();
    contra_chapa_painel();
    parede_cesto_local();
    op2_trava_rj45();
    for (xk = ks_xs) {
        ks_pos_op2(xk);
        plug_pos(xk);
    }
    bloco_rj45_base();
    bloco_rj45_tampa();
}

// --- 6.0B. Vista explodida vertical do Bloco Duplo Poka-Yoke com os 2 plugues RJ45 ---
if (peca == "explodido_bloco_rj45") vista_painel() {
    translate([0, -16, 0]) bloco_rj45_base();
    for (xk = ks_xs) plug_pos(xk, cabo_len=22.0);
    translate([0, +16, 0]) bloco_rj45_tampa();
}

// --- 6.0C. Corte longitudinal no plano x = ks_xs[0] (SINAL) — detalhe do Bloco Poka-Yoke ---
if (peca == "corte_bloco_rj45") vista_painel() difference() {
    union() {
        painel_cesto();
        contra_chapa_painel();
        op2_trava_rj45(bolsos=[ks_xs[0]]);
        ks_pos_op2(ks_xs[0]);
        plug_pos(ks_xs[0], cabo_len=22.0);
        bloco_rj45_base();
        bloco_rj45_tampa();
    }
    translate([ks_xs[0], y_p0 - 30, z_u0 - 60])
        cube([120, 120, 160]);
}

// --- 6A. Comparacao lado a lado: Opcao 1 em SINAL (esq.) vs Opcao 2 em LED (dir.) ---
if (peca == "comparacao_op1_op2") vista_painel() {
    painel_cesto();
    trava_xt60();
    contra_chapa_painel();
    parede_cesto_local();
    // Esquerda (SINAL): Opcao 1 (calco fino + keystone +8,2 mm saltado)
    op1_calco_rj45(bolsos=[ks_xs[0]]);
    ks_pos_op1(ks_xs[0]);
    // Direita (LED): Opcao 2 (luva recuada + keystone 0,0 mm RENTE!)
    op2_trava_rj45(bolsos=[ks_xs[1]]);
    ks_pos_op2(ks_xs[1]);
}

// --- 6B. Montagem completa com Opcao 1 nos 2 bolsos ---
if (peca == "montagem_op1_calco") vista_painel() {
    painel_cesto();
    trava_xt60();
    contra_chapa_painel();
    parede_cesto_local();
    op1_calco_rj45();
    for (xk = ks_xs) ks_pos_op1(xk);
}

// --- 6C. Montagem completa com Opcao 2 nos 2 bolsos (100% rente!) ---
if (peca == "montagem_op2_rente") vista_painel() {
    painel_cesto();
    trava_xt60();
    contra_chapa_painel();
    parede_cesto_local();
    op2_trava_rj45();
    for (xk = ks_xs) ks_pos_op2(xk);
}

// --- 6D. Corte longitudinal no plano x = ks_xs[0] (SINAL) — detalhe do sanduiche Opcao 1 ---
if (peca == "corte_op1") vista_painel() difference() {
    union() {
        painel_cesto();
        contra_chapa_painel();
        parede_cesto_local(opaco=true);
        op1_calco_rj45(bolsos=[ks_xs[0]]);
        ks_pos_op1(ks_xs[0]);
    }
    translate([ks_xs[0], y_p0 - 30, z_u0 - 60])
        cube([120, 120, 120]);
}

// --- 6E. Corte longitudinal no plano x = ks_xs[1] (LED) — detalhe do keystone rente Opcao 2 (cores didaticas!) ---
if (peca == "corte_op2") vista_painel() difference() {
    union() {
        painel_cesto();
        contra_chapa_painel();
        parede_cesto_local(opaco=true);
        op2_trava_rj45(bolsos=[ks_xs[1]], cor="DarkOrange");
        ks_pos_op2(ks_xs[1], didatico=true);
    }
    translate([ks_xs[1], y_p0 - 30, z_u0 - 60])
        cube([120, 120, 120]);
}

// --- 6F. Pecas imprimiveis (Z = 0, ZERO suporte) ---
if (peca == "bloco_rj45_imp")     bloco_rj45_imp();
if (peca == "bloco_rj45_esp_imp") bloco_rj45_imp(espelhado=true);
if (peca == "moldura_emenda_imp") moldura_emenda_imp();
if (peca == "op1_calco_rj45_imp") op1_calco_rj45_imp();
if (peca == "op2_trava_rj45_imp") op2_trava_rj45_imp();

// --- 6G. Pecas individuais no referencial do painel/pivo ---
if (peca == "bloco_rj45_base")  bloco_rj45_base();
if (peca == "bloco_rj45_tampa") bloco_rj45_tampa();
if (peca == "bloco_rj45_tampa_esp") bloco_rj45_tampa(espelhado=true);
if (peca == "moldura_emenda")   moldura_emenda();
if (peca == "op1_calco_rj45")   op1_calco_rj45();
if (peca == "op2_trava_rj45")   op2_trava_rj45();

// =====================================================================
// 7. BATERIA DE TESTES BOOLEANOS CGAL (CADA INTERSECAO = VAZIO)
// =====================================================================
// --- Novos testes v1.1 (Bloco Duplo Poka-Yoke RJ45) ---

// A) Bloco Poka-Yoke montado vs painel_cesto + 2x ref_keystone (garante folga frontal >= 7,0 mm!)
if (peca == "t_bloco_painel") intersection() {
    union() {
        bloco_rj45_base();
        bloco_rj45_tampa();
    }
    union() {
        painel_cesto();
        for (xk = ks_xs) ks_pos_op2(xk);
    }
}

// B) Bloco Poka-Yoke montado vs 2x ref_plug_rj45 reais (garante folga em bota, cabo, colar e snagless!)
if (peca == "t_bloco_plugs") intersection() {
    union() {
        bloco_rj45_base();
        bloco_rj45_tampa();
    }
    union() {
        for (xk = ks_xs) plug_pos(xk);
    }
}

// C) Metade inferior vs metade superior afastadas 0,05 mm em Y (garante zero interferencia entre metades!)
if (peca == "t_bloco_metades") intersection() {
    bloco_rj45_base();
    translate([0, 0.05, 0]) bloco_rj45_tampa();
}

// --- Testes v1.3 (bloco espelhado e moldura das emendas) ---
// D) Bloco espelhado por tras do painel vs painel, trava XT60, contra-chapa, acopladores, parede e ressaltos do cesto
if (peca == "t_esp_painel") intersection() {
    nas_costas() blocos_e_plugs(espelhado=true, plugs=false);
    union() {
        painel_cesto();
        trava_xt60();
        contra_chapa_painel();
        parede_cesto_real();
        ref_ressaltos_cesto();
        for (xk = ks_xs) ref_keystone_v38(xk);
    }
}

// E) Bloco espelhado vs 2 plugues reais
if (peca == "t_esp_plugs") intersection() {
    blocos_e_plugs(espelhado=true, plugs=false);
    for (xk = ks_xs) plug_pos(xk);
}

// F) Moldura vs 2 acopladores reais travados
if (peca == "t_moldura_keystone") intersection() {
    moldura_emenda();
    for (xk = ks_xs) ref_keystone_v38(xk);
}

// G) Moldura vs bloco normal na frente e bloco espelhado nas costas
if (peca == "t_moldura_blocos") intersection() {
    moldura_emenda();
    union() {
        blocos_e_plugs(plugs=false);
        nas_costas() blocos_e_plugs(espelhado=true, plugs=false);
    }
}

// H) Encaixe deslocado de 1 porta: a intersecao NAO pode ser vazia (a moldura tem de barrar o plugue solto)
module desloc(dx, costas) intersection() {
    moldura_emenda();
    translate([dx, 0, 0])
        if (costas) nas_costas() for (xk = ks_xs) plug_pos(xk);
        else for (xk = ks_xs) plug_pos(xk);
}
if (peca == "x_desloc_frente_esq") desloc(-23, false);
if (peca == "x_desloc_frente_dir") desloc( 23, false);
if (peca == "x_desloc_costas_esq") desloc(-23, true);
if (peca == "x_desloc_costas_dir") desloc( 23, true);

// --- Testes v1.0 (Opcao 1 e Opcao 2 — 100% preservados) ---

// 1) Calcos Op1 atras da aba 1,2 mm (afasta 0,05 mm apenas face coplanar nominal) vs painel + contra-chapa
if (peca == "t_op1_painel") intersection() {
    translate([0, 0, -0.05]) op1_calco_rj45();
    union() {
        painel_cesto();
        contra_chapa_painel();
    }
}

// 2) Calcos Op1 vs 2x ref_keystone() na posicao travada (+8,2 mm saltado; recuo 0,05 mm so nos planos de encosto)
if (peca == "t_op1_keystone") intersection() {
    op1_calco_rj45();
    union() {
        for (xk = ks_xs) ks_pos_op1(xk, folga_cgal=0.05);
    }
}

// 3) Luvas Op2 (face frontal em z_p_frente - 1,25) vs painel_cesto + contra_chapa_painel + trava_xt60
if (peca == "t_op2_painel") intersection() {
    op2_trava_rj45();
    union() {
        painel_cesto();
        contra_chapa_painel();
        trava_xt60();
    }
}

// 4) Luvas Op2 vs parede PP real do cesto (com janela 79 x 28 mm) + 4 ressaltos internos (DEC-052)
if (peca == "t_op2_cesto") intersection() {
    op2_trava_rj45();
    union() {
        parede_cesto_real();
        ref_ressaltos_cesto();
    }
}

// 5) Luvas Op2 vs 2x ref_keystone() na posicao rente travada (0,0 mm saltado; recuo 0,05 mm so nos planos de encosto)
if (peca == "t_op2_keystone") intersection() {
    op2_trava_rj45();
    union() {
        for (xk = ks_xs) ks_pos_op2(xk, folga_cgal=0.05);
    }
}
