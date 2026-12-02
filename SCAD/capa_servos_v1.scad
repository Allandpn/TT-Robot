// =====================================================================
// Robo de tenis de mesa - CAPA TRASEIRA (servos) v1 - SIMULACAO
// Mesmo contorno triangular da capa da frente, em 2 partes:
//   COLAR      - preso no garfo: gira, nao inclina. Cobre o servo da
//                inclinacao, os bracos do garfo e as orelhas.
//   TOPO FIXO  - preso na ponte: cobre a ponte e o servo do giro
//                ("chapeu" sobre o servo).
// A forma e obtida por subtracao: contorno da capa (+ folga) menos tudo
// o que se move em relacao a cada parte (capa da frente inclinando,
// pecas fixas vistas do garfo girando, parede do cesto).
// Coordenadas no pivo (x lateral, y cima, z frente), como em mira_v1.
// =====================================================================
include <mira_v1.scad>

peca = "cs_montagem";

/* [Capa traseira] */
ct_extra  = 4;          // contorno 4 mm maior que a capa da frente
ct_t      = 2.4;        // parede
zb_colar  = -28;        // parede de tras do colar
z_frente  = 56;         // limite para a frente (capa da frente comeca em 58)
y_corte   = 69;         // acima: topo fixo; abaixo: colar
folga_c   = 2.5;        // folga para pecas que se movem
zb_topo   = -37;        // parede de tras do topo fixo

/* [Faixa de movimento usada na simulacao] */
incl_min = -27; incl_max = 32;   // relativo ao garfo (negativo = cima)
giro_max = 30;

/* [Cesto] */
cesto_r  = 120;                          // raio externo (conferir)
z_parede = z_placa - pf_t - u_base_t;    // costas do suporte U = parede do cesto

// ---------- servo da inclinacao afundado 8 mm (braco no rebaixo do garfo) ----------
module servo_incl2() { translate([braco_x1, 0, 0]) rotate([0,-90,0]) rotate([0,0,-90]) servo(); }

// ---------- envelopes (com folga) ----------
// capa da frente no referencial da cabeca (z a partir do pivo)
z_capa0 = L + z_base - 1;               // 58
z_capa1 = L + capa_z1;                  // 145
module capa_caixa() { translate([-250, -105 - folga_c, z_capa0 - folga_c]) cube([500, 105 + 112 + 2*folga_c, z_capa1 - z_capa0 + 2*folga_c]); }
module capa_varrida_incl() {   // no referencial do garfo
    angs = [for (a=[incl_min:5:incl_max]) a];
    for (i=[0:len(angs)-2]) hull() { rotate([angs[i],0,0]) capa_caixa(); rotate([angs[i+1],0,0]) capa_caixa(); }
}
// pecas fixas (convexas, com folga)
module fixo_partes() {
    translate([-42, -47, z_placa - pf_t - 2]) cube([84, 117, pf_t + 4]);                          // placa
    translate([-17, ponte_y0 - 2, z_placa - pf_t - 2]) cube([34, ponte_y1 - ponte_y0 + 4, -z_placa + pf_t + 19]);  // ponte
    translate([0,0,u_tras - 2]) cylinder(r=r_nariz + folga_c, h=-u_tras + 4);                         // nariz/funil
    translate([-12, ponte_y1 + 6, -33]) cube([24, sv_h + 6, 46]);                                    // servo do giro
    translate([-placa_w/2 - u_trilho_w - 2, placa_y0 - 8, z_parede - 2]) cube([placa_w + 2*u_trilho_w + 4, 101, u_base_t + pf_t + trilho_p/2 + 4]); // suporte U
}
module cesto() { translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) cylinder(r=cesto_r, h=400, center=true, $fn=180); }
// tudo que e fixo, visto do garfo girando (giro em y)
module fixo_varrido_giro() {
    angs = [for (a=[-giro_max:5:giro_max]) a];
    for (i=[0:len(angs)-2]) {
        hull() { rotate([0,-angs[i],0]) fixo_partes(); rotate([0,-angs[i+1],0]) fixo_partes(); }
        hull() { rotate([0,-angs[i],0]) cesto(); rotate([0,-angs[i+1],0]) cesto(); }
    }
}
// capa da frente vista do topo fixo (giro + inclinacao)
module capa_varrida_total() {
    for (g=[-25:12.5:25]) rotate([0,g,0]) capa_varrida_incl();
}

// ---------- COLAR ----------
module colar_bruto() {
    difference() {
        intersection() {
            translate([0,0,zb_colar]) linear_extrude(z_frente - zb_colar) triangulo(capa_folga + capa_parede + ct_extra);
            translate([-300,-300,-300]) cube([600, 300 + y_corte - 1.5, 600]);
        }
        translate([0,0,zb_colar + ct_t]) linear_extrude(200) triangulo(capa_folga + capa_parede + ct_extra - ct_t);
    }
}
module colar() {
    color("MediumPurple", 0.9) difference() {
        colar_bruto();
        capa_varrida_incl();
        fixo_varrido_giro();
    }
}
// ---------- TOPO FIXO ----------
module topo_2d(o) {
    hull() {
        intersection() { triangulo(capa_folga + capa_parede + ct_extra + o); translate([-300, y_corte]) square([600, 300]); }
        translate([-14 - o, y_corte]) square([28 + 2*o, ponte_y1 + 8 + sv_h + 4 - y_corte + o]);   // chapeu do servo do giro
    }
}
module topo_fixo() {
    color("Gainsboro", 0.95) difference() {
        translate([0,0,zb_topo]) linear_extrude(z_frente - zb_topo) topo_2d(0);
        translate([0,0,zb_topo + ct_t]) linear_extrude(200) offset(delta=-ct_t) topo_2d(0);
        translate([-300, -300, -300]) cube([600, 300 + y_corte, 600]);     // so acima do corte
        capa_varrida_total();
    }
}

// ---------- vistas ----------
module cena(t=tilt, g=giro, capas=true) {
    no_pivo() suporte_u();
    fixo();
    if (capas) no_pivo() topo_fixo();
    em_giro(g) {
        no_pivo() { garfo(); servo_incl2(); if (capas) colar(); }
        no_pivo() rotate([t,0,0]) translate([0,0,L]) {
            cabeca_movel();
            if (capas) color("SlateGray", 0.9) render() capa_inteira_simples();
        }
    }
}
module capa_inteira_simples() { difference() { capa_solida(capa_parede); capa_solida(0); translate([0,0,z_base - 50]) cylinder(r=300, h=50 - 0.5); } }

if (peca == "cs_montagem") de_lado2() cena();
if (peca == "cs_colar")    colar();
if (peca == "cs_topo")     topo_fixo();
if (peca == "cs_pecas")    de_lado2() no_pivo() { colar(); topo_fixo(); }

// ---------- testes (VAZIO = ok) ----------
module cabeca_env_t(t) { no_pivo() rotate([t,0,0]) translate([0,0,L]) cabeca_envelope_mira(); }
if (peca == "cs_t_colar_cabeca") intersection() { no_pivo() colar(); cabeca_env_t(tilt); }
if (peca == "cs_t_colar_garfo")  intersection() { no_pivo() colar(); no_pivo() { garfo(); servo_incl2(); } }
if (peca == "cs_t_colar_fixo")   intersection() { em_giro(giro) no_pivo() colar(); union() { fixo(); no_pivo() { suporte_u(); topo_fixo(); cesto(); } } }
if (peca == "cs_t_topo_cabeca")  intersection() { no_pivo() topo_fixo(); em_giro(giro) cabeca_env_t(tilt); }
if (peca == "cs_t_topo_garfo")   intersection() { no_pivo() topo_fixo(); em_giro(giro) no_pivo() { garfo(); servo_incl2(); } }
if (peca == "cs_t_servo_dentro") difference() { no_pivo() servo_incl2(); no_pivo() translate([0,0,-100]) linear_extrude(300) triangulo(capa_folga + capa_parede + ct_extra - ct_t); }
if (peca == "cs_t_garfo_cabeca2") intersection() { no_pivo() { garfo(); servo_incl2(); } cabeca_env_t(tilt); }
