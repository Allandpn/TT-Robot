// =====================================================================
// Robo de tenis de mesa - ADAPTADORES RJ45 KEYSTONE CAT6 (v1.0)
// Versao 1.0 — 29/12/2026 (2 opcoes de travamento p/ painel_imp JA IMPRESSO)
//
// Resolve o travamento dos 2 acopladores RJ45 Keystone Cat6 reais
// (medidos em 29/12/2026) no painel_imp ja impresso (09_item4_interface.scad)
// SEM reimprimir o painel_imp:
//   - Painel real medido: abertura frontal 14,7 x 16,7 mm (CAD 14,5 x 16,5)
//     em aba ks_par = 1,2 mm + bolso traseiro 18,0 x 24,6 mm (CAD 18,0 x 24,5).
//   - Keystone Cat6 real medido (a partir da face frontal CAT.6 = 0 mm):
//       * Corpo: 14,2 x 16,2 x 32,2 mm
//       * Batente fixo (-Y): face traseira travante em 8,2 mm (proj. 1,2, esp. 1,2)
//       * Gancho elastico (+Y): dente travante em 8,2 mm (proj. 3,0 -> y=+11,1),
//         alavanca elastica traseira saindo de ~18 mm ate 10,0 mm
//       * 2 batentes laterais (+-X): borda traseira em 11,4 mm, esp. 1,4 mm
//         -> face frontal de apoio em 10,0 mm -> vao livre real = 1,8 mm!
//
// Duas opcoes modeladas (ambas 100% ZERO-SUPORTE na A1, base plana Z = 0,
// paredes >= 1,6 mm, encaixe 17,6 x 24,1 mm no bolso 18,0 x 24,5 mm):
//   1) OPCAO 1 — op1_calco_rj45 / op1_calco_rj45_imp (Par de 2 calcos):
//      Entra no bolso traseiro logo atras da aba ks_par = 1,2 mm, completando
//      a espessura p/ o vao real de 1,8 mm (padrao op1_t = 0,6 mm -> 1,2+0,6
//      = 1,8 mm; ajustavel no Customizer de 0,6 a 1,4 mm) com abertura justa
//      14,4 x 16,4 mm + barras de reforco traseiras (+1,2 mm) fora da zona dos
//      batentes +-X e da alavanca do clique +Y. Keystone fica +8,2 mm saltado
//      na frente do painel, 100% removivel pelo clique original.
//   2) OPCAO 2 — op2_trava_rj45 / op2_trava_rj45_imp (Par de 2 luvas recuadas):
//      Recua a chapa de travamento (op2_chapa_t = 1,8 mm) p/ z = -10,0..-8,2 mm
//      atras da face frontal do painel. Fixada por cola CA/epoxi nas paredes
//      do bolso 18,0 x 24,5 mm (>500 mm² de colagem); o keystone entra por tras,
//      seus batentes +-X param na face traseira plana (-10,0 mm) e o clique +Y
//      + batente -Y travam no degrau interno a 90° (-8,2 mm), deixando a face
//      CAT.6 100% RENTE (0,0 mm saltada!) e ainda 100% removivel por clique!
//      Janela passante na parede +Y garante +1,15 mm livres p/ o gancho de 3 mm.
//
// Unidades: mm.
//
// Seletores completos (peca = ...):
//   Comparacao / Montagens:
//     "comparacao_op1_op2" | "montagem_op1_calco" | "montagem_op2_rente"
//     | "corte_op1" | "corte_op2"
//   Impressao (Z = 0, ZERO suporte, par de 2 unidades):
//     "op1_calco_rj45_imp" | "op2_trava_rj45_imp"
//   Pecas individuais (referencial do painel/pivo):
//     "op1_calco_rj45" | "op2_trava_rj45"
//   Testes CGAL (todos devem retornar VAZIO):
//     "t_op1_painel" | "t_op1_keystone" | "t_op2_painel"
//     | "t_op2_cesto" | "t_op2_keystone"
// =====================================================================

use <09_item4_interface.scad>

/* [Visualizacao / Peca] */
// Selecione a comparacao, montagem, corte, peca imprimivel ou teste CGAL
peca = "comparacao_op1_op2"; // [comparacao_op1_op2, montagem_op1_calco, montagem_op2_rente, corte_op1, corte_op2, op1_calco_rj45_imp, op2_trava_rj45_imp, op1_calco_rj45, op2_trava_rj45, t_op1_painel, t_op1_keystone, t_op2_painel, t_op2_cesto, t_op2_keystone]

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

/* [Opcao 2 — Luva/Berco Recuado Rente (Keystone 0,0 mm saltado)] */
// Espessura da chapa traseira de travamento (igual ao vao livre 1,8 mm do keystone)
op2_chapa_t   = 1.8;  // [1.4:0.1:2.2]
// Largura da janela passante na parede +Y p/ o gancho elastico de 3,0 mm
op2_jan_w     = 11.6; // [9.0:0.2:12.0]
// Profundidade livre em -Y na cavidade frontal p/ o batente fixo de 1,2 mm (medido do centro: 8,1+1,2+0,5 = 9,8)
op2_cav_ymin  = 9.8;  // [9.5:0.1:10.4]

/* [Ajustes Comuns de Encaixe no Painel Ja Impresso] */
// Dimensoes externas no bolso 18,0 x 24,5 mm (real medido 18,0 x 24,6 -> folga 0,2 mm/lado)
adapt_ext_w = 17.6;   // largura externa em X (parede +-X = (17,6 - 14,4)/2 = 1,60 mm!)
adapt_ext_h = 24.1;   // altura externa em Y (parede +-Y = (24,1 - 16,4)/2 = 3,85 mm!)
adapt_ch    = 0.4;    // chanfro nos 4 cantos externos p/ evitar interferencia c/ cantos da A1
furo_folga  = 0.2;    // folga total na abertura interna do corpo (+0,1 mm/lado -> 14,4 x 16,4 mm)

/* [Hidden] */
// Cotas espelhadas de 09_item4_interface.scad (painel_imp ja impresso — NAO alterar!)
z_u0           = -59.0;
z_p_frente     = -54.0;
y_p0           = -186.0;
y_p1           = -146.0;
y_pm           = -166.0;
ks_xs          = [3.5, 26.5];   // SINAL (+3,5) e LED (+26,5)
ks_par         = 1.2;           // aba frontal do painel_imp
cesto_r_ext    = 116.5;
cesto_par      = 2.1;
cesto_cone_deg = 0.66;
y_fundo        = -256.0;
furo_cesto_d   = 50.0;

// Derivadas
ks_furo_w      = ks_body_w + furo_folga;               // 14,4 mm
ks_furo_h      = ks_body_h + furo_folga;               // 16,4 mm
ks_lat_frente  = ks_lat_z - ks_lat_t;                  // 10,0 mm da frente CAT.6
ks_vao_real    = ks_lat_frente - ks_tab_z;             // 1,8 mm

// Cotas Z globais (referencial do painel/pivo)
z_op1_frente   = z_p_frente - ks_par;                  // -55,20 mm (encosta atras da aba 1,2 mm)
z_op2_frente   = z_p_frente - ks_par - 0.05;           // -55,25 mm (folga 0,05 mm p/ CGAL contra aba 1,2 mm)
z_op2_degrau   = z_p_frente - ks_tab_z;                // -62,20 mm (degrau 90° do clique + batente -Y)
z_op2_tras     = z_op2_degrau - op2_chapa_t;           // -64,00 mm (apoio traseiro dos batentes +-X)
h_op2          = z_op2_frente - z_op2_tras;            // 8,75 mm

echo(str("16_ADAPTADOR_RJ45 v1.0 | Keystone vao=", ks_vao_real,
         " mm | furo=", ks_furo_w, "x", ks_furo_h,
         " | ext=", adapt_ext_w, "x", adapt_ext_h,
         " (par +-X=", (adapt_ext_w - ks_furo_w)/2, " mm)"));
echo(str("  Op1 calco: op1_t=", op1_t, " (+ aba ", ks_par, " = ", ks_par + op1_t,
         " mm) | reforco=", op1_reforco_h, " -> H_tot=", op1_t + op1_reforco_h, " mm"));
echo(str("  Op2 luva:  z=", z_op2_tras, "..", z_op2_frente, " (H=", h_op2,
         " mm) | chapa=", op2_chapa_t, " mm | keystone 0,0 mm saltado!"));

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
// 2. REFERENCIA FIEL DO ACOPLADOR RJ45 KEYSTONE CAT6 REAL
// =====================================================================
// Referencial local: face frontal CAT.6 em z = 0, corpo estendendo-se para -Z (-ks_len..0).
// folga_cgal (> 0 apenas nos testes CGAL): recua 0,05 mm somente os planos de encosto
// (-ks_tab_z e -ks_lat_frente) para eliminar falso positivo de faces coplanares no CGAL,
// mantendo 100% reais o corpo (14,2x16,2), o gancho (+3,0 mm) e os batentes (-Y e +-X)!
module ref_keystone(folga_cgal=0.0) {
    bw = ks_body_w;
    bh = ks_body_h;
    z_tab_tr  = -ks_tab_z + folga_cgal;        // face traseira travante do clique/+batente (-8,2 nominal)
    z_lat_fr  = -ks_lat_frente - folga_cgal;   // face frontal dos batentes +-X (-10,0 nominal)
    z_lat_tr  = -ks_lat_z;                     // face traseira dos batentes +-X (-11,4 nominal)

    color("Ivory") difference() {
        union() {
            // 1) Corpo principal 14,2 x 16,2 x 32,2 mm
            translate([-bw/2, -bh/2, -ks_len])
                cube([bw, bh, ks_len]);

            // 2) Batente fixo inferior (-Y): face traseira em -8,2 mm, proj. 1,2 mm, esp. 1,2 mm
            translate([-ks_tab_w/2, -bh/2 - ks_tab_proj, z_tab_tr])
                cube([ks_tab_w, ks_tab_proj + 0.2, ks_tab_t]);

            // 3) Gancho elastico / clique superior (+Y):
            //    - Rampa frontal de entrada (-3,0 -> -8,2) subindo ate y = +8,1 + 3,0 (+11,1 mm),
            //      com degrau reto travante a 90° em z = -8,2 mm!
            hull() {
                translate([-ks_clip_w/2, bh/2 - 0.2, -3.0])
                    cube([ks_clip_w, 0.2, 0.2]);
                translate([-ks_clip_w/2, bh/2 - 0.2, z_tab_tr])
                    cube([ks_clip_w, ks_clip_proj + 0.2, 0.8]);
            }
            //    - Alavanca elastica traseira de destravamento (saindo de ~-18 mm ate -10,0 mm,
            //      100% atras do entalhe da chapa de 1,8 mm!)
            hull() {
                translate([-ks_clip_w/2, bh/2 - 0.2, -18.0])
                    cube([ks_clip_w, 0.2, 0.4]);
                translate([-ks_clip_w/2, bh/2 - 0.2, -12.8])
                    cube([ks_clip_w, 2.4, 2.2]);
                translate([-ks_clip_w/2, bh/2 - 0.2, z_lat_fr - 0.4])
                    cube([ks_clip_w, 0.3, 0.4]);
            }

            // 4) 2 batentes laterais perpendiculares (+-X): z = -11,4..-10,0 mm, proj. 1,0 mm
            for (sx = [-1, 1]) {
                x0 = sx > 0 ? (bw/2 - 0.2) : (-bw/2 - ks_lat_proj);
                translate([x0, -ks_lat_h/2, z_lat_tr])
                    cube([ks_lat_proj + 0.2, ks_lat_h, z_lat_fr - z_lat_tr]);
            }
        }

        // Cavidades esteticas das 2 portas RJ45 8P8C (frente e costas)
        for (zf = [-11.5, -ks_len - 0.5]) {
            translate([-5.9, -4.6, zf]) cube([11.8, 8.2, 12.0]);
            translate([-3.1,  3.2, zf]) cube([6.2,  2.8, 12.0]);
        }
    }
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
// 4. OPCAO 2 — LUVA/BERCO RECUADO RENTE (KEYSTONE 0,0 mm SALTADO!)
// =====================================================================
// Referencial local da unidade:
//   - Base traseira fechada em z = 0 (= z_op2_tras = -64,0 mm no painel)
//   - Degrau interno de travamento a 90° em z = op2_chapa_t (= -62,2 mm no painel)
//   - Face frontal em z = h_op2 (= z_op2_frente = -55,25 mm, atras da aba 1,2 mm)
//   - Imprime DIRETO com z = 0 na mesa PEI -> 0,00% overhang, degrau 90° nitido!
module op2_trava_unidade() {
    color("DodgerBlue") union() {
        // 1) Chapa traseira fechada de travamento (z = 0..op2_chapa_t, abertura justa 14,4 x 16,4 mm)
        //    Paredes +-X = 1,60 mm; paredes +-Y = 3,85 mm (onde clique +Y e batente -Y travam!)
        linear_extrude(op2_chapa_t + 0.02)
            difference() {
                retangulo_chanfrado_2d(adapt_ext_w, adapt_ext_h, adapt_ch);
                square([ks_furo_w, ks_furo_h], center=true);
            }

        // 2) Alojamento frontal do clique (z = op2_chapa_t..h_op2):
        //    - Paredes +-X continuas com 1,60 mm
        //    - Cavidade -Y aberta ate -op2_cav_ymin (-9,8 mm -> parede -Y = 2,25 mm)
        //    - Janela passante +Y (x = -5,8..+5,8) p/ gancho 3,0 mm (+1,15 mm livres no bolso!)
        //      mantendo 2 pilares de canto +-X solidos (3,0 x 3,85 mm em L) ate o topo!
        translate([0, 0, op2_chapa_t])
            linear_extrude(h_op2 - op2_chapa_t)
                difference() {
                    retangulo_chanfrado_2d(adapt_ext_w, adapt_ext_h, adapt_ch);
                    union() {
                        square([ks_furo_w, ks_furo_h], center=true);
                        translate([-ks_furo_w/2, -op2_cav_ymin])
                            square([ks_furo_w, op2_cav_ymin]);
                        translate([-op2_jan_w/2, 0])
                            square([op2_jan_w, adapt_ext_h/2 + 2.0]);
                    }
                }
    }
}

// Par de luvas Op2 posicionadas nos 2 bolsos do painel_cesto() (referencial do pivo)
module op2_trava_rj45(bolsos=ks_xs) {
    for (xk = bolsos)
        translate([xk, y_pm, z_op2_tras])
            op2_trava_unidade();
}

// Impressao Op2 (PAR de 2 unidades, chapa traseira fechada em Z = 0, ZERO suporte)
module op2_trava_rj45_imp() {
    passo_imp = 24.0; // folga 6,4 mm entre as 2 pecas
    for (sx = [-1, 1])
        translate([sx * passo_imp/2, 0, 0])
            op2_trava_unidade();
}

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
module ks_pos_op2(xk, folga_cgal=0.0) {
    translate([xk, y_pm, z_p_frente])
        ref_keystone(folga_cgal=folga_cgal);
}

// =====================================================================
// 6. SELETORES DE VISUALIZACAO, IMPRESSAO E TESTES CGAL
// =====================================================================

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

// --- 6E. Corte longitudinal no plano x = ks_xs[1] (LED) — detalhe do keystone rente Opcao 2 ---
if (peca == "corte_op2") vista_painel() difference() {
    union() {
        painel_cesto();
        contra_chapa_painel();
        parede_cesto_local(opaco=true);
        op2_trava_rj45(bolsos=[ks_xs[1]]);
        ks_pos_op2(ks_xs[1]);
    }
    translate([ks_xs[1], y_p0 - 30, z_u0 - 60])
        cube([120, 120, 120]);
}

// --- 6F. Pecas imprimiveis (Z = 0, ZERO suporte, par de 2 unidades) ---
if (peca == "op1_calco_rj45_imp") op1_calco_rj45_imp();
if (peca == "op2_trava_rj45_imp") op2_trava_rj45_imp();

// --- 6G. Pecas individuais no referencial do painel/pivo ---
if (peca == "op1_calco_rj45") op1_calco_rj45();
if (peca == "op2_trava_rj45") op2_trava_rj45();

// =====================================================================
// 7. BATERIA DE TESTES BOOLEANOS CGAL (CADA INTERSECAO = VAZIO)
// =====================================================================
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
