// =====================================================================
// Robo de tenis de mesa - APOIO 608ZZ, MOTOR EXCENTRICO E CAIXAO MORTO v2 - 04/12/2026
// Arquitetura atualizada p/ Kit c/ 2 tabuleiros MDF 6 mm x 25 cm (DEC-044 / DEC-046):
//   - TABULEIRO INFERIOR INTEIRO em MDF 6 mm (Ø 230 mm, z = -6..0 mm), elevado em
//     H = 155 mm (DEC-034) por 4 suportes curvos de parede -> deixa TODO o
//     "caixao morto" (149 mm livres abaixo) aberto p/ motor, encoder e fiacao!
//   - APOIO DO DISCO SUPERIOR: 4 rolamentos 608ZZ (8x22x7 mm) em mancais aparafusados
//     no tabuleiro inferior (r = 52 mm, 45/135/225/315°), usando eixo M3 + bucha PETG
//     (zero colisao com z = 0) rolando sob pista de PETG (1,5 mm) colada no disco superior.
//   - MOTOR JGB37-520 (eixo Ø 6 mm EXCENTRICO 7,0 mm, 6x M3 em Ø 31 mm): fixado sob o
//     tabuleiro inferior por adaptador PETG compacto (8 mm, imprime sem suporte), com
//     flange rigida 6 mm (Ø 22, h = 12 mm, furos M3 em Ø 16 mm) passando pelo furo Ø 28 mm
//     e acoplamento deslizante (2x M3 x 12 mm, folga vertical 2 mm) -> ZERO carga axial no eixo!
//
// Unidades: mm. z = 0 = face de cima do tabuleiro inferior (piso da bola).
// Precisa de 10_disco_v1.scad na mesma pasta.
//
// peca: "pedestal_montagem"  (montagem completa: cesto + caixao morto + 2 discos + motor + 608ZZ)
//     | "aberta"             (sem parede do cesto, disco superior translucido)
//     | "corte"              (corte vertical passando pelo centro, 608ZZ, suportes e caixao morto)
//     | "centro"             (zoom em corte no motor JGB37-520 excentrico, flange 6 mm e cubo)
//     | "explodido"          (vista explodida vertical do conjunto central)
//     | "dxf2d_inferior"     (perfil 2D 1:1 do TABULEIRO INFERIOR MDF 6 mm p/ corte / DXF / SVG)
//     | "mancal_608_imp"     (IMPRIMIR 4x em PETG — mancal do 608ZZ, plano z=0, zero suporte)
//     | "bucha_608_imp"      (IMPRIMIR 4x em PETG — bucha Ø 7,9 x Ø 3,3 p/ eixo M3 no 608ZZ)
//     | "suporte_parede_imp" (IMPRIMIR 4x em PETG — suporte curvo de parede H=155, zero suporte)
//     | "suporte_motor_imp"  (IMPRIMIR 1x em PETG — adaptador excentrico 7 mm JGB37-520, zero suporte)
//     | "cubo_imp"           (IMPRIMIR 1x em PETG — cubo deslizante c/ 3 porcas M3, zero suporte)
//     | "pista_imp"          (IMPRIMIR 1x em PETG — pista de rolamento r 46-58 x 1,5 mm)
//     | "bandeja_imp"        (todas as pecas imprimiveis juntas na mesa da Bambu Lab A1)
//     | "pedestal"           (alias legado: 1 suporte de parede + 1 mancal 608ZZ montados)
//     | "teste_colisoes"     (bateria CGAL de colisao: DEVE SAIR VAZIO!)
// =====================================================================
include <10_disco_v1.scad>
peca = "pedestal_montagem";      // desliga a montagem do 10_disco_v1.scad
t    = 6;                        // MDF 6 mm (Kit c/ 2 tabuleiros 25 cm) -> gap = 17,0 mm

/* [Tabuleiro inferior e Caixao Morto (H = 155 mm — DEC-034)] */
mdf       = 6;                   // espessura real do tabuleiro inferior MDF 6 mm
H         = 155;                 // face superior do tabuleiro inferior ate fundo interno do cesto
n_ped     = 4;
ang_ped   = 45;                  // 45° / 135° / 225° / 315° (livra u_cesto em 0° e caixa eletrica em 180°)
r_sup_furo = 104;                // raio dos 4 parafusos M3 escareados que prendem o tabuleiro nos suportes

/* [Rolamento 608ZZ (8 x 22 x 7 mm) + Mancal + Pista PETG] */
rol_d      = 22;                 // diametro externo do 608ZZ
rol_id     = 8;                  // furo interno do 608ZZ
rol_l      = 7;                  // largura do 608ZZ
r_rol      = 52;                 // raio da pista de apoio (Ø 104 mm; 100% sob a zona macica r <= 70)
pista_t    = 1.5;                // pista PETG colada sob o disco superior
pista_r_in = r_rol - 6;          // 46 mm
pista_r_ex = r_rol + 6;          // 58 mm
furo_608_d = 24;                 // furo Ø 24 mm no MDF inferior (passa base do 608ZZ c/ 1 mm de folga)
manc_y_fix = 18;                 // parafusos M3 do mancal em +-18 mm tangencial (6 mm de MDF ate o furo Ø 24)
manc_folga = 0.8;                // folga lateral entre 608ZZ e bochecha (ressalto central encosta so no anel interno)
manc_boch  = 4.2;                // espessura de cada bochecha do mancal
bucha_od   = 7.90;               // diametro externo da bucha PETG (encaixe deslizante justo no 608ZZ Ø 8)
bucha_id   = 3.30;               // furo interno p/ parafuso M3 x 20-25 mm

/* [Insertos M3 (padrao do projeto: Ø 4,0 x 6,7 mm)] */
ins_d = 4.0;
ins_p = 6.7;

/* [Motor JGB37-520 (eixo excentrico 7 mm, 6x M3 em Ø 31) + Flange rigida 6 mm] */
ecc_mot     = 7.0;               // EXCENTRICIDADE real do JGB37-520 (conferir 6,8-7,0 mm no paquimetro!)
mot_d       = 37.0;              // diametro da caixa de reducao
mot_l       = 68.0;              // comprimento total aprox. (redutor + motor + encoder Hall)
mot_boss_d  = 12.0;              // ressalto em volta do eixo
mot_boss_h  = 5.5;               // altura do ressalto acima da face do redutor
mot_eixo_l  = 21.0;              // ponta do eixo acima da face do redutor (5,5 boss + 15,5 eixo Ø 6)
mot_pcd     = 31.0;              // circulo dos 6 furos roscados M3 na face do redutor
mot_placa_t = 8.0;               // espessura da placa adaptadora PETG sob o MDF (z = -14..-6 mm)
mot_saia_h  = 10.0;              // colar de apoio ao redor da caixa Ø 37 (z = -24..-14 mm)
mot_fix_r   = 31.0;              // raio dos 4 parafusos M3 escareados que prendem o adaptador no MDF (0/90/180/270°)
furo_cen_inf = 28.0;             // furo central Ø 28 mm no MDF inferior (passa a flange Ø 22 ja montada!)

/* [Flange rigida 6 mm (foto real: Ø 22, h = 12 mm, furos M3 em Ø 16 mm)] */
fl_d      = 22.0;                // diametro da aba da flange
fl_t      = 2.0;                 // espessura da aba da flange
fl_hub_d  = 10.0;                // diametro do cubo da flange (com parafuso Allen lateral)
fl_hub_h  = 10.0;                // altura do cubo da flange (total 12 mm)
pino_r    = 8.0;                 // raio dos furos M3 da flange (circulo Ø 16 mm)
z_mot     = -mdf - mot_placa_t;  // -14,0 mm (face superior do redutor)
z_eixo_top = z_mot + mot_eixo_l; // +7,0 mm (ponta do eixo Ø 6 mm)
z_fl      = 6.0;                 // topo da aba da flange (cubo de z = -6 a +4; aba de z = +4 a +6 mm)
folga_v   = 2.0;                 // vao vertical entre flange (z=6) e cubo_disco (z=8) -> ZERO carga axial no motor!
pino_l    = 10.0;                // comprimento do pino M3 x 12 acima da flange (z = 6..16 mm -> 1 mm livre do MDF!)
cubo_d    = 30.0;
cubo_aba_d = 50.0;
cubo_aba_t = 3.0;

/* [Derivados] */
z_disco = gap;                            // 17,0 mm (face inferior do disco superior MDF 6 mm)
z_eixo  = z_disco - pista_t - rol_d/2;    // +4,5 mm (eixo do 608ZZ -> topo 15,5; fundo -6,5)
z_prat  = -mdf;                           // -6,0 mm (face inferior do tabuleiro inferior)
z_fundo = -H;                             // -155,0 mm (fundo interno do cesto)

echo(str("608ZZ eixo z = ", z_eixo, " mm | disco sup z = ", z_disco, "..", z_disco + t,
         " mm | motor face z = ", z_mot, " mm | flange topo z = ", z_fl, " mm | caixao morto = ", H - mdf, " mm"));

// =====================================================================
// 1. TABULEIRO INFERIOR INTEIRO EM MDF 6 mm (2D 1:1 + 3D)
// =====================================================================
module base_inferior_2d() {
    difference() {
        circle(r = R_disco, $fn = 240);                                      // Ø 230 mm (recortado do tabuleiro Ø 250)
        circle(d = furo_cen_inf, $fn = 72);                                  // furo central Ø 28 mm (passa flange Ø 22)
        // 4 furos M3 escareados p/ adaptador do motor (r = 31 mm em 0/90/180/270°)
        for (a = [0 : 90 : 270]) rotate(a) translate([mot_fix_r, 0]) circle(d = 3.4, $fn = 24);
        // 4 conjuntos em 45°/135°/225°/315°: furo Ø 24 p/ 608ZZ + 2x M3 do mancal + 1x M3 do suporte de parede
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) {
            translate([r_rol, 0]) circle(d = furo_608_d, $fn = 64);          // Ø 24 mm (base do 608ZZ)
            for (sy = [-1, 1]) translate([r_rol, sy * manc_y_fix]) circle(d = 3.4, $fn = 24); // 2x M3 mancal
            translate([r_sup_furo, 0]) circle(d = 3.4, $fn = 24);            // 1x M3 suporte de parede
        }
    }
}

module anel() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    color("BurlyWood") translate([0, 0, -mdf]) linear_extrude(height = mdf) base_inferior_2d();
}

// =====================================================================
// 2. MANCAL DO ROLAMENTO 608ZZ (4x, aparafusado em z = 0) + BUCHA M3->8 mm
// =====================================================================
module mancal_608() {
    x_in0  = r_rol - rol_l/2 - manc_folga - manc_boch;   // 43,5 mm
    x_in1  = r_rol - rol_l/2 - manc_folga;               // 47,7 mm
    x_out0 = r_rol + rol_l/2 + manc_folga;               // 56,3 mm
    x_out1 = r_rol + rol_l/2 + manc_folga + manc_boch;   // 60,5 mm
    w_rad  = x_out1 - x_in0;                             // 17,0 mm
    y_slot = 12.5;                                       // vao 25 mm (folga 1,5 mm p/ 608ZZ Ø 22)
    y_ext  = 23.5;                                       // abas laterais p/ parafusos em y = +-18
    h_base = 4.5;
    h_boch = 11.2;                                       // 4,3 mm abaixo da pista (z = 15,5)

    difference() {
        intersection() {
            union() {
                // 2 abas laterais de fixacao no MDF (y = -23,5..-12,5 e +12,5..+23,5)
                for (sy = [-1, 1])
                    translate([x_in0, sy > 0 ? y_slot : -y_ext, 0])
                        cube([w_rad, y_ext - y_slot, h_base]);
                // 2 bochechas ligando as abas e subindo ate o eixo (z = 4,5 mm)
                for (bx = [x_in0, x_out0]) {
                    translate([bx, -y_ext, 0]) cube([manc_boch, 2 * y_ext, h_base]);
                    hull() {
                        translate([bx, -11.5, 0]) cube([manc_boch, 23.0, h_base]);
                        translate([bx, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 12.5, h = manc_boch, $fn = 36);
                    }
                }
                // Ressaltos internos Ø 11,5 mm (encostam SOMENTE no anel interno do 608ZZ, livrando o anel externo!)
                translate([x_in1 - 0.01, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 11.5, h = manc_folga + 0.01, $fn = 32);
                translate([x_out0 - manc_folga, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 11.5, h = manc_folga + 0.01, $fn = 32);
            }
            // Garante base 100% plana em z = 0 (evita que a base do arco Ø 12,5 vaze 1,75 mm abaixo de z = 0!)
            translate([x_in0 - 2, -y_ext - 2, 0]) cube([w_rad + 4, 2 * y_ext + 4, 30]);
        }
        // Furo do eixo M3 (passa pelas 2 bochechas e pela bucha PETG dentro do 608ZZ)
        translate([x_in0 - 1, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = 3.4, h = w_rad + 2, $fn = 24);
        // Nicho sextavado de porca M3 capturada na bochecha interna (chave 5,5 -> d = 6,55 mm; fundo em z = +1,65 > 0!)
        translate([x_in0 - 0.5, 0, z_eixo]) rotate([0, 90, 0]) rotate([0, 0, 30])
            cylinder(d = 6.55, h = 2.6, $fn = 6);
        // 2 furos M3 de fixacao no tabuleiro inferior MDF (y = +-18 mm)
        for (sy = [-1, 1])
            translate([r_rol, sy * manc_y_fix, -1]) cylinder(d = 3.4, h = h_base + 2, $fn = 24);
    }
}

module bucha_608() {   // bucha PETG que adapta parafuso M3 ao furo Ø 8 mm do 608ZZ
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
// 3. SUPORTE CURVO DE PAREDE (4x, fixa o tabuleiro inferior em H = 155 mm)
// =====================================================================
module suporte_parede() {
    z_top = z_prat;        // -6,0 mm (encosta na face inferior do tabuleiro MDF)
    z_bot = z_prat - 50;   // -56,0 mm (50 mm de altura -> caixao morto 100% livre abaixo!)
    ang_s = 10.0;          // +-10° (~41 mm de largura na parede do cesto)
    r_in_s = 92.0;         // prateleira de 25 mm sob a borda do MDF (r = 92..117 mm)
    par_w  = 5.0;          // espessura da costa curva contra o cesto

    difference() {
        union() {
            // Costa curva acompanhando a parede interna do cesto (R_cesto = 117 mm)
            translate([0, 0, z_bot]) rotate(-ang_s) rotate_extrude(angle = 2 * ang_s, $fn = 180)
                translate([R_cesto - par_w, 0]) square([par_w, z_top - z_bot]);
            // Prateleira superior sob o MDF (8 mm espessura: z = -14..-6 mm)
            translate([0, 0, z_top - 8]) rotate(-ang_s) rotate_extrude(angle = 2 * ang_s, $fn = 180)
                translate([r_in_s, 0]) square([R_cesto - r_in_s, 8]);
            // 2 nervuras laterais em mao-francesa (deixam canal central y = -9..+9 livre p/ parafusos na parede!)
            for (sy = [-1, 1]) hull() {
                translate([r_in_s + 1, sy > 0 ? 9 : -14, z_top - 8]) cube([R_cesto - par_w - r_in_s, 5, 0.5]);
                translate([R_cesto - par_w - 1, sy > 0 ? 9 : -14, z_bot]) cube([2, 5, 1]);
            }
            // Face plana interna no canal central p/ arruela/porca M4 ou rebite assentar reto
            translate([R_cesto - par_w - 2.5, -8.5, z_bot + 3]) cube([4.0, 17.0, z_top - 8 - z_bot - 3]);
        }
        // Garante que nada ultrapasse o raio interno do cesto R_cesto
        translate([0, 0, z_bot - 2]) difference() {
            cylinder(r = R_cesto + 15, h = 80, $fn = 180);
            translate([0, 0, -1]) cylinder(r = R_cesto, h = 82, $fn = 180);
        }
        // Inserto M3 no topo da prateleira (r = 104 mm, recebe parafuso M3 escareado por cima do MDF)
        translate([r_sup_furo, 0, z_top - ins_p]) cylinder(d = ins_d, h = ins_p + 1, $fn = 24);
        // 2 furos horizontais Ø 4,4 mm na parede do cesto (M4 + arruela larga ou rebite 4 mm)
        for (zf = [z_top - 20, z_top - 38])
            translate([R_cesto - 15, 0, zf]) rotate([0, 90, 0]) cylinder(d = 4.4, h = 22, $fn = 24);
        // 2 rasgos p/ abracadeira de nylon (5,2 x 2,6 mm — DEC-040) nas nervuras p/ prender cabos no caixao morto
        for (sy = [-1, 1])
            translate([R_cesto - 13, sy > 0 ? 8 : -15, z_top - 28]) cube([2.6, 7.0, 5.2]);
    }
}

module pedestal() {   // mantem nome legado p/ compatibilidade com 12_lamina_v1 e 13_defletor_v1
    color("Orange") suporte_parede();
    color("DarkOrange") mancal_608();
}

// =====================================================================
// 4. PISTA DE ROLAMENTO PETG (colada sob o disco superior MDF 6 mm)
// =====================================================================
module pista() {
    color("SteelBlue") translate([0, 0, z_disco - pista_t]) difference() {
        cylinder(r = pista_r_ex, h = pista_t, $fn = 144);
        translate([0, 0, -1]) cylinder(r = pista_r_in, h = pista_t + 2, $fn = 144);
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
        // Cabeca do M3 x 8-10 mm fica rebaixada abaixo de z = -6 mm -> topo 100% plano contra o MDF!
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
    // 2 pinos de arraste = 2x M3 x 12 mm montados por baixo da flange (z = 4..16 mm -> 1 mm livre do MDF!)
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
//    3 nichos de porca M3 capturada (30/150/270°, r = 20 mm) + 2 furos Ø 3,6 p/ pinos
// =====================================================================
module cubo_disco() {
    z_c0 = z_fl + folga_v;   // +8,0 mm (folga vertical de 2,0 mm acima da flange em z = 6,0!)
    color("SteelBlue") difference() {
        union() {
            translate([0, 0, z_c0]) cylinder(d = cubo_d, h = gap - z_c0, $fn = 64);
            translate([0, 0, gap - cubo_aba_t]) cylinder(d = cubo_aba_d, h = cubo_aba_t, $fn = 72);
        }
        // 2 furos deslizantes Ø 3,6 mm p/ os pinos M3 x 12 da flange (em 0° e 180°, r = 8 mm)
        for (a = [0, 180]) rotate(a) translate([pino_r, 0, z_c0 - 0.5]) {
            cylinder(d = 3.6, h = gap - z_c0 + 1.5, $fn = 24);
            // Alivio opcional Ø 6,8 x 2,2 mm na entrada (caso use porca trava sobre a flange)
            cylinder(d = 6.8, h = 2.2, $fn = 24);
        }
        // Alivio central Ø 8 mm (livra ponta do eixo Ø 6 em z = 7 mm e permite sacar facilmente)
        translate([0, 0, z_c0 - 0.5]) cylinder(d = 8.0, h = 4.0, $fn = 32);
        // 3 furos M3 alinhados com 10_disco_v1.scad (ang_fix_sand = [30, 150, 270], r = 20 mm)
        for (a = ang_fix_sand) rotate(a) translate([r_fix_sand, 0, gap - cubo_aba_t - 0.5]) {
            cylinder(d = 3.4, h = cubo_aba_t + 1.5, $fn = 24);
            // Rebaixo sextavado raso p/ travar porca M3 por baixo (facilita apertar a cupula por cima!)
            rotate([0, 0, 30]) cylinder(d = 6.55, h = 1.6, $fn = 6);
        }
    }
}

// =====================================================================
// 7. VISTAS DE MONTAGEM, CORTE, EXPLODIDO, BANDEJA A1 E TESTE DE COLISAO
// =====================================================================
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
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    pista();
    cubo_disco();
    disco_cima(false);
    color("Gold") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
}

module montagem_aberta() {
    color("Gainsboro", 0.45) translate([0, 0, z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    pista();
    cubo_disco();
    disco_vidro();
}

module corte() {   // corte vertical passando por 1 suporte de parede + 1 mancal 608ZZ + motor excentrico
    intersection() {
        union() {
            fundo_e_parede();
            rotate(-ang_ped) anel();
            circulo_motor();
            pista();
            cubo_disco();
            rotate(-ang_ped) disco_cima(false);
            for (i = [0 : n_ped - 1]) rotate(i * 360 / n_ped) { pedestal(); rolamento(); }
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
            pista();
            color("Peru", 0.85) translate([0, 0, gap]) linear_extrude(height = t) disco2d();
            color("SteelBlue", 0.85) translate([0, 0, gap + t]) cupula_separada();
        }
        translate([-75, 0, -120]) cube([150, 75, 180]);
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

// Pecas orientadas p/ impressao SEM SUPORTE (base plana em z = 0)
module mancal_608_imp()     { translate([-r_rol, 0, 0]) mancal_608(); }
module bucha_608_imp()      { bucha_608(); }
module suporte_parede_imp() { translate([0, 0, z_prat]) rotate([180, 0, 0]) translate([-104, 0, 0]) suporte_parede(); }
module suporte_motor_imp()  { translate([0, 0, -mdf]) rotate([180, 0, 0]) suporte_motor(); }
module cubo_imp()           { translate([0, 0, gap]) rotate([180, 0, 0]) cubo_disco(); }
module pista_imp()          { translate([0, 0, -(z_disco - pista_t)]) pista(); }

module bandeja_imp() {   // cabe tudo junto numa unica bandeja da Bambu Lab A1 (256 x 256 mm)
    // Pista PETG Ø 116 mm no canto superior esquerdo (com cubo + 4 buchas aproveitando o centro livre!)
    translate([-55, 55, 0]) {
        pista_imp();
        cubo_imp();
        for (a = [45 : 90 : 315]) rotate(a) translate([34, 0, 0]) bucha_608_imp();
    }
    // Adaptador do motor Ø 72 mm no canto superior direito
    translate([65, 65, 0]) suporte_motor_imp();
    // 4 mancais 608ZZ na faixa inferior esquerda
    for (i = [0 : 3]) translate([-95 + i * 26, -55, 0]) mancal_608_imp();
    // 4 suportes de parede na faixa inferior direita
    for (i = [0 : 1]) for (j = [0 : 1])
        translate([42 + i * 48, -32 - j * 54, 0]) rotate([0, 0, 90]) suporte_parede_imp();
}

// Bateria de verificacao CGAL: TODOS os pares devem resultar VAZIO!
module teste_colisoes() {
    // 1. Mancal 608ZZ x rolamento 608ZZ (folga 0,8 mm nas faces laterais; ressalto toca so no anel interno)
    intersection() {
        mancal_608();
        translate([r_rol - rol_l/2 + 0.05, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l - 0.1, $fn = 48);
    }
    // 2. Mancal 608ZZ x pista PETG (4,3 mm livre)
    intersection() { mancal_608(); pista(); }
    // 3. Mancal 608ZZ x tabuleiro inferior MDF (senta em z = 0)
    intersection() { mancal_608(); translate([0, 0, -mdf]) linear_extrude(height = mdf - 0.02) base_inferior_2d(); }
    // 4. Rolamento 608ZZ x tabuleiro inferior MDF (passa no furo Ø 24 mm)
    intersection() {
        translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 48);
        rotate(-ang_ped) anel();
    }
    // 5. Adaptador do motor x tabuleiro inferior MDF (senta em z = -6 mm)
    intersection() { suporte_motor(); translate([0, 0, -mdf + 0.02]) linear_extrude(height = mdf) base_inferior_2d(); }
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
    // 8. Suporte de parede x tabuleiro inferior MDF (senta em z = -6 mm)
    intersection() { suporte_parede(); translate([0, 0, -mdf + 0.02]) linear_extrude(height = mdf) rotate(-ang_ped) base_inferior_2d(); }
    // 9. Mancal 608ZZ x bola na cavidade (r = 95, z = 20)
    intersection() { mancal_608(); translate([95, 0, bola_d/2]) sphere(d = bola_d, $fn = 48); }
    // 10. Adaptador do motor x rolamento 608ZZ (no angulo mais proximo: 135°/225°)
    intersection() {
        suporte_motor();
        for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped)
            translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0, 90, 0]) cylinder(d = rol_d, h = rol_l, $fn = 32);
    }
}

if (peca == "pedestal_montagem")       montagem_ped();
else if (peca == "aberta")             montagem_aberta();
else if (peca == "corte")              corte();
else if (peca == "centro")             centro_corte();
else if (peca == "explodido")          centro_explodido();
else if (peca == "dxf2d_inferior")     base_inferior_2d();
else if (peca == "mancal_608_imp")     mancal_608_imp();
else if (peca == "bucha_608_imp")      bucha_608_imp();
else if (peca == "suporte_parede_imp") suporte_parede_imp();
else if (peca == "suporte_motor_imp")  suporte_motor_imp();
else if (peca == "cubo_imp")           cubo_imp();
else if (peca == "pista_imp")          pista_imp();
else if (peca == "bandeja_imp")        bandeja_imp();
else if (peca == "pedestal")           pedestal();
else if (peca == "teste_colisoes")     teste_colisoes();
