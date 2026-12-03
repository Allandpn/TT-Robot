// =====================================================================
// Robo de tenis de mesa - CAPA TRASEIRA (servos) v3 - REDONDA - SIMULACAO
// Mesmo esquema da v2 (L = 125, colar no garfo, chapeu fixo no eixo do
// giro), mas o colar e REDONDO em volta do eixo da bola:
//   - circulo que contem o servo da inclinacao (canto a ~106 mm do eixo);
//   - fundo plano com borda R 10, frente fechada e chanfrada pela capa
//     da frente inclinando;
//   - servo do giro baixado 6 mm (acoplamento afundado na ponte) ->
//     chapeu baixo, centrado no topo do circulo.
// =====================================================================
include <93_capa_servos_v2.scad>

peca = "c3_montagem";
usar_stl = false;

/* [Colar redondo] */
c3_r = 109;                  // raio interno (servo da inclinacao: canto a ~106,3)
desce_servo_giro = 6;        // servo do giro mais baixo (acoplamento afundado na ponte)

// servo do giro mais baixo (redefine o modulo do mira_v1)
module servo_giro() { translate([0, ponte_y1 + 8 - desce_servo_giro, 0]) rotate([90,0,0]) rotate([0,0,-90]) servo(); }
ch_y1 = ponte_y1 + 8 - 6 + sv_h + 4;   // (literal: reatribuicao e avaliada na posicao original)

// colar: mesma construcao da v2, contorno circular (redefine colar_solido)
module colar_solido(o) {
    zb = c2_zb - o;
    hull() {
        translate([0,0,c2_zf + o]) cylinder(r=c3_r + o, h=0.01, $fn=180);
        for (t = [0:15:90]) translate([0,0,zb + c2_r - c2_r*sin(t)])
            cylinder(r=c3_r + o - c2_r + c2_r*cos(t), h=0.01, $fn=180);
    }
}
module colar3_c() { if (usar_stl) color("MediumPurple", 0.92) import("colar3.stl"); else colar2(); }
module chapeu3_c() { if (usar_stl) color("Gainsboro") import("chapeu3.stl"); else chapeu(); }

module cena3(t=tilt, g=giro, capas=true) {
    no_pivo() suporte_u();
    fixo();
    if (capas) no_pivo() chapeu3_c();
    em_giro(g) {
        no_pivo() { garfo(); servo_incl2(); if (capas) colar3_c(); }
        no_pivo() rotate([t,0,0]) translate([0,0,L]) {
            cabeca_movel();
            if (capas) color("SlateGray", 0.95) render() capa_frente_vista();
        }
    }
}
if (peca == "c3_montagem") de_lado2() cena3();
if (peca == "c3_colar")    colar2();
if (peca == "c3_chapeu")   chapeu();

// testes (VAZIO = ok)
if (peca == "c3_t_colar_cabeca")  intersection() { no_pivo() colar3_c(); cab_t(tilt); }
if (peca == "c3_t_colar_garfo")   intersection() { no_pivo() colar3_c(); no_pivo() { garfo(); servo_incl2(); } }
if (peca == "c3_t_colar_fixo")    intersection() { em_giro(giro) no_pivo() colar3_c(); union() { fixo(); no_pivo() { suporte_u(); chapeu3_c(); cesto(); } } }
if (peca == "c3_t_chapeu_cabeca") intersection() { no_pivo() chapeu3_c(); em_giro(giro) cab_t(tilt); }
if (peca == "c3_t_chapeu_fixo")   intersection() { no_pivo() chapeu3_c(); fixo(); }
if (peca == "c3_t_chapeu_garfo")  intersection() { no_pivo() chapeu3_c(); em_giro(giro) no_pivo() { garfo(); servo_incl2(); } }
if (peca == "c3_t_fixo_cabeca")   intersection() { fixo(); em_giro(giro) cab_t(tilt); }
if (peca == "c3_t_servo_fora")    difference() { no_pivo() servo_incl2(); no_pivo() colar_solido(0); }
