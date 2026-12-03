// mira_b125r.scad — L 125, colar r 104 + parede 1,8 com 4 furos radiais M3 (DEC-038), tampa rente (colunas na ponte y=66 livres do XL4015)
include <06_mira_b.scad>
L = 125;
c3_r = 104;      // canto mais longe no garfo: mesa/servo da inclinacao ~99-100 mm
c2_t = 1.8;
ch_r = 41.5;     // furo de cima do colar r 45,8
colar_stl = "../STL/mira/colar_125r.stl";  tampa_stl = "../STL/mira/tampa_rente.stl";

// Colar com os 4 furos escareados M3 radiais alinhados aos 4 bracos do garfo (DEC-038)
module colar_furado() {
    difference() {
        colar2();
        for (f = fix_col) {
            ang = col_ang(f[0], f[1]);
            zc = (f[2] + f[3]) / 2;
            rotate([0, 0, ang]) translate([c3_r - 2, 0, zc]) rotate([0, 90, 0]) {
                cylinder(d=3.4, h=c2_t + 5, $fn=20);
                translate([0, 0, 2 + c2_t - 1.5]) cylinder(d1=3.4, d2=6.4, h=1.8, $fn=20);
            }
        }
    }
}
if (peca == "x_colar") colar_furado();

// testes extras
if (peca == "b_t_garfo_cabeca") intersection() { garfo_b(); cab_t(tilt); }
if (peca == "b_t_fixo_cabeca")  intersection() { union() { fixo_b(); no_pivo() tampa_c(); } em_giro(giro) cab_t(tilt); }
if (peca == "b_t_colar_cabeca") intersection() { no_pivo() import(colar_stl); cab_t(tilt); }
if (peca == "b_t_colar_fixo")   intersection() { em_giro(giro) no_pivo() import(colar_stl); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_incl_fora")    difference() { no_pivo() { servo_incl2(); suporte_servo_incl(); } no_pivo() colar_solido(0); }

// ---------- TAMPA RENTE (DEC-022 / DEC-037): colunas assentam na ponte (y = 66) em [-10,-24] e [10,-24], livres do XL4015 e servo giro ----------
tampa_cols = [[-10, -24], [10, -24]];
module tampa_rente() {
    difference() {
        union() {
            intersection() {
                translate([0, ch_y0, 0]) rotate([-90,0,0]) cylinder(r=ch_r + c2_t + folga_m - 0.8, h=80, $fn=120);
                difference() { difference() { colar_solido(c2_t); varre_capa(0); } difference() { colar_solido(0); varre_capa(c2_t); } }
            }
            intersection() {   // colunas assentam na face superior da ponte (y = 66)
                for (p = tampa_cols) translate([p[0], 66, p[1]]) rotate([-90,0,0]) cylinder(d=9, h=50, $fn=24);
                colar_solido(0.5);
            }
        }
        for (p = tampa_cols) translate([p[0], 65, p[1]]) rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);
        for (g = [-30:10:30]) rotate([0,g,0]) varre_capa(0.8);     // capa da frente subindo com qualquer giro
    }
}
if (peca == "b_tampa_rente") tampa_rente();
