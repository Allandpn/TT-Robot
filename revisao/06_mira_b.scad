// mira_b.scad — OPCAO B (aprovada 21/11 20h03): servos ligados por haste, estilo AIMY
// Coordenadas no pivo: x lateral, y para cima, z para a frente. tilt + = para baixo.
// (inclinacao: alavanca e braco do servo apontam para CIMA -> a haste nao desce e cabe no colar)
// GIRO: servo FIXO ao lado da ponte (eixo vertical, braco para baixo) + biela curta impressa com 2 rolamentos 683ZZ
//       (paralelogramo 1:1, alavancas de 25 mm). Garfo pendurado num parafuso M8 (cabeca em cima, porca presa no cubo).
// INCLINACAO: servo PRESO NO GARFO, embaixo da camara; alavanca de 25 mm na cabeca do parafuso M8 (por fora do braco +x)
//       + biela impressa com 2 rolamentos 683ZZ ate o braco do servo (1:1, sem folga; 21/11 20h59). Eixos M8 = parafusos com porca presa na orelha.
// TAMPA fixa rente ao colar no furo de cima (r 45), no lugar do chapeu.
include <94_capa_servos_v3.scad>

peca = "b_montagem";
mostrar_capas = true;
usar_stl_b = true;    // tampa_b.stl ja calculada (gerar com peca="b_tampa" -D usar_stl_b=false)
colar_stl = "colar3.stl";  tampa_stl = "tampa_b.stl";

garfo_y1 = 45;
ponte_y1 = 76;        // 22/11: caixa dos 608 do giro 50-76 (antes 66): rolamentos 19 mm entre centros (antes 9) -> menos balanco
ch_y0 = 67;           // furo de cima do colar continua comecando em y 67 (colar_125r.stl)        // barra do garfo 38-45 (antes 47): sobra espaco para a biela embaixo da ponte

alav = 25;
ins_d = 4.0; ins_p = 6.7;   // insertos M3 comprados (O 4,6 x 5,7): furo O 4,0 x 6,7 (ajustar no cupom)
phi_i = 25;           // alavanca da inclinacao: para cima, 25 graus para a frente (nao bate na placa fixa com giro 30 + cabeca para cima)            // alavancas e bracos dos servos (25 mm: menos folga angular que 20)

// ---------- pecas compradas (rascunho) ----------
module rol683() { color("Silver") difference() { cylinder(d=7, h=3, center=true, $fn=24); cylinder(d=3, h=4, center=true, $fn=12); } }
module rotula(comp=14) {     // terminal rotular M3 19 mm: olho em [0,0,0], corpo ao longo de +z ate 'comp'
    color("#202020") { rotate([0,90,0]) cylinder(d=10, h=6, center=true, $fn=24); hull() { translate([0,0,3]) cylinder(d=6, h=1, $fn=6); translate([0,0,comp - 1]) cylinder(d=6, h=1, $fn=6); } }
    color("Goldenrod") sphere(d=7, $fn=16);
}
module parafuso_m8(comp) { color("Silver") { cylinder(d=8, h=comp, $fn=24); translate([0,0,-5.3]) cylinder(d=14.4, h=5.3, $fn=6); } }
module porca_m8() { color("Silver") difference() { cylinder(d=14.4, h=6.5, $fn=6); translate([0,0,-1]) cylinder(d=8, h=9, $fn=24); } }

module servo_sb() {   // servo sem o braco (o braco e desenhado a parte, na posicao certa)
    color("#222222") translate([-sv_eixo, -sv_w/2, -sv_h]) cube([sv_l, sv_w, sv_h]);
    color("#333333") translate([-sv_eixo - (sv_orelha_l - sv_l)/2, -sv_w/2, -sv_h + sv_orelha_h]) cube([sv_orelha_l, sv_w, sv_orelha_t]);
    color("Silver") cylinder(d=6, h=4);
}
module braco(p0, p1, ax="y") {   // braco de metal do servo, 2,5 mm de espessura, de p0 (eixo) ate p1 (pino)
    r = ax == "y" ? [-90,0,0] : [0,90,0];
    color("Silver") hull() { translate(p0) rotate(r) cylinder(d=10, h=2.5, center=true, $fn=16); translate(p1) rotate(r) cylinder(d=6, h=2.5, center=true, $fn=12); }
}

// ================= GIRO =================
gb_x = 27;  gb_z = -6;  gb_y = 56;   // eixo do servo do giro (aponta para baixo); corpo y 56-96; braco y 50-52
fl_y = gb_y + sv_h - sv_orelha_h;    // face de baixo das abas de fixacao (y 68)
bi_y0 = garfo_y1 + 0.5;  bi_t = 4;   // biela y 45.5-49.5
furos_servo = [-14.5, 35];           // furos das abas (ao longo do comprimento, a partir do eixo); 49,5 entre furos

module servo_giro() { translate([gb_x, gb_y, gb_z]) rotate([90,0,0]) rotate([0,0,90]) servo_sb(); }
module braco_giro(g) { braco([gb_x, gb_y - 5, gb_z], [gb_x + alav*cos(g), gb_y - 5, gb_z - alav*sin(g)], "y"); }
module mesa_servo_giro() {           // fixa: sai da caixa da ponte, segura as abas por baixo
    color("Gainsboro") difference() {
        union() {
            hull() {
                translate([0, ponte_y1 - 4, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=4);
                translate([gb_x - sv_w/2 - 5, fl_y - 4, gb_z - 17]) cube([sv_w + 8, 4, sv_orelha_l]);
            }
            translate([caixa_r - 2, ponte_y0 + 4, -10]) cube([gb_x - sv_w/2 - 1 - caixa_r + 2, fl_y - ponte_y0 - 4, 20]);  // nervura ate a caixa
            for (f = furos_servo, s = [-5, 5]) translate([gb_x + s, fl_y - ins_p - 0.5, gb_z + f]) rotate([-90,0,0]) cylinder(d=8, h=ins_p + 0.5, $fn=24);  // ressaltos dos insertos
        }
        translate([gb_x - sv_w/2 - 0.5, gb_y - 1, gb_z - 10.5]) cube([sv_w + 1, 20, sv_l + 1]);       // janela do corpo
        for (f = furos_servo, s = [-5, 5]) translate([gb_x + s, fl_y - ins_p, gb_z + f]) rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);  // insertos M3
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(r=rol_d/2, h=40);   // nao fecha a caixa dos 608 nem a cabeca do M8
    }
}
module alavanca_giro() {             // 21/11 22h40: o pino da biela fica NA BARRA do garfo, 25 mm para o lado (+x)
    // (antes a alavanca saia 31 mm para a frente e batia no tubo com a cabeca acima de ~17 graus para cima)
    color("MediumPurple") difference() {
        translate([alav, garfo_y0, 0]) rotate([-90,0,0]) cylinder(r=7, h=garfo_y1 - garfo_y0);
        translate([alav, garfo_y0 - 1, 0]) rotate([-90,0,0]) cylinder(d=ins_d, h=20, $fn=16);   // inserto M3 passante
    }
}
// biela: liga o pino da alavanca (gira com o garfo) ao pino do braco do servo
module biela(g) {
    a = [alav * cos(g), 0, -alav * sin(g)];               // braco e alavanca apontam para +x (paralelogramo 1:1)
    b = [gb_x + alav * cos(g), 0, gb_z - alav * sin(g)];
    translate([0, bi_y0, 0]) {
        color("Tomato") difference() {
            hull() { for (p=[a,b]) translate(p) rotate([-90,0,0]) cylinder(r=6, h=bi_t); }
            for (p=[a,b]) translate(p + [0,-1,0]) rotate([-90,0,0]) cylinder(d=7, h=bi_t + 2, $fn=24);
        }
        for (p=[a,b]) translate(p + [0, bi_t/2, 0]) rotate([-90,0,0]) rol683();
    }
}
module eixo_giro() {   // parafuso M8 x 40 de cima para baixo: cabeca no 608 de cima, porca presa no cubo do garfo
    translate([0, ponte_y1 + 0.5, 0]) rotate([90,0,0]) parafuso_m8(40);   // M8 x 40 (ponte mais alta)
    translate([0, garfo_y0 + 0.5, 0]) rotate([-90,0,0]) porca_m8();
}

// ================= INCLINACAO =================
ib_y = -66;  ib_z = 0;
fl_x = braco_x1 - sv_h + sv_orelha_h;    // abas do servo da inclinacao em x 50-52.5
module servo_incl2() { translate([braco_x1, ib_y, ib_z]) rotate([0,90,0]) rotate([0,0,180]) servo_sb(); }
module braco_incl(t) { braco([braco_x1 + 5, ib_y, ib_z], [braco_x1 + 5, ib_y + alav*cos(t + phi_i), ib_z + alav*sin(t + phi_i)], "x"); }
module suporte_servo_incl() {            // garfo: braco +x prolongado + mesa com janela
    color("MediumPurple") difference() {
        union() {
            translate([braco_x0, -54, -4]) cube([braco_x1 - braco_x0, 54 - caixa_r + 1, 16]);                           // prolongamento do braco
            translate([fl_x + sv_orelha_t, ib_y - sv_w/2 - 5, ib_z - 18]) cube([5, -53 - (ib_y - sv_w/2 - 5), sv_orelha_l + 2]);  // mesa
            for (f = furos_servo, s = [-5, 5]) translate([fl_x + sv_orelha_t, ib_y + s, ib_z + f]) rotate([0,90,0]) cylinder(d=8, h=ins_p, $fn=24);  // ressaltos
        }
        translate([fl_x, ib_y - sv_w/2 - 0.5, ib_z - 10.5]) cube([20, sv_w + 1, sv_l + 1]);                                  // janela do corpo
        for (f = furos_servo, s = [-5, 5]) translate([fl_x + sv_orelha_t - 0.01, ib_y + s, ib_z + f]) rotate([0,90,0]) cylinder(d=ins_d, h=ins_p + 0.02, $fn=16);  // insertos M3
    }
}
module alavanca_incl() {                 // presa na cabeca do parafuso M8 (sextavado), por fora do braco
    color("MediumAquamarine") difference() {
        hull() { translate([braco_x1 + 1, 0, 0]) rotate([0,90,0]) cylinder(r=11, h=7); translate([braco_x1 + 1, alav*cos(phi_i), alav*sin(phi_i)]) rotate([0,90,0]) cylinder(r=6, h=7); }
        translate([braco_x1 + 1 + 7 - 5.5, 0, 0]) rotate([0,90,0]) cylinder(d=14.6, h=6, $fn=6);    // encaixe da cabeca M8
        translate([braco_x1, 0, 0]) rotate([0,90,0]) cylinder(d=8.4, h=10, $fn=24);
        translate([braco_x1, alav*cos(phi_i), alav*sin(phi_i)]) rotate([0,90,0]) cylinder(d=ins_d, h=10, $fn=16);               // inserto M3 passante (pino da biela)
    }
}
module eixos_incl() {   // parafusos M8 x 25 de fora para dentro; porca presa num rasgo da orelha
    for (s=[-1,1]) {
        translate([s*(s > 0 ? braco_x1 + 2.5 : braco_x1 + 0.5), 0, 0]) rotate([0, -s*90, 0]) parafuso_m8(26);
        translate([s*orelha_x0, 0, 0]) rotate([0, s*90, 0]) porca_m8();
    }
}
module haste_incl(t) {   // biela impressa com 683ZZ nas 2 pontas (sem folga), por fora da alavanca e do braco do servo
    xb = braco_x1 + 9;  bt = 5;
    a = [0, alav * cos(t + phi_i), alav * sin(t + phi_i)];                 // pino da alavanca (gira com a cabeca)
    b = [0, ib_y + alav * cos(t + phi_i), ib_z + alav * sin(t + phi_i)];   // pino do braco do servo (1:1)
    translate([xb, 0, 0]) {
        color("Tomato") difference() {
            hull() { for (p=[a,b]) translate(p) rotate([0,90,0]) cylinder(r=6, h=bt); }
            for (p=[a,b]) translate(p + [-1,0,0]) rotate([0,90,0]) cylinder(d=7, h=bt + 2, $fn=24);
        }
        for (p=[a,b]) translate(p + [bt/2,0,0]) rotate([0,90,0]) rol683();
    }
}

// placa fixa: a ponte continua com o topo em y 66 ate a placa; so a caixa dos 608 sobe ate ponte_y1 (76)
module placa_fixa() {
    color("Gainsboro") difference() {
        union() {
            translate([-placa_w/2, placa_y0, z_placa - pf_t]) cube([placa_w, placa_y1 - placa_y0, pf_t]);
            hull() {
                translate([-caixa_r, ponte_y0, z_placa - pf_t]) cube([2*caixa_r, 66 - ponte_y0, 1]);
                translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=66 - ponte_y0);
            }
            translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=ponte_y1 - ponte_y0);   // caixa alta dos 608
            hull() {
                translate([-4, ponte_y0, z_placa - pf_t]) cube([8, 1, 1]);
                translate([-4, 30, z_placa - pf_t]) cube([8, 1, 1]);
                translate([-4, ponte_y0, z_placa + 20]) cube([8, 1, 1]);
            }
        }
        translate([0,0,z_placa - 20]) cylinder(r=r_cano, h=30);
        for (y=[ponte_y0, ponte_y1 - rol_b]) translate([0, y - 0.01, 0]) rotate([-90,0,0]) cylinder(d=rol_d, h=rol_b + 0.02);   // 2 x 608, 19 mm entre centros
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(d=12, h=40);
        // 2 furos M3 passantes na ponte para prender a tampa_rente ([-10,-24] e [10,-24])
        for (p = [[-10, -24], [10, -24]]) translate([p[0], ponte_y0 - 1, p[1]]) rotate([-90,0,0]) cylinder(d=3.4, h=20, $fn=16);
    }
    color("Gainsboro") rotate_extrude($fn=120) nariz_2d();
}

// ================= BATENTES (TPU) — 22/11 =================
// Param no limite mecanico um pouco alem do curso do firmware: giro ~+-32/33, inclinacao ~-28/+33 graus.
bat_g = 57;            // angulo (a partir de tras) dos batentes do giro: livre a 30, encosta a ~32,5
bat_i = [20, 156];     // angulos (de +y para +z) dos batentes da inclinacao, na FRENTE do braco -x (atras bateriam na placa fixa)
came_a = 85;           // dedo do came da inclinacao (angulo com a cabeca em 0 graus)
module dedo_giro() {   // garfo: dedo no cubo, apontando para tras
    color("MediumPurple") rotate([0,180,0]) translate([-2, garfo_y1 - 0.01, cubo_g_r - 1]) cube([4, 4.5, 7]);
}
module batentes_giro() {   // fixos: pendurados na caixa dos 608 (ponte), um de cada lado do dedo
    for (s = [-1, 1]) rotate([0, 180 + s*bat_g, 0]) translate([-2.5, garfo_y1 + 0.5, 10]) color("Orange") cube([5, ponte_y0 - garfo_y1 - 0.5, 7]);
}
module batentes_incl() {   // fixos no braco -x do garfo (lado sem alavanca), na frente; suporte prolonga o braco
    for (a = bat_i) {
        rotate([a,0,0]) translate([-braco_x1 - 7.5, 13, -3]) color("Orange") cube([7.5, 9, 6]);
        color("MediumPurple") hull() { rotate([a,0,0]) translate([-braco_x1, 13, -3]) cube([4, 9, 6]); translate([-braco_x1, -6, -6]) cube([4, 12, 12]); }
    }
}
module came_incl() {       // na cabeca do parafuso M8 do lado -x (gira com a cabeca): dedo que encosta nos batentes
    color("MediumAquamarine") difference() {
        hull() { translate([-braco_x1 - 8, 0, 0]) rotate([0,90,0]) cylinder(r=10, h=7); rotate([came_a,0,0]) translate([-braco_x1 - 8, 19, 0]) rotate([0,90,0]) cylinder(r=3, h=7); }
        translate([-braco_x1 - 6.5, 0, 0]) rotate([0,90,0]) cylinder(d=14.6, h=6, $fn=6);
    }
}

// ================= TAMPA fixa (no furo de cima do colar, r 45) =================
t_r = c3_r + c2_t;      // raio de fora do colar
module env_colar(r) {   // por onde o colar passa girando +-30 (cilindro em volta do eixo da bola)
    for (g = [-giro_max:5:giro_max - 5]) hull() { rotate([0,g,0]) cylinder(r=r, h=260, center=true, $fn=180); rotate([0,g+5,0]) cylinder(r=r, h=260, center=true, $fn=180); }
}
module tampa() {
    color("Gainsboro") difference() {
        union() {
            intersection() {
                translate([0, 80, 0]) rotate([-90,0,0]) cylinder(r=ch_r + c2_t + folga_m + 3, h=50, $fn=120);
                difference() { env_colar(t_r + 0.8 + 2.4); env_colar(t_r + 0.8); }
            }
            intersection() {   // colunas na ponte, ate a tampa
                for (p = [[-24, 0], [0, -26]]) translate([p[0], ponte_y1, p[1]]) rotate([-90,0,0]) cylinder(d=9, h=50, $fn=24);
                env_colar(t_r + 0.8 + 2.4);
            }
        }
        for (p = [[-24, 0], [0, -26]]) translate([p[0], ponte_y1 - 1, p[1]]) rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);  // insertos M3 (parafuso por baixo, pela ponte)
        for (g = [-25:12.5:25]) rotate([0,g,0]) varre_capa(0);      // capa da frente subindo
    }
}
module tampa_c() { if (usar_stl_b) color("Gainsboro") import(tampa_stl); else tampa(); }

// ================= SUPORTE XL4015 (51 x 26 x 15 mm) — DEC-031 / DEC-037 =================
// No lado -x da ponte fixa, espelhando o servo do giro (dentro do furo superior do colar r=45,8).
// Zero peso extra na inclinacao; acesso facil ao trimpot de 6,5 V pela tampa rente.
xl_l = 51; xl_w = 26; xl_h = 15;
xl_x0 = -31; xl_y0 = 47; xl_z0 = -17;   // placa ocupa x:-31..-16, y:47..98, z:-17..+9
module xl4015_ref() { color("DarkGreen", 0.85) translate([xl_x0, xl_y0, xl_z0]) cube([xl_h, xl_l, xl_w]); }
module suporte_xl4015() {
    color("Gainsboro") difference() {
        union() {
            // Parede traseira colada na caixa dos 608 / ponte (x = -16..-13)
            translate([xl_x0 + xl_h, xl_y0, xl_z0 - 2]) cube([3.2, xl_l - 6, xl_w + 4]);
            // Ligacao estrutural com a caixa dos 608 e ponte
            translate([-caixa_r, ponte_y0 + 2, xl_z0]) cube([4, 24, 18]);
            // Base inferior onde o XL4015 apoia (evita descer no garfo)
            translate([xl_x0 - 1, xl_y0 - 2.2, xl_z0 - 2]) cube([xl_h + 4.2, 2.5, xl_w + 4]);
            // Guias laterais (abracam a placa nos 2 lados em z, 3 mm de aba)
            for (z = [xl_z0 - 2, xl_z0 + xl_w])
                translate([xl_x0 + 4, xl_y0, z]) cube([xl_h - 4 + 3.2, xl_l - 8, 2]);
        }
        // 2 furos p/ abraco com abracadeira nylon (enforca-gato) travando a placa
        for (y = [xl_y0 + 12, xl_y0 + 36])
            translate([xl_x0 + xl_h - 1, y, xl_z0 + 4]) cube([6, 4, xl_w - 8]);
        // Nao invade a caixa dos 608
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(r=rol_d/2, h=40);
    }
}

// ---------- conjuntos ----------
module fixo_b()   { no_pivo() { placa_fixa(); servo_giro(); mesa_servo_giro(); suporte_xl4015(); eixo_giro(); batentes_giro(); } }
module garfo_b()  { no_pivo() { garfo(); alavanca_giro(); servo_incl2(); suporte_servo_incl(); dedo_giro(); batentes_incl(); bracos_colar(); } }
module cena_b(t=tilt, g=giro, capas=mostrar_capas) {
    no_pivo() suporte_u();
    fixo_b();
    if (capas) no_pivo() tampa_c();
    no_pivo() { biela(g); braco_giro(g); }
    em_giro(g) {
        garfo_b();
        no_pivo() { haste_incl(t); braco_incl(t); }
        no_pivo() rotate([t,0,0]) { alavanca_incl(); came_incl(); eixos_incl(); translate([0,0,L]) { cabeca_movel(); if (capas) color("SlateGray", 0.95) render() capa_frente_vista(); } }
        if (capas) no_pivo() color("MediumPurple", 0.9) import(colar_stl);
    }
}
if (peca == "b_montagem") de_lado2() cena_b();
if (peca == "b_zoom")     de_lado2() intersection() { cena_b(capas=false); no_pivo() translate([-130,-110,-60]) cube([260,230,120]); }
if (peca == "b_tampa")    tampa();

// ---------- testes (VAZIO = ok) ----------
module giro_fixo_tudo() { no_pivo() { servo_giro(); mesa_servo_giro(); braco_giro(giro); } }
module incl_tudo()      { no_pivo() { servo_incl2(); suporte_servo_incl(); braco_incl(tilt); } }
module alav_incl_t(t)   { no_pivo() rotate([t,0,0]) alavanca_incl(); }
if (peca == "b_t_sgiro_colar")  intersection() { giro_fixo_tudo(); em_giro(giro) no_pivo() import(colar_stl); }
if (peca == "b_t_sgiro_garfo")  intersection() { giro_fixo_tudo(); em_giro(giro) garfo_b(); }
if (peca == "b_t_sgiro_cabeca") intersection() { giro_fixo_tudo(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_biela")        intersection() { no_pivo() biela(giro); union() { fixo(); giro_fixo_tudo(); em_giro(giro) no_pivo() { garfo(); suporte_servo_incl(); } } }
if (peca == "b_t_tampa_colar")  intersection() { no_pivo() tampa_c(); em_giro(giro) no_pivo() import(colar_stl); }
if (peca == "b_t_tampa_cabeca") intersection() { no_pivo() tampa_c(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_tampa_garfo")  intersection() { no_pivo() tampa_c(); em_giro(giro) garfo_b(); }
if (peca == "b_t_tampa_servo")  intersection() { no_pivo() tampa_c(); giro_fixo_tudo(); }
if (peca == "b_t_sincl_cabeca") intersection() { incl_tudo(); cab_t(tilt); }
if (peca == "b_t_alav_garfo")   intersection() { alav_incl_t(tilt); no_pivo() { garfo(); suporte_servo_incl(); servo_incl2(); } }
if (peca == "b_t_alav_colar")   intersection() { alav_incl_t(tilt); no_pivo() import(colar_stl); }
if (peca == "b_t_sincl_colar")  intersection() { incl_tudo(); no_pivo() import(colar_stl); }
if (peca == "b_t_sincl_fixo")   intersection() { em_giro(giro) union() { incl_tudo(); alav_incl_t(tilt); } union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_haste")        intersection() { no_pivo() haste_incl(tilt); union() { no_pivo() { garfo(); suporte_servo_incl(); import(colar_stl); } cab_t(tilt); } }
if (peca == "b_t_haste_fixo")   intersection() { em_giro(giro) no_pivo() haste_incl(tilt); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); tampa_c(); } } }
if (peca == "b_t_garfo_cabeca") intersection() { garfo_b(); cab_t(tilt); }
if (peca == "b_t_fixob_cabeca") intersection() { fixo_b(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_biela_colar")  intersection() { no_pivo() biela(giro); em_giro(giro) no_pivo() import(colar_stl); }

if (peca == "bt_giro")  intersection() { no_pivo() batentes_giro(); em_giro(giro) no_pivo() dedo_giro(); }
if (peca == "bt_incl")  intersection() { no_pivo() batentes_incl(); no_pivo() rotate([tilt,0,0]) came_incl(); }
if (peca == "bt_giro_x") intersection() { no_pivo() batentes_giro(); em_giro(giro) union() { no_pivo() { garfo(); alavanca_giro(); biela(0); } } }
module fixo_sem_eixo() { no_pivo() { placa_fixa(); servo_giro(); mesa_servo_giro(); suporte_xl4015(); batentes_giro(); } }
if (peca == "b_t_garfo_fixo")  intersection() { em_giro(giro) garfo_b(); fixo_sem_eixo(); }
if (peca == "b_t_came_fixo")   intersection() { em_giro(giro) no_pivo() rotate([tilt,0,0]) came_incl(); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_came_colar")  intersection() { no_pivo() rotate([tilt,0,0]) came_incl(); no_pivo() import(colar_stl); }

// ================= FIXACAO DO COLAR NO GARFO — FUROS RADIAIS (DEC-038, 02/12) =================
// 4 bracos do garfo ate a parede do colar; blocos e insertos M3 orientados RADIALMENTE
// (perpendiculares a casca do colar) para que os parafusos escareados fiquem 100% rentes.
col_ri = 104;                        // raio interno do colar (mira_b125r)
fix_col = [ // [lado x, y, z0, z1]  (pontos onde o braco encosta no colar)
    [ 1,  40, 0, 12], [-1, 40, 0, 12],        // em cima, nos 2 lados (acima da alavanca/came), na frente da barra
    [ 1, -76, -10, 30], [-1, -76, -6, 6] ];   // embaixo: +x sai da mesa do servo; -x desce pelo braco
function col_ang(s, y) = atan2(y, s * sqrt(col_ri*col_ri - y*y));

module bracos_colar() {
    for (f = fix_col) {
        s = f[0]; y = f[1]; zc = (f[2] + f[3])/2;
        ang = col_ang(s, y);
        color("MediumPurple") difference() {
            hull() {
                translate([s > 0 ? (y > 0 ? braco_x1 - 6 : fl_x + sv_orelha_t) : -braco_x1, y - 4, f[2]]) cube([6, 8, f[3] - f[2]]);
                rotate([0, 0, ang]) translate([col_ri - 8.5, -5, zc - 5]) cube([8, 10, 10]);
            }
            // Inserto M3 orientado radialmente (normal a parede do colar)
            rotate([0, 0, ang]) translate([col_ri - ins_p - 0.5, 0, zc]) rotate([0, 90, 0]) cylinder(d=ins_d, h=ins_p + 2, $fn=16);
        }
    }
    // -x embaixo: o braco do garfo desce ate y -80 (antes acabava em y -15)
    color("MediumPurple") translate([-braco_x1, -80, -6]) cube([12, 80 - caixa_r + 1, 12]);
}
if (peca == "b_t_bracos_cabeca") intersection() { no_pivo() bracos_colar(); cab_t(tilt); }
if (peca == "b_t_bracos_fixo")   intersection() { em_giro(giro) no_pivo() bracos_colar(); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_bracos_mov")    intersection() { no_pivo() bracos_colar(); union() { no_pivo() { haste_incl(tilt); braco_incl(tilt); rotate([tilt,0,0]) { alavanca_incl(); came_incl(); } } } }
if (peca == "b_t_bracos_colar")  intersection() { no_pivo() bracos_colar(); no_pivo() import(colar_stl); }

// ================= PASSAGEM DOS CABOS (22/11) — feixe O 10 (XT60 12 V + cabo de rede + cabo do LED) =================
// Entra pela abertura de tras (embaixo do suporte U), cruza o GIRO embaixo da camara, perto do eixo (laco 1),
// sobe pelo braco -x do garfo, cruza a INCLINACAO perto do eixo (laco 2) e vai pela parte de baixo do tubo movel
// ate um furo novo na base do corpo, embaixo (270 graus). O cabo do servo da inclinacao sai do feixe no garfo.
cabo_d = 10;
cabo_F = [[-25,-60,-70], [-12,-60,-40], [-4,-60,-12]];               // fixo
cabo_G = [[-6,-60,10], [-30,-60,10], [-45,-58,6], [-45,-30,0]];      // no garfo (gira no giro)
cabo_H = [[-32,-22,16], [-12,-31,32], [0,-34,62], [0,-40,80]];        // na cabeca (gira nos dois)
module trilha(p) { for (i=[0:len(p)-2]) hull() { translate(p[i]) sphere(d=cabo_d, $fn=16); translate(p[i+1]) sphere(d=cabo_d, $fn=16); } }
module laco(a, b) { color("Gold", 0.6) hull() { translate(a) sphere(d=cabo_d, $fn=16); translate((a+b)/2 + [0,-8,0]) sphere(d=cabo_d, $fn=16); translate(b) sphere(d=cabo_d, $fn=16); } }
module cabos(t=tilt, g=giro) {
    no_pivo() color("Gold") trilha(cabo_F);
    em_giro(g) no_pivo() color("Gold") trilha(cabo_G);
    em_giro(g) no_pivo() rotate([t,0,0]) color("Gold") trilha(cabo_H);
}
if (peca == "b_t_caboF") intersection() { no_pivo() trilha(cabo_F); union() { em_giro(giro) { garfo_b(); cab_t(tilt); } } }
if (peca == "b_t_caboG") intersection() { em_giro(giro) no_pivo() trilha(cabo_G); union() { fixo_b(); no_pivo() { suporte_u(); cesto(); } em_giro(giro) { cab_t(tilt); no_pivo() rotate([tilt,0,0]) came_incl(); } } }
if (peca == "b_t_caboH") intersection() { no_pivo() rotate([tilt,0,0]) trilha(cabo_H); union() { garfo_b(); no_pivo() { haste_incl(tilt); } } }
if (peca == "b_t_caboH_fixo") intersection() { em_giro(giro) no_pivo() rotate([tilt,0,0]) trilha(cabo_H); union() { fixo_b(); no_pivo() suporte_u(); } }
if (peca == "b_cabos") de_lado2() { cena_b(capas=false); cabos(); }
if (peca == "b_cabos_colar") de_lado2() { cena_b(capas=false); cabos(); em_giro(giro) no_pivo() color("MediumPurple", 0.25) import(colar_stl); }
