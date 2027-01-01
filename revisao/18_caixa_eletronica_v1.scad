// =====================================================================
// Robo de tenis de mesa - CAIXA DO ESP32 + PLAQUINHA SN74AHCT125N
// Versao 0.1 — 01/01/2027 — PREVIA. NAO IMPRIMIR: medidas da expansao e da
// plaquinha montada ainda sao PROVISORIAS (trava PEND-01).
//
// Caixa em pe no fundo do cesto, em 270° (-Y), lado dos 12 V da fonte, com
// os bornes da fonte virados p/ a traseira. ESP32 em cima, plaquinha embaixo.
//   - corpo_imp: impresso deitado nas costas. Placas apoiadas a 6 mm do fundo
//     (soldas livres); borda de baixo entra sob 2 cunhas, demais bordas presas
//     por arruelas impressas. Nao depende de furo nas placas.
//   - tampa_imp: 2 linguetas embaixo + 2x M3 em cima.
//   - base_imp: 4 parafusos de madeira 3 x 12 no MDF. A caixa desce num rasgo
//     na frente e prende com 1 manipulo M3 do lado da porta traseira.
//   - Fios: 2 entalhes abertos p/ cima (o fio soldado deita, nao precisa
//     enfiar) + calha meia-cana Ø 11 com abracadeira (DEC-040).
//
// Seletores (peca = ...):
//   Montagens: "montagem" | "explodido" | "aberta"
//   Impressao: "corpo_imp" | "tampa_imp" | "base_imp" | "arruelas_imp" | "manipulo_imp"
//   Testes (DEVEM SAIR VAZIOS): "t_fonte" | "t_cesto" | "t_vizinhos" | "t_placas" | "t_encaixe"
// Unidades: mm. Frente do cesto = +X; h = 0 no fundo interno.
// Coordenadas do corpo: X = 0 na frente do cesto, Y = altura, Z = profundidade.
// =====================================================================
use <14_eletronica_fundo_v1.scad>

/* [Visualizacao / Peca] */
peca = "montagem"; // [montagem, explodido, aberta, corpo_imp, tampa_imp, base_imp, arruelas_imp, manipulo_imp, t_fonte, t_cesto, t_vizinhos, t_placas, t_encaixe]

/* [PROVISORIO - medir com paquimetro (PEND-01)] */
exp_c     = 70;    // expansao: comprimento (sentido do USB)
exp_l     = 56;    // expansao: largura
exp_alt   = 30;    // do fundo da expansao ao topo do jumper encaixado
exp_usb_z = 13;    // do fundo da expansao ao centro do USB do ESP32
exp_usb_y = 0;     // desvio do USB em relacao ao meio da largura
plq_c     = 65;    // plaquinha: lado na horizontal
plq_l     = 65;    // plaquinha: lado na vertical
plq_alt   = 15;    // do fundo da placa a peca mais alta
pcb_t     = 1.6;   // espessura das placas

/* [Caixa] */
par   = 2.4;
larg  = 82;
prof  = 43;        // inclui a tampa
apoio = 6;         // folga atras das soldas
vao   = 9;         // faixa das arruelas entre as placas
cunha = 2;         // distancia da placa de baixo ate a parede

/* [Posicao no cesto] */
pos_x  = 50;       // face da frente
pos_y  = -90;      // costas da caixa
h_mdf  = 30.5;
base_h = 7;        // passa por cima das orelhas do berco (3 mm + cabeca)

ins_d = 4.0; ins_p = 6.7; m3 = 3.4;
cana_d = 11; cana_l = 10.4; cana_b = 3.2; cana_z = 11.5; // DEC-040
cana_ys = [45, par + cunha + plq_l + vao/2];
fix_y = 12; fix_z = 18;

zc   = prof - par;                  // topo das paredes do corpo
zp   = par + apoio;                 // fundo das placas
py0  = par + cunha;                 // plaquinha
ym   = py0 + plq_l + vao/2;         // fileira do meio
ey0  = py0 + plq_l + vao;           // expansao
yt   = ey0 + exp_l + vao/2;         // fileira de cima
alt  = ey0 + exp_l + vao + par;     // altura total da caixa
ex0  = larg - par - 1.6 - exp_c;    // USB encostado na parede da porta
px0  = (larg - plq_c)/2;
post_x = [20, 62];
lid_x  = [par + 3.6, larg - par - 3.6];
e = 0.05;
echo(str("18_caixa v0.1 | externo ", larg, " x ", prof, " x ", alt, " | topo h = ", h_mdf + base_h + alt));

module furo_y(d, l) { rotate([-90,0,0]) cylinder(d=d, h=l, $fn=28); }

module corpo() {
  difference() {
    union() {
      difference() {
        cube([larg, alt, zc]);
        translate([par, par, par]) cube([larg-2*par, alt-2*par, zc]);
      }
      // apoios das placas
      for (x = post_x, y = [ym, yt]) translate([x, y, par-e]) {
        intersection() {
          cylinder(d=14, h=apoio+e, $fn=40);
          translate([-7,-7,0]) cube([14, min(14, alt-par-y+7+e), 20]);
        }
        cylinder(d=8, h=apoio+e+pcb_t-0.2, $fn=32);
      }
      for (x = post_x) {
        translate([x-5, par-e, par-e]) cube([10, cunha+3, apoio+e]);
        // cunha que segura a borda de baixo
        translate([x-5, par-e, 0]) rotate([90,0,90]) linear_extrude(10)
          polygon([[0,zp],[4,zp+4],[4,zp+6],[0,zp+10]]);
      }
      // colunas dos parafusos da tampa
      for (x = lid_x) translate([x-4, alt-par-8+e, par-e]) cube([8, 8, zc-par+e]);
      // reforcos dos insertos laterais (rampa 45°)
      for (s = [0,1]) translate([s*larg, fix_y, 0]) mirror([s,0,0])
        translate([par-e, 5, 0]) rotate([90,0,0]) linear_extrude(10)
          polygon([[0,fix_z-11.5],[6.5,fix_z-5],[6.5,fix_z+5],[0,fix_z+5]]);
      // calhas meia-cana
      for (y = cana_ys) translate([-cana_l, y-cana_d/2-cana_b, 0]) cube([cana_l+e, cana_d+2*cana_b, cana_z+2]);
    }
    for (y = cana_ys) {
      hull() for (z = [cana_z, zc+10]) translate([-cana_l-1, y, z]) rotate([0,90,0]) cylinder(d=cana_d, h=cana_l+1+par+e, $fn=40);
      translate([-cana_l/2-2.6, y-20, par]) cube([5.2, 40, 2.6]);
    }
    for (x = post_x, y = [ym, yt]) translate([x, y, zp+pcb_t-0.2-ins_p]) cylinder(d=ins_d, h=20, $fn=28);
    for (x = lid_x) translate([x, alt-par-4, zc-ins_p]) cylinder(d=ins_d, h=20, $fn=28);
    for (x = [-e, larg-ins_p-1.5]) translate([x, fix_y, fix_z]) rotate([0,90,0]) cylinder(d=ins_d, h=ins_p+1.5+2*e, $fn=28);
    // acesso ao USB, teto a 45°
    translate([larg-par-1, ey0+exp_l/2+exp_usb_y, zp+exp_usb_z]) rotate([90,0,90]) linear_extrude(par+2)
      polygon([[-9,-7],[9,-7],[9,5],[3,11],[-3,11],[-9,5]]);
    // ranhuras das linguetas da tampa
    for (x = post_x) translate([x-7.3, -1, zc-5.2]) cube([14.6, par+2, 2.9]);
    // ventilacao nas costas
    for (x = [30:6:52], y = [py0+8, ey0+8]) translate([x-1.25, y, -1]) cube([2.5, (y < ym ? plq_l : exp_l)-16, par+2]);
    // ventilacao no topo
    for (x = [30:6:52]) translate([x-1.25, alt-par-1, 18]) cube([2.5, par+2, 14]);
  }
}

module tampa() { // posicao montada
  difference() {
    union() {
      translate([0,0,zc]) cube([larg, alt, par]);
      for (x = post_x) {           // linguetas em degrau, p/ dentro do corpo
        translate([x-7, par+0.3, zc-5]) cube([14, 2, 5+e]);
        translate([x-7, 0, zc]) rotate([90,0,90]) linear_extrude(14) polygon([[par+0.35,-5],[0.4,-5],[0.4,-4.8],[par+0.35,-2.6]]);
      }
      for (y = cana_ys) translate([0.2, y-cana_d/2+0.3, 17.6]) cube([2, cana_d-0.6, zc-17.6+e]);
    }
    for (x = lid_x) translate([x, alt-par-4, 0]) { cylinder(d=m3, h=99, $fn=28); translate([0,0,prof-1.7]) cylinder(d1=3.4, d2=6.8, h=1.75, $fn=32); }
    for (x = [17:6:65], y = [py0+8, ey0+8]) translate([x-1.25, y, zc-1]) cube([2.5, (y < ym ? plq_l : exp_l)-16, par+2]);
  }
}

bz0 = 4; bz1 = prof - 9;            // base termina antes das orelhas do berco
module base() { // mesmas coordenadas do corpo; Y = -base_h no MDF
  difference() {
    union() {
      translate([-4.4, -base_h, bz0]) cube([larg+8.8, base_h-0.1, bz1-bz0]);
      for (x = [-4.4, larg+0.4]) translate([x, -base_h, fix_z-8]) cube([4, base_h+fix_y+8, 16]);
    }
    for (x = [12, larg-12], z = [bz0+6.5, bz1-6.5]) translate([x, -base_h-1, z]) { furo_y(3.6, 20); translate([0, 1+3.5, 0]) furo_y(8, 20); }
    translate([24, -base_h-1, bz0+6]) cube([larg-48, 20, bz1-bz0-12]);
    translate([larg-1, fix_y, fix_z]) rotate([0,90,0]) cylinder(d=3.6, h=9, $fn=28);
    hull() for (y = [fix_y, 40]) translate([-9, y, fix_z]) rotate([0,90,0]) cylinder(d=3.6, h=9.5, $fn=28);
  }
}
module arruela() difference() { cylinder(d=14, h=2.6, $fn=48); translate([0,0,-1]) cylinder(d=m3, h=9, $fn=28); }
module manipulo() difference() {
  cylinder(d=15, h=8, $fn=48);
  for (a=[0:45:359]) rotate(a) translate([8.3,0,-1]) cylinder(d=3.4, h=20, $fn=20);
  translate([0,0,-1]) cylinder(d=3.3, h=20, $fn=28);
  translate([0,0,4.5]) cylinder(d=5.65/cos(30), h=9, $fn=6);
}

// ---- referencias (fantasmas)
module placas(folga=0) {
  color("SeaGreen") translate([px0-folga, py0-folga, zp]) cube([plq_c+2*folga, plq_l+2*folga, pcb_t]);
  color("SteelBlue") translate([ex0-folga, ey0-folga, zp]) cube([exp_c+2*folga, exp_l+2*folga, pcb_t]);
  // pecas altas, recuadas da borda
  color("DarkOliveGreen", 0.6) translate([px0+6, py0+6, zp+pcb_t]) cube([plq_c-12, plq_l-12, plq_alt-pcb_t]);
  color("DimGray", 0.6) translate([ex0+4, ey0+4, zp+pcb_t]) cube([exp_c-6, exp_l-8, exp_alt-pcb_t]);
}
module no_cesto() translate([pos_x, pos_y, h_mdf+base_h]) rotate([90,0,180]) children();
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
// reserva no lado oposto: medidas NOMINAIS, a medir
module reserva() color("Plum", 0.8) {
  translate([-20,57,h_mdf]) cube([50, 43, 50]);          // BTS7960
  for (x=[35,51]) translate([x,57,h_mdf]) cube([14, 21, 43]); // 2x LM2596
}
module conj() { corpo(); tampa(); base(); }
module manip_pos() translate([larg+4.5, fix_y, fix_z]) rotate([0,90,0]) manipulo();
module arr_pos() for (x = post_x, y = [ym, yt]) translate([x, y, zp+pcb_t]) arruela();

if (peca == "montagem" || peca == "aberta") {
  color("LightSlateGray", 0.18) difference() { cesto_fundo_com_dentes(h_vis=225); translate([-200,-200,-10]) cube([400,200,400]); }
  mdf(); fonte(); color("Silver",0.5) motor(); reserva();
  no_cesto() { color("LimeGreen") corpo(); color("Gold") base(); placas(); color("White") arr_pos(); color("Gold") manip_pos(); if (peca=="montagem") color("PaleGreen") tampa(); }
} else if (peca == "explodido") {
  color("LimeGreen") corpo(); translate([0,0,12]) placas(); color("White") translate([0,0,24]) arr_pos();
  color("PaleGreen") translate([0,0,65]) tampa(); color("Gold") translate([0,-45,0]) { base(); translate([18,0,0]) manip_pos(); }
}
else if (peca == "corpo_imp") corpo();
else if (peca == "tampa_imp") translate([0,0,prof]) rotate([180,0,0]) tampa();
else if (peca == "base_imp") translate([0,0,base_h]) rotate([90,0,0]) base();
else if (peca == "arruelas_imp") for (i=[0:3]) translate([i*18,0,0]) arruela();
else if (peca == "manipulo_imp") manipulo();
else if (peca == "t_fonte") intersection() { no_cesto() { conj(); manip_pos(); } fonte(); }
else if (peca == "t_cesto") intersection() { no_cesto() { conj(); manip_pos(); } union() { cesto_fundo_com_dentes(h_vis=225); mdf(); } }
else if (peca == "t_vizinhos") intersection() { no_cesto() { conj(); manip_pos(); } vizinhos(); }
else if (peca == "t_placas") intersection() { placas(); union() { translate([0,0,-0.02]) corpo(); tampa(); } }
else if (peca == "t_encaixe") { intersection() { corpo(); translate([0,0,0.02]) tampa(); } intersection() { base(); corpo(); } }
