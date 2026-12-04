// =====================================================================
// Robo de tenis de mesa - MIRA B (revisao 2 — 03/12/2026)
// Servos DS3218 PRO ligados por bielas em paralelogramo 1:1 com 683ZZ
// (Opcao A corrigida: angulo de transmissao mu = 60..90 deg em todo o curso,
//  eliminando o ponto morto da v1!).
//
// Coordenadas no PIVO (no_pivo): x lateral (+x direita), y para cima,
// z para a frente (eixo da bola). tilt > 0 = para baixo; tilt < 0 = para cima.
//
// Melhorias desta revisao:
//   1. Bielas 1:1 com mu >= 60 deg (giro: alavanca para -z; incl.: para +z)
//      -> zero ponto morto, forca <= 1,15x, folga angular < 0,1 deg.
//   2. Conjunto fixo modular imprimivel na Bambu Lab A1 sem suportes pesados:
//      placa_cunha (cunha 1:20 + furo seguranca M4 DEC-032) + nariz_encaixe
//      (perfil beta 45 deg de 02_camara_beta.scad, trocavel!) + ponte_giro
//      (furos dos 608ZZ na vertical, mesa servo giro sem interferencia,
//       suporte XL4015 horizontal no lado -x com folga p/ fios).
//   3. Garfo corrigido: furo passante M8 + sextavado real de porca M8
//      (chave 13 -> d=15,36), batentes 608ZZ com furo interno Ø 14 e buchas
//      espacadoras de anel interno, suporte_servo_incl aparafusado e reforçado,
//      4 bracos radiais do colar (DEC-038) livres do servo da inclinacao.
//   4. Tubo movel definitivo (tubo_com_orelhas) integrando 02_camara_beta
//      + orelhas com rasgo para porca M8.
//   5. Batentes TPU separados com encaixe rabo-de-andorinha; cabos ajustados
//      para livrar u_cesto_def (y = -65) e testados contra corpo_v4 (3 ESCs).
//
// Seletores completos (peca = ...):
//   Montagens:  "b_montagem" | "b_zoom" | "b_explodido" | "b_explodido_pecas"
//               | "b_cabos"
//   Impressao:  "b_placa_cunha_imp" | "b_nariz_imp" | "b_ponte_imp"
//               | "b_garfo_imp" | "b_suporte_incl_imp" | "b_tubo_orelhas_imp"
//               | "b_biela_giro_imp" | "b_haste_incl_imp"
//               | "b_alavanca_incl_imp" | "b_came_incl_imp" | "b_buchas_imp"
//               | "b_batentes_tpu_imp"
//   Testes:     "b_t_sgiro_ponte" | "b_t_xl_ponte" | "b_t_sincl_suporte"
//               | "b_t_sgiro_garfo" | "b_t_sgiro_cabeca" | "b_t_biela"
//               | "b_t_sincl_cabeca" | "b_t_alav_garfo" | "b_t_sincl_fixo"
//               | "b_t_haste" | "b_t_haste_fixo" | "b_t_garfo_cabeca"
//               | "b_t_fixob_cabeca" | "b_t_garfo_fixo" | "b_t_came_fixo"
//               | "bt_giro" | "bt_incl" | "b_t_caboF" | "b_t_caboG"
//               | "b_t_caboH" | "b_t_caboH_fixo"
// =====================================================================

include <02_camara_beta.scad>

peca          = "b_montagem";
tilt          = 0;
giro          = 0;
explo         = 0;
mostrar_capas = true;

/* [Limites de movimento (graus)] */
giro_max = 30;
incl_min = -27;
incl_max = 32;

/* [Ferragens e tolerancias (calibrar em 01_cupom_teste.scad)] */
ins_d      = 4.0;      // furo inserto M3 (Ø 4,6 x 5,7)
ins_p      = 6.7;
m3_d       = 3.4;      // passagem M3
m3_cab     = 6.2;      // rebaixo cabeca M3
m8_d       = 8.4;      // passagem parafuso M8
m8_ch      = 13.3;     // chave M8 (DIN 933/934 = 13,0 + 0,3 folga)
m8_hex_d   = m8_ch / cos(30);  // ~15,36 mm (antes 14,6 nao cabia M8!)
m8_porca_h = 6.8;
m8_cab_h   = 5.6;

rol_d      = 22.0;     // 608ZZ nominal
rol_furo   = 22.15;    // sede impressa 608ZZ (ajustar no cupom)
rol_b      = 7.0;
eixo_d     = 8.0;
caixa_r    = 15.0;

r683_d     = 7.0;      // 683ZZ nominal
r683_furo  = 7.15;     // sede impressa 683ZZ (ajustar no cupom)
r683_b     = 3.0;

/* [Servo DS3218 PRO (conferir em docs/medicoes-reais.md)] */
sv_l        = 40.5;
sv_w        = 20.0;
sv_h        = 40.0;
sv_eixo     = 10.0;    // centro do eixo a 10 mm de uma ponta do corpo
sv_orelha_l = 54.5;
sv_orelha_t = 2.5;
sv_orelha_h = 28.0;    // altura das abas desde a base do corpo
furos_servo = [-14.5, 35.0];   // 49,5 mm entre pares; +-5 mm na largura
alav        = 22.0;    // raio efetivo do braco 25T (parametrizavel: 20/22/24/25)

/* [Encaixe padrao U em cunha 1:20 (alinhado com 09_item4_interface.scad)] */
pf_t       = 8.0;
z_placa    = -45.0;
placa_w    = 80.0;
placa_y0   = -45.0;
placa_y1   = 72.0;
u_trilho_w = 8.0;
trilho_p   = 8.0;
u_base_t   = 6.0;
folga_u    = 0.3;
cunha_m    = 1/40;     // estreita 1 mm a cada 40 mm por lado (1:20 total)
y_u1_m     = 46.0;
pino_y_m   = 38.0;     // furo opcional M4 seguranca (DEC-032)
pino_z_m   = z_placa - pf_t/2;
pino_d_m   = 4.2;

function meia_w_m(y) = placa_w/2 - (y_u1_m - min(y, y_u1_m)) * cunha_m;

/* [Geometria da ponte, garfo e orelhas] */
ponte_y0  = 50.0;
ponte_y1  = 76.0;      // 2x 608ZZ a 19 mm entre centros (DEC-021)
garfo_y0  = 36.0;      // barra de cima 7 mm (y 36..43): libera 3 mm sob a biela!
garfo_y1  = 43.0;
cubo_g_r  = 9.5;
orelha_x0 = 38.0;
orelha_x1 = 48.0;
braco_x0  = 50.0;
braco_x1  = 62.0;
braco_z   = 12.0;

/* [Colar redondo e tampa rente (fonte unica p/ 06 e 07 — DEC-022/037/038)] */
c3_r     = 104.0;
c2_t     = 1.8;
c2_r     = 10.0;
c2_zb    = -30.0;
c2_zf    = L + z_base - 1 - 4;   // 79 mm
folga_m  = 2.5;
ch_r     = 41.5;       // furo superior do colar: r = 41,5 + 1,8 + 2,5 = 45,8 mm
ch_y0    = 67.0;
ch_y1    = 114.0;
cesto_r  = 120.0;
z_parede = z_placa - pf_t - u_base_t;

/* [Cinematica das bielas 1:1 (Opcao A — mu = 60..90 deg)] */
// GIRO: servo em (27, 56, +10), corpo virado para tras (-z), alavanca para tras (-z)
gb_x  = 27.0;
gb_z  = 10.0;
gb_y  = 56.0;          // face do eixo; corpo y = 56..96 (livre do teto em y = 97,2)
fl_y  = gb_y + sv_h - sv_orelha_h;   // topo das abas (68,0); base das abas em fl_y - sv_orelha_t = 65,5
bi_y0 = 46.0;          // biela y = 46,0..49,5 (3 mm acima do garfo; 0,75 mm abaixo do braco 25T)
bi_t  = 3.5;
phi_g = atan2(gb_z, gb_x) - 90;      // ~-69,7 deg (perpendicular ao vetor servo -> pivo)

// INCLINACAO: servo em (+x, -57, +7), corpo virado p/ frente (+z, livra suporte_u e chanfro do colar!), alavanca p/ frente (+z)
ib_y  = -57.0;
ib_z  = 7.0;
fl_x  = braco_x1 - sv_h + sv_orelha_h;  // abas em x = 50,0..52,5
phi_i = atan2(ib_z, ib_y) - 90 - 2.5;   // ~80,5 deg (mu = 62,5..90 deg em -25..+30)
hi_x0 = braco_x1 + 9.0;                 // haste_incl x = 71,0..75,0
hi_t  = 4.0;

/* [XL4015 (51 x 26 x 15 mm) — HORIZONTAL no lado -x da ponte (DEC-037)] */
// Comprimento (51) ao longo de z, altura (26) ao longo de y, espessura (15) ao longo de x.
// Fica 8 mm acima do garfo, 22 mm abaixo do teto, r_xz <= 42,2 mm e fios saem livres p/ tras!
xl_l  = 51.0;          // eixo z
xl_w  = 26.0;          // eixo y
xl_h  = 15.0;          // eixo x
xl_x0 = -31.5;         // x: -31,5..-16,5 (parede interna em -16,5..-13,5 -> folga 1 mm p/ coluna da tampa!)
xl_y0 = 51.0;          // y: 51..77
xl_z0 = -28.0;         // z: -28..+23

/* [Batentes TPU (rabo-de-andorinha) — giro +-32,5 deg, incl -28/+33 deg] */
bat_g  = 57.0;
bat_i  = [14.0, 162.0];
came_a = 85.0;

/* [Colunas da tampa rente na ponte (y = 66)] */
tampa_cols = [[-8.0, -24], [8.0, -24]];

/* [Fixacao radial do colar no garfo (DEC-038)] */
// Reforco interno de 1,7 mm nos 4 furos do colar (parede local 3,5 mm p/ escareado M3 seguro)
col_ref_t = 1.7;
col_ri    = c3_r;
fix_col = [ // [lado x, y, z0, z1]
    [ 1,  40,   0, 12],
    [-1,  40,   0, 12],
    [ 1, -76, -10, 22],   // agora 10 mm ABAIXO do corpo do servo (y=-66..-46) -> zero colisao!
    [-1, -76,  -6,  6]
];
function col_ang(s, y) = atan2(y, s * sqrt(col_ri*col_ri - y*y));

// =====================================================================
// 1. UTILITARIOS E PECAS COMPRADAS (somente referencia visual / testes)
// =====================================================================
module de_lado2() { multmatrix([[0,0,1,0],[-1,0,0,0],[0,1,0,0],[0,0,0,1]]) children(); }
module meia2()    { intersection() { children(); translate([-300,-300,-300]) cube([300,600,600]); } }
module em_giro(g=giro) { no_pivo() rotate([0,g,0]) translate([0,0,L]) children(); }
module capa_frente_vista() { difference() { capa_solida(capa_parede); capa_solida(0); translate([0,0,z_base - 50]) cylinder(r=300, h=50 - 0.5); } }

module rol608() {
    color("Silver") difference() {
        cylinder(d=rol_d, h=rol_b, $fn=32);
        translate([0,0,-0.5]) cylinder(d=eixo_d, h=rol_b + 1, $fn=20);
    }
}
module rol683() {
    color("Silver") difference() {
        cylinder(d=r683_d, h=r683_b, center=true, $fn=24);
        cylinder(d=3.0, h=r683_b + 1, center=true, $fn=12);
    }
}
module parafuso_m8(comp) {
    color("Silver") {
        cylinder(d=8.0, h=comp, $fn=24);
        translate([0,0,-5.3]) cylinder(d=13.0/cos(30), h=5.3, $fn=6);
    }
}
module porca_m8() {
    color("Silver") difference() {
        cylinder(d=13.0/cos(30), h=6.5, $fn=6);
        translate([0,0,-1]) cylinder(d=8.0, h=9, $fn=24);
    }
}
module servo_sb() {   // eixo na origem saindo em +z; corpo em -z; comprimento em +x (-10..+30,5)
    color("#222222") translate([-sv_eixo, -sv_w/2, -sv_h]) cube([sv_l, sv_w, sv_h]);
    color("#333333") translate([-sv_eixo - (sv_orelha_l - sv_l)/2, -sv_w/2, -sv_h + sv_orelha_h]) cube([sv_orelha_l, sv_w, sv_orelha_t]);
    color("Silver") cylinder(d=6, h=4, $fn=20);
}
module braco_25t(p0, p1, ax="y") {
    r = ax == "y" ? [-90,0,0] : [0,90,0];
    color("Silver") hull() {
        translate(p0) rotate(r) cylinder(d=10, h=2.5, center=true, $fn=20);
        translate(p1) rotate(r) cylinder(d=6,  h=2.5, center=true, $fn=16);
    }
}
module xl4015_ref() {
    color("DarkGreen", 0.85) translate([xl_x0, xl_y0, xl_z0]) cube([xl_h, xl_w, xl_l]);
}
// Referencia fiel dos 3 ESCs na traseira do corpo_v4 (05_capa_frontal_v2.scad)
module escs_ref() {
    for (a = [30 + ang_sim, 150 + ang_sim, 245 + ang_sim]) rotate([0, 0, a]) translate([60.5, 0, z_base - 3.0])
        color("#1f4e78", 0.9) cube([24.0, 36.0, 6.2], center=true);
}
// Referencia fiel do suporte U do cesto (09_item4_interface.scad, desce ate y = -65)
module suporte_u() {
    w_ext = placa_w + 2*u_trilho_w;
    y_u0  = placa_y0 - 6;
    z_u0  = z_placa - pf_t - u_base_t;
    color("DimGray") difference() {
        union() {
            translate([-w_ext/2, y_u0, z_u0]) cube([w_ext, y_u1_m - y_u0, u_base_t + pf_t]);
            translate([-placa_w/2, y_u0, z_placa - 0.01]) cube([placa_w, y_u1_m - y_u0, 4.2]);
            translate([-38, y_u0 - 14, z_u0 - 10]) cube([76, y_u1_m - y_u0 + 14, 10.01]);
        }
        hull() {
            translate([-(meia_w_m(y_u1_m)+folga_u), y_u1_m+80, z_placa-pf_t-folga_u]) cube([2*(meia_w_m(y_u1_m)+folga_u), 0.01, pf_t+2*folga_u+0.5]);
            translate([-(meia_w_m(placa_y0)+folga_u), placa_y0-folga_u, z_placa-pf_t-folga_u]) cube([2*(meia_w_m(placa_y0)+folga_u), 0.01, pf_t+2*folga_u]);
        }
        hull() {
            translate([-(meia_w_m(y_u1_m)-7.5), y_u1_m+80, z_placa-1]) cube([2*(meia_w_m(y_u1_m)-7.5), 0.01, 10]);
            translate([-(meia_w_m(placa_y0)-7.5), placa_y0, z_placa-1]) cube([2*(meia_w_m(placa_y0)-7.5), 0.01, 10]);
        }
        translate([0, 0, z_u0 - 20]) cylinder(r=r_cano, h=40, $fn=64);
    }
}
module cesto() {
    translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) cylinder(r=cesto_r, h=400, center=true, $fn=180);
}

// =====================================================================
// 2. CONJUNTO FIXO MODULAR (placa_cunha + nariz_encaixe + ponte_giro)
// =====================================================================
ponte_fix_pts = [[-10, 54.5], [10, 54.5], [-10, 66.5], [10, 66.5]];
nariz_fix_angs = [30, 150, 270];
nariz_fix_r    = 28.0;

// 2A. Placa macho em cunha 1:20 (imprime deitada em z = z_placa - pf_t, ZERO suporte)
module placa_cunha() {
    color("Gainsboro") difference() {
        hull() {
            translate([-meia_w_m(y_u1_m), y_u1_m, z_placa - pf_t])
                cube([2*meia_w_m(y_u1_m), placa_y1 - y_u1_m, pf_t]);
            translate([-meia_w_m(placa_y0), placa_y0, z_placa - pf_t])
                cube([2*meia_w_m(placa_y0), 0.01, pf_t]);
        }
        // Passagem da bola
        translate([0, 0, z_placa - pf_t - 1]) cylinder(r=r_cano, h=pf_t + 2, $fn=96);
        // Rebaixo circular de centragem do nariz_encaixe (1,5 mm)
        translate([0, 0, z_placa - 1.5]) cylinder(r=r_nariz + 0.25, h=2.0, $fn=96);
        // 3 insertos M3 para prender o nariz_encaixe (entram pela frente)
        for (a = nariz_fix_angs) rotate([0, 0, a])
            translate([nariz_fix_r, 0, z_placa - ins_p]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);
        // Rasgo de centragem (chaveta 2 mm) da ponte_giro (absorve cisalhamento vertical!)
        translate([-12.2, 57.5, z_placa - 2.0]) cube([24.4, 6.4, 2.5]);
        // 4 furos M3 escareados/rebaixados pelas costas para aparafusar a ponte_giro
        for (p = ponte_fix_pts) translate([p[0], p[1], z_placa - pf_t - 0.5]) {
            cylinder(d=m3_d, h=pf_t + 2, $fn=16);
            cylinder(d=m3_cab, h=3.6, $fn=20);   // cabeca M3 100% rente atras
        }
        // Alojamento cego do pino/parafuso M4 de seguranca (+x, DEC-032)
        translate([meia_w_m(pino_y_m) - 9, pino_y_m, pino_z_m]) rotate([0, 90, 0])
            cylinder(d=pino_d_m, h=11, $fn=24);
    }
}

// 2B. Nariz destacavel com perfil 02_camara_beta (chanfro 45 deg + labio R 0,5)
module nariz_encaixe() {
    color("LightSteelBlue") difference() {
        union() {
            // Perfil beta completo (z_placa = u_tras = -45 ate labio)
            rotate_extrude($fn=120) nariz_2d();
            // Espiga de centragem que entra 1,4 mm na placa_cunha
            translate([0, 0, z_placa - 1.4]) difference() {
                cylinder(r=r_nariz, h=1.5, $fn=96);
                translate([0, 0, -0.5]) cylinder(r=r_cano, h=3, $fn=96);
            }
            // 3 orelhas de fixacao M3 na base do nariz (livres das abas do suporte U)
            for (a = nariz_fix_angs) rotate([0, 0, a]) hull() {
                translate([r_nariz - 2, 0, z_placa]) cylinder(d=9.0, h=4.2, $fn=24);
                translate([nariz_fix_r, 0, z_placa]) cylinder(d=9.0, h=4.2, $fn=24);
            }
        }
        translate([0, 0, z_placa - 2]) cylinder(r=r_cano, h=12, $fn=96);
        for (a = nariz_fix_angs) rotate([0, 0, a])
            translate([nariz_fix_r, 0, z_placa - 1]) cylinder(d=m3_d, h=7, $fn=16);
    }
}

// 2C. Servo do giro (eixo em [gb_x, gb_y, gb_z] apontando -y, corpo virado para -z!)
// Transformacao: rotZ(-90) -> (y, -x, z); rotX(90) -> (y, -z, -x) => corpo +x vira -z!
module servo_giro() {
    translate([gb_x, gb_y, gb_z]) rotate([90, 0, 0]) rotate([0, 0, -90]) servo_sb();
}
function giro_pin_a(g) = [alav * cos(phi_g - g), 0, alav * sin(phi_g - g)];
function giro_pin_b(g) = [gb_x + alav * cos(phi_g - g), 0, gb_z + alav * sin(phi_g - g)];
module braco_giro(g=giro) {
    p0 = [gb_x, gb_y - 4.5, gb_z];
    p1 = [gb_x + alav*cos(phi_g - g), gb_y - 4.5, gb_z + alav*sin(phi_g - g)];
    braco_25t(p0, p1, "y");
}

// Perfil 2D do rabo-de-andorinha (encaixe dos batentes TPU)
module rabo_andorinha_2d(w=4.4, w2=6.0, h=2.6) {
    polygon([[-w/2, 0], [w/2, 0], [w2/2, h], [-w2/2, h]]);
}

// 2D. Ponte do giro + mesa do servo de giro + suporte horizontal do XL4015
// Imprime DEITADA em y = ponte_y0 (50) -> furos dos 608ZZ 100% VERTICAIS e redondos!
module ponte_giro() {
    mesa_y0 = fl_y - sv_orelha_t - 4.0;   // 61,5..65,5 (apoia por baixo das abas 65,5..68,0!)
    color("Gainsboro") difference() {
        union() {
            // Corpo da ponte (y = 50..66) ligando placa_cunha (z = -45) a caixa dos 608ZZ (z = 0)
            hull() {
                translate([-caixa_r, ponte_y0, z_placa]) cube([2*caixa_r, 66 - ponte_y0, 1]);
                translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=66 - ponte_y0, $fn=48);
            }
            // Flange traseiro de apoio contra a placa_cunha (y = 50..71) + chaveta 2 mm
            translate([-caixa_r, ponte_y0, z_placa]) cube([2*caixa_r, 21.0, 9.0]);
            translate([-12.0, 57.7, z_placa - 1.9]) cube([24.0, 6.0, 2.0]);
            // Caixa alta dos 2x 608ZZ (y = 50..76)
            translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=ponte_y1 - ponte_y0, $fn=48);

            // --- Mesa do servo do giro (lado +x, corpo virado p/ -z) ---
            // Chapa de apoio sob as abas (y = 61,5..65,5) + nervura ate a caixa (y = 50..65,5)
            hull() {
                translate([0, ponte_y0 + 11.5, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=4.0, $fn=48);
                translate([gb_x - sv_w/2 - 3.5, mesa_y0, gb_z - 37.5]) cube([sv_w + 6.5, 4.0, sv_orelha_l + 1.0]);
            }
            translate([caixa_r - 2, ponte_y0, -14]) cube([gb_x - sv_w/2 - 1 - caixa_r + 2, mesa_y0 - ponte_y0 + 4.0, 28]);
            // 4 ressaltos de insertos M3 sob as abas (furos em gb_z - furos_servo!)
            for (f = furos_servo, s = [-5, 5])
                translate([gb_x + s, mesa_y0 - (ins_p - 4.0) - 0.5, gb_z - f])
                    rotate([-90,0,0]) cylinder(d=8.2, h=ins_p + 0.5, $fn=24);

            // --- Suporte HORIZONTAL do XL4015 (lado -x, x=-31,5..-16,5, y=51..77, z=-28..+23) ---
            // Parede interna encostada na ponte/caixa (x = -16,5..-13,5 -> folga 1 mm p/ coluna da tampa em -12,5!)
            translate([xl_x0 + xl_h, xl_y0 - 1.0, xl_z0 - 1.0]) cube([3.0, xl_w + 1.0, xl_l - 4.0]);
            // Base inferior onde o XL4015 apoia (y = 50..51 -> nivelada com ponte_y0 p/ imprimir sem suporte!)
            translate([xl_x0 - 2.0, ponte_y0, xl_z0 - 1.0]) cube([xl_h + 5.0, xl_y0 - ponte_y0, xl_l - 2.0]);
            // Borda externa baixa (retencao lateral em -x com 0,2 mm de folga p/ encaixe suave)
            translate([xl_x0 - 2.0, ponte_y0, xl_z0 + 4.0]) cube([1.8, 10.0, xl_l - 12.0]);
            // Ligacao estrutural com a caixa 608ZZ e ponte (nivelada em y = ponte_y0)
            translate([-caixa_r - 1.5, ponte_y0, -24]) cube([4.0, 16.0, 34.0]);
        }

        // Sedes dos 2x 608ZZ (y = 50..57 e y = 69..76) + furo central Ø 14 (passa a bucha Ø 12 livre)
        for (y = [ponte_y0, ponte_y1 - rol_b])
            translate([0, y - 0.05, 0]) rotate([-90,0,0]) cylinder(d=rol_furo, h=rol_b + 0.1, $fn=48);
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(d=14.0, h=40, $fn=32);

        // 4 insertos M3 traseiros (ligacao com placa_cunha)
        for (p = ponte_fix_pts) translate([p[0], p[1], z_placa - 0.5])
            cylinder(d=ins_d, h=ins_p + 0.5, $fn=16);

        // 2 insertos M3 no topo da ponte (y = 66) para prender tampa_rente POR CIMA (facil acesso!)
        for (p = tampa_cols) translate([p[0], 66 - ins_p, p[1]]) rotate([-90,0,0])
            cylinder(d=ins_d, h=ins_p + 1, $fn=16);

        // Janela do corpo do servo do giro (y = 54..72, x = 16,5..37,5, z = -21..+20,5)
        translate([gb_x - sv_w/2 - 0.5, ponte_y0 - 1, gb_z - (sv_l - sv_eixo) - 0.5])
            cube([sv_w + 1.0, 22, sv_l + 1.0]);
        // 4 furos de insertos M3 das abas do servo do giro (entram por cima em y = 65,5)
        for (f = furos_servo, s = [-5, 5])
            translate([gb_x + s, fl_y - sv_orelha_t - ins_p, gb_z - f])
                rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);

        // 2 rasgos para abracadeira nylon (padrao DEC-040: >= 5,0 x 2,4 mm) travando o XL4015
        for (z = [xl_z0 + 10, xl_z0 + 34])
            translate([xl_x0 + xl_h - 1, xl_y0 + 3, z]) cube([5, xl_w - 6, 5.2]);

        // 2 encaixes rabo-de-andorinha na face inferior da caixa 608 (y = 50) p/ batentes TPU do giro
        for (s = [-1, 1]) rotate([0, 180 + s*bat_g, 0])
            translate([0, ponte_y0 - 0.05, 9.5]) linear_extrude(8.5)
                rabo_andorinha_2d(4.6, 6.2, 2.7);
    }
}

// Modulo combinado placa_fixa() (mantem compatibilidade com 90_estetica.scad e testes)
module placa_fixa() {
    placa_cunha();
    nariz_encaixe();
    ponte_giro();
}

module eixo_giro() {
    // Parafuso M8 x 40 de cima p/ baixo + porca M8 presa no cubo do garfo + 2x 608ZZ + bucha interna
    translate([0, ponte_y1 + 0.6, 0]) rotate([90,0,0]) parafuso_m8(40);
    translate([0, garfo_y0 - 0.5, 0]) rotate([-90,0,0]) porca_m8();
    for (y = [ponte_y0, ponte_y1 - rol_b]) translate([0, y, 0]) rotate([-90,0,0]) rol608();
    bucha_giro();
}
// Bucha espacadora de anel interno entre os 2x 608ZZ do giro (evita travar ao apertar o M8!)
module bucha_giro() {
    color("Gold") translate([0, ponte_y0 + rol_b, 0]) rotate([-90,0,0]) difference() {
        cylinder(d=12.0, h=ponte_y1 - ponte_y0 - 2*rol_b, $fn=32);
        translate([0,0,-0.5]) cylinder(d=m8_d, h=20, $fn=24);
    }
}

// 2E. Biela do giro (1:1, 2x 683ZZ; geometria pura sem os rolamentos p/ impressao limpa!)
module biela_giro_corpo(g=giro) {
    a = giro_pin_a(g);
    b = giro_pin_b(g);
    translate([0, bi_y0, 0]) color("Tomato") difference() {
        hull() { for (p=[a,b]) translate(p) rotate([-90,0,0]) cylinder(r=5.8, h=bi_t, $fn=32); }
        for (p=[a,b]) {
            // Sede prensada do 683ZZ (h=3,0) + borda retentora inferior de 0,5 mm (furo Ø 5,4 livra degrau Ø 4,8!)
            translate(p + [0, 0.5, 0])  rotate([-90,0,0]) cylinder(d=r683_furo, h=bi_t, $fn=28);
            translate(p + [0, -0.5, 0]) rotate([-90,0,0]) cylinder(d=5.4, h=bi_t + 1, $fn=20);
        }
    }
}
module biela(g=giro) {
    a = giro_pin_a(g);
    b = giro_pin_b(g);
    biela_giro_corpo(g);
    translate([0, bi_y0 + 0.5 + r683_b/2, 0])
        for (p=[a,b]) translate(p) rotate([-90,0,0]) rol683();
}

// =====================================================================
// 3. GARFO MODULAR (garfo_corpo + suporte_servo_incl) E INCLINACAO
// =====================================================================
sup_incl_fix_pts = [[braco_x0 + 6, -24, 0], [braco_x0 + 6, -38, 0]];  // 2x M3 ligando suporte ao braco +x

// 3A. Servo da inclinacao (eixo em [braco_x1, ib_y, ib_z] apontando +x, corpo virado p/ +z!)
// Transformacao: rotZ(180) -> (-x,-y,z); rotY(90) -> (z, -y, x) => corpo +x vira +z (0..40,5; abas -7..+47,5)!
module servo_incl2() {
    translate([braco_x1, ib_y, ib_z]) rotate([0, 90, 0]) rotate([0, 0, 180]) servo_sb();
}
function incl_pin_a(t) = [0, alav * cos(t + phi_i), alav * sin(t + phi_i)];
function incl_pin_b(t) = [0, ib_y + alav * cos(t + phi_i), ib_z + alav * sin(t + phi_i)];
module braco_incl(t=tilt) {
    p0 = [braco_x1 + 4.5, ib_y, ib_z];
    p1 = [braco_x1 + 4.5, ib_y + alav*cos(t + phi_i), ib_z + alav*sin(t + phi_i)];
    braco_25t(p0, p1, "x");
}

// 3B. Garfo estrutural principal (SEM eixo plastico macico; COM furo M8, sextavado M8 e furos 608!)
module garfo_corpo() {
    pa = giro_pin_a(0);
    color("MediumPurple") difference() {
        union() {
            // Barra superior (y = 36..43, z = -12..+12)
            translate([-braco_x1, garfo_y0, -braco_z]) cube([2*braco_x1, garfo_y1 - garfo_y0, 2*braco_z]);
            // Cubo central reforcado (y = 35..49,0) + degrau Ø 12 tocando o anel interno do 608ZZ (y = 50)
            translate([0, garfo_y0 - 1.0, 0]) rotate([-90,0,0]) cylinder(r=cubo_g_r, h=ponte_y0 - 1.0 - (garfo_y0 - 1.0), $fn=36);
            translate([0, ponte_y0 - 1.2, 0]) rotate([-90,0,0]) cylinder(d=12.0, h=1.2, $fn=32);
            // Dedo do batente do giro (apontando para tras)
            rotate([0, 180, 0]) translate([-2.0, garfo_y1 - 0.01, cubo_g_r - 1.0]) cube([4.0, 6.2, 7.0]);
            // Alavanca traseira da biela do giro (pino A em pa = [+7,6, -20,6], livre do tubo!)
            hull() {
                translate([pa[0], garfo_y0, -10]) rotate([-90,0,0]) cylinder(r=6.5, h=garfo_y1 - garfo_y0, $fn=24);
                translate([pa[0], garfo_y0, pa[2]]) rotate([-90,0,0]) cylinder(r=6.2, h=garfo_y1 - garfo_y0, $fn=24);
            }
            // Degrau de apoio (Ø 4,8 = anel interno 683ZZ) subindo ate a base do 683ZZ do pino A (y = 43..46,45)
            translate([pa[0], garfo_y1 - 0.01, pa[2]]) rotate([-90,0,0]) cylinder(d=4.8, h=bi_y0 + 0.45 - garfo_y1, $fn=24);

            // Bracos +x e -x + caixas dos 608ZZ da inclinacao
            for (s = [-1, 1]) {
                translate([s > 0 ? braco_x0 : -braco_x1, -caixa_r, -braco_z])
                    cube([braco_x1 - braco_x0, garfo_y1 + caixa_r, 2*braco_z]);
                translate([s*braco_x0, 0, 0]) rotate([0, s*90, 0])
                    cylinder(r=caixa_r, h=braco_x1 - braco_x0, $fn=48);
            }
            // Prolongamento curto do braco +x (y = -44..-14) onde aparafusa suporte_servo_incl
            translate([braco_x0, -44, -8]) cube([braco_x1 - braco_x0, 44 - caixa_r + 1, 16]);
            // Prolongamento do braco -x ate y = -80 (apoia braco inferior -x do colar + guias de cabo!)
            translate([-braco_x1, -80, -6]) cube([braco_x1 - braco_x0, 80 - caixa_r + 1, 12]);
            // 2 calhas meia-cana Ø 11 mm com orificios colineares p/ abracadeira (padrao 08 / DEC-040) no braco -x p/ cabo_G
            // Rampa 45° no lado +y (base na orientacao de impressao b_garfo_imp) -> ZERO suporte!
            for (yc = [-54, -32]) hull() {
                translate([-braco_x0 - 0.5, yc - 5.5, -8.3]) cube([6.0, 11.0, 16.6]);
                translate([-braco_x0 - 0.5, yc + 5.5, -6.0]) cube([0.6,  5.5, 12.0]);
            }

            // Suporte PETG dos batentes TPU da inclinacao (na frente do braco -x)
            for (a = bat_i) hull() {
                rotate([a, 0, 0]) translate([-braco_x1, 13, -4.5]) cube([5.0, 9.0, 9.0]);
                translate([-braco_x1, -6, -6]) cube([5.0, 12, 12]);
            }

            // 3 bracos radiais do colar integrados ao garfo (+x cima, -x cima, -x baixo)
            for (idx = [0, 1, 3]) braco_colar_unico(fix_col[idx]);
        }

        // Furo passante M8 + sextavado real da porca M8 no cubo do giro (embaixo)
        translate([0, garfo_y0 - 2.0, 0]) rotate([-90,0,0]) cylinder(d=m8_d, h=20, $fn=24);
        translate([0, garfo_y0 - 1.1, 0]) rotate([-90,0,0]) cylinder(d=m8_hex_d, h=m8_porca_h, $fn=6);

        // Inserto M3 na alavanca do giro (pino A)
        translate([pa[0], garfo_y0 - 1.0, pa[2]]) rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 4, $fn=16);

        // Sedes dos 2x 608ZZ da inclinacao (x = +-52,5..+-62) + furo passante Ø 14 na parede interna!
        for (s = [-1, 1]) {
            translate([s*(braco_x0 + 2.5), 0, 0]) rotate([0, s*90, 0])
                cylinder(d=rol_furo, h=rol_b + 5.0, $fn=48);
            translate([s*(braco_x0 - 1.0), 0, 0]) rotate([0, s*90, 0])
                cylinder(d=14.0, h=5.0, $fn=32);
        }

        // 2 insertos M3 no prolongamento +x (entram por +x) p/ fixar suporte_servo_incl
        for (p = sup_incl_fix_pts)
            translate([braco_x1 - ins_p, p[1], p[2]]) rotate([0, 90, 0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);

        // Cortes das 2 calhas meia-cana Ø 11 mm + orificios colineares 5,2 x 2,6 mm (padrao 08 / DEC-040)
        // A abracadeira entra reta por um lado em z, passa atras do cabo_G e fecha pela frente (+x)!
        for (yc = [-54, -32]) {
            // Calha semicircular aberta para +x (centro em x = -45,0 = eixo do cabo_G)
            translate([-braco_x0 + 5.0, yc + 12.0, 0]) rotate([90, 0, 0]) cylinder(d=11.0, h=24.0, $fn=36);
            translate([-braco_x0 + 5.0, yc - 12.0, -5.5]) cube([8.0, 24.0, 11.0]);
            // 2 orificios colineares (5,2 x 2,6 mm; deixa 2,4 mm de parede externa nas bochechas!)
            translate([-braco_x0 + 0.5, yc - 2.6, -10.0]) cube([2.6, 5.2, 20.0]);
        }

        // Encaixes rabo-de-andorinha p/ os 2 batentes TPU da inclinacao (pescoco fino em x=-62, cauda larga dentro em x=-59,3)
        for (a = bat_i) rotate([a, 0, 0])
            translate([-braco_x1 - 0.05, 13.0, 0]) rotate([-90, 0, 0]) rotate([0, 0, -90])
                linear_extrude(9.5) rabo_andorinha_2d(4.4, 6.0, 2.7);
    }
}

// Modulo auxiliar para gerar cada braco radial do colar (termina em col_ri - col_ref_t - 0,1 = 102,2)
module braco_colar_unico(f) {
    s = f[0]; y = f[1]; z0 = f[2]; z1 = f[3]; zc = (z0 + z1)/2;
    ang = col_ang(s, y);
    r_alvo = col_ri - col_ref_t - 0.1;   // encosta no reforco interno do colar (r = 102,3)
    difference() {
        hull() {
            x_anc = s > 0 ? (y > 0 ? braco_x1 - 6 : fl_x + sv_orelha_t) : -braco_x1;
            translate([x_anc, y - 4, z0]) cube([6, 8, z1 - z0]);
            rotate([0, 0, ang]) translate([r_alvo - 8.5, -5, zc - 5]) cube([8.5, 10, 10]);
        }
        rotate([0, 0, ang]) translate([r_alvo - ins_p, 0, zc]) rotate([0, 90, 0])
            cylinder(d=ins_d, h=ins_p + 2, $fn=16);
    }
}

// 3C. Suporte do servo da inclinacao (aparafusado no braco +x, imprime DEITADO em x = 52,5, ZERO suporte!)
module suporte_servo_incl() {
    mesa_x0 = fl_x + sv_orelha_t;   // 52,5 (face das abas do servo x = 50..52,5)
    color("MediumOrchid") difference() {
        union() {
            // Chapa principal do servo (y = -69..-44, z = -11..+45,5) + aba inferior p/ braco do colar (sem canto solto na frente!)
            translate([mesa_x0, -69, ib_z - 18.0]) cube([5.5, 25.0, sv_orelha_l + 2.0]);
            translate([mesa_x0, -81, -10.0]) cube([5.5, 14.0, 34.0]);
            hull() {
                translate([braco_x1, -43, -8]) cube([4.5, 25, 16]);
                translate([mesa_x0,  -47, -8]) cube([5.5, 5, 22]);
            }
            // 4 ressaltos p/ insertos M3 do servo (x = 52,5..59,5 -> 7,0 mm; inserto entra por +x!)
            for (f = furos_servo, s = [-5, 5])
                translate([mesa_x0, ib_y + s, ib_z + f]) rotate([0, 90, 0])
                    cylinder(d=8.2, h=ins_p + 0.5, $fn=24);
            // Braco inferior +x do colar (fix_col[2], em y = -76 -> 9 mm abaixo da janela do servo!)
            braco_colar_unico(fix_col[2]);
        }
        // Janela do corpo do servo da inclinacao (y = -67,5..-46,5, z = -0,5..+41,0)
        translate([mesa_x0 - 1.0, ib_y - sv_w/2 - 0.5, ib_z - sv_eixo - 0.5])
            cube([20, sv_w + 1.0, sv_l + 1.0]);
        // 4 furos de insertos M3 do servo (passantes pela mesa; inserto entra por +x para puxar contra o plastico!)
        for (f = furos_servo, s = [-5, 5])
            translate([mesa_x0 - 0.5, ib_y + s, ib_z + f]) rotate([0, 90, 0])
                cylinder(d=ins_d, h=ins_p + 1.5, $fn=16);
        // 2 furos passantes M3 na aba superior (prendem no braco +x do garfo)
        for (p = sup_incl_fix_pts)
            translate([braco_x1 - 1, p[1], p[2]]) rotate([0, 90, 0]) cylinder(d=m3_d, h=10, $fn=16);
        // Livra o prolongamento do braco +x (x <= braco_x1 em y >= -44)
        translate([braco_x0 - 0.1, -44.1, -8.2]) cube([braco_x1 - braco_x0 + 0.2, 30, 16.4]);
    }
}

// 3D. Alavanca da inclinacao (na cabeca M8 +x) + retencao axial pelo proprio M8
module alavanca_incl() {
    pa = incl_pin_a(0);
    color("MediumAquamarine") difference() {
        union() {
            hull() {
                translate([braco_x1 + 1.5, 0, 0]) rotate([0, 90, 0]) cylinder(r=11.5, h=7.5, $fn=36);
                translate([braco_x1 + 1.5, pa[1], pa[2]]) rotate([0, 90, 0]) cylinder(r=6.0, h=7.5, $fn=28);
            }
            // Degrau de apoio interno do 683ZZ (Ø 4,8 = anel interno, x = 69..71,45)
            translate([braco_x1 + 8.9, pa[1], pa[2]]) rotate([0, 90, 0]) cylinder(d=4.8, h=hi_x0 + 0.45 - (braco_x1 + 8.9), $fn=24);
        }
        // Sextavado real da cabeca M8 (d = 15,36) entrando por +x (fundo 2 mm em x = 63,5..65,5)
        translate([braco_x1 + 3.5, 0, 0]) rotate([0, 90, 0]) cylinder(d=m8_hex_d, h=6.5, $fn=6);
        // Furo passante M8 no fundo de 2 mm (parafuso M8 aperta contra a bucha externa do 608ZZ!)
        translate([braco_x1, 0, 0]) rotate([0, 90, 0]) cylinder(d=m8_d, h=12, $fn=24);
        // Inserto M3 do pino A (entra por +x)
        translate([braco_x1 + 1.5 + 7.5 - ins_p, pa[1], pa[2]]) rotate([0, 90, 0])
            cylinder(d=ins_d, h=ins_p + 4, $fn=16);
    }
}

// 3E. Came da inclinacao (lado -x, preso na cabeca M8 com fundo 2 mm para o proprio M8 travar axialmente!)
module came_incl() {
    color("MediumAquamarine") difference() {
        hull() {
            translate([-braco_x1 - 9.0, 0, 0]) rotate([0, 90, 0]) cylinder(r=11.0, h=7.5, $fn=36);
            rotate([came_a, 0, 0]) translate([-braco_x1 - 9.0, 19.0, 0]) rotate([0, 90, 0]) cylinder(r=3.2, h=7.5, $fn=24);
        }
        // Sextavado real da cabeca M8 entrando por -x (fundo 2 mm em x = -63,5..-61,5 -> retido pelo M8!)
        translate([-braco_x1 - 9.5, 0, 0]) rotate([0, 90, 0]) cylinder(d=m8_hex_d, h=6.0, $fn=6);
        translate([-braco_x1 - 10, 0, 0]) rotate([0, 90, 0]) cylinder(d=m8_d, h=12, $fn=24);
    }
}

// 3F. Buchas espacadoras de anel interno da inclinacao (4 unid: 2 internas + 2 externas aos 608ZZ)
module buchas_incl() {
    color("Gold") for (s = [-1, 1]) {
        // Interna: entre orelha (48) e anel interno do 608ZZ (52,5) -> h = 4,5 mm
        translate([s*orelha_x1, 0, 0]) rotate([0, s*90, 0]) difference() {
            cylinder(d=12.0, h=braco_x0 + 2.5 - orelha_x1, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=10, $fn=24);
        }
        // Externa: entre anel interno do 608ZZ (59,5) e fundo da alavanca/came (63,5) -> h = 4,0 mm
        translate([s*(braco_x0 + 2.5 + rol_b), 0, 0]) rotate([0, s*90, 0]) difference() {
            cylinder(d=12.0, h=(braco_x1 + 1.5) - (braco_x0 + 2.5 + rol_b), $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=10, $fn=24);
        }
    }
}
// Bucha espacadora do pino B da haste_incl (Ø 4,8 = anel interno 683ZZ, compensa degrau braco -> haste)
module bucha_pino_incl(t=tilt) {
    pb = incl_pin_b(t);
    color("Gold") translate([braco_x1 + 5.75, pb[1], pb[2]]) rotate([0, 90, 0]) difference() {
        cylinder(d=4.8, h=(hi_x0 + 0.45) - (braco_x1 + 5.75), $fn=24);
        translate([0,0,-0.5]) cylinder(d=3.2, h=10, $fn=16);
    }
}

module eixos_incl() {
    // 2x parafusos M8 x 30 (cabe orelha + buchas + 608ZZ + alavanca/came) + 2x porcas M8 + 2x 608ZZ
    for (s = [-1, 1]) {
        translate([s*(braco_x1 + 3.6), 0, 0]) rotate([0, -s*90, 0]) parafuso_m8(30);
        translate([s*(orelha_x0 + 1.0), 0, 0]) rotate([0, s*90, 0]) porca_m8();
        translate([s*(braco_x0 + 2.5), 0, 0]) rotate([0, s*90, 0]) rol608();
    }
    buchas_incl();
}

// 3G. Haste da inclinacao (1:1, 2x 683ZZ; geometria pura sem rolamentos p/ impressao limpa!)
module haste_incl_corpo(t=tilt) {
    a = incl_pin_a(t);
    b = incl_pin_b(t);
    translate([hi_x0, 0, 0]) color("Tomato") difference() {
        hull() { for (p=[a,b]) translate(p) rotate([0, 90, 0]) cylinder(r=5.8, h=hi_t, $fn=32); }
        for (p=[a,b]) {
            // Sede prensada 683ZZ (h=3,0) + borda retentora de 0,5 mm do lado interno (-x, furo Ø 5,4 livra Ø 4,8!)
            translate(p + [0.5, 0, 0])  rotate([0, 90, 0]) cylinder(d=r683_furo, h=hi_t, $fn=28);
            translate(p + [-0.5, 0, 0]) rotate([0, 90, 0]) cylinder(d=5.4, h=hi_t + 1, $fn=20);
        }
    }
}
module haste_incl(t=tilt) {
    a = incl_pin_a(t);
    b = incl_pin_b(t);
    haste_incl_corpo(t);
    bucha_pino_incl(t);
    translate([hi_x0 + 0.5 + r683_b/2, 0, 0])
        for (p=[a,b]) translate(p) rotate([0, 90, 0]) rol683();
}

// =====================================================================
// 4. BATENTES DE TPU SEPARADOS (com encaixe rabo-de-andorinha!)
// =====================================================================
module batentes_giro_tpu() {
    for (s = [-1, 1]) rotate([0, 180 + s*bat_g, 0]) color("Orange") union() {
        translate([-2.5, garfo_y1 + 0.8, 10.0]) cube([5.0, ponte_y0 - (garfo_y1 + 0.8), 7.0]);
        translate([0, ponte_y0 - 0.05, 9.8]) linear_extrude(7.4) rabo_andorinha_2d(4.2, 5.8, 2.5);
    }
}
module batentes_incl_tpu() {
    for (a = bat_i) rotate([a, 0, 0]) color("Orange") union() {
        translate([-braco_x1 - 8.5, 13.0, -3.0]) cube([8.5, 9.0, 6.0]);
        translate([-braco_x1 - 0.05, 13.2, 0]) rotate([-90, 0, 0]) rotate([0, 0, -90])
            linear_extrude(8.6) rabo_andorinha_2d(4.0, 5.6, 2.5);
    }
}

// =====================================================================
// 5. TUBO MOVEL DEFINITIVO COM ORELHAS INTEGRADAS (02_camara_beta + M8)
// =====================================================================
module orelhas_beta() {
    color("MediumAquamarine") for (s = [-1, 1]) difference() {
        hull() {
            translate([s*orelha_x0, 0, 0]) rotate([0, s*90, 0]) cylinder(r=12.0, h=orelha_x1 - orelha_x0, $fn=36);
            translate([s > 0 ? r_ext - 3.0 : -r_ext - 3.0, -12.0, 22.0]) cube([6.0, 24.0, 24.0]);
        }
        // Furo passante M8
        translate([s*(orelha_x0 - 2.0), 0, 0]) rotate([0, s*90, 0]) cylinder(d=m8_d, h=orelha_x1 - orelha_x0 + 4.0, $fn=24);
        // Sextavado real da porca M8 entrando pelo lado interno (+-orelha_x0) -> nao gira ao apertar!
        translate([s*(orelha_x0 - 0.5), 0, 0]) rotate([0, s*90, 0]) cylinder(d=m8_hex_d, h=m8_porca_h + 1.0, $fn=6);
        // Nao invade o canal da bola nem a parede interna do tubo
        translate([0, 0, -5]) cylinder(r=r_ext - 0.5, h=80, $fn=64);
    }
}
module tubo_com_orelhas_local() {
    tubo_local();
    orelhas_beta();
}
module tubo_com_orelhas() { no_pivo() tubo_com_orelhas_local(); }

// Cabeca movel (sem duplicar eixos_incl, incluindo 3 ESCs de corpo_v4 nos testes!)
module cabeca_movel() {
    tubo_com_orelhas();
    corpo_v3();
    escs_ref();
    em_cada_roda() modulo_roda();
}
// Envelopes fieis (conservadores e leves em CGAL, com os chanfros reais 45 deg de 02_camara_beta!)
module nariz_env_t() {
    u_cone = -c_nariz - (r_nariz - r_furo);   // -8,9 mm
    translate([0, 0, z_placa]) cylinder(r=r_nariz, h=u_cone - z_placa, $fn=36);
    translate([0, 0, u_cone])  cylinder(r1=r_nariz, r2=r_furo, h=-c_nariz - u_cone, $fn=36);
    for (a = nariz_fix_angs) rotate([0, 0, a]) translate([nariz_fix_r, 0, z_placa]) cylinder(d=9.2, h=4.2, $fn=16);
}
module tubo_env_t() {
    u_cone = c_tubo + (r_ext - r_furo - c_plano);   // 13,5 mm
    translate([0, 0, c_tubo])  cylinder(r1=r_furo + c_plano, r2=r_ext, h=u_cone - c_tubo, $fn=36);
    translate([0, 0, u_cone])  cylinder(r=r_ext, h=u_flange - u_cone, $fn=36);
    translate([0, 0, u_flange - flange_t - gus]) cylinder(r1=r_ext, r2=flange_r, h=gus, $fn=36);
    translate([0, 0, u_flange - flange_t]) cylinder(r=flange_r, h=flange_t, $fn=36);
    orelhas_beta();
}
module cabeca_envelope_mira() {
    no_pivo() tubo_env_t();
    escs_ref();
    translate([0, 0, z_base - 1]) linear_extrude(capa_z1 - z_base + 2)
        hull() for (a = roda_ang) rotate([0, 0, ang_lobo(a)]) translate([tri_d, 0]) circle(r=tri_rc + capa_folga + capa_parede, $fn=32);
}
module cab_t(t=tilt) { no_pivo() rotate([t, 0, 0]) translate([0, 0, L]) cabeca_envelope_mira(); }

// =====================================================================
// 6. PASSAGEM DOS CABOS (feixe Ø 10 mm — livra u_cesto_def em y = -65!)
// =====================================================================
cabo_d = 10.0;
cabo_F = [[-25, -72, -72], [-14, -70, -40], [-6, -64, -12]];          // fixo: passa ABAIXO de u_cesto_def (y = -65)!
cabo_G = [[-8, -62, 10], [-32, -62, 10], [-45, -54, 4], [-45, -30, 0]]; // no garfo (preso nos passadores do braco -x)
cabo_H = [[-32, -22, 16], [-12, -31, 32], [0, -34, 62], [0, -40, 80]];  // na cabeca ate furo Ø 11 (270 deg)
module trilha(p) {
    for (i = [0:len(p)-2]) hull() {
        translate(p[i]) sphere(d=cabo_d, $fn=16);
        translate(p[i+1]) sphere(d=cabo_d, $fn=16);
    }
}
module cabos(t=tilt, g=giro) {
    no_pivo() color("Gold", 0.8) trilha(cabo_F);
    em_giro(g) no_pivo() color("Gold", 0.8) trilha(cabo_G);
    em_giro(g) no_pivo() rotate([t, 0, 0]) color("Gold", 0.8) trilha(cabo_H);
}

// =====================================================================
// 7. CONJUNTOS, MONTAGENS E ORIENTACOES DE IMPRESSAO (z = 0 na mesa A1)
// =====================================================================
module fixo_pecas()    { placa_fixa(); batentes_giro_tpu(); }
module fixo_pecas_t()  { placa_cunha(); nariz_env_t(); ponte_giro(); batentes_giro_tpu(); }
module fixo_b()        { no_pivo() { fixo_pecas(); servo_giro(); xl4015_ref(); eixo_giro(); } }
module fixo_sem_eixo() { no_pivo() { fixo_pecas_t(); servo_giro(); xl4015_ref(); } }

module garfo_pecas() { garfo_corpo(); suporte_servo_incl(); batentes_incl_tpu(); }
module garfo_b()     { no_pivo() { garfo_pecas(); servo_incl2(); } }

// Gancho sobrescrito por 07_mira_b125r.scad para mostrar colar e tampa rente
module colar_cena() {}
module tampa_cena() {}

module cena_b(t=tilt, g=giro, capas=mostrar_capas) {
    no_pivo() suporte_u();
    fixo_b();
    if (capas) no_pivo() tampa_cena();
    no_pivo() { biela(g); braco_giro(g); }
    em_giro(g) {
        garfo_b();
        no_pivo() { haste_incl(t); braco_incl(t); }
        no_pivo() rotate([t, 0, 0]) {
            alavanca_incl(); came_incl(); eixos_incl();
            translate([0, 0, L]) {
                cabeca_movel();
                if (capas) color("SlateGray", 0.92) render() capa_frente_vista();
            }
        }
        if (capas) no_pivo() colar_cena();
    }
}

// Explodido completo de engenharia (TODAS as 12 pecas imprimiveis + ferragens de referencia)
module explodido_mira_b() {
    // 1) Eixo traseiro -> frente (encaixe no cesto -> placa cunha -> nariz beta)
    translate([0,   0, -90]) suporte_u();
    translate([0,   0, -40]) placa_cunha();
    translate([0,   0,  10]) nariz_encaixe();

    // 2) Subconjunto superior do giro (ponte + batentes TPU + XL4015 + eixo M8/608/bucha + servo + biela 683)
    translate([  0,  58, -20]) ponte_giro();
    translate([  0,  26, -20]) batentes_giro_tpu();
    translate([-42,  58, -20]) xl4015_ref();
    translate([  0, 120, -20]) servo_giro();
    translate([  0,  90, -20]) braco_giro(0);
    translate([  0, 108, -20]) eixo_giro();
    translate([  0,  34,  18]) biela(0);

    // 3) Subconjunto central do garfo e inclinacao (garfo + batentes TPU + came + eixos M8/608/buchas + suporte/servo/alavanca/haste)
    translate([  0, -25,  25]) garfo_corpo();
    translate([-28, -25,  50]) batentes_incl_tpu();
    translate([-68, -25,  25]) came_incl();
    // Eixos M8 + 608ZZ + buchas espacadoras explodidos lateralmente em +-x
    for (s = [-1, 1]) translate([s*36, -25, 25]) {
        translate([s*(braco_x1 + 3.6), 0, 0]) rotate([0, -s*90, 0]) parafuso_m8(30);
        translate([s*(orelha_x0 + 1.0), 0, 0]) rotate([0, s*90, 0]) porca_m8();
        translate([s*(braco_x0 + 2.5), 0, 0]) rotate([0, s*90, 0]) rol608();
        color("Gold") {
            translate([s*(orelha_x1 + 0.3), 0, 0]) rotate([0, s*90, 0])
                difference() { cylinder(d=12, h=4.5, $fn=24); translate([0,0,-1]) cylinder(d=m8_d, h=8, $fn=20); }
            translate([s*(braco_x0 + 2.5 + rol_b), 0, 0]) rotate([0, s*90, 0])
                difference() { cylinder(d=12, h=4.0, $fn=24); translate([0,0,-1]) cylinder(d=m8_d, h=8, $fn=20); }
        }
    }
    translate([ 52, -25,  25]) suporte_servo_incl();
    translate([102, -25,  25]) servo_incl2();
    translate([122, -25,  25]) braco_incl(0);
    translate([ 68, -25,  25]) alavanca_incl();
    translate([142, -25,  25]) haste_incl(0);

    // 4) Subconjunto frontal (tubo movel com orelhas M8 integradas)
    translate([  0, -25, 115]) tubo_com_orelhas_local();
}

// Bandeja plana em z = 0 com TODAS as 12 pecas imprimiveis de 06_mira_b.scad (sem ferragens)
module bandeja_pecas_mira_b() {
    // Fileira 1 (fixo): placa_cunha, nariz_encaixe, ponte_giro
    translate([-130, 115, 0]) translate([0, 0, -(z_placa - pf_t)]) placa_cunha();
    translate([   0, 115, 0]) translate([0, 0, -(z_placa - 1.4)])  nariz_encaixe();
    translate([ 130, 115, 0]) translate([0, 0, -ponte_y0]) rotate([90, 0, 0]) ponte_giro();
    // Fileira 2 (estrutura movel): garfo_corpo, suporte_servo_incl, tubo_com_orelhas
    translate([-130, -25, 0]) translate([0, 0, ponte_y0]) rotate([-90, 0, 0]) garfo_corpo();
    translate([   0, -25, 0]) translate([0, 0, -(fl_x + sv_orelha_t)]) rotate([0, -90, 0]) suporte_servo_incl();
    translate([ 130, -25, 0]) translate([0, 0, u_flange + espiga_h]) rotate([180, 0, 0]) tubo_com_orelhas_local();
    // Fileira 3 (cinematica + buchas + batentes TPU): biela, haste, alavanca, came, buchas, batentes TPU
    translate([-205, -145, 0]) translate([0, 0, -bi_y0]) rotate([90, 0, 0]) biela_giro_corpo(0);
    translate([-130, -145, 0]) translate([0, 0, -hi_x0]) rotate([0, -90, 0]) haste_incl_corpo(0);
    translate([ -55, -145, 0]) translate([0, 0, -(braco_x1 + 1.5)]) rotate([0, -90, 0]) alavanca_incl();
    translate([  15, -145, 0]) translate([0, 0, -(braco_x1 + 1.5)]) rotate([0,  90, 0]) came_incl();
    translate([  75, -155, 0]) color("Gold") {
        difference() { cylinder(d=12, h=ponte_y1 - ponte_y0 - 2*rol_b, $fn=32); translate([0,0,-1]) cylinder(d=m8_d, h=20, $fn=24); }
        for (i=[0,1]) translate([18 + i*16, 0, 0]) difference() { cylinder(d=12, h=4.5, $fn=32); translate([0,0,-1]) cylinder(d=m8_d, h=10, $fn=24); }
        for (i=[0,1]) translate([18 + i*16, 16, 0]) difference() { cylinder(d=12, h=4.0, $fn=32); translate([0,0,-1]) cylinder(d=m8_d, h=10, $fn=24); }
        translate([0, 16, 0]) difference() { cylinder(d=4.8, h=(hi_x0 + 0.45) - (braco_x1 + 5.75), $fn=24); translate([0,0,-1]) cylinder(d=3.2, h=10, $fn=16); }
    }
    translate([ 135, -155, 0]) color("Orange") {
        for (i=[0,1]) translate([i*16, 0, 0]) union() {
            cube([5.0, 6.2, 7.0]);
            translate([2.5, 6.2, 0]) linear_extrude(7.0) rabo_andorinha_2d(4.2, 5.8, 2.5);
        }
        for (i=[0,1]) translate([i*16, 20, 0]) union() {
            cube([8.5, 6.0, 9.0]);
            translate([8.5, 3.0, 0]) rotate([0, 0, -90]) linear_extrude(8.6) rabo_andorinha_2d(4.0, 5.6, 2.5);
        }
    }
}

// Vistas
if (peca == "b_montagem")        de_lado2() cena_b();
if (peca == "b_zoom")            de_lado2() intersection() { cena_b(capas=false); no_pivo() translate([-130,-110,-65]) cube([260,230,130]); }
if (peca == "b_cabos")           de_lado2() { cena_b(capas=false); cabos(); }
if (peca == "b_explodido")       de_lado2() no_pivo() explodido_mira_b();
if (peca == "b_explodido_pecas") bandeja_pecas_mira_b();

// Pecas individuais prontas para fatiar no Bambu Studio (apoiadas em z = 0)
if (peca == "b_placa_cunha_imp")   translate([0, 0, -(z_placa - pf_t)]) placa_cunha();                     // costas na mesa
if (peca == "b_nariz_imp")         translate([0, 0, -(z_placa - 1.4)])  nariz_encaixe();                   // base do nariz na mesa
if (peca == "b_ponte_imp")         translate([0, 0, -ponte_y0]) rotate([90, 0, 0]) ponte_giro();           // face y=50 na mesa (608ZZ verticais!)
if (peca == "b_garfo_imp")         translate([0, 0, ponte_y0]) rotate([-90, 0, 0]) garfo_corpo();          // cubo/barra no topo p/ baixo (z=0), bracos subindo!
if (peca == "b_suporte_incl_imp")  translate([0, 0, -(fl_x + sv_orelha_t)]) rotate([0, -90, 0]) suporte_servo_incl(); // chapa plana na mesa!
if (peca == "b_tubo_orelhas_imp")  translate([0, 0, u_flange + espiga_h]) rotate([180, 0, 0]) tubo_com_orelhas_local(); // flange na mesa (orelhas crescem a ~45 deg!)
if (peca == "b_biela_giro_imp")    translate([0, 0, -bi_y0]) rotate([90, 0, 0]) biela_giro_corpo(0);       // deitada na mesa
if (peca == "b_haste_incl_imp")    translate([0, 0, -hi_x0]) rotate([0, -90, 0]) haste_incl_corpo(0);      // deitada na mesa
if (peca == "b_alavanca_incl_imp") translate([0, 0, -(braco_x1 + 1.5)]) rotate([0, -90, 0]) alavanca_incl();
if (peca == "b_came_incl_imp")     translate([0, 0, -(braco_x1 + 1.5)]) rotate([0,  90, 0]) came_incl();
if (peca == "b_buchas_imp") {      // jogo completo de 6 buchas espacadoras (1 giro + 4 incl + 1 pino)
    // 1x bucha giro (h=12)
    difference() { cylinder(d=12, h=ponte_y1 - ponte_y0 - 2*rol_b, $fn=32); translate([0,0,-1]) cylinder(d=m8_d, h=20, $fn=24); }
    // 2x buchas internas incl (h=4,5)
    for (i=[0,1]) translate([18 + i*16, 0, 0]) difference() { cylinder(d=12, h=4.5, $fn=32); translate([0,0,-1]) cylinder(d=m8_d, h=10, $fn=24); }
    // 2x buchas externas incl (h=4,0)
    for (i=[0,1]) translate([18 + i*16, 16, 0]) difference() { cylinder(d=12, h=4.0, $fn=32); translate([0,0,-1]) cylinder(d=m8_d, h=10, $fn=24); }
    // 1x bucha pino B haste_incl (Ø 4,8, h=3,70)
    translate([0, 16, 0]) difference() { cylinder(d=4.8, h=(hi_x0 + 0.45) - (braco_x1 + 5.75), $fn=24); translate([0,0,-1]) cylinder(d=3.2, h=10, $fn=16); }
}
if (peca == "b_batentes_tpu_imp") {
    // 2x batentes giro (deitados) + 2x batentes inclinacao (deitados)
    for (i=[0,1]) translate([i*16, 0, 0]) union() {
        cube([5.0, 6.2, 7.0]);
        translate([2.5, 6.2, 0]) linear_extrude(7.0) rabo_andorinha_2d(4.2, 5.8, 2.5);
    }
    for (i=[0,1]) translate([i*16, 20, 0]) union() {
        cube([8.5, 6.0, 9.0]);
        translate([8.5, 3.0, 0]) rotate([0, 0, -90]) linear_extrude(8.6) rabo_andorinha_2d(4.0, 5.6, 2.5);
    }
}

// =====================================================================
// 8. BATERIA DE TESTES DE COLISAO (cada intersecao deve retornar VAZIO)
// =====================================================================
module giro_fixo_tudo() { no_pivo() { servo_giro(); ponte_giro(); xl4015_ref(); braco_giro(giro); } }
module incl_tudo()      { no_pivo() { servo_incl2(); suporte_servo_incl(); braco_incl(tilt); } }
module alav_incl_t(t)   { no_pivo() rotate([t, 0, 0]) alavanca_incl(); }

// Testes internos do mecanismo (0,05 mm afasta apenas face coplanar de apoio nominal)
if (peca == "b_t_sgiro_ponte")   intersection() { no_pivo() translate([0, 0.05, 0]) servo_giro(); no_pivo() ponte_giro(); }
if (peca == "b_t_xl_ponte")      intersection() { no_pivo() translate([-0.05, 0.05, 0]) xl4015_ref(); no_pivo() ponte_giro(); }
if (peca == "b_t_sincl_suporte") intersection() { no_pivo() translate([-0.05, 0, 0]) servo_incl2(); no_pivo() { garfo_corpo(); suporte_servo_incl(); } }
if (peca == "b_t_sgiro_garfo")   intersection() { giro_fixo_tudo(); em_giro(giro) garfo_b(); }
if (peca == "b_t_sgiro_cabeca")  intersection() { giro_fixo_tudo(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_biela")         intersection() { no_pivo() biela(giro); union() { no_pivo() { placa_cunha(); ponte_giro(); servo_giro(); xl4015_ref(); braco_giro(giro); } em_giro(giro) no_pivo() { garfo_corpo(); suporte_servo_incl(); } } }
if (peca == "b_t_sincl_cabeca")  intersection() { incl_tudo(); cab_t(tilt); }
if (peca == "b_t_alav_garfo")    intersection() { alav_incl_t(tilt); no_pivo() { garfo_corpo(); suporte_servo_incl(); servo_incl2(); } }
if (peca == "b_t_sincl_fixo")    intersection() { em_giro(giro) union() { incl_tudo(); alav_incl_t(tilt); } union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_haste")         intersection() { no_pivo() haste_incl(tilt); union() { no_pivo() { garfo_corpo(); suporte_servo_incl(); servo_incl2(); } cab_t(tilt); } }
if (peca == "b_t_haste_fixo")    intersection() { em_giro(giro) no_pivo() haste_incl(tilt); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_garfo_cabeca")  intersection() { garfo_b(); cab_t(tilt); }
if (peca == "b_t_fixob_cabeca")  intersection() { fixo_sem_eixo(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_garfo_fixo")    intersection() { em_giro(giro) garfo_b(); fixo_sem_eixo(); }
if (peca == "b_t_came_fixo")     intersection() { em_giro(giro) no_pivo() rotate([tilt,0,0]) came_incl(); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }

// Testes dos batentes (VAZIO dentro do curso normal; toca a ~+-32,5 / -28 / +33)
if (peca == "bt_giro") intersection() { no_pivo() batentes_giro_tpu(); em_giro(giro) no_pivo() garfo_corpo(); }
if (peca == "bt_incl") intersection() { no_pivo() batentes_incl_tpu(); no_pivo() rotate([tilt,0,0]) came_incl(); }

// Testes dos cabos (incluindo u_cesto_def e corpo_v4/ESCs!)
if (peca == "b_t_caboF")      intersection() { no_pivo() trilha(cabo_F); union() { no_pivo() suporte_u(); em_giro(giro) { garfo_b(); cab_t(tilt); } } }
if (peca == "b_t_caboG")      intersection() { em_giro(giro) no_pivo() trilha(cabo_G); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } em_giro(giro) { cab_t(tilt); no_pivo() rotate([tilt,0,0]) came_incl(); } } }
if (peca == "b_t_caboH")      intersection() { no_pivo() rotate([tilt,0,0]) trilha(cabo_H); union() { garfo_b(); no_pivo() haste_incl(tilt); } }
if (peca == "b_t_caboH_fixo") intersection() { em_giro(giro) no_pivo() rotate([tilt,0,0]) trilha(cabo_H); union() { fixo_sem_eixo(); no_pivo() suporte_u(); } }
