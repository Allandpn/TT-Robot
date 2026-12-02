// traseira_rascunho.scad — RASCUNHO GROSSO: fundo fechado do colar (22/11)
// Ideia: o fundo do colar vira um CILINDRO EM PE (eixo = eixo do giro, raio Rb): girando, ele desliza dentro de si mesmo.
// Atras dele, um ESCUDO FIXO (cilindro Rb + folga, parte da placa do pescoco) cobre as fendas por onde passam a ponte e o nariz.
// Custo: a placa do pescoco recua ~35 mm (ponte e funil mais compridos).
include <estetica.scad>
Rb = 75;  esc_t = 2.4;  esc_f = 1.0;  esc_ang = 80;
module cyl_y(r, h=400) { rotate([-90,0,0]) cylinder(r=r, h=h, center=true, $fn=160); }
module colar_novo_solido(o) {
    intersection() {
        translate([0,0,-(Rb + o) - 1]) cylinder(r=c3_r + o, h=Rb + o + 1 + c2_zf + o, $fn=160);
        union() { translate([-300,-300,0]) cube([600,600,300]); cyl_y(Rb + o); }
    }
}
module colar_novo() {
    difference() {
        colar_novo_solido(c2_t);
        colar_novo_solido(0);
        varre_capa(0);                                 // frente igual ao colar atual
        translate([0, ch_y0, 0]) rotate([-90,0,0]) cylinder(r=ch_r + c2_t + folga_m, h=100);   // furo de cima (tampa rente)
        // fendas escondidas atras do escudo: ponte (em cima) e nariz/funil (no meio)
        for (f = [[46, 72, 15], [-30, 30, 27]]) intersection() {
            translate([-150, f[0], -200]) cube([300, f[1] - f[0], 200]);
            rotate([0,180,0]) linear_extrude(height=0.01) square(1);   // (marcador)
            hull() for (a = [-(atan(f[2]/Rb) + 32), atan(f[2]/Rb) + 32]) rotate([0, 180 + a, 0]) translate([-1, f[0], 0]) cube([2, f[1] - f[0], Rb + 20]);
        }
    }
}
module escudo() {
    intersection() {
        difference() { cyl_y(Rb + c2_t + esc_f + esc_t); cyl_y(Rb + c2_t + esc_f); }
        hull() for (a = [-esc_ang:10:esc_ang]) rotate([0, 180 + a, 0]) translate([-0.5, -200, 0]) cube([1, 400, 200]);   // so atras
        rotate([0,0,0]) cylinder(r=t_r - 3, h=600, center=true, $fn=160);   // mesmo contorno do colar visto de tras
    }
}
module pescoco() {   // placa + suporte U + cano (rascunho), atras do escudo
    translate([-40, -60, -(Rb + c2_t + esc_f + esc_t) - 14]) cube([80, 130, 14]);
    translate([0, 0, -(Rb + 40) - 60]) cylinder(d=60, h=60, $fn=60);
}
module cena_tras(t=tilt, g=giro) {
    no_pivo() color(cor_tri) { escudo(); pescoco(); }
    no_pivo() color(cor_disco) import("tampa_rente.stl");
    em_giro(g) {
        no_pivo() color(cor_disco) colar_novo();
        no_pivo() rotate([t,0,0]) translate([0,0,L]) frente();
    }
}
if (peca == "rasc") rotate([90,0,0]) cena_tras();
if (peca == "atual") rotate([90,0,0]) { no_pivo() color(cor_disco) import("tampa_rente.stl"); no_pivo() color(cor_tri) { placa_fixa(); suporte_u(); }
                                        em_giro(giro) { no_pivo() color(cor_disco) import(colar_stl); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) frente(); } }
if (peca == "rasc_cor") rotate([90,0,0]) {
    no_pivo() { color("#f08a24") escudo(); color("#777") pescoco(); color("#6b4fd8") import("tampa_rente.stl"); }
    em_giro(giro) { no_pivo() color("#6b4fd8") colar_novo(); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) color("#cfd3da") frente(); }
}
if (peca == "dbg_colar") colar_novo_solido(c2_t);
if (peca == "dbg_esc") escudo();
