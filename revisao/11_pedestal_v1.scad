// =====================================================================
// Robo de tenis de mesa - APOIO 3x 608ZZ, SUPORTES DE PAREDE E MOTOR EXCENTRICO v4.5 - 29/12/2026
// Arquitetura atualizada p/ cesto REAL (DEC-052), Bloco 4 REAL (22/12) e 608ZZ/bucha calibrados (23/12/2026):
//   - CESTO REAL: altura interna 555 mm, parede PP 2,1 mm, conicidade 0,66°,
//     4 ressaltos internos (1,5 x 3,5 mm de 0 ate 225 mm, alinhados em 45°/135°/225°/315°).
//   - PISO FALSO EM H = 231,3 mm (face inferior do MDF 6,3 mm real em h = 225 mm, logo acima dos
//     4 ressaltos!): zona das bolas 100% lisa (Ø int 228,8 mm na saida), discos MDF Ø 224 mm
//     (<= 225 mm max real), ~210 bolas uteis e caixao morto de 225 mm totalmente livre!
//   - 3 SUPORTES CURVOS COMPACTOS DE PAREDE (suporte_parede_imp em 90°/180°/270°, 45° livres
//     dos 4 ressaltos, h = 36 mm — JA IMPRESSOS na Placa 5, 100% compativeis com h = 225 mm!):
//     cada suporte prende na parede com 2x M3 flangeados radiais (insertos M3) + 1x M3 escareado
//     no MDF + rasgo DEC-040. Apoio frontal 0° integrado na contra_chapa_inf (09_item4_interface.scad).
//   - APOIO DO DISCO SUPERIOR: 3 rolamentos 608ZZ (furo real Ø 7,8 x Ø 22 x 7 mm) a 120°
//     (60°/180°/300°) em r = 60 mm (Ø 120 mm; 7,0 mm antes das cavidades em r = 70,5 mm), rolando
//     DIRETO NA LAMINA DO MDF 6,3 mm (z_eixo = +5,85 mm, fundo -5,15 mm), com bucha PETG calibrada
//     CAD Ø 8,10 x 6,75 mm (compensa contracao -0,35 mm na A1 -> imprime ~7,75 x 6,7 mm, encaixe
//     justo no 608ZZ Ø 7,8 e 100% dentro dos mancais ja impressos!) + folga axial 0,15 mm/lado em mancal_608.
//   - MOTOR JGB37-520 REAL (Ø 36,4 x 62,7 mm, ressalto Ø 11,8 x 5,5, eixo excentrico 7,0 mm,
//     6x M3 em Ø 31): fixado sob o tabuleiro inferior por suporte_motor PETG (rebaixos M3 c/ cone 44°
//     zero overhang!) + flange rigida 6 mm REAL (Ø 21,8, aba 2,1, cubo 9,8, 4x furos M3 PASSANTES em
//     Ø 16) + 2 pinos M3 travados por 2 porcas M3 por cima da aba da flange, deslizando livres no cubo_imp!
//
// Unidades: mm. z = 0 = face de cima do tabuleiro inferior (piso da bola, h = 231,3 mm do fundo).
// Precisa de 10_disco_v1.scad na mesma pasta.
//
// Seletores completos (peca = ...):
//   Montagens:  "pedestal_montagem"  (montagem completa: cesto conico + 4 ressaltos + 3 suportes parede + 2 discos + motor + 3x 608ZZ)
//               | "aberta"           (sem parede do cesto, disco superior translucido)
//               | "corte"            (corte vertical passando por 1 suporte 180°, 608ZZ, motor excentrico e bola)
//               | "centro"           (zoom em corte no motor JGB37-520 excentrico, flange 6 mm, porcas M3, pinos e cubo)
//               | "explodido"        (vista explodida vertical do conjunto central)
//   Impressao:  "suporte_parede_imp" (IMPRIMIR 3x em PETG — suporte curvo de parede 90/180/270°, plano no topo, zero suporte)
//               | "mancal_608_imp"   (IMPRIMIR 3x em PETG — mancal do 608ZZ em r = 60 mm, plano z=0, zero suporte)
//               | "bucha_608_imp"    (IMPRIMIR 3x em PETG — bucha CAD Ø 8,10 x 6,75 x Ø 3,3 -> imprime ~7,75 x 6,7 p/ 608ZZ Ø 7,8)
//               | "suporte_motor_imp"(IMPRIMIR 1x em PETG — adaptador excentrico 7 mm JGB37-520, zero suporte)
//               | "cubo_imp"         (IMPRIMIR 1x em PETG — cubo deslizante c/ 3 porcas M3 e alivio porcas flange, zero suporte)
//               | "bandeja_imp"      (TODAS as 11 pecas imprimiveis juntas numa bandeja compacta da A1, zero suporte)
//               | "gabarito_inferior_imp" (pelicula esqueletica 0,40 mm / 2 camadas p/ riscar tabuleiro inferior Ø 224 + 19 furos)
//               | "dxf2d_inferior"   (perfil 2D 1:1 do TABULEIRO INFERIOR MDF 6,3 mm Ø 224 — 20 contornos, so furos redondos)
//   Referencia: "pedestal"           (alias legado: 1 mancal 608ZZ + 1 suporte de parede montados)
//   Teste CGAL: "teste_colisoes"     (bateria CGAL de colisao: DEVE SAIR VAZIO!)
// =====================================================================
include <10_disco_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel, 2D ou teste CGAL
peca = "pedestal_montagem"; // [pedestal_montagem, aberta, corte, centro, explodido, suporte_parede_imp, mancal_608_imp, bucha_608_imp, suporte_motor_imp, cubo_imp, bandeja_imp, gabarito_inferior_imp, dxf2d_inferior, pedestal, teste_colisoes]

/* [Tabuleiro inferior, Cesto REAL e Suportes de Parede (H = 231,3 mm — MDF 6,3 mm real)] */
t          = 6.3;                // espessura REAL do disco MDF 25 cm (22/12/2026) -> gap = 16,85 mm
mdf        = 6.3;                // espessura REAL do tabuleiro inferior MDF 25 cm (22/12/2026)
H          = 231.3;              // face superior do tabuleiro inferior ate fundo interno (MDF inf. em 225..231,3 mm!)
n_ped      = 3;                  // tripe isostatico de rolamentos 608ZZ (120°)
ang_ped    = 60;                 // 60° / 180° / 300° (simetrico em relacao a saida 0°)

// 3 suportes curvos de parede em 90° / 180° / 270° (45° livres dos 4 ressaltos em 45/135/225/315°!)
// O 4° apoio (0° frente) e integrado na contra_chapa_inf de 09_item4_interface.scad (2x M3 em [102, +-22])!
ang_sup    = [90, 180, 270];
sup_h      = 36.0;               // altura do suporte sob o MDF (z = -42,3..-6,3 -> h = 189..225 mm)
sup_w      = 34.0;               // largura tangencial (y = -17..+17 -> arco +-8,5°, 100% na parede lisa!)
sup_top_h  = 8.5;                // espessura da prateleira superior sob o MDF (comporta inserto M3 6,7 mm)
sup_back_t = 9.0;                // espessura radial da costa curva (comporta inserto M3 6,7 + alivio passante)
sup_r_in   = 95.0;               // borda interna do suporte (deixa Ø 190 mm livres no caixao morto!)
sup_r_furo = 102.0;              // raio do parafuso M3 escareado descendo do MDF (10 mm da borda do disco Ø 224)
sup_z_par  = -mdf - 22.0;        // cota Z dos 2 parafusos M3 flangeados na parede (-28,3 mm -> h = 203 mm do fundo)
sup_a_par  = 5.2;                // angulo (+-5,2° -> ~20,6 mm entre centros dos 2 parafusos flangeados na parede!)

// Apoio frontal integrado em contra_chapa_inf (09_item4_interface.scad): 2x M3 em x = +102, y = +-22 mm!
front_fix_x = 102.0;
front_fix_y = 22.0;

// 4 ressaltos internos reais do cesto (1,5 mm espessura x 3,5 mm p/ dentro, de h = 0 ate 225 mm, em 45/135/225/315°)
n_dentes   = 4;
ang_dente0 = 45;
dente_t    = 1.5;
dente_proj = 3.5;

/* [Rolamento 608ZZ REAL (furo Ø 7,8 x Ø 22 x 7 mm — medido 23/12/2026) direto no MDF] */
rol_d         = 22;              // diametro externo do 608ZZ
rol_id        = 7.8;             // furo interno REAL medido do 608ZZ (paquimetro 23/12/2026)
rol_l         = 7;               // largura do 608ZZ
r_rol         = 60;              // raio de apoio (Ø 120 mm; rolamento em 56,5..63,5 -> 7,0 mm antes da cavidade r=70,5!)
pista_t       = 0;               // 0 mm: rola direto sobre a lamina dura do tabuleiro MDF (DEC-049)
furo_608_d    = 24;              // furo Ø 24 mm no MDF inferior (passa base do 608ZZ em z = -5,15 mm c/ folga)
manc_y_fix    = 18;              // parafusos M3 do mancal em +-18 mm tangencial (6 mm de MDF ate o furo Ø 24)
manc_folga    = 0.8;             // folga lateral entre 608ZZ e bochecha (ressalto toca so o anel interno)
manc_folga_ax = 0.15;            // folga axial por lado nos ressaltos Ø 11,5 (vao nominal 7,30 mm p/ 608ZZ 7,0 mm!)
manc_boch     = 4.2;             // espessura de cada bochecha do mancal
bucha_od      = 8.10;            // compensacao empirica -0,35 mm na A1 (23/12: CAD 7,65 -> imp. 7,30 => CAD 8,10 -> alvo ~7,75 p/ furo 7,8!)
bucha_h       = 6.75;            // altura da bucha (imprime ~6,7 mm < 6,9 mm dos mancais ja impressos e < 7,0 mm do 608ZZ!)
bucha_id      = 3.30;            // furo interno p/ parafuso M3 x 20-25 mm

/* [Insertos M3 (padrao do projeto: Ø 4,0 x 6,7 mm)] */
ins_d = 4.0;
ins_p = 6.7;

/* [Motor JGB37-520 REAL (22/12/2026: Ø 36,4 x 62,7, ecc 7,0) + Flange rigida 6 mm REAL] */
ecc_mot      = 7.0;              // EXCENTRICIDADE REAL confirmada no paquimetro (22/12/2026)
mot_d        = 36.4;             // diametro REAL da caixa de reducao (paquimetro 22/12/2026)
mot_l        = 62.7;             // comprimento total REAL (redutor + motor + encoder Hall — 22/12/2026)
mot_boss_d   = 11.8;             // ressalto REAL em volta do eixo (22/12/2026)
mot_boss_h   = 5.5;              // altura REAL do ressalto acima da face do redutor (confirmada 22/12/2026)
mot_eixo_l   = 21.0;             // ponta do eixo acima da face do redutor (21,0 total / 14,5 mm livre, Ø real 5,9 mm)
mot_pcd      = 31.0;             // circulo nominal dos 6 furos M3 na face do redutor (confirmar Ø 31 antes do STL!)
mot_placa_t  = 8.0;              // espessura da placa adaptadora PETG sob o MDF (z = -14,3..-6,3 mm)
mot_saia_h   = 10.0;             // colar de apoio ao redor da caixa Ø 36,4 (z = -24,3..-14,3 mm)
mot_fix_r    = 31.0;             // raio dos 4 parafusos M3 escareados que prendem o adaptador no MDF (0/90/180/270°)
furo_cen_inf = 28.0;             // furo central Ø 28 mm no MDF inferior (passa a flange Ø 21,8 ja montada!)

/* [Flange rigida 6 mm REAL (22/12/2026: Ø 21,8, aba 2,1, cubo 9,8, 4x M3 PASSANTES em Ø 16 mm)] */
fl_d       = 21.8;               // diametro REAL da aba da flange (22/12/2026)
fl_t       = 2.1;                // espessura REAL da aba da flange (22/12/2026)
fl_hub_d   = 10.0;               // diametro do cubo da flange (com parafuso Allen lateral)
fl_hub_h   = 9.8;                // altura REAL do cubo da flange (total 11,9 mm — 22/12/2026)
pino_r     = 8.0;                // raio REAL dos furos M3 passantes da flange (circulo Ø 16 mm confirmado!)
z_mot      = -mdf - mot_placa_t; // -14,3 mm (face superior do redutor)
z_eixo_top = z_mot + mot_eixo_l; // +6,7 mm (ponta maxima do eixo na referencia visual)
z_fl       = 5.7;                // topo da aba da flange (casa c/ 14,5 mm livres do eixo; cubo -6,2..+3,6 -> +2,6 mm livre do ressalto!)
folga_v    = 2.0;                // vao vertical livre entre flange (z=5,7) e cubo_disco (z=7,7) -> ZERO carga axial!
pino_l     = 10.0;               // pino M3 acima da flange (z = 5,7..15,7 mm -> +1,15 mm livre do MDF em 16,85!)
cubo_d     = 30.0;
cubo_aba_d = 50.0;
cubo_aba_t = 3.0;

/* [Derivados do cesto conico real] */
z_disco      = gap;                         // 16,85 mm (face laminada inferior do disco superior MDF 6,3 mm)
z_eixo       = z_disco - pista_t - rol_d/2; // +5,85 mm (eixo do 608ZZ -> topo 16,85; fundo -5,15!)
z_prat       = -mdf;                        // -6,3 mm (face inferior do tabuleiro inferior = h = 225,0 mm exato!)
z_fundo      = -H;                          // -231,3 mm (fundo interno do cesto = h = 0 mm)

// Raio interno real do cesto em qualquer altura z (z = +25 -> R_cesto = 114,4 mm; z = -6,3 -> 114,04 mm)
function r_cesto_z(z) = R_cesto + (z - furo_z) * tan(cesto_cone_deg);

echo(str("DEC-052 | H=", H, " mm (saida ", H+furo_z, " mm) | Ø disco=", 2*R_disco,
         " mm | R_int(225)=", round(r_cesto_z(z_prat)*100)/100,
         " mm | 3x 608ZZ em r=", r_rol, " mm | 3x suportes parede (90/180/270) + frontal 0°"));

// Solido interno conico do cesto (para moldar costas curvas exatas dos suportes)
module cesto_int_cone(dr=0, z0=-H-5, z1=100, fn=180) {
    translate([0, 0, z0])
        cylinder(r1 = r_cesto_z(z0) + dr, r2 = r_cesto_z(z1) + dr, h = z1 - z0, $fn = fn);
}

// =====================================================================
// 1. TABULEIRO INFERIOR INTEIRO EM MDF 6 mm (2D 1:1 + 3D — Ø 224 mm)
//    20 contornos: Ø 224 + centro Ø 28 + 3x Ø 24 (608ZZ) + 4x M3 motor
//                + 6x M3 mancal + 3x M3 suportes parede + 2x M3 apoio frontal 0°
// =====================================================================
module base_inferior_2d() {
    difference() {
        circle(r = R_disco, $fn = 240);                                      // Ø 224 mm (<= 225 mm max real!)
        circle(d = furo_cen_inf, $fn = 72);                                  // furo central Ø 28 mm (passa flange Ø 22)
        // 4 furos M3 escareados p/ adaptador do motor (r = 31 mm em 0/90/180/270°)
        for (a = [0 : 90 : 270]) rotate(a) translate([mot_fix_r, 0]) circle(d = 3.4, $fn = 24);
        // 3 conjuntos de rolamento 608ZZ a 120° (60°/180°/300°): furo Ø 24 + 2x M3 do mancal
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) {
            translate([r_rol, 0]) circle(d = furo_608_d, $fn = 64);          // Ø 24 mm (base do 608ZZ em z = -5)
            for (sy = [-1, 1]) translate([r_rol, sy * manc_y_fix]) circle(d = 3.4, $fn = 24); // 2x M3 mancal
        }
        // 3 furos M3 escareados p/ os 3 suportes curvos de parede (90°/180°/270°, r = 102 mm)
        for (a = ang_sup) rotate(a) translate([sup_r_furo, 0]) circle(d = 3.4, $fn = 24);
        // 2 furos M3 escareados p/ a aba frontal integrada em contra_chapa_inf (0°, x = +102, y = +-22 mm)
        for (sy = [-1, 1]) translate([front_fix_x, sy * front_fix_y]) circle(d = 3.4, $fn = 24);
    }
}

module anel() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    color("BurlyWood") translate([0, 0, -mdf]) linear_extrude(height = mdf) base_inferior_2d();
}

// =====================================================================
// 2. MANCAL DO ROLAMENTO 608ZZ (3x em r = 60 mm, z_eixo = +6,0 mm) + BUCHA
// =====================================================================
module mancal_608() {
    x_in0  = r_rol - rol_l/2 - manc_folga - manc_boch;   // 51,5 mm
    x_in1  = r_rol - rol_l/2 - manc_folga;               // 55,7 mm
    x_out0 = r_rol + rol_l/2 + manc_folga;               // 64,3 mm
    x_out1 = r_rol + rol_l/2 + manc_folga + manc_boch;   // 68,5 mm (7,5 mm livre da bola!)
    w_rad  = x_out1 - x_in0;                             // 17,0 mm
    y_slot = 12.5;                                       // vao 25 mm (folga 1,5 mm p/ 608ZZ Ø 22)
    y_ext  = 23.5;                                       // abas laterais p/ parafusos em y = +-18
    h_base = 4.5;

    difference() {
        intersection() {
            union() {
                // 2 abas laterais de fixacao no MDF (y = -23,5..-12,5 e +12,5..+23,5)
                for (sy = [-1, 1])
                    translate([x_in0, sy > 0 ? y_slot : -y_ext, 0])
                        cube([w_rad, y_ext - y_slot, h_base]);
                // 2 bochechas ligando as abas e subindo ate o eixo (z = 6,0 mm -> topo z = 12,25 mm)
                for (bx = [x_in0, x_out0]) {
                    translate([bx, -y_ext, 0]) cube([manc_boch, 2 * y_ext, h_base]);
                    hull() {
                        translate([bx, -11.5, 0]) cube([manc_boch, 23.0, h_base]);
                        translate([bx, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 12.5, h = manc_boch, $fn = 36);
                    }
                }
                // Ressaltos internos Ø 11,5 mm (tocam SOMENTE o anel interno do 608ZZ; folga axial 0,15 mm/lado -> vao 7,30 mm!)
                ress_h = manc_folga - manc_folga_ax;  // 0,65 mm por lado
                translate([x_in1 - 0.01, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 11.5, h = ress_h + 0.01, $fn = 32);
                translate([x_out0 - ress_h, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 11.5, h = ress_h + 0.01, $fn = 32);
            }
            // Garante base 100% plana em z = 0
            translate([x_in0 - 2, -y_ext - 2, 0]) cube([w_rad + 4, 2 * y_ext + 4, 30]);
        }
        // Furo do eixo M3 (passa pelas 2 bochechas e pela bucha PETG dentro do 608ZZ)
        translate([x_in0 - 1, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 3.4, h = w_rad + 2, $fn = 24);
        // Nicho sextavado de porca M3 capturada na bochecha interna (chave 5,5 -> d = 6,55 mm; fundo z = +3,01!)
        translate([x_in0 - 0.5, 0, z_eixo]) rotate([0, 90, 0]) rotate([0, 0, 30])
            cylinder(d = 6.55, h = 2.6, $fn = 6);
        // 2 furos M3 de fixacao no tabuleiro inferior MDF (y = +-18 mm)
        for (sy = [-1, 1])
            translate([r_rol, sy * manc_y_fix, -1]) cylinder(d = 3.4, h = h_base + 2, $fn = 24);
    }
}

module bucha_608() {   // bucha PETG CAD Ø 8,10 x 6,75 mm (imprime ~7,75 x 6,7 mm na A1, base 100% plana z=0, chanfro 0,3 mm so no topo!)
    difference() {
        union() {
            cylinder(d = bucha_od, h = bucha_h - 0.3, $fn = 40);
            translate([0, 0, bucha_h - 0.31]) cylinder(d1 = bucha_od, d2 = bucha_od - 0.6, h = 0.31, $fn = 40);
        }
        translate([0, 0, -1]) cylinder(d = bucha_id, h = bucha_h + 2, $fn = 24);
    }
}

module rolamento() {
    color("Silver") translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) difference() {
        cylinder(d = rol_d, h = rol_l, $fn = 48);
        translate([0, 0, -1]) cylinder(d = rol_id, h = rol_l + 2, $fn = 48);
    }
    color("SteelBlue") translate([r_rol - bucha_h/2, 0, z_eixo])
        rotate([0, 90, 0]) bucha_608();
    color("DimGray") translate([r_rol - 10.5, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 3, h = 22, $fn = 16);
}

// =====================================================================
// 3. SUPORTE CURVO COMPACTO DE PAREDE (3x em 90°/180°/270° — DEC-052)
//    - Costas curvas conicas (0,66°) encaixam 100% rente na parede lisa de 2,1 mm
//      entre os 4 ressaltos internos (45° livres de qualquer dente!).
//    - 2x parafusos M3 flangeados (M3 x 10-12) entram de fora p/ dentro em 2 insertos M3
//      radiais (+-5,2°, z = -28 mm -> h = 203 mm do fundo), com alivio passante Ø 3,4 mm.
//    - 1x parafuso M3 x 14 escareado desce do tabuleiro MDF em r = 102 mm (inserto M3 no topo).
//    - Imprime DE CABECA P/ BAIXO sobre o topo plano z = -6 mm -> ZERO suporte!
// =====================================================================
module suporte_parede() {
    z_bot  = z_prat - sup_h;         // -42,0 mm
    z_sh0  = z_prat - sup_top_h;     // -14,5 mm (fundo da prateleira superior)
    rib_t  = 7.0;                    // espessura da mao-francesa central (y = -3,5..+3,5)
    gus_h  = 11.5;                   // altura da rampa 45° sob a prateleira (95..106,5 -> 45° exato!)

    difference() {
        intersection() {
            // Contem exatamente dentro da parede interna conica do cesto
            cesto_int_cone(dr = 0, z0 = z_bot - 1, z1 = z_prat + 1);
            union() {
                // Prateleira superior sob o tabuleiro MDF (z = -14,5..-6,0 mm; topo 100% plano na PEI!)
                translate([sup_r_in, -sup_w/2, z_sh0])
                    cube([25.0, sup_w, sup_top_h]);
                // Costa curva traseira acompanhando o cone da parede (espessura radial 9,0 mm -> insertos M3!)
                difference() {
                    translate([sup_r_in, -sup_w/2, z_bot])
                        cube([25.0, sup_w, sup_h]);
                    cesto_int_cone(dr = -sup_back_t, z0 = z_bot - 2, z1 = z_prat + 2);
                }
                // Mao-francesa central 45° sob a prateleira (imprime sem suporte de cabeca p/ baixo!)
                hull() {
                    translate([sup_r_in, -rib_t/2, z_sh0])
                        cube([12.0, rib_t, 0.4]);
                    translate([r_cesto_z(z_sh0 - gus_h) - sup_back_t, -rib_t/2, z_sh0 - gus_h])
                        cube([3.0, rib_t, 0.4]);
                }
            }
        }
        // 1x inserto M3 vertical no topo (r = 102 mm, y = 0 -> recebe M3 x 14 escareado de cima do MDF)
        translate([sup_r_furo, 0, z_prat - ins_p])
            cylinder(d = ins_d, h = ins_p + 1, $fn = 24);
        // Alivio passante Ø 3,4 mm abaixo do inserto vertical (evita parafuso longo bater no fundo!)
        translate([sup_r_furo, 0, z_sh0 - 1])
            cylinder(d = 3.4, h = sup_top_h + 2, $fn = 20);

        // 2x insertos M3 radiais na costa curva (+-5,2°, z = -28 mm -> parafusos M3 flangeados por fora!)
        for (sa = [-1, 1]) rotate([0, 0, sa * sup_a_par]) {
            r_w = r_cesto_z(sup_z_par);
            // Furo do inserto M3 entrando pela face externa curva (profundidade 7,5 mm)
            translate([r_w - (ins_p + 0.8), 0, sup_z_par]) rotate([0, 90, 0])
                cylinder(d = ins_d, h = ins_p + 2.5, $fn = 24);
            // Alivio passante Ø 3,4 mm ate a face interna (aceita M3 x 10 ou M3 x 12 sem bater!)
            translate([sup_r_in - 2, 0, sup_z_par]) rotate([0, 90, 0])
                cylinder(d = 3.4, h = 25, $fn = 20);
        }

        // Rasgo DEC-040 p/ abracadeira de nylon (5,2 x 2,6 mm) na mao-francesa central p/ organizar fios!
        translate([sup_r_in + 3.0, -rib_t/2 - 1, z_sh0 - 6.8])
            cube([2.6, rib_t + 2, 5.2]);
    }
}

module suportes_parede() {
    for (a = ang_sup) rotate([0, 0, a]) color("Orange") suporte_parede();
}

// Referencia visual do apoio frontal integrado na contra_chapa_inf (09_item4_interface.scad, 0°)
module ref_apoio_frontal() {
    color("SteelBlue", 0.55) intersection() {
        cesto_int_cone(dr = 0, z0 = -45, z1 = z_prat);
        translate([sup_r_in, -34, z_prat - 8.5]) cube([25, 68, 8.5]);
    }
}

module pedestal() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    color("DarkOrange") mancal_608();
}

// =====================================================================
// 4. PISTA DE ROLAMENTO (DESATIVADA na DEC-049: 608ZZ rola direto na lamina MDF!)
//    Mantem modulo vazio p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
// =====================================================================
module pista() {
    if (pista_t > 0)
        color("SteelBlue") translate([0, 0, z_disco - pista_t]) difference() {
            cylinder(r = r_rol + 6, h = pista_t, $fn = 144);
            translate([0, 0, -1]) cylinder(r = r_rol - 6, h = pista_t + 2, $fn = 144);
        }
}

// =====================================================================
// 5. ADAPTADOR EXCENTRICO DO MOTOR JGB37-520 (sob o tabuleiro inferior)
//    Eixo Ø 6 mm fica em (0, 0) -> corpo Ø 37 e 6x M3 (Ø 31) ficam em (-ecc_mot, 0)!
// =====================================================================
module suporte_motor() {
    color("Orange") difference() {
        union() {
            // Placa superior concentrica (Ø 72 mm, z = -14..-6 mm) encostada sob o MDF inferior
            translate([0, 0, z_mot]) cylinder(r = mot_fix_r + 5, h = mot_placa_t, $fn = 96);
            // Colar/saia de apoio ao redor da caixa Ø 37 (deslocado em -ecc_mot)
            translate([-ecc_mot, 0, z_mot - mot_saia_h])
                cylinder(d = mot_d + 6.4, h = mot_saia_h + 0.01, $fn = 72);
        }
        // Alojamento do corpo do redutor Ø 37,5 mm (deslocado em -ecc_mot)
        translate([-ecc_mot, 0, z_mot - mot_saia_h - 1])
            cylinder(d = mot_d + 0.5, h = mot_saia_h + 1.01, $fn = 72);
        // Alivio raso de 0,8 mm p/ cabecas dos 3 rebites/parafusos da propria caixa do redutor (60/180/300°)
        for (a = [60, 180, 300])
            translate([-ecc_mot + (mot_pcd/2) * cos(a), (mot_pcd/2) * sin(a), z_mot - 0.1])
                cylinder(d = 6.2, h = 1.0, $fn = 20);
        // Passagem central do ressalto Ø 12 mm + eixo (EM (0, 0)!)
        translate([0, 0, z_mot - 1]) cylinder(d = mot_boss_d + 1.0, h = mot_placa_t + 2, $fn = 48);
        // 6 furos M3 na face do redutor (Ø 31 mm, angulos 30/90/150/210/270/330° em volta de (-ecc_mot, 0))
        // Rebaixo Ø 6,0 (4,2 mm) p/ cabeca M3 rente sob o MDF + cone 44° (Ø 6,0->3,4) -> ZERO overhang em suporte_motor_imp!
        for (a = [30 : 60 : 330])
            translate([-ecc_mot + (mot_pcd/2) * cos(a), (mot_pcd/2) * sin(a), z_mot]) {
                translate([0, 0, -1]) cylinder(d = 3.4, h = mot_placa_t + 2, $fn = 24);
                translate([0, 0, 2.45]) cylinder(d1 = 3.4, d2 = 6.0, h = 1.37, $fn = 24);
                translate([0, 0, 3.80]) cylinder(d = 6.0, h = mot_placa_t - 3.80 + 1, $fn = 24);
            }
        // 4 insertos M3 no topo da placa (r = 31 mm em 0/90/180/270°, recebe M3 escareado por cima do MDF)
        for (a = [0 : 90 : 270]) rotate(a) translate([mot_fix_r, 0, -mdf - ins_p])
            cylinder(d = ins_d, h = ins_p + 1, $fn = 24);
    }
}

module motor_e_flange() {
    // Corpo do redutor + motor + encoder Hall (deslocado em -ecc_mot para o eixo cair em (0, 0)!)
    color("DimGray") translate([-ecc_mot, 0, z_mot - mot_l]) cylinder(d = mot_d, h = mot_l, $fn = 64);
    // Conector 6P do encoder Hall na lateral traseira (ilustrativo)
    color("WhiteSmoke") translate([-ecc_mot - mot_d/2 - 2, -6, z_mot - mot_l + 3]) cube([3, 12, 12]);
    // Ressalto Ø 11,8 mm + eixo Ø 5,9 mm (ref 6 mm) EM (0, 0)
    color("Silver") {
        translate([0, 0, z_mot]) cylinder(d = mot_boss_d, h = mot_boss_h, $fn = 36);
        translate([0, 0, z_mot + mot_boss_h]) cylinder(d = 5.9, h = mot_eixo_l - mot_boss_h, $fn = 24);
    }
    // Flange rigida 6 mm REAL (Ø 21,8, aba 2,1 mm, cubo Ø 10 x 9,8 mm, 4 furos M3 PASSANTES em Ø 16 mm)
    color("LightSteelBlue") {
        translate([0, 0, z_fl - fl_t - fl_hub_h]) cylinder(d = fl_hub_d, h = fl_hub_h, $fn = 36);
        translate([0, 0, z_fl - fl_t]) difference() {
            cylinder(d = fl_d, h = fl_t, $fn = 48);
            for (a = [0 : 90 : 270]) rotate(a) translate([pino_r, 0, -1]) cylinder(d = 3.1, h = fl_t + 2, $fn = 16);
        }
    }
    // 2 pinos de arraste M3 entrando por baixo da aba da flange + 2 porcas M3 travando por cima (z_fl..z_fl+2,4)!
    color("DimGray") for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl - fl_t - 2.0]) {
        cylinder(d = 5.5, h = 2.0, $fn = 20);
        cylinder(d = 3.0, h = fl_t + 2.0 + pino_l, $fn = 16);
    }
    color("Silver") for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl])
        cylinder(d = 6.35, h = 2.4, $fn = 6);
}

module circulo_motor() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    suporte_motor();
    motor_e_flange();
}

// =====================================================================
// 6. CUBO DESLIZANTE DO DISCO SUPERIOR (sanduiche c/ cupula via 3x M3)
// =====================================================================
module cubo_disco() {
    z_c0 = z_fl + folga_v;   // +7,7 mm (folga vertical livre de 2,0 mm acima da flange em z = 5,7!)
    color("SteelBlue") difference() {
        union() {
            translate([0, 0, z_c0]) cylinder(d = cubo_d, h = gap - z_c0, $fn = 64);
            translate([0, 0, gap - cubo_aba_t]) cylinder(d = cubo_aba_d, h = cubo_aba_t, $fn = 72);
        }
        // 2 furos lisos deslizantes Ø 3,6 mm p/ os 2 pinos M3 da flange (0° e 180°, r = 8 mm)
        for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_c0 - 0.5]) {
            cylinder(d = 3.6, h = gap - z_c0 + 1.5, $fn = 24);
            // Alivio Ø 6,8 x 3,0 mm (ate z = z_c0 + 2,5 = 10,2 mm -> +2,1 mm acima das porcas M3 em z = 8,1!)
            cylinder(d = 6.8, h = 3.0, $fn = 24);
        }
        // Alivio central Ø 8,0 mm ate z = z_c0 + 4,5 = 12,2 mm (livra ponta do eixo mesmo em +6,7 mm!)
        translate([0, 0, z_c0 - 0.5]) cylinder(d = 8.0, h = 5.0, $fn = 32);
        // 3 furos M3 alinhados com 10_disco_v1.scad (30/150/270°, r = 20 mm) + nichos sextavados de porca M3
        for (a = ang_fix_sand) rotate(a) translate([r_fix_sand, 0, gap - cubo_aba_t - 0.5]) {
            cylinder(d = 3.4, h = cubo_aba_t + 1.5, $fn = 24);
            rotate([0, 0, 30]) cylinder(d = 6.55, h = 1.6, $fn = 6);
        }
    }
}

// =====================================================================
// 7. PAREDE CONICA REAL + 4 RESSALTOS INTERNOS + VISTAS DE MONTAGEM
// =====================================================================
module ressaltos_cesto() {
    // 4 ressaltos internos reais (1,5 x 3,5 mm de z = -231 ate z = -6 mm em 45/135/225/315°)
    color("Silver", 0.75) for (i = [0 : n_dentes - 1]) rotate([0, 0, ang_dente0 + i * 360 / n_dentes])
        intersection() {
            cesto_int_cone(dr = 0.2, z0 = z_fundo, z1 = z_prat);
            difference() {
                translate([r_cesto_z(z_fundo) - dente_proj - 3, -dente_t/2, z_fundo])
                    cube([20, dente_t, H - mdf]);
                cesto_int_cone(dr = -dente_proj, z0 = z_fundo - 1, z1 = z_prat + 1);
            }
        }
}

module fundo_e_parede() {
    color("Gainsboro", 0.35) {
        translate([0, 0, z_fundo - cesto_par])
            cylinder(r = r_cesto_z(z_fundo) + cesto_par, h = cesto_par, $fn = 120);
        difference() {
            cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 75, fn = 160);
            cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 76, fn = 160);
            // Abertura frontal de corte visual (-80..+80° nao recorta, so recorta setor lateral p/ ver dentro)
            translate([R_cesto - 5, 0, furo_z]) rotate([0, 90, 0]) cylinder(d = furo_d, h = 14, $fn = 64);
        }
    }
    ressaltos_cesto();
}

module disco_vidro() {
    color("SteelBlue", 0.32) {
        translate([0, 0, gap]) linear_extrude(height = t) disco2d();
        translate([0, 0, gap + t]) cupula_separada();
    }
}

module montagem_ped() {
    fundo_e_parede();
    suportes_parede();
    ref_apoio_frontal();
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    cubo_disco();
    disco_cima(false);
    color("Gold") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
}

module montagem_aberta() {
    color("Gainsboro", 0.45) translate([0, 0, z_fundo - cesto_par])
        cylinder(r = r_cesto_z(z_fundo) + cesto_par, h = cesto_par, $fn = 120);
    ressaltos_cesto();
    suportes_parede();
    ref_apoio_frontal();
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    cubo_disco();
    disco_vidro();
}

module corte() {   // corte vertical passando por 1 suporte de parede (180° = -X), 608ZZ, motor excentrico e bola
    intersection() {
        union() {
            fundo_e_parede();
            suportes_parede();
            ref_apoio_frontal();
            anel();
            circulo_motor();
            cubo_disco();
            disco_cima(false);
            for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
            color("Gold", 0.7) translate([xc, 20, bola_d/2]) sphere(d = bola_d, $fn = 48);
        }
        translate([-140, 0, -250]) cube([280, 140, 350]);
    }
}

module centro_corte() {
    intersection() {
        union() {
            anel();
            suporte_motor();
            motor_e_flange();
            cubo_disco();
            color("Peru", 0.85) translate([0, 0, gap]) linear_extrude(height = t) disco2d();
            color("SteelBlue", 0.85) translate([0, 0, gap + t]) cupula_separada();
        }
        translate([-80, 0, -120]) cube([160, 80, 180]);
    }
}

module centro_explodido() {
    translate([0, 0, -55]) color("DimGray") translate([-ecc_mot, 0, z_mot - mot_l]) cylinder(d = mot_d, h = mot_l, $fn = 48);
    translate([0, 0, -55]) color("Silver") {
        translate([0, 0, z_mot]) cylinder(d = mot_boss_d, h = mot_boss_h, $fn = 32);
        translate([0, 0, z_mot + mot_boss_h]) cylinder(d = 6, h = mot_eixo_l - mot_boss_h, $fn = 20);
    }
    translate([0, 0, -25]) suporte_motor();
    anel();
    translate([0, 0, 22]) {
        color("LightSteelBlue") {
            translate([0, 0, z_fl - fl_t - fl_hub_h]) cylinder(d = fl_hub_d, h = fl_hub_h, $fn = 32);
            translate([0, 0, z_fl - fl_t]) cylinder(d = fl_d, h = fl_t, $fn = 48);
        }
        color("DimGray") for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl - fl_t - 2]) {
            cylinder(d = 5.5, h = 2, $fn = 16);
            cylinder(d = 3, h = fl_t + 2 + pino_l, $fn = 12);
        }
        color("Silver") for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl])
            cylinder(d = 6.35, h = 2.4, $fn = 6);
    }
    translate([0, 0, 48]) cubo_disco();
    translate([0, 0, 72]) color("Peru") translate([0, 0, gap]) linear_extrude(height = t) disco2d();
    translate([0, 0, 96]) color("SteelBlue") translate([0, 0, gap + t]) cupula_separada();
}

// =====================================================================
// 8. PECAS ORIENTADAS P/ IMPRESSAO SEM SUPORTE (base plana em z = 0!)
// =====================================================================
module suporte_parede_imp() {
    // De cabeca p/ baixo apoiado no topo plano z = z_prat (-6 mm) -> 100% plano na PEI, ZERO suporte!
    translate([-(sup_r_in + 9.5), 0, z_prat])
        rotate([180, 0, 0]) suporte_parede();
}
module mancal_608_imp()    { translate([-r_rol, 0, 0]) mancal_608(); }
module bucha_608_imp()     { bucha_608(); }
module suporte_motor_imp() { translate([0, 0, -mdf]) rotate([180, 0, 0]) suporte_motor(); }
module cubo_imp()          { translate([0, 0, gap]) rotate([180, 0, 0]) cubo_disco(); }

module bandeja_imp() {   // TODAS as 11 pecas juntas numa bandeja compacta (~180 x 145 mm) na A1, ZERO suporte!
    // 3 suportes curvos de parede na faixa superior (20 x 34 x 36 mm cada!)
    for (i = [0 : 2])
        translate([-55 + i * 32, 46, 0]) suporte_parede_imp();
    // 3 mancais 608ZZ na faixa inferior esquerda
    for (i = [0 : 2])
        translate([-58 + i * 26, -38, 0]) mancal_608_imp();
    // 3 buchas 608 ao lado dos mancais
    for (i = [0 : 2])
        translate([16, -54 + i * 16, 0]) bucha_608_imp();
    // Adaptador do motor Ø 72 mm no canto inferior direito
    translate([62, -32, 0]) suporte_motor_imp();
    // Cubo deslizante Ø 50 mm no canto superior direito
    translate([62, 42, 0]) cubo_imp();
}

// Mascara esqueletica 2D do gabarito do tabuleiro inferior (anel 5 mm + aneis dos 19 furos + 6 raios)
module skeleton_inf_2d() {
    union() {
        // Anel externo Ø 224 mm de 5,0 mm de largura
        difference() {
            circle(r = R_disco, $fn = 240);
            circle(r = R_disco - 5.0, $fn = 240);
        }
        // Anel central em torno do furo Ø 28 mm (d = 37,0 mm)
        circle(d = furo_cen_inf + 9.0, $fn = 72);
        // 4 aneis Ø 11,0 mm nos 4x M3 do motor (r = 31 mm, 0/90/180/270°)
        for (a = [0 : 90 : 270]) rotate(a)
            translate([mot_fix_r, 0]) circle(d = 11.0, $fn = 36);
        // 3 conjuntos 608ZZ (60/180/300°): anel Ø 32 + 2 aneis Ø 11 + barra tangencial 5,0 mm
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) {
            translate([r_rol, 0]) circle(d = 32.0, $fn = 64);
            for (sy = [-1, 1]) translate([r_rol, sy * manc_y_fix]) circle(d = 11.0, $fn = 36);
            translate([r_rol - 2.5, -manc_y_fix]) square([5.0, 2 * manc_y_fix]);
        }
        // 3 aneis Ø 12,0 mm nos 3x M3 dos suportes de parede (90/180/270°, r = 102 -> encostam no anel externo!)
        for (a = ang_sup) rotate(a)
            translate([sup_r_furo, 0]) circle(d = 12.0, $fn = 36);
        // 2 aneis Ø 12,0 mm nos 2x M3 frontais ((+102, +-22) -> encostam no anel externo!)
        for (sy = [-1, 1])
            translate([front_fix_x, sy * front_fix_y]) circle(d = 12.0, $fn = 36);
        // 6 raios estruturais de 4,5 mm (0/60/90/180/270/300°) de r = 14 ate R_disco
        for (a = [0, 60, 90, 180, 270, 300]) rotate(a)
            translate([furo_cen_inf/2, -2.25]) square([R_disco - furo_cen_inf/2, 4.5]);
    }
}

// Pelicula esqueletica ultraleve (0,40 mm = 2 camadas de 0,20 mm) p/ riscar tabuleiro inferior Ø 224 mm + 19 furos
module gabarito_inferior_imp() {
    linear_extrude(height = 0.40)
        intersection() {
            skeleton_inf_2d();
            base_inferior_2d();
        }
}

// =====================================================================
// 9. BATERIA DE VERIFICACAO CGAL: TODOS OS PARES DEVEM SAIR VAZIO!
// =====================================================================
module teste_colisoes() {
    // 1. Mancal 608ZZ x rolamento 608ZZ de largura completa (rol_l = 7,0 mm -> folga axial 0,15 mm/lado nos ressaltos!)
    intersection() {
        mancal_608();
        translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 48);
    }
    // 2. Mancal 608ZZ x disco superior MDF (4,75 mm livre abaixo de z = 17!)
    intersection() {
        mancal_608();
        translate([0, 0, gap]) linear_extrude(height = t) disco2d();
    }
    // 3. Mancal 608ZZ x tabuleiro inferior MDF (senta plano em z = 0)
    intersection() {
        mancal_608();
        translate([0, 0, -mdf]) linear_extrude(height = mdf - 0.02) rotate(-ang_ped) base_inferior_2d();
    }
    // 4. Rolamento 608ZZ x tabuleiro inferior MDF (passa no furo Ø 24 mm, fundo em z = -5)
    intersection() {
        translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 48);
        rotate(-ang_ped) anel();
    }
    // 5. Adaptador do motor x tabuleiro inferior MDF (senta em z = -6 mm)
    intersection() {
        suporte_motor();
        translate([0, 0, -mdf + 0.02]) linear_extrude(height = mdf) base_inferior_2d();
    }
    // 6. Flange rigida 6 mm x tabuleiro inferior MDF (passa no furo Ø 28 mm)
    intersection() {
        union() {
            translate([0, 0, z_fl - fl_t - fl_hub_h]) cylinder(d = fl_hub_d, h = fl_hub_h, $fn = 36);
            translate([0, 0, z_fl - fl_t]) cylinder(d = fl_d, h = fl_t, $fn = 48);
        }
        anel();
    }
    // 7. Flange rigida 6 mm + 2 porcas M3 sobre a aba + eixo real x cubo_disco (folga 2 mm + alivio porcas/eixo!)
    intersection() {
        union() {
            translate([0, 0, z_fl - fl_t]) cylinder(d = fl_d, h = fl_t, $fn = 48);
            for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl])
                cylinder(d = 6.35, h = 2.4, $fn = 6);
            translate([0, 0, z_mot + mot_boss_h]) cylinder(d = 5.9, h = mot_eixo_l - mot_boss_h, $fn = 24);
        }
        cubo_disco();
    }
    // 8. Suportes de parede (90/180/270°) x tabuleiro inferior MDF (sentam planos em z = -6,3 mm)
    intersection() {
        suportes_parede();
        translate([0, 0, -mdf + 0.02]) linear_extrude(height = mdf) base_inferior_2d();
    }
    // 9. Suportes de parede (90/180/270°) x 4 ressaltos internos do cesto (45/135/225/315° -> 45° livres!)
    intersection() {
        suportes_parede();
        ressaltos_cesto();
    }
    // 10. Mancal 608ZZ (em r = 60!) x bola na cavidade (r = 92,5, z = 20 -> 7,5 mm livres!)
    intersection() {
        mancal_608();
        translate([xc, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    }
    // 11. Adaptador do motor x rolamentos 608ZZ (nos 3 angulos 60/180/300°)
    intersection() {
        suporte_motor();
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped)
            translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 32);
    }
    // 12. Suportes de parede x parede externa do cesto (costas contidas exatamente no cone interno!)
    intersection() {
        suportes_parede();
        difference() {
            cesto_int_cone(dr = cesto_par + 5, z0 = z_fundo, z1 = 10);
            cesto_int_cone(dr = 0.02, z0 = z_fundo - 1, z1 = 11);
        }
    }
    // 13. Suportes de parede x rolamentos 608ZZ (em 180° -> 23 mm livres!)
    intersection() {
        suportes_parede();
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped)
            translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 32);
    }
    // 14. Disco superior MDF (Ø 224) x parede conica real do cesto (folga radial ~2,4 mm!)
    intersection() {
        translate([0, 0, gap]) linear_extrude(height = t) disco2d();
        difference() {
            cesto_int_cone(dr = cesto_par + 5, z0 = 0, z1 = 50);
            cesto_int_cone(dr = 0, z0 = -1, z1 = 51);
        }
    }
    // 15. Motor real JGB37-520 (Ø 36,4 + ressalto Ø 11,8 + eixo) x suporte_motor (afasta 0,05 mm face z_mot!)
    intersection() {
        suporte_motor();
        union() {
            translate([-ecc_mot, 0, z_mot - mot_l - 0.05]) cylinder(d = mot_d, h = mot_l, $fn = 64);
            translate([0, 0, z_mot]) cylinder(d = mot_boss_d, h = mot_boss_h, $fn = 36);
            translate([0, 0, z_mot + mot_boss_h]) cylinder(d = 5.9, h = mot_eixo_l - mot_boss_h, $fn = 24);
        }
    }
    // 16. 2 pinos de arraste M3 (0°/180°, Ø 3,0) x cubo_disco (furos deslizantes Ø 3,6) e disco superior MDF
    intersection() {
        for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl])
            cylinder(d = 3.0, h = pino_l, $fn = 16);
        union() {
            cubo_disco();
            translate([0, 0, gap]) linear_extrude(height = t) disco2d();
        }
    }
    // 17. Bucha PETG (CAD Ø 8,10 x 6,75 mm) x mancal_608() + anel do 608ZZ:
    //     bucha_od = 8,10 inclui compensacao empirica de contracao -0,35 mm da A1 (imprime ~7,75 mm p/ furo real 7,8 mm);
    //     por isso o anel de referencia usa max(rol_id, bucha_od) + 0,05 enquanto mancal_608() e testado em escala 1:1!
    intersection() {
        translate([r_rol - bucha_h/2, 0, z_eixo]) rotate([0, 90, 0]) bucha_608();
        union() {
            mancal_608();
            translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) difference() {
                cylinder(d = rol_d, h = rol_l, $fn = 48);
                translate([0, 0, -1]) cylinder(d = max(rol_id, bucha_od) + 0.05, h = rol_l + 2, $fn = 48);
            }
        }
    }
}

if (peca == "pedestal_montagem")       montagem_ped();
else if (peca == "aberta")             montagem_aberta();
else if (peca == "corte")              corte();
else if (peca == "centro")             centro_corte();
else if (peca == "explodido")          centro_explodido();
else if (peca == "dxf2d_inferior")     base_inferior_2d();
else if (peca == "suporte_parede_imp") suporte_parede_imp();
else if (peca == "mancal_608_imp")     mancal_608_imp();
else if (peca == "bucha_608_imp")      bucha_608_imp();
else if (peca == "suporte_motor_imp")  suporte_motor_imp();
else if (peca == "cubo_imp")           cubo_imp();
else if (peca == "bandeja_imp")        bandeja_imp();
else if (peca == "gabarito_inferior_imp") gabarito_inferior_imp();
else if (peca == "pedestal")           { pedestal(); color("Orange") suporte_parede(); }
else if (peca == "teste_colisoes")     teste_colisoes();
