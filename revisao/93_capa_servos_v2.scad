// =====================================================================
// Robo de tenis de mesa - CAPA TRASEIRA (servos) v2 - SIMULACAO
// L = 130 (antes 100). Colar = ESPELHO da capa da frente:
//   - mesmo contorno triangular (mesma folga e parede);
//   - fundo plano com a borda arredondada R 10 (a capa da frente tem a
//     frente plana com borda R 10);
//   - frente reta e FECHADA, paralela a traseira da capa da frente,
//     so com a abertura por onde o tubo movel e as orelhas inclinam;
//   - fundo fechado nas pontas (abertura so no meio, para o pescoco).
// Chapeu redondo FIXO sobre o servo do giro, centrado no eixo do giro
// (o colar gira em volta dele sem desalinhar).
// =====================================================================
include <92_mira_v1.scad>

peca = "c2_montagem";
usar_stl = false;  // usa colar2.stl ja calculado (gerar com peca="c2_colar" -D usar_stl=false)
L = 125;                 // aprovado pelo Allan (21/11 12h): pescoco maior

/* [Colar] */
c2_t     = 2.4;
c2_r     = 10;          // borda arredondada do fundo (igual a da frente da capa)
c2_zb    = -30;         // face de dentro do fundo
c2_zf    = L + z_base - 1 - 4;   // frente ate 4 mm da traseira da capa; chanfrada pela inclinacao
folga_m  = 2.5;
incl_min = -27; incl_max = 32;
giro_max = 30;

/* [Chapeu do servo do giro] */
ch_r  = 40;             // raio interno (servo + orelhas de fixacao cabem: ~38)
ch_y0 = ponte_y1 + 1;
ch_y1 = ponte_y1 + 8 + sv_h + 4;

/* [Cesto] */
cesto_r  = 120;
z_parede = z_placa - pf_t - u_base_t;

module servo_incl2() { translate([braco_x1, 0, 0]) rotate([0,-90,0]) rotate([0,0,-90]) servo(); }

// ---------- colar (espelho da capa_solida) ----------
module colar_solido(o) {   // o = 0: face de dentro; o = c2_t: face de fora
    zb = c2_zb - o;
    hull() {
        translate([0,0,c2_zf + o]) linear_extrude(0.01) triangulo(capa_folga + o);
        for (t = [0:15:90]) translate([0,0,zb + c2_r - c2_r*sin(t)])
            linear_extrude(0.01) triangulo(capa_folga + o - c2_r + c2_r*cos(t));
    }
}
// cabeca (so o que chega perto do colar), convexa por partes, com folga
z_capa0 = L + z_base - 1;
module capa_caixa(e=0) { translate([0,0,z_capa0 - folga_m - e]) linear_extrude(100) triangulo(capa_folga + capa_parede + folga_m + e); }   // contorno real da capa (convexo)
module tubo_env()   { translate([0,0,9]) cylinder(r=r_ext + folga_m, h=L + z_base - 9 + 2); translate([0,0,L + z_base - flange_t - 1]) cylinder(r=flange_r + folga_m, h=flange_t + 3); }
module orelha_env(s) { hull() { translate([s*(orelha_x0 - folga_m), 0, 0]) rotate([0, s*90, 0]) cylinder(r=11 + folga_m, h=orelha_x1 - orelha_x0 + 2*folga_m); translate([s > 0 ? r_ext - 3 - folga_m : -r_ext - 3 - folga_m, -11 - folga_m, 22 - folga_m]) cube([6 + 2*folga_m, 22 + 2*folga_m, 22 + 2*folga_m]); } }
module eixo_env(s)  { translate([s*orelha_x1, 0, 0]) rotate([0, s*90, 0]) cylinder(r=eixo_d/2 + 1, h=braco_x1 - orelha_x1 + 3); }
module varre_capa(e=0) {
    angs = [for (a=[incl_min:4:incl_max]) a];
    for (i=[0:len(angs)-2]) hull() { rotate([angs[i],0,0]) capa_caixa(e); rotate([angs[i+1],0,0]) capa_caixa(e); }
}
module varre_incl() {
    angs = [for (a=[incl_min:4:incl_max]) a];
    for (i=[0:len(angs)-2]) {
        hull() { rotate([angs[i],0,0]) tubo_env();    rotate([angs[i+1],0,0]) tubo_env(); }
        for (s=[-1,1]) hull() { rotate([angs[i],0,0]) orelha_env(s); rotate([angs[i+1],0,0]) orelha_env(s); }
    }
}
// fixos com folga (o chapeu e redondo no eixo do giro -> a varredura dele e ele mesmo)
module fixo_partes2() {
    translate([-42, placa_y0 - 2, z_placa - pf_t - 2]) cube([84, placa_y1 - placa_y0 + 4, pf_t + 4]);
    translate([-17, ponte_y0 - 2, z_placa - pf_t - 2]) cube([34, ponte_y1 - ponte_y0 + 4, -z_placa + pf_t + 19]);
    translate([0,0,u_tras - 2]) cylinder(r=r_nariz + folga_m, h=-u_tras + 4);
    translate([-placa_w/2 - u_trilho_w - 2, placa_y0 - 8, z_parede - 2]) cube([placa_w + 2*u_trilho_w + 4, 101, u_base_t + pf_t + trilho_p/2 + 4]);
}
module cesto() { translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) cylinder(r=cesto_r, h=400, center=true, $fn=180); }
module chapeu_env() { translate([0, ch_y0 - 2, 0]) rotate([-90,0,0]) cylinder(r=ch_r + c2_t + folga_m, h=ch_y1 - ch_y0 + 20); }
module varre_giro() {
    angs = [for (a=[-giro_max:5:giro_max]) a];
    for (i=[0:len(angs)-2]) {
        hull() { rotate([0,-angs[i],0]) fixo_partes2(); rotate([0,-angs[i+1],0]) fixo_partes2(); }
        hull() { rotate([0,-angs[i],0]) cesto();        rotate([0,-angs[i+1],0]) cesto(); }
    }
    chapeu_env();
}
module colar2() {
    color("MediumPurple", 0.92) difference() {
        difference() { colar_solido(c2_t); varre_capa(0); }        // frente chanfrada pela capa inclinando
        difference() { colar_solido(0);    varre_capa(c2_t); }     // por dentro: parede de c2_t ao longo do chanfro
        varre_incl();
        varre_giro();
    }
}
module chapeu_c() { if (usar_stl) color("Gainsboro") import("chapeu2.stl"); else chapeu(); }
module colar_c() { if (usar_stl) color("MediumPurple", 0.92) import("colar2.stl"); else colar2(); }
// ---------- chapeu fixo ----------
module chapeu() {
    color("Gainsboro") difference() {
        translate([0, ch_y0, 0]) rotate([-90,0,0]) hull() {
            cylinder(r=ch_r + c2_t, h=ch_y1 - ch_y0 - 10);
            translate([0,0,ch_y1 - ch_y0 - 10]) scale([1,1,0.35]) sphere(r=ch_r + c2_t);
        }
        translate([0, ch_y0 - 0.01, 0]) rotate([-90,0,0]) hull() {
            cylinder(r=ch_r, h=ch_y1 - ch_y0 - 10);
            translate([0,0,ch_y1 - ch_y0 - 10]) scale([1,1,0.35]) sphere(r=ch_r);
        }
        translate([-15, ponte_y0 - 1, -100]) cube([30, ponte_y1 - ponte_y0 + 1.5, 100 + z_placa + 20]);   // passagem da ponte (atras)
        for (g=[-25:12.5:25]) rotate([0,g,0]) varre_capa(0);   // frente achatada onde a capa passa (cabeca para cima)
    }
}

// ---------- cena ----------
module capa_frente_vista() { difference() { capa_solida(capa_parede); capa_solida(0); translate([0,0,z_base - 50]) cylinder(r=300, h=50 - 0.5); } }
module cena2(t=tilt, g=giro, capas=true) {
    no_pivo() suporte_u();
    fixo();
    if (capas) no_pivo() chapeu_c();
    em_giro(g) {
        no_pivo() { garfo(); servo_incl2(); if (capas) colar_c(); }
        no_pivo() rotate([t,0,0]) translate([0,0,L]) {
            cabeca_movel();
            if (capas) color("SlateGray", 0.95) render() capa_frente_vista();
        }
    }
}
if (peca == "c2_montagem") de_lado2() cena2();
if (peca == "c2_colar")    colar2();
if (peca == "c2_chapeu")   chapeu();

// ---------- testes (VAZIO = ok) ----------
module cab_t(t) { no_pivo() rotate([t,0,0]) translate([0,0,L]) cabeca_envelope_mira(); }
if (peca == "c2_t_colar_cabeca")  intersection() { no_pivo() colar_c(); cab_t(tilt); }
if (peca == "c2_t_colar_garfo")   intersection() { no_pivo() colar_c(); no_pivo() { garfo(); servo_incl2(); } }
if (peca == "c2_t_colar_fixo")    intersection() { em_giro(giro) no_pivo() colar_c(); union() { fixo(); no_pivo() { suporte_u(); chapeu(); cesto(); } } }
if (peca == "c2_t_chapeu_cabeca") intersection() { no_pivo() chapeu(); em_giro(giro) cab_t(tilt); }
if (peca == "c2_t_chapeu_fixo")   intersection() { no_pivo() chapeu(); fixo(); }
if (peca == "c2_t_chapeu_garfo")  intersection() { no_pivo() chapeu(); em_giro(giro) no_pivo() { garfo(); servo_incl2(); } }
if (peca == "c2_t_garfo_cabeca")  intersection() { no_pivo() { garfo(); servo_incl2(); } cab_t(tilt); }
if (peca == "c2_t_fixo_cabeca")   intersection() { fixo(); em_giro(giro) cab_t(tilt); }
if (peca == "c2_t_servo_fora")    difference() { no_pivo() servo_incl2(); no_pivo() colar_solido(0); }
if (peca == "dbg_capa")  intersection() { no_pivo() colar_c(); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) capa_solida(capa_parede); }
if (peca == "dbg_corpo") intersection() { no_pivo() colar_c(); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) corpo_v3(); }
if (peca == "dbg_tubo")  intersection() { no_pivo() colar_c(); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) { tubo(); no_pivo() orelhas(); } }
