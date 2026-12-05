// =====================================================================
// Robo de tenis de mesa - APOIO 3x 608ZZ, PEDESTAIS NO FUNDO E MOTOR EXCENTRICO v3 - 04/12/2026
// Arquitetura fechada p/ Kit c/ 2 tabuleiros MDF 6 mm x 25 cm (DEC-044 / DEC-049):
//   - ZERO FUROS NA PAREDE LATERAL DO CESTO: uma base auxiliar de MDF (espessura
//     parametrizavel mdf_fundo = 6 mm) e presa no fundo interno do cesto, e 3 PEDESTAIS
//     VERTICAIS EM T (143 mm p/ mdf_fundo = 6, perto da borda r = 93..113 mm, 60/180/300°)
//     sustentam o TABULEIRO INFERIOR INTEIRO em H = 155 mm -> centro do caixao morto
//     (Ø 186 x 143 mm) 100% livre p/ motor, encoder e fiacao!
//   - APOIO DO DISCO SUPERIOR: 3 rolamentos 608ZZ (8x22x7 mm) a 120° (tripe isostatico,
//     60°/180°/300°) afastados ate r = 63 mm (Ø 126 mm; 6,5 mm dentro da zona macica
//     antes das cavidades em r = 73 mm), rolando DIRETO NA LAMINA DO MDF 6 mm (SEM pista
//     PETG -> z_eixo = +6,0 mm, fundo do 608ZZ em z = -5,0 mm nem vaza sob o MDF!).
//     Eixo M3 x 20-25 + bucha PETG Ø 7,9 x Ø 3,3 (bucha_608_imp) p/ livrar z = 0.
//   - MOTOR JGB37-520 (eixo Ø 6 mm EXCENTRICO 7,0 mm, 6x M3 em Ø 31 mm): fixado sob o
//     tabuleiro inferior por adaptador PETG compacto (8 mm + colar 10 mm, zero suporte),
//     flange rigida 6 mm (Ø 22, h = 12 mm) subindo pelo furo Ø 28 mm e 2 pinos deslizantes
//     M3 x 12 mm no cubo_imp (folga vertical 2 mm) -> ZERO carga axial no eixo!
//
// Unidades: mm. z = 0 = face de cima do tabuleiro inferior (piso da bola).
// Precisa de 10_disco_v1.scad na mesma pasta.
//
// peca: "pedestal_montagem"  (montagem completa: cesto + MDF fundo + 3 pedestais + 2 discos + motor + 3x 608ZZ)
//     | "aberta"             (sem parede do cesto, disco superior translucido)
//     | "corte"              (corte vertical passando por 1 pedestal, 608ZZ, motor excentrico e bola)
//     | "centro"             (zoom em corte no motor JGB37-520 excentrico, flange 6 mm, pinos e cubo)
//     | "explodido"          (vista explodida vertical do conjunto central)
//     | "dxf2d_inferior"     (perfil 2D 1:1 do TABULEIRO INFERIOR MDF 6 mm — 18 contornos, so furos redondos)
//     | "pedestal_fundo_imp" (IMPRIMIR 3x em PETG — pedestal T vertical deitado nas costas, zero suporte)
//     | "mancal_608_imp"     (IMPRIMIR 3x em PETG — mancal do 608ZZ em r = 63 mm, plano z=0, zero suporte)
//     | "bucha_608_imp"      (IMPRIMIR 3x em PETG — bucha Ø 7,9 x Ø 3,3 p/ eixo M3 no 608ZZ)
//     | "suporte_motor_imp"  (IMPRIMIR 1x em PETG — adaptador excentrico 7 mm JGB37-520, zero suporte)
//     | "cubo_imp"           (IMPRIMIR 1x em PETG — cubo deslizante c/ 3 porcas M3, zero suporte)
//     | "bandeja_imp"        (TODAS as 11 pecas imprimiveis juntas na mesa da Bambu Lab A1, zero suporte)
//     | "pedestal"           (alias legado: 1 pedestal + 1 mancal 608ZZ montados)
//     | "teste_colisoes"     (bateria CGAL de colisao: DEVE SAIR VAZIO!)
// =====================================================================
include <10_disco_v1.scad>
peca = "pedestal_montagem";      // desliga a montagem do 10_disco_v1.scad
t    = 6;                        // MDF 6 mm (Kit c/ 2 tabuleiros 25 cm) -> gap = 17,0 mm

/* [Tabuleiro inferior, MDF no fundo e Caixao Morto (H = 155 mm — DEC-034 / DEC-049)] */
mdf        = 6;                  // espessura real do tabuleiro inferior MDF 6 mm
mdf_fundo  = 6;                  // espessura do pedaco de MDF fixado no fundo do cesto (ajustar se usar 9/12/15!)
H          = 155;                // face superior do tabuleiro inferior ate fundo interno do cesto
n_ped      = 3;                  // tripe isostatico (120°): sempre apoia 100% os 3 rolamentos!
ang_ped    = 60;                 // 60° / 180° / 300° (simetrico em relacao a saida 0°; livra painel frontal 0°!)
r_ped_out  = 113;                // costas do pedestal (4 mm livre da parede R_cesto=117 -> absorve conicidade!)
r_ped_furo = 103;                // raio dos 3 parafusos M3 escareados que travam o tabuleiro inferior nos pedestais

/* [Rolamento 608ZZ (8 x 22 x 7 mm) direto na lamina do MDF — SEM pista PETG] */
rol_d      = 22;                 // diametro externo do 608ZZ
rol_id     = 8;                  // furo interno do 608ZZ
rol_l      = 7;                  // largura do 608ZZ
r_rol      = 63;                 // raio de apoio afastado (Ø 126 mm; rolamento em 59,5..66,5 -> 6,5 mm aquem da cavidade!)
pista_t    = 0;                  // 0 mm: rola direto sobre a lamina dura do tabuleiro MDF (DEC-049)
furo_608_d = 24;                 // furo Ø 24 mm no MDF inferior (passa base do 608ZZ em z = -5 mm c/ 1 mm de folga)
manc_y_fix = 18;                 // parafusos M3 do mancal em +-18 mm tangencial (6 mm de MDF ate o furo Ø 24)
manc_folga = 0.8;                // folga lateral entre 608ZZ e bochecha (ressalto toca so o anel interno)
manc_boch  = 4.2;                // espessura de cada bochecha do mancal
bucha_od   = 7.90;               // diametro externo da bucha PETG (encaixe justo no furo Ø 8 do 608ZZ)
bucha_id   = 3.30;               // furo interno p/ parafuso M3 x 20-25 mm

/* [Insertos M3 (padrao do projeto: Ø 4,0 x 6,7 mm)] */
ins_d = 4.0;
ins_p = 6.7;

/* [Motor JGB37-520 (eixo excentrico 7 mm, 6x M3 em Ø 31) + Flange rigida 6 mm] */
ecc_mot      = 7.0;              // EXCENTRICIDADE real do JGB37-520 (conferir 6,8-7,0 mm no paquimetro!)
mot_d        = 37.0;             // diametro da caixa de reducao
mot_l        = 68.0;             // comprimento total aprox. (redutor + motor + encoder Hall)
mot_boss_d   = 12.0;             // ressalto em volta do eixo
mot_boss_h   = 5.5;              // altura do ressalto acima da face do redutor
mot_eixo_l   = 21.0;             // ponta do eixo acima da face do redutor (5,5 boss + 15,5 eixo Ø 6)
mot_pcd      = 31.0;             // circulo dos 6 furos roscados M3 na face do redutor
mot_placa_t  = 8.0;              // espessura da placa adaptadora PETG sob o MDF (z = -14..-6 mm)
mot_saia_h   = 10.0;             // colar de apoio ao redor da caixa Ø 37 (z = -24..-14 mm)
mot_fix_r    = 31.0;             // raio dos 4 parafusos M3 escareados que prendem o adaptador no MDF (0/90/180/270°)
furo_cen_inf = 28.0;             // furo central Ø 28 mm no MDF inferior (passa a flange Ø 22 ja montada!)

/* [Flange rigida 6 mm (foto real: Ø 22, h = 12 mm, furos M3 em Ø 16 mm)] */
fl_d       = 22.0;               // diametro da aba da flange
fl_t       = 2.0;                // espessura da aba da flange
fl_hub_d   = 10.0;               // diametro do cubo da flange (com parafuso Allen lateral)
fl_hub_h   = 10.0;               // altura do cubo da flange (total 12 mm)
pino_r     = 8.0;                // raio dos furos M3 da flange (circulo Ø 16 mm)
z_mot      = -mdf - mot_placa_t; // -14,0 mm (face superior do redutor)
z_eixo_top = z_mot + mot_eixo_l; // +7,0 mm (ponta do eixo Ø 6 mm)
z_fl       = 6.0;                // topo da aba da flange (cubo z = -6..+4; aba z = +4..+6 mm)
folga_v    = 2.0;                // vao vertical livre entre flange (z=6) e cubo_disco (z=8) -> ZERO carga axial!
pino_l     = 10.0;               // pino M3 x 12 acima da flange (z = 6..16 mm -> 1 mm livre do MDF!)
cubo_d     = 30.0;
cubo_aba_d = 50.0;
cubo_aba_t = 3.0;

/* [Derivados] */
z_disco      = gap;                         // 17,0 mm (face laminada inferior do disco superior MDF 6 mm)
z_eixo       = z_disco - pista_t - rol_d/2; // +6,0 mm (eixo do 608ZZ -> topo 17,0; fundo -5,0!)
z_prat       = -mdf;                        // -6,0 mm (face inferior do tabuleiro inferior)
z_fundo      = -H;                          // -155,0 mm (fundo interno do cesto)
z_base_fundo = z_fundo + mdf_fundo;         // -149,0 mm (topo do pedaco de MDF fixado no fundo do cesto)
ped_h        = z_prat - z_base_fundo;       // 143,0 mm (altura exata dos 3 pedestais entre os dois MDFs)

echo(str("3x 608ZZ em r = ", r_rol, " mm (Ø ", 2*r_rol, " mm) | z_eixo = +", z_eixo,
         " mm | fundo 608ZZ = ", z_eixo - rol_d/2, " mm | ped_h = ", ped_h, " mm (mdf_fundo=", mdf_fundo, ")"));

// =====================================================================
// 1. TABULEIRO INFERIOR INTEIRO EM MDF 6 mm (2D 1:1 + 3D)
//    18 contornos: Ø 230 + centro Ø 28 + 3x Ø 24 (608ZZ) + 4x M3 motor + 6x M3 mancal + 3x M3 pedestal
// =====================================================================
module base_inferior_2d() {
    difference() {
        circle(r = R_disco, $fn = 240);                                      // Ø 230 mm (recortado do tabuleiro Ø 250)
        circle(d = furo_cen_inf, $fn = 72);                                  // furo central Ø 28 mm (passa flange Ø 22)
        // 4 furos M3 escareados p/ adaptador do motor (r = 31 mm em 0/90/180/270°)
        for (a = [0 : 90 : 270]) rotate(a) translate([mot_fix_r, 0]) circle(d = 3.4, $fn = 24);
        // 3 conjuntos a 120° (60°/180°/300°): furo Ø 24 p/ 608ZZ + 2x M3 do mancal + 1x M3 do pedestal
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) {
            translate([r_rol, 0]) circle(d = furo_608_d, $fn = 64);          // Ø 24 mm (base do 608ZZ em z = -5)
            for (sy = [-1, 1]) translate([r_rol, sy * manc_y_fix]) circle(d = 3.4, $fn = 24); // 2x M3 mancal
            translate([r_ped_furo, 0]) circle(d = 3.4, $fn = 24);            // 1x M3 pedestal no fundo
        }
    }
}

module anel() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    color("BurlyWood") translate([0, 0, -mdf]) linear_extrude(height = mdf) base_inferior_2d();
}

// =====================================================================
// 2. MANCAL DO ROLAMENTO 608ZZ (3x em r = 63 mm, z_eixo = +6,0 mm) + BUCHA
// =====================================================================
module mancal_608() {
    x_in0  = r_rol - rol_l/2 - manc_folga - manc_boch;   // 54,5 mm
    x_in1  = r_rol - rol_l/2 - manc_folga;               // 58,7 mm
    x_out0 = r_rol + rol_l/2 + manc_folga;               // 67,3 mm
    x_out1 = r_rol + rol_l/2 + manc_folga + manc_boch;   // 71,5 mm (5,0 mm livre da bola!)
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
                // Ressaltos internos Ø 11,5 mm (encostam SOMENTE no anel interno do 608ZZ!)
                translate([x_in1 - 0.01, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 11.5, h = manc_folga + 0.01, $fn = 32);
                translate([x_out0 - manc_folga, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 11.5, h = manc_folga + 0.01, $fn = 32);
            }
            // Garante base 100% plana em z = 0
            translate([x_in0 - 2, -y_ext - 2, 0]) cube([w_rad + 4, 2 * y_ext + 4, 30]);
        }
        // Furo do eixo M3 (passa pelas 2 bochechas e pela bucha PETG dentro do 608ZZ)
        translate([x_in0 - 1, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 3.4, h = w_rad + 2, $fn = 24);
        // Nicho sextavado de porca M3 capturada na bochecha interna (chave 5,5 -> d = 6,55 mm; fundo z = +3,25!)
        translate([x_in0 - 0.5, 0, z_eixo]) rotate([0, 90, 0]) rotate([0, 0, 30])
            cylinder(d = 6.55, h = 2.6, $fn = 6);
        // 2 furos M3 de fixacao no tabuleiro inferior MDF (y = +-18 mm)
        for (sy = [-1, 1])
            translate([r_rol, sy * manc_y_fix, -1]) cylinder(d = 3.4, h = h_base + 2, $fn = 24);
    }
}

module bucha_608() {   // bucha PETG que adapta parafuso M3 (Ø 3) ao furo central Ø 8 mm do 608ZZ
    difference() {
        cylinder(d = bucha_od, h = rol_l + 2 * manc_folga - 0.2, $fn = 40);  // 8,4 mm
        translate([0, 0, -1]) cylinder(d = bucha_id, h = 12, $fn = 24);
    }
}

module rolamento() {
    color("Silver") translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) difference() {
        cylinder(d = rol_d, h = rol_l, $fn = 48);
        translate([0, 0, -1]) cylinder(d = rol_id, h = rol_l + 2, $fn = 32);
    }
    color("SteelBlue") translate([r_rol - (rol_l + 2 * manc_folga - 0.2)/2, 0, z_eixo])
        rotate([0, 90, 0]) bucha_608();
    color("DimGray") translate([r_rol - 10.5, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 3, h = 22, $fn = 16);
}

// =====================================================================
// 3. PEDESTAL VERTICAL EM T APOIADO NO MDF DO FUNDO (3x, ZERO furo lateral!)
//    Costas planas em r = 113 mm (imprime deitado nas costas com ZERO suporte!)
//    Altura automatica = H - mdf - mdf_fundo (143 mm p/ mdf_fundo = 6 mm)
// =====================================================================
module pedestal_fundo() {
    x_back  = r_ped_out;       // 113,0 mm (face plana das costas -> mesa PEI na impressao!)
    web_t   = 5.0;             // espessura da aba traseira (r = 108..113)
    col_w   = 24.0;            // largura da coluna (y = -12..+12)
    rib_t   = 6.0;             // espessura da nervura central em T (y = -3..+3)
    r_in    = 93.0;            // borda interna da nervura (deixa Ø 186 mm livres no centro!)
    top_h   = 8.5;             // bloco superior sob o tabuleiro inferior (recebe inserto M3 em r = 103)
    foot_h  = 8.0;             // pe inferior sobre o MDF do fundo (recebe 2 parafusos madeira/M4 em y = +-17)
    foot_w  = 46.0;            // largura total do pe (y = -23..+23)
    foot_in = 91.0;            // ponta interna do pe

    difference() {
        union() {
            // Costa traseira plana (face x = x_back vai deitada na PEI -> zero suporte!)
            translate([x_back - web_t, -col_w/2, z_base_fundo])
                cube([web_t, col_w, ped_h]);
            // Nervura central em T ao longo de toda a altura (rigidez radial altissima!)
            translate([r_in, -rib_t/2, z_base_fundo])
                cube([x_back - r_in, rib_t, ped_h]);
            // Bloco superior sob o tabuleiro inferior (z = -14,5..-6,0 mm) + chanfro 45° de transicao
            translate([r_in, -col_w/2, z_prat - top_h])
                cube([x_back - r_in, col_w, top_h]);
            hull() {
                translate([r_in, -col_w/2, z_prat - top_h]) cube([x_back - r_in, col_w, 0.5]);
                translate([x_back - web_t, -col_w/2, z_prat - top_h - 14]) cube([web_t, col_w, 0.5]);
            }
            // Pe inferior alargado sobre o MDF do fundo (2 orelhas laterais + maos-francesas 45°)
            translate([foot_in, -foot_w/2, z_base_fundo])
                cube([x_back - foot_in, foot_w, foot_h]);
            // Maos-francesas 45° nas costas (continuam 100% planas na face x = x_back -> zero suporte!)
            hull() {
                translate([x_back - web_t, -foot_w/2, z_base_fundo]) cube([web_t, foot_w, foot_h]);
                translate([x_back - web_t, -col_w/2, z_base_fundo + 24]) cube([web_t, col_w, 0.5]);
            }
            // Reforco diagonal frontal do pe
            hull() {
                translate([foot_in, -col_w/2, z_base_fundo]) cube([x_back - foot_in, col_w, foot_h]);
                translate([r_in, -rib_t/2, z_base_fundo + 22]) cube([x_back - r_in, rib_t, 0.5]);
            }
        }
        // Inserto M3 no topo (r = 103 mm, recebe M3 x 14 escareado por cima do tabuleiro inferior)
        translate([r_ped_furo, 0, z_prat - ins_p]) cylinder(d = ins_d, h = ins_p + 1, $fn = 24);
        // 2 furos Ø 4,2 mm nas orelhas do pe (parafusar na madeira/MDF do fundo c/ parafuso madeira ou M4!)
        for (sy = [-1, 1])
            translate([102.0, sy * 17.0, z_base_fundo - 1]) cylinder(d = 4.2, h = foot_h + 2, $fn = 24);
        // 2 rasgos p/ abracadeira de nylon (5,2 x 2,6 mm — DEC-040) na nervura p/ organizar fios no caixao morto
        for (zf = [z_prat - 45, z_base_fundo + 45])
            translate([r_in + 4.5, -rib_t/2 - 1, zf]) cube([2.6, rib_t + 2, 5.2]);
    }
}

module pedestal() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    color("Orange") pedestal_fundo();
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
        for (a = [30 : 60 : 330])
            translate([-ecc_mot + (mot_pcd/2) * cos(a), (mot_pcd/2) * sin(a), z_mot - 1]) {
                cylinder(d = 3.4, h = mot_placa_t + 2, $fn = 24);
                translate([0, 0, 4.8]) cylinder(d = 6.0, h = mot_placa_t, $fn = 24);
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
    // Ressalto Ø 12 mm + eixo Ø 6 mm EM (0, 0)
    color("Silver") {
        translate([0, 0, z_mot]) cylinder(d = mot_boss_d, h = mot_boss_h, $fn = 36);
        translate([0, 0, z_mot + mot_boss_h]) cylinder(d = 6, h = mot_eixo_l - mot_boss_h, $fn = 24);
    }
    // Flange rigida 6 mm (foto real: Ø 22, aba 2 mm, cubo Ø 10 x 10 mm, 4 furos M3 em Ø 16 mm)
    color("LightSteelBlue") {
        translate([0, 0, z_fl - fl_t - fl_hub_h]) cylinder(d = fl_hub_d, h = fl_hub_h, $fn = 36);
        translate([0, 0, z_fl - fl_t]) difference() {
            cylinder(d = fl_d, h = fl_t, $fn = 48);
            for (a = [0 : 90 : 270]) rotate(a) translate([pino_r, 0, -1]) cylinder(d = 3.1, h = fl_t + 2, $fn = 16);
        }
    }
    // 2 pinos de arraste = 2x M3 x 12 mm presos na flange (de baixo p/ cima) deslizando livres no cubo!
    color("DimGray") for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_fl - fl_t - 2.0]) {
        cylinder(d = 5.5, h = 2.0, $fn = 20);
        cylinder(d = 3.0, h = fl_t + 2.0 + pino_l, $fn = 16);
    }
}

module circulo_motor() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    suporte_motor();
    motor_e_flange();
}

// =====================================================================
// 6. CUBO DESLIZANTE DO DISCO SUPERIOR (sanduiche c/ cupula via 3x M3)
// =====================================================================
module cubo_disco() {
    z_c0 = z_fl + folga_v;   // +8,0 mm (folga vertical livre de 2,0 mm acima da flange em z = 6,0!)
    color("SteelBlue") difference() {
        union() {
            translate([0, 0, z_c0]) cylinder(d = cubo_d, h = gap - z_c0, $fn = 64);
            translate([0, 0, gap - cubo_aba_t]) cylinder(d = cubo_aba_d, h = cubo_aba_t, $fn = 72);
        }
        // 2 furos lisos deslizantes Ø 3,6 mm p/ os 2 pinos M3 da flange (0° e 180°, r = 8 mm)
        for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_c0 - 0.5]) {
            cylinder(d = 3.6, h = gap - z_c0 + 1.5, $fn = 24);
            // Alivio Ø 6,8 x 2,6 mm na entrada (p/ porca M3 travando o parafuso por cima da aba da flange!)
            cylinder(d = 6.8, h = 2.6, $fn = 24);
        }
        // Alivio central Ø 8 mm (livra ponta do eixo Ø 6 em z = 7 mm)
        translate([0, 0, z_c0 - 0.5]) cylinder(d = 8.0, h = 4.0, $fn = 32);
        // 3 furos M3 alinhados com 10_disco_v1.scad (30/150/270°, r = 20 mm) + nichos sextavados de porca M3
        for (a = ang_fix_sand) rotate(a) translate([r_fix_sand, 0, gap - cubo_aba_t - 0.5]) {
            cylinder(d = 3.4, h = cubo_aba_t + 1.5, $fn = 24);
            rotate([0, 0, 30]) cylinder(d = 6.55, h = 1.6, $fn = 6);
        }
    }
}

// =====================================================================
// 7. MADEIRA DO FUNDO DO CESTO + PAREDE + VISTAS DE MONTAGEM / CORTE / BANDEJA
// =====================================================================
module madeira_fundo() {   // pedaco de MDF (espessura mdf_fundo) fixado no fundo interno do cesto
    color("Tan") translate([0, 0, z_fundo]) cylinder(r = R_disco - 1, h = mdf_fundo, $fn = 160);
}

module fundo_e_parede() {
    color("Gainsboro", 0.45) {
        translate([0, 0, z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
        rotate([0, 0, -100]) rotate_extrude(angle = 200, $fn = 200)
            translate([R_cesto, z_fundo - 3]) square([3, H + 70]);
    }
}

module disco_vidro() {
    color("SteelBlue", 0.32) {
        translate([0, 0, gap]) linear_extrude(height = t) disco2d();
        translate([0, 0, gap + t]) cupula_separada();
    }
}

module montagem_ped() {
    fundo_e_parede();
    madeira_fundo();
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    cubo_disco();
    disco_cima(false);
    color("Gold") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
}

module montagem_aberta() {
    color("Gainsboro", 0.45) translate([0, 0, z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
    madeira_fundo();
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    cubo_disco();
    disco_vidro();
}

module corte() {   // corte vertical passando por 1 pedestal (em 180° = -X!), 608ZZ, motor excentrico e bola
    intersection() {
        union() {
            fundo_e_parede();
            madeira_fundo();
            anel();
            circulo_motor();
            cubo_disco();
            disco_cima(false);
            for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
            color("Gold", 0.7) translate([95, 20, bola_d/2]) sphere(d = bola_d, $fn = 48);
        }
        translate([-140, 0, -200]) cube([280, 140, 300]);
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
    }
    translate([0, 0, 48]) cubo_disco();
    translate([0, 0, 72]) color("Peru") translate([0, 0, gap]) linear_extrude(height = t) disco2d();
    translate([0, 0, 96]) color("SteelBlue") translate([0, 0, gap + t]) cupula_separada();
}

// =====================================================================
// 8. PECAS ORIENTADAS P/ IMPRESSAO SEM SUPORTE (base plana em z = 0!)
// =====================================================================
module pedestal_fundo_imp() {
    // Deitado sobre a costa plana x = r_ped_out -> 0 suporte, maxima resistencia nas camadas!
    translate([-(z_base_fundo + ped_h/2), 0, r_ped_out])
        rotate([0, 90, 0]) pedestal_fundo();
}
module mancal_608_imp()    { translate([-r_rol, 0, 0]) mancal_608(); }
module bucha_608_imp()     { bucha_608(); }
module suporte_motor_imp() { translate([0, 0, -mdf]) rotate([180, 0, 0]) suporte_motor(); }
module cubo_imp()          { translate([0, 0, gap]) rotate([180, 0, 0]) cubo_disco(); }

module bandeja_imp() {   // TODAS as 11 pecas juntas numa unica bandeja da Bambu Lab A1 (256 x 256 mm!)
    // 3 pedestais em T deitados na metade superior (143 x 46 mm cada)
    for (i = [0 : 2])
        translate([-20, 82 - i * 52, 0]) pedestal_fundo_imp();
    // 3 mancais 608ZZ na faixa inferior esquerda
    for (i = [0 : 2])
        translate([-72 + i * 26, -80, 0]) mancal_608_imp();
    // 3 buchas 608 ao lado dos mancais
    for (i = [0 : 2])
        translate([8, -96 + i * 16, 0]) bucha_608_imp();
    // Adaptador do motor Ø 72 mm no canto inferior direito
    translate([68, -74, 0]) suporte_motor_imp();
    // Cubo deslizante Ø 50 mm na direita central
    translate([82, 22, 0]) cubo_imp();
}

// =====================================================================
// 9. BATERIA DE VERIFICACAO CGAL: TODOS OS PARES DEVEM SAIR VAZIO!
// =====================================================================
module teste_colisoes() {
    // 1. Mancal 608ZZ x rolamento 608ZZ (folga 0,8 mm nas faces laterais; ressalto toca so o anel interno)
    intersection() {
        mancal_608();
        translate([r_rol - rol_l/2 + 0.05, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l - 0.1, $fn = 48);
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
    // 7. Flange rigida 6 mm x cubo_disco (folga vertical 2 mm)
    intersection() {
        translate([0, 0, z_fl - fl_t]) cylinder(d = fl_d, h = fl_t, $fn = 48);
        cubo_disco();
    }
    // 8. Pedestal vertical x tabuleiro inferior MDF (senta em z = -6 mm)
    intersection() {
        pedestal_fundo();
        translate([0, 0, -mdf + 0.02]) linear_extrude(height = mdf) rotate(-ang_ped) base_inferior_2d();
    }
    // 9. Pedestal vertical x madeira do fundo (senta em z = -149 mm)
    intersection() {
        pedestal_fundo();
        translate([0, 0, z_fundo]) cylinder(r = R_disco, h = mdf_fundo - 0.02, $fn = 64);
    }
    // 10. Mancal 608ZZ (em r = 63!) x bola na cavidade (r = 95, z = 20 -> 5 mm livres!)
    intersection() {
        mancal_608();
        translate([95, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    }
    // 11. Adaptador do motor x rolamentos 608ZZ (nos 3 angulos 60/180/300°)
    intersection() {
        suporte_motor();
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped)
            translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 32);
    }
    // 12. Pedestal vertical x parede do cesto (4 mm livre da parede!)
    intersection() {
        pedestal_fundo();
        difference() {
            translate([0, 0, z_fundo]) cylinder(r = R_cesto + 5, h = H, $fn = 120);
            translate([0, 0, z_fundo - 1]) cylinder(r = R_cesto, h = H + 2, $fn = 120);
        }
    }
}

if (peca == "pedestal_montagem")       montagem_ped();
else if (peca == "aberta")             montagem_aberta();
else if (peca == "corte")              corte();
else if (peca == "centro")             centro_corte();
else if (peca == "explodido")          centro_explodido();
else if (peca == "dxf2d_inferior")     base_inferior_2d();
else if (peca == "pedestal_fundo_imp") pedestal_fundo_imp();
else if (peca == "mancal_608_imp")     mancal_608_imp();
else if (peca == "bucha_608_imp")      bucha_608_imp();
else if (peca == "suporte_motor_imp")  suporte_motor_imp();
else if (peca == "cubo_imp")           cubo_imp();
else if (peca == "bandeja_imp")        bandeja_imp();
else if (peca == "pedestal")           pedestal();
else if (peca == "teste_colisoes")     teste_colisoes();
