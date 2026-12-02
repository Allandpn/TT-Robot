// item4_rascunho.scad — RASCUNHO GROSSO do item 4 (22/11): placa fixa + suporte U no CESTO (base curva) e na PONTA DO CANO
// Mesmo U nos dois lugares: a placa da cabeca desce nos trilhos, assenta no degrau de baixo e trava numa lingueta de encaixe.
include <mira_b125r.scad>
de_cano = 50;  di_cano = 47.5;              // PVC esgoto DN 50
y_u0 = placa_y0 - 6;  y_u1 = placa_y0 - 6 + (placa_y1 - placa_y0 - 20);   // U: y -51..46
z_u0 = z_placa - pf_t - u_base_t;           // costas do U: -59
module u_basico() {   // = suporte_u, mas os trilhos so sobem ate a frente da placa por FORA da aba (x > 40): o braco do garfo passa a 3,6 mm
    difference() { suporte_u(); for (s=[-1,1]) translate([s > 0 ? placa_w/2 + folga_u : -placa_w/2 - u_trilho_w - folga_u - 1, -100, z_placa]) cube([u_trilho_w + 1, 300, 30]); }
}
module trava() {     // LINGUETA de encaixe (snap) no degrau de baixo: o dente entra num entalhe na borda de baixo da placa.
    // Para tirar a cabeca: empurrar a lingueta por baixo/por tras e levantar. Nao sai para fora do U (um manipulo embaixo batia no colar a giro 30).
    color("Orange") translate([-6, y_u0, z_u0 + 1]) cube([12, 3, u_base_t + pf_t - 2]);                 // lingueta (no recorte do degrau)
    color("Orange") translate([-4, y_u0 + 3, z_placa - pf_t + 2]) cube([8, 3, 4]);                        // dente (entra no entalhe da placa)
}
// ---------- U no CESTO: costas curvas (casam com a parede do cesto) + moldura por dentro ----------
module u_cesto() {
    u_basico(); trava();
    color("DimGray") difference() {      // costas curvas: largura 116, encostam na parede (r cesto_r)
        intersection() {
            translate([-38, y_u0 - 14, z_u0 - 30]) cube([76, y_u1 - y_u0 + 14, 30]);
            translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) cylinder(r=cesto_r + 5, h=400, center=true, $fn=180);
        }
        translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) cylinder(r=cesto_r, h=400, center=true, $fn=180);
        translate([0,0,z_u0 - 40]) cylinder(r=di_cano/2, h=50);
        for (x=[-31, 31], y=[y_u0 - 7, y_u1 - 8]) translate([x, y, z_u0 - 20]) cylinder(d=5.5, h=30, $fn=16);   // 4 parafusos M5 / rebites (fora dos trilhos)
    }
}
module parede_cesto() {   // trecho da parede do cesto (PP ~3 mm) com o furo de 50 mm
    color("WhiteSmoke", 0.9) difference() {
        intersection() {
            translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) difference() { cylinder(r=cesto_r, h=300, center=true, $fn=180); cylinder(r=cesto_r - 3, h=301, center=true, $fn=180); }
            translate([-110, -200, -400]) cube([220, 300, 400]);
        }
        translate([0,0,z_u0 - 40]) cylinder(d=50, h=50);
    }
}
module moldura_dentro() {  // por dentro do cesto: aperta a parede (sanduiche) e chanfra a saida da bola
    color("SteelBlue") difference() {
        intersection() {
            translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) difference() { cylinder(r=cesto_r - 3, h=400, center=true, $fn=180); cylinder(r=cesto_r - 7, h=401, center=true, $fn=180); }
            translate([-38, y_u0 - 14, -400]) cube([76, y_u1 - y_u0 + 14, 400]);
        }
        translate([0,0,z_u0 - 60]) cylinder(d1=60, d2=di_cano, h=60 - 5.5);
        for (x=[-31, 31], y=[y_u0 - 7, y_u1 - 8]) translate([x, y, z_u0 - 40]) cylinder(d=5.5, h=60, $fn=16);
    }
}
module painel() {  // painel da cabeca na frente do cesto, logo abaixo do U: XT60 + 2 RJ45 (sinais e LED)
    color("#444") difference() {
        intersection() {
            translate([-40, y_u0 - 95, z_u0 - 30]) cube([80, 40, 30]);
            translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) difference() { cylinder(r=cesto_r + 6, h=400, center=true, $fn=180); cylinder(r=cesto_r, h=401, center=true, $fn=180); }
        }
    }
    color("Gold") translate([-30, y_u0 - 80, z_u0 + 2]) cube([16, 8, 4]);            // XT60
    color("Silver") for (x=[-6, 14]) translate([x, y_u0 - 84, z_u0 + 2]) cube([16, 14, 4]);   // RJ45
}
// ---------- U na PONTA DO CANO: o mesmo U + luva para o cano DN 50 ----------
module u_cano() {
    u_basico(); trava();
    color("DimGray") difference() {
        union() {
            translate([-38, y_u0 - 14, z_u0 - 6]) cube([76, y_u1 - y_u0 + 14, 6]);      // costas planas (mesmo U)
            translate([0,0,z_u0 - 40]) cylinder(d=de_cano + 7, h=40, $fn=96);           // luva
        }
        translate([0,0,z_u0 - 41]) cylinder(d=de_cano + 0.5, h=35 + 1, $fn=96);       // encaixe do cano (colado/parafusado)
        translate([0,0,z_u0 - 10]) cylinder(d=di_cano, h=20, $fn=96);
    }
}
module cano() {   // cano horizontal entrando na luva + curva longa descendo
    color("WhiteSmoke") translate([0,0,z_u0 - 40 - 60]) difference() { cylinder(d=de_cano, h=95, $fn=64); translate([0,0,-1]) cylinder(d=di_cano, h=97, $fn=64); }
    color("WhiteSmoke") translate([0, -70, z_u0 - 100]) rotate([0,90,0]) rotate([0,0,0]) rotate_extrude(angle=90, $fn=64) translate([70,0]) difference() { circle(d=de_cano, $fn=48); circle(d=di_cano, $fn=48); }
}
module cabeca_vista(t=0, g=0) {
    no_pivo() { placa_fixa(); servo_giro(); mesa_servo_giro(); }
    no_pivo() color("White") import(tampa_stl);
    em_giro(g) { no_pivo() color("White") import(colar_stl); no_pivo() rotate([t,0,0]) translate([0,0,L]) frente(); }
}
include <estetica.scad>
if (peca == "r_cesto") de_lado2() { cabeca_vista(); no_pivo() { u_cesto(); parede_cesto(); moldura_dentro(); painel(); } }
if (peca == "r_cano")  de_lado2() { cabeca_vista(); no_pivo() { u_cano(); cano(); } }
if (peca == "r_u_cesto") de_lado2() no_pivo() { u_cesto(); moldura_dentro(); translate([0, 60, 0]) placa_fixa(); }
if (peca == "r_u_cano")  de_lado2() no_pivo() { u_cano(); translate([0, 60, 0]) placa_fixa(); }
if (peca == "t_colar_ucesto") intersection() { em_giro(giro) no_pivo() import(colar_stl); no_pivo() { u_cesto(); painel(); } }
if (peca == "t_colar_ucano")  intersection() { em_giro(giro) no_pivo() import(colar_stl); no_pivo() { u_cano(); cano(); } }
if (peca == "t_garfo_u")      intersection() { em_giro(giro) garfo_b(); no_pivo() { u_cesto(); u_cano(); painel(); } }

// ---------- ALAVANCA DE ENGATE RAPIDO (bicicleta, M5 x 32) — so no U do CANO (22/11 21h02) ----------
// Haste M5 atravessa o fundo do U e um RASGO ABERTO EMBAIXO da placa (a placa desce por cima da haste).
// Atras: came + alavanca (deitada para baixo, ao lado da luva). Na frente da placa: porca serrilhada com arruela curva.
// Fechar a alavanca puxa a placa contra o fundo do U (a cunha centraliza; a alavanca segura).
alv_y = -38;
module alavanca_rapida(aberta=false) {
    zb = z_u0 - 6;                                              // costas do U do cano
    color("Silver") translate([0, alv_y, zb - 9]) cylinder(d=5, h=(z_placa + 6) - (zb - 9), $fn=16);        // haste
    color("#222") translate([0, alv_y, zb - 9]) rotate([0, 90, 0]) cylinder(d=16, h=10, center=true, $fn=32);  // came
    color("#222") translate([0, alv_y, zb - 9]) rotate([aberta ? -70 : 0, 0, 0]) hull() {                      // alavanca
        translate([-4, -2, -4]) cube([8, 4, 8]); translate([-3, -62, -2]) cube([6, 4, 4]); }
    color("#222") translate([0, alv_y, z_placa]) cylinder(d=14, h=8, $fn=24);                                   // porca serrilhada
    color("Gray") translate([0, alv_y, z_placa - 0.01]) cylinder(d=18, h=2, $fn=24);                           // arruela
}
module rasgo_placa() { color("Red", 0.5) translate([-3, placa_y0 - 1, z_placa - pf_t - 1]) cube([6, alv_y - placa_y0 + 3, pf_t + 2]); }
if (peca == "r_alav")       de_lado2() no_pivo() { u_cano(); cano(); alavanca_rapida(); placa_fixa(); rasgo_placa(); }
if (peca == "r_alav_ab")    de_lado2() no_pivo() { u_cano(); cano(); alavanca_rapida(true); translate([0, 50, 0]) { placa_fixa(); rasgo_placa(); } }
if (peca == "t_alav")       intersection() { no_pivo() alavanca_rapida(); union() { em_giro(giro) { no_pivo() import(colar_stl); garfo_b(); cab_t(tilt); } } }
if (peca == "t_alav_cabo")  intersection() { no_pivo() alavanca_rapida(); no_pivo() trilha(cabo_F); }
