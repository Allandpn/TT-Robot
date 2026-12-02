// mira_b.scad — RASCUNHO GROSSO da opcao B (haste com rotulas, estilo AIMY)
// Coordenadas no pivo: x lateral, y para cima, z para a frente. tilt + = para baixo.
// Giro: servo FIXO ao lado da ponte (eixo vertical, braco para baixo), haste paralela ao garfo -> sem chapeu.
// Inclinacao: servo PRESO no garfo, embaixo da camara; haste vertical por fora do braco +x ate uma alavanca na ponta do eixo M8.
include <capa_servos_v3.scad>

peca = "b_montagem";
mostrar_capas = false;

rot_r  = 3.5;   // olho da rotula (rascunho)
haste_r = 1.6;  // M3

// ---------- giro ----------
gb_x = 27;  gb_z = -6;  gb_y = 55;   // eixo do servo do giro (aponta para baixo), corpo y 56-96
gb_alav = 20;                        // braco do servo = alavanca do garfo (1:1, paralelogramo)
lev_y = 48;                          // altura dos olhos das rotulas do giro

module servo_giro() { translate([gb_x, gb_y, gb_z]) rotate([90,0,0]) rotate([0,0,90]) servo(); }  // redefine: sai de cima do eixo
module suporte_servo_giro() {   // aba da ponte ate a lateral do servo (fixo)
    color("Gainsboro") difference() {
        hull() {
            translate([0, ponte_y0 + 6, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=ponte_y1 - ponte_y0 - 6);
            translate([gb_x - sv_w/2 - 3, gb_y + 4, gb_z - 12]) cube([3, 10, 30]);
        }
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(r=caixa_r - 0.01, h=50);   // nao invade a caixa dos 608
    }
}
module alavanca_giro() {        // no garfo, em cima da barra, aponta para a frente
    color("MediumPurple") hull() {
        translate([0, garfo_y1 - 5, 0]) rotate([-90,0,0]) cylinder(r=cubo_g_r, h=5);
        translate([0, garfo_y1 - 5, gb_alav]) rotate([-90,0,0]) cylinder(r=5, h=5);
    }
}
module haste(a, b) { color("Red") { hull() { translate(a) sphere(r=haste_r, $fn=12); translate(b) sphere(r=haste_r, $fn=12); }
                                    for (p=[a,b]) translate(p) sphere(r=rot_r, $fn=16); } }
module haste_giro(g) {           // ponta do garfo gira g; ponta do servo acompanha (paralelogramo)
    a = [ gb_alav * sin(g), lev_y, gb_alav * cos(g)];
    b = [ gb_x + gb_alav * sin(g), lev_y, gb_z + gb_alav * cos(g)];
    haste(a, b);
}

// ---------- inclinacao ----------
ib_y = -66;  ib_z = 0;  ib_alav = 20;
module servo_incl2() { translate([braco_x1, ib_y, ib_z]) rotate([0,90,0]) rotate([0,0,180]) servo(); }   // redefine: embaixo da camara
module suporte_servo_incl() {   // prolonga o braco +x para baixo e faz a mesa do servo
    color("MediumPurple") {
        translate([braco_x0, ib_y + sv_w/2, -4]) cube([braco_x1 - braco_x0, -caixa_r - (ib_y + sv_w/2) + 1, 16]);
        translate([braco_x1 - sv_h + 2, ib_y + sv_w/2, ib_z - 12]) cube([sv_h - 2, 4, sv_l + 2]);
    }
}
module alavanca_incl() {        // presa na ponta do eixo M8, por fora do braco
    color("MediumAquamarine") hull() {
        translate([braco_x1 + 1, 0, 0]) rotate([0,90,0]) cylinder(r=8, h=4);
        translate([braco_x1 + 1, 0, ib_alav]) rotate([0,90,0]) cylinder(r=5, h=4);
    }
}
module haste_incl(t) {
    xh = braco_x1 + 7;
    a = [xh, -ib_alav * sin(t), ib_alav * cos(t)];          // gira com a cabeca (rotate([t,0,0]))
    b = [xh, ib_y - ib_alav * sin(t), ib_z + ib_alav * cos(t)];
    haste(a, b);
}

// ---------- conjuntos ----------
module fixo_b()   { no_pivo() { placa_fixa(); servo_giro(); suporte_servo_giro(); } }
module garfo_b()  { no_pivo() { garfo(); alavanca_giro(); servo_incl2(); suporte_servo_incl(); } }
module cena_b(t=tilt, g=giro) {
    no_pivo() suporte_u();
    fixo_b();
    no_pivo() haste_giro(g);
    em_giro(g) {
        garfo_b();
        no_pivo() haste_incl(t);
        no_pivo() rotate([t,0,0]) { alavanca_incl(); translate([0,0,L]) cabeca_movel(); }
        if (mostrar_capas) no_pivo() color("MediumPurple", 0.35) import("colar3.stl");
    }
}
if (peca == "b_montagem") de_lado2() cena_b();
if (peca == "b_zoom")     de_lado2() intersection() { cena_b(); no_pivo() translate([-130,-110,-60]) cube([260,230,120]); }

// ---------- testes (VAZIO = ok) ----------
module servo_giro_tudo() { no_pivo() { servo_giro(); suporte_servo_giro(); } }
module incl_tudo()       { no_pivo() { servo_incl2(); suporte_servo_incl(); } }
if (peca == "b_t_sgiro_colar")  intersection() { servo_giro_tudo(); em_giro(giro) no_pivo() import("colar3.stl"); }
if (peca == "b_t_sgiro_garfo")  intersection() { servo_giro_tudo(); em_giro(giro) garfo_b(); }
if (peca == "b_t_sgiro_cabeca") intersection() { servo_giro_tudo(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_sincl_cabeca") intersection() { incl_tudo(); cab_t(tilt); }
if (peca == "b_t_sincl_colar")  intersection() { incl_tudo(); no_pivo() import("colar3.stl"); }
if (peca == "b_t_sincl_fixo")   intersection() { em_giro(giro) incl_tudo(); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_sincl_fora")   difference() { incl_tudo(); no_pivo() colar_solido(0); }
if (peca == "b_t_sgiro_fora")   difference() { servo_giro_tudo(); em_giro(giro) no_pivo() colar_solido(0); }
