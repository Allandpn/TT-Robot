// mira_b125r.scad — L 125 (L 105 nao cabe: ver proxima-sessao), colar r 104 + parede 1,8, tampa refeita
include <mira_b.scad>
L = 125;
c3_r = 104;      // canto mais longe no garfo: mesa/servo da inclinacao ~99-100 mm
c2_t = 1.8;
ch_r = 41.5;     // furo de cima do colar r 45,8 (com parede 1,8 o canto do servo do giro, a 44,4 do eixo, encostava)
colar_stl = "colar_125r.stl";  tampa_stl = "tampa_125r.stl";
if (peca == "x_colar") colar2();
// testes extras
if (peca == "b_t_garfo_cabeca") intersection() { garfo_b(); cab_t(tilt); }
if (peca == "b_t_fixo_cabeca")  intersection() { union() { fixo_b(); no_pivo() tampa_c(); } em_giro(giro) cab_t(tilt); }
if (peca == "b_t_colar_cabeca") intersection() { no_pivo() import(colar_stl); cab_t(tilt); }
if (peca == "b_t_colar_fixo")   intersection() { em_giro(giro) no_pivo() import(colar_stl); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_incl_fora")    difference() { no_pivo() { servo_incl2(); suporte_servo_incl(); } no_pivo() colar_solido(0); }

// ---------- TAMPA RENTE (22/11 07h34, pedido do Allan): mesma superficie do colar com giro 0 -> de lado o circulo fica continuo ----------
// O furo de cima do colar (r 45,8, de y 67 para cima, inclusive na parede de tras) e um cilindro em volta do eixo do giro:
// o colar girando nunca entra nele, entao a tampa (fixa, r 45) pode ter exatamente a forma do colar. Fresta de 0,8 mm em volta.
module tampa_rente() {
    difference() {
        union() {
            intersection() {
                translate([0, ch_y0, 0]) rotate([-90,0,0]) cylinder(r=ch_r + c2_t + folga_m - 0.8, h=80, $fn=120);
                difference() { difference() { colar_solido(c2_t); varre_capa(0); } difference() { colar_solido(0); varre_capa(c2_t); } }
            }
            intersection() {   // colunas na ponte, ate a tampa
                for (p = [[-24, 0], [0, -26]]) translate([p[0], ponte_y1, p[1]]) rotate([-90,0,0]) cylinder(d=9, h=50, $fn=24);
                colar_solido(0.5);
            }
        }
        for (p = [[-24, 0], [0, -26]]) translate([p[0], ponte_y1 - 1, p[1]]) rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);
        for (g = [-30:10:30]) rotate([0,g,0]) varre_capa(0.8);     // capa da frente subindo com qualquer giro
    }
}
if (peca == "b_tampa_rente") tampa_rente();
