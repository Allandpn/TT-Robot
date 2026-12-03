// =====================================================================
// Robo de tenis de mesa - MIRA v1 (itens 1.4.3 e 1.4.4) - RASCUNHO
// Encaixe padrao (U) + placa fixa (funil + nariz + ponte) + giro em cima
// + garfo pendurado + servos DS3218 + orelhas no tubo movel + cabeca.
// Base: camara_v1.scad (L = 100, desvio 35) e cabeca_v2.scad.
//
// Coordenadas no PIVO (modulo no_pivo): x = lateral, y = para cima,
// z = para a frente (eixo da bola). Inclinacao = rotacao em x
// (positivo = para baixo); giro = rotacao em y.
// Cadeia: fixo (U + placa + ponte + servo do giro)
//         -> garfo (gira no giro)  -> cabeca (inclina no garfo).
// =====================================================================
include <91_camara_v1.scad>

peca  = "montagem";
tilt  = 0;
giro  = 0;
explo = 0;      // afastamento da vista explodida
mostrar_capa = true;

/* [Servo DS3218 (anuncio - conferir)] */
sv_l = 40.5; sv_w = 20; sv_h = 40;   // corpo (sem orelhas)
sv_eixo = 10;                         // eixo a 10 mm de uma ponta (no comprimento)
sv_orelha_l = 54.5; sv_orelha_t = 2.5; sv_orelha_h = 28;  // orelhas de fixacao

/* [Rolamento 608ZZ] */
rol_d = 22; rol_b = 7; eixo_d = 8;
caixa_r = 15;          // caixa do rolamento (raio externo)

/* [Encaixe padrao (U)] */
pf_t      = 8;
z_placa   = -45;       // face da frente da placa (= traseira do funil)
placa_w   = 80;        // largura
placa_y0  = -45; placa_y1 = 72;
u_trilho_w = 8; trilho_p = 8; folga_u = 0.3;
u_base_t  = 6;

/* [Giro em cima] */
ponte_y0 = 50; ponte_y1 = 66;          // caixa dos 2 x 608 (2 x 7 + paredes)
garfo_y0 = 38; garfo_y1 = 47;          // barra de cima do garfo
cubo_g_r = 9;                          // cubo do garfo que sobe pelos rolamentos

/* [Inclinacao] */
orelha_x0 = 38; orelha_x1 = 48;        // munhao da orelha (no tubo movel)
braco_x0  = 50; braco_x1 = 62;         // braco do garfo com o 608
braco_z   = 12;                        // meia espessura do braco

// ---------------- compradas ----------------
// servo com o eixo na origem, saindo para +z; corpo para -z
module servo() {
    color("#222222") translate([-sv_eixo, -sv_w/2, -sv_h]) cube([sv_l, sv_w, sv_h]);
    color("#333333") translate([-sv_eixo - (sv_orelha_l - sv_l)/2, -sv_w/2, -sv_h + sv_orelha_h]) cube([sv_orelha_l, sv_w, sv_orelha_t]);
    color("Silver") cylinder(d=6, h=4);
    color("Silver") translate([0,0,4]) hull() { cylinder(d=10, h=2); translate([20,0,0]) cylinder(d=6, h=2); }   // braco 25T
}
module rolamento() { color("Silver") difference() { cylinder(d=rol_d, h=rol_b); translate([0,0,-1]) cylinder(d=eixo_d, h=rol_b + 2); } }

// ---------------- FIXO ----------------
module suporte_u() {   // vai no cesto / ponta do cano (a placa desce nele)
    color("DimGray") difference() {
        translate([-placa_w/2 - u_trilho_w, placa_y0 - 6, z_placa - pf_t - u_base_t]) cube([placa_w + 2*u_trilho_w, placa_y1 - placa_y0 - 20, u_base_t + pf_t + trilho_p/2]);
        translate([-placa_w/2 - folga_u, placa_y0 - 6 + 6 - folga_u, z_placa - pf_t - folga_u]) cube([placa_w + 2*folga_u, 200, pf_t + 2*folga_u]);   // canal da placa
        translate([-placa_w/2 + u_trilho_w, placa_y0, z_placa - 1]) cube([placa_w - 2*u_trilho_w, 200, 20]);                                              // boca do U
        translate([0,0,z_placa - 50]) cylinder(r=r_cano, h=60);                                                                                      // passagem da bola
    }
}
module placa_fixa() {
    color("Gainsboro") difference() {
        union() {
            translate([-placa_w/2, placa_y0, z_placa - pf_t]) cube([placa_w, placa_y1 - placa_y0, pf_t]);
            // ponte: da placa ate a caixa dos rolamentos do giro, por cima da camara
            hull() {
                translate([-caixa_r, ponte_y0, z_placa - pf_t]) cube([2*caixa_r, ponte_y1 - ponte_y0, 1]);
                translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=ponte_y1 - ponte_y0);
            }
            // nervura da ponte (desce ate a placa)
            hull() {
                translate([-4, ponte_y0, z_placa - pf_t]) cube([8, 1, 1]);
                translate([-4, 30, z_placa - pf_t]) cube([8, 1, 1]);
                translate([-4, ponte_y0, z_placa + 20]) cube([8, 1, 1]);
            }
        }
        translate([0,0,z_placa - 20]) cylinder(r=r_cano, h=30);                      // furo da bola
        for (y=[ponte_y0, ponte_y1 - rol_b]) translate([0, y - 0.01, 0]) rotate([-90,0,0]) cylinder(d=rol_d, h=rol_b + 0.02);   // 2 x 608
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(d=12, h=40);     // passagem do cubo
    }
    color("Gainsboro") rotate_extrude($fn=120) nariz_2d();
}
// servo do giro: em cima da ponte, eixo para baixo no eixo do giro, corpo para tras
module servo_giro() { translate([0, ponte_y1 + 8, 0]) rotate([90,0,0]) rotate([0,0,-90]) servo(); }

// ---------------- GARFO (gira no giro) ----------------
module garfo() {
    color("MediumPurple") difference() {
        union() {
            translate([-braco_x1, garfo_y0, -braco_z]) cube([2*braco_x1, garfo_y1 - garfo_y0, 2*braco_z]);   // barra de cima
            translate([0, garfo_y1 - 0.01, 0]) rotate([-90,0,0]) cylinder(r=cubo_g_r, h=ponte_y0 - garfo_y1 - 0.5);  // ate encostar no rolamento
            translate([0, garfo_y1, 0]) rotate([-90,0,0]) cylinder(d=eixo_d, h=ponte_y1 + 1.5 - garfo_y1);        // eixo (M8) pelos 608 (o braco do servo prende no topo)
            for (s=[-1,1]) {
                translate([s > 0 ? braco_x0 : -braco_x1, -caixa_r, -braco_z]) cube([braco_x1 - braco_x0, garfo_y1 + caixa_r, 2*braco_z]);  // braco
                translate([s*braco_x0, 0, 0]) rotate([0, s*90, 0]) cylinder(r=caixa_r, h=braco_x1 - braco_x0);                            // caixa do 608
            }
        }
        for (s=[-1,1]) translate([s*(braco_x0 - 0.01), 0, 0]) rotate([0, s*90, 0]) translate([0,0,(braco_x1 - braco_x0 - rol_b)/2]) cylinder(d=rol_d, h=rol_b + 0.02 + 20);
    }
}
// servo da inclinacao: por fora do braco +x, eixo no eixo da inclinacao, corpo para baixo
module servo_incl() { translate([braco_x1 + 8, 0, 0]) rotate([0,-90,0]) rotate([0,0,-90]) servo(); }

// ---------------- CABECA (inclina no garfo) ----------------
module orelhas() {
    color("MediumAquamarine") for (s=[-1,1]) difference() {
        hull() {
            translate([s*orelha_x0, 0, 0]) rotate([0, s*90, 0]) cylinder(r=11, h=orelha_x1 - orelha_x0);
            translate([s > 0 ? r_ext - 3 : -r_ext - 3, -11, 22]) cube([6, 22, 22]);
        }
        translate([s*(orelha_x0 - 1), 0, 0]) rotate([0, s*90, 0]) cylinder(d=eixo_d - 0.4, h=orelha_x1 - orelha_x0 + 2);   // eixo M8 rosqueado/colado
        translate([0,0,-5]) cylinder(r=r_ext - 0.5, h=80);   // nao invade o tubo
    }
}
module eixos_incl() {   // eixos M8 ate os rolamentos (fora dos testes: passam por dentro dos 608)
    for (s=[-1,1]) color("Silver") translate([s*orelha_x1, 0, 0]) rotate([0, s*90, 0]) cylinder(d=eixo_d, h=braco_x1 - orelha_x1 + (s > 0 ? 2 : 0));
}
module cabeca_movel() {
    tubo();
    no_pivo() { orelhas(); eixos_incl(); }
    corpo_v3();
    em_cada_roda() modulo_roda();
}
module cabeca_envelope_mira() { tubo(); no_pivo() orelhas(); corpo_v3(); capa_solida(capa_parede); }

// ---------------- conjuntos ----------------
module fixo()  { no_pivo() { placa_fixa(); servo_giro(); } }
module em_giro(g=giro) { no_pivo() rotate([0,g,0]) translate([0,0,L]) children(); }
module garfo_conj() { no_pivo() { garfo(); servo_incl(); } }

module montagem(t=tilt, g=giro, capa=true) {
    no_pivo() suporte_u();
    fixo();
    em_giro(g) {
        garfo_conj();
        no_pivo() rotate([t,0,0]) translate([0,0,L]) {
            cabeca_movel();
            if (capa) color("SlateGray", 0.35) capa_solida(capa_parede);
        }
    }
    no_pivo() color("orange") sphere(r=20);
}
module de_lado2() { multmatrix([[0,0,1,0],[-1,0,0,0],[0,1,0,0],[0,0,0,1]]) children(); }
module meia2() { intersection() { children(); translate([-300,-300,-300]) cube([300,600,600]); } }

if (peca == "montagem")    de_lado2() montagem(capa=mostrar_capa);
if (peca == "corte_mira")  de_lado2() meia2() montagem(capa=false);
if (peca == "explodido")   de_lado2() {
    no_pivo() translate([0,0,-explo]) suporte_u();
    fixo();
    translate([0, explo, 0]) no_pivo() { garfo(); translate([explo,0,0]) servo_incl(); }
    translate([0,0,explo]) { cabeca_movel(); }
}

// ---------------- testes (cada um deve dar VAZIO) ----------------
// 1) fixo x cabeca (giro + inclinacao)
if (peca == "t_fixo_cabeca")  intersection() { fixo(); em_giro(giro) no_pivo() rotate([tilt,0,0]) translate([0,0,L]) cabeca_envelope_mira(); }
// 2) garfo x cabeca (so inclinacao)
if (peca == "t_garfo_cabeca") intersection() { garfo_conj(); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) cabeca_envelope_mira(); }
// 3) garfo x fixo (so giro)
if (peca == "t_garfo_fixo")   intersection() { fixo(); em_giro(giro) garfo_conj(); }
// 4) garfo/cabeca x suporte U
if (peca == "t_u")            intersection() { no_pivo() suporte_u(); em_giro(giro) { garfo_conj(); no_pivo() rotate([tilt,0,0]) translate([0,0,L]) cabeca_envelope_mira(); } }
if (peca == "t_fixo_sem_capa") intersection() { fixo(); em_giro(giro) no_pivo() rotate([tilt,0,0]) translate([0,0,L]) { tubo(); no_pivo() orelhas(); corpo_v3(); em_cada_roda() { roda(); motor(); } } }
