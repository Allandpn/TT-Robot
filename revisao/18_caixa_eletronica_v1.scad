// =====================================================================
// Robo de tenis de mesa - CAIXA DO ESP32 + PLAQUINHA SN74AHCT125N
// Versao 0.5 — 01/01/2027 — EM REVISAO, aguarda o aval do Allan (DEC-036).
// v0.5: fixacao refeita pelos furos reais da expansao (foto do Allan) e
// reduzida a caixa + 2 travas. Sem tampa, base, manipulo ou arruelas.
//
// Caixa em pe no fundo do cesto, em 270° (-Y), lado dos 12 V da fonte, com
// os bornes da fonte virados p/ a traseira. ESP32 em cima, plaquinha embaixo.
//   - Expansao: a ponta da antena entra sob um labio; os 2 furos do lado dos
//     USBs descem em 2 pinos. Cabeca M3 nao cabe nesses furos (encosta no
//     plastico dos pinos pretos) e os 2 da antena ficam debaixo do ESP32.
//   - Plaquinha: a borda de baixo entra sob 2 cunhas. Nao precisa furar.
//   - trava_imp: barra com 2x M3x8 entre as placas, segura as duas, e aba com
//     1x M3x8 na borda de cima da expansao.
//   - 3 pes com parafuso de madeira 3 x 12 no MDF.
//   - Fios: entalhes abertos + calha Ø 11 com abracadeira (DEC-040).
//
// Seletores (peca = ...):
//   Montagens: "montagem" | "passo1" | "passo2" | "passo3"
//   Impressao: "caixa_imp" | "trava_imp" | "bandeja_imp" (tudo, 1x)
//   Testes (DEVEM SAIR VAZIOS): "t_fonte" | "t_cesto" | "t_vizinhos" | "t_placas" | "t_monta_exp" | "t_monta_plq"
// Unidades: mm. Frente do cesto = +X; h = 0 no fundo interno.
// Coordenadas da caixa: X = 0 na frente do cesto, Y = altura, Z = profundidade.
// =====================================================================
use <14_eletronica_fundo_v1.scad>

/* [Visualizacao / Peca] */
peca = "montagem"; // [montagem, passo1, passo2, passo3, caixa_imp, trava_imp, bandeja_imp, t_fonte, t_cesto, t_vizinhos, t_placas, t_monta_exp, t_monta_plq]

/* [Expansao - paquimetro e fotos do Allan, 01/01/2027] */
// x = a partir da ponta dos USBs; y = a partir da borda do USB-C
exp_c    = 66.2;
exp_l    = 51;
exp_t    = 1.6;                   // suposta
furo_c   = [15.0, 2.3];           // furo do lado do USB-C
furo_j   = [14.2, 2.3 + 46.4];    // furo do lado do conector redondo (46,3 medido; 46,6 foto)
furo_a   = [[64.3, 16.6], [64.3, 43.6]]; // antena: 27,0 entre si
furo_d   = 3.0;
/* [Plaquinha] */
plq_c    = 65;
plq_l    = 65.2;
plq_t    = 1.5;
solda    = 3;                     // pinos e soldas por baixo das duas placas

/* [Caixa] */
par    = 2.4;
larg   = 82;
prof   = 40.6;
apoio  = 6;
vao    = 10;      // entre as placas
cunha  = 2;
pe_h   = 7;       // passa por cima das orelhas do berco
pino_d = 2.4;     // folga de 0,3 por lado no furo

/* [Posicao no cesto] */
pos_x = 50; pos_y = -90; h_mdf = 30.5;

ins_d = 4.0; ins_p = 7.4;
cana_d = 11; cana_l = 10.4; cana_b = 3.2; cana_z = 11.5; // DEC-040

e   = 0.05;
zp  = par + apoio;                // face de baixo das placas
py0 = par + cunha;                // borda de baixo da plaquinha
ym  = py0 + plq_l + vao/2;        // linha dos parafusos da trava
ey0 = py0 + plq_l + vao;          // borda de baixo da expansao
alt = ey0 + exp_l + 11 + par;
xe  = larg - par - 1;             // ponta dos USBs
xa  = xe - exp_c;                 // ponta da antena
px0 = (larg - plq_c)/2;
px  = [20, 62];                   // parafusos da trava
cx  = [22, 60];                   // cunhas da plaquinha
ab  = [56, ey0 + exp_l + 5];      // parafuso da aba de cima
cana_ys = [45, ym];
trava_t = 3.5;
echo(str("18_caixa v0.5 | externo ", larg, " x ", prof, " x ", alt, " | topo h = ", h_mdf + pe_h + alt));

module pino(f) translate([xe - f[0], ey0 + f[1], 0]) {
  translate([0,0,par-e]) cylinder(d1=8, d2=4.4, h=apoio-3.4, $fn=40);
  cylinder(d=4.4, h=zp, $fn=40);
  cylinder(d=pino_d, h=zp+1.4, $fn=32);
  translate([0,0,zp+1.4-e]) cylinder(d1=pino_d, d2=1.2, h=1, $fn=32);
}
module pe(frente) { // X = 0 na face da caixa, cresce p/ fora
  w = frente ? 12 : 13;
  translate([0, -pe_h, 0]) difference() {
    intersection() {
      union() { cube([w, 4, 30]); translate([-4,0,0]) cube([4+e, pe_h+6, 30]); translate([-e,4-e,0]) linear_extrude(30) polygon([[0,0],[3,0],[0,3]]); }
      if (frente) rotate([-90,0,0]) translate([0,0,-1]) linear_extrude(30) polygon([[-9,0],[4,0],[13,-9],[13,-40],[-9,-40]]);
    }
    for (z = frente ? [22] : [8, 23]) translate([7, -1, z]) rotate([-90,0,0]) cylinder(d=3.6, h=9, $fn=28);
  }
}
module caixa() {
  difference() {
    union() {
      difference() {
        cube([larg, alt, prof]);
        translate([par, par, par]) cube([larg-2*par, alt-2*par, prof]);
      }
      // apoio das duas placas e coluna dos parafusos da trava
      for (x = px) {
        translate([x-5, ey0-vao-3, par-e]) cube([10, vao+3+2.3, apoio+e]);
        translate([x, ym, par-e]) cylinder(d=8, h=apoio+e+plq_t-0.3, $fn=36);
      }
      // aba de cima: coluna e apoio da borda da expansao
      translate([ab[0], ab[1], par-e]) cylinder(d=8, h=apoio+e+exp_t-0.3, $fn=36);
      translate([ab[0]-5, ey0+48.7, par-e]) cube([10, 5, apoio+e]);
      // plaquinha: batentes laterais
      for (x = [par-e, px0+plq_c+0.4]) translate([x, 20, par-e]) cube([px0-0.4-par+e, 10, apoio+3+e]);
      // plaquinha: cunhas da borda de baixo
      for (x = cx) {
        translate([x-5, par-e, par-e]) cube([10, cunha+3, apoio+e]);
        translate([x-5, par-e, 0]) rotate([90,0,90]) linear_extrude(10) polygon([[0,zp],[4,zp+4],[4,zp+6],[0,zp+10]]);
      }
      // expansao: pinos dos 2 furos reais, apoio do canto e labio da antena
      pino(furo_c);
      difference() { pino(furo_j); translate([xe-16.3, ey0+46.55, zp-3.6]) cylinder(d=2.9, h=9, $fn=24); } // desvia da solda vizinha
      translate([xe-12, ey0-1, par-e]) cube([11, 4, apoio+e]);
      translate([0, ey0+36, 0]) rotate([90,0,0]) linear_extrude(19)
        polygon([[xa-5.8,par-e],[xa+5,par-e],[xa+5,zp],[xa-0.8,zp],[xa-0.8,zp+1.1],[xa+1.6,zp+3.5],[xa+1.6,zp+5.6],[xa-5.8,zp+5.6]]);
      // calhas meia-cana
      for (y = cana_ys) translate([-cana_l, y-cana_d/2-cana_b, 0]) cube([cana_l+e, cana_d+2*cana_b, cana_z+2]);
      // pes
      mirror([1,0,0]) pe(true);
      translate([larg,0,0]) pe(false);
    }
    for (y = cana_ys) {
      hull() for (z = [cana_z, prof+10]) translate([-cana_l-1, y, z]) rotate([0,90,0]) cylinder(d=cana_d, h=cana_l+1+par+e, $fn=40);
      translate([-cana_l/2-2.6, y-20, par]) cube([5.2, 40, 2.6]);
    }
    for (x = px) translate([x, ym, zp+plq_t-0.3-ins_p]) cylinder(d=ins_d, h=20, $fn=28);
    translate([ab[0], ab[1], zp+exp_t-0.3-ins_p]) cylinder(d=ins_d, h=20, $fn=28);
    // lado dos conectores aberto
    translate([larg-par-1, ey0+5, zp-3]) cube([par+2, exp_l-5+1.5, 99]);
    // ventilacao
    for (x = [30:6:52], r = [[py0+8, plq_l-16], [ey0+8, exp_l-16]]) translate([x-1.25, r[0], -1]) cube([2.5, r[1], par+2]);
    for (x = [30:6:52]) translate([x-1.25, alt-par-1, 18]) cube([2.5, par+2, 14]);
  }
}
module trava() difference() { // posicao montada
  translate([0,0,zp+plq_t]) linear_extrude(trava_t) difference() {
    union() {
      translate([13, ym-4.5]) square([64.6, 8.5]);
      translate([13, ym-8]) square([56, 4]);              // 3 mm sobre a plaquinha
      translate([xe-11, ym]) square([10, ey0+1.5-ym]);    // 1,5 mm sobre a expansao
      translate([xe-3.8, ym]) square([2.8, ey0+4-ym]);    // canto livre da expansao
    }
  }
  for (x = px) translate([x, ym, 0]) cylinder(d=3.4, h=99, $fn=28);
}

module aba() difference() {
  translate([ab[0]-5, ey0+49.1, zp+exp_t]) cube([10, ab[1]+4.5-ey0-49.1, trava_t]);
  translate([ab[0], ab[1], 0]) cylinder(d=3.4, h=99, $fn=28);
}
// ---- placas de referencia
function bx(x) = xe - x;
module exp_furada() difference() {
  translate([xa, ey0, zp]) cube([exp_c, exp_l, exp_t]);
  for (f = concat([furo_c, furo_j], furo_a)) translate([bx(f[0]), ey0+f[1], 0]) cylinder(d=furo_d, h=99, $fn=32);
  translate([xa-1, ey0-1, 0]) cube([3.9, 12.9, 99]);                       // degrau
  translate([xa, ey0+exp_l, 0]) rotate(45) cube([4.2, 4.2, 99], center=true); // chanfro
}
pads = concat([for (i=[0:14], y=[12.9, 38.3]) [25.1+2.54*i, y]],
              [for (i=[0:12], y=[4.6, 7.1, 9.65, 41.9, 44.4, 47.0]) [28.3+2.54*i, y]],
              [for (i=[0:3]) for (q=[[17.85,5.2],[17.85,7.7],[16.3,44.0],[16.3,46.55]]) [q[0]+2.54*i, q[1]]],
              [[1.8,8.4],[6.1,8.4],[6.9,48.4],[8.9,48.4],[10.9,48.4],[5.5,43.5],[11.8,43.5]]);
module expansao() {
  color("#1e293b") exp_furada();
  color("Silver") for (p = pads) translate([bx(p[0]), ey0+p[1], zp-solda]) cylinder(d1=1, d2=1.9, h=solda, $fn=10);
  translate([0, ey0, zp+exp_t]) {
    color("#111") {
      for (y = [3.3, 40.6]) translate([bx(60.1), y, 0]) cube([33.1, 7.7, 2.5]);
      translate([bx(26.7), 3.9, 0]) cube([10.2, 5.1, 2.5]); translate([bx(25.2), 42.7, 0]) cube([10.2, 5.1, 2.5]);
      for (y = [11.65, 37.05]) translate([bx(61.9), y, 0]) cube([38.1, 2.5, 8.5]);
      translate([bx(12.5), exp_l-1.7-9, 0]) cube([14.5, 9, 11]);
    }
    color("Gold") for (i=[0:12], y=[4.6,7.1,9.65,41.9,44.4,47.0]) translate([bx(28.3+2.54*i)-0.3, y-0.3, 0]) cube([0.6,0.6,8.5]);
    color("Silver") { translate([bx(7), 8.5, 0]) cube([9, 9, 3.2]); translate([bx(5), 29, 0]) cube([7, 7.5, 2.8]); }
    color("#0f172a") translate([bx(68.2), 11.3, 11]) cube([51.5, 28.3, exp_t]);
    color("Silver") { translate([bx(62), 16.5, 11+exp_t]) cube([18, 18, 3.1]); translate([bx(21.5), 21.5, 11+exp_t]) cube([5.5, 7.5, 2.7]); }
  }
}
module plaquinha() {
  color("#d6d36a") translate([px0, py0, zp]) cube([plq_c, plq_l, plq_t]);
  color("Silver") translate([px0+6, py0+6, zp-solda]) cube([plq_c-12, plq_l-12, solda]);
  color("#111") translate([px0+30, py0+25, zp+plq_t+0.5]) cube([6.5, 19, 4]);
  color("#1d8fd6") for (p = [[12,10],[12,15],[12,20],[12,32],[12,40],[12,47],[12,55],[28,10],[28,15],[28,20],[28,50],[44,24],[48,30],[50,54]])
    translate([px0+p[0], py0+p[1], zp+plq_t+1.5]) rotate([0,90,0]) cylinder(d=2.3, h=6.5, $fn=16);
}
module exp_inclinada(a) translate([xa, 0, zp]) rotate([0,-a,0]) translate([-xa+0.1, 0, -zp]) children();
module plq_inclinada(a) translate([0, py0, zp]) rotate([a,0,0]) translate([0, -py0, -zp]) children();
module parafusos(dz=0) color("DimGray") for (q = [[px[0],ym],[px[1],ym],ab]) translate([q[0], q[1], zp+plq_t+trava_t+dz]) { cylinder(d=5.5, h=3, $fn=28); translate([0,0,-8]) cylinder(d=2.9, h=8, $fn=20); }

module no_cesto() translate([pos_x, pos_y, h_mdf+pe_h]) rotate([90,0,180]) children();
module fonte() translate([0,0,h_mdf]) rotate([0,0,-90]) conjunto_no_cesto();
module motor() translate([0,0,138]) cylinder(r=30, h=87, $fn=60);
module mdf() color("BurlyWood", 0.6) translate([0,0,15.5]) cylinder(d=214, h=15-e, $fn=120);
module vizinhos() {
  motor();
  translate([-20,-115,189]) cube([40, 22, 36]);          // suporte de parede 270°
  translate([-36,-115,108]) cube([72, 13, 54]);          // grade 270° + pontas de parafuso
  translate([45,-45.5,74]) cube([66, 91, 32]);           // plugues atras do painel
  translate([-112,-58,33]) cube([32, 116, 153]);         // porta, tomada e terminais
}
module reserva() color("Plum", 0.8) {                    // medidas NOMINAIS
  translate([-20,57,h_mdf]) cube([50, 43, 50]);          // BTS7960
  for (x=[35,51]) translate([x,57,h_mdf]) cube([14, 21, 43]); // 2x LM2596
}
module conj() { caixa(); trava(); aba(); }
module travas_imp() { translate([0,-ym+8,-zp-plq_t]) trava(); translate([-ab[0]+84, -ey0-49.1, -zp-exp_t]) aba(); }

if (peca == "montagem") {
  color("LightSlateGray", 0.18) cesto_fundo_com_dentes(h_vis=60);
  mdf(); fonte(); color("Silver",0.25) motor(); reserva();
  no_cesto() { color("LimeGreen") caixa(); color("Gold") { trava(); aba(); } plaquinha(); expansao(); parafusos(); }
}
else if (peca == "passo1") { color("LimeGreen") caixa(); plq_inclinada(14) translate([0,1,2]) plaquinha(); }
else if (peca == "passo2") { color("LimeGreen") caixa(); plaquinha(); exp_inclinada(14) translate([0.6,0,0]) expansao(); }
else if (peca == "passo3") { color("LimeGreen") caixa(); plaquinha(); expansao(); translate([0,0,24]) { color("Gold") { trava(); aba(); } parafusos(12); } }
else if (peca == "caixa_imp") caixa();
else if (peca == "trava_imp") travas_imp();
else if (peca == "bandeja_imp") { caixa(); translate([-4,-26,0]) travas_imp(); }
else if (peca == "t_fonte") intersection() { no_cesto() conj(); fonte(); }
else if (peca == "t_cesto") intersection() { no_cesto() translate([0,0.02,0]) conj(); union() { cesto_fundo_com_dentes(h_vis=225); mdf(); } }
else if (peca == "t_vizinhos") intersection() { no_cesto() conj(); vizinhos(); }
else if (peca == "t_placas") intersection() { translate([0,0,0.02]) { plaquinha(); expansao(); } union() { caixa(); translate([0,0,exp_t-plq_t+0.05]) { trava(); aba(); } } }
else if (peca == "t_monta_exp") intersection() { caixa(); for (a = [1,2,4,6]) exp_inclinada(a) translate([0,0,0.02]) expansao(); }
else if (peca == "t_monta_plq") intersection() { caixa(); for (a = [6,8]) plq_inclinada(a) translate([0,0,0.02]) plaquinha(); }
