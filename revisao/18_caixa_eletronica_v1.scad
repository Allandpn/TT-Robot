// =====================================================================
// Robo de tenis de mesa - CAIXA DO ESP32 + PLAQUINHA SN74AHCT125N
// Versao 0.4 — 01/01/2027 — EM REVISAO (v0.4: medidas de conferencia e bandeja;
// v0.3: medidas reais do Allan, lado dos
// conectores aberto, batente do USB e gabarito de teste; v0.2: sem tampa).
// Nao promovido: aguarda o aval do Allan (DEC-036).
//
// Caixa em pe no fundo do cesto, em 270° (-Y), lado dos 12 V da fonte, com
// os bornes da fonte virados p/ a traseira. ESP32 em cima, plaquinha embaixo.
//   - corpo_imp: impresso deitado nas costas. Placas apoiadas a 6 mm do fundo
//     (soldas livres); borda de baixo entra sob 2 cunhas, demais bordas presas
//     por arruelas impressas. Nao depende de furo nas placas.
//   - Sem tampa: o cesto ja protege. Face aberta virada p/ a fonte; as paredes
//     (mais altas que as pecas) evitam contato com a carcaca da fonte.
//   - base_imp: 4 parafusos de madeira 3 x 12 no MDF. A caixa desce num rasgo
//     na frente e prende com 1 manipulo M3 do lado da porta traseira.
//   - Fios: 2 entalhes abertos p/ cima (o fio soldado deita, nao precisa
//     enfiar) + calha meia-cana Ø 11 com abracadeira (DEC-040).
//
// Seletores (peca = ...):
//   Montagens: "montagem" | "explodido"
//   Impressao: "corpo_imp" | "base_imp" | "arruelas_imp" | "manipulo_imp" | "gabarito_imp" | "bandeja_imp" (tudo, 1x)
//   Testes (DEVEM SAIR VAZIOS): "t_fonte" | "t_cesto" | "t_vizinhos" | "t_placas" | "t_encaixe"
// Unidades: mm. Frente do cesto = +X; h = 0 no fundo interno.
// Coordenadas do corpo: X = 0 na frente do cesto, Y = altura, Z = profundidade.
// =====================================================================
use <14_eletronica_fundo_v1.scad>

/* [Visualizacao / Peca] */
peca = "montagem"; // [montagem, explodido, corpo_imp, base_imp, arruelas_imp, manipulo_imp, gabarito_imp, bandeja_imp, t_fonte, t_cesto, t_vizinhos, t_placas, t_encaixe]

/* [Medidas do Allan - 01/01/2027] */
exp_c     = 66.2;  // expansao: comprimento total da placa
exp_con   = 2;     // conectores avancam alem da ponta da placa
sob_exp   = 3;     // pinos por baixo da expansao
sob_plq   = 3;     // soldas por baixo da plaquinha
exp_l     = 51;    // expansao: largura
exp_esp   = 19.2;  // de baixo da expansao ao topo do ESP32
jack_lat  = 1.7;   // do conector redondo ate a borda lateral
plq_c     = 65;    // plaquinha: lado na horizontal
plq_l     = 65.2;  // plaquinha: lado na vertical
plq_alt   = 12;    // de baixo da plaquinha ao topo do capacitor
pcb_t     = 1.5;   // plaquinha medida; expansao SUPOSTA igual (ate 1,8 serve)
/* [Estimado, nao medido] */
exp_alt   = 28;    // de baixo da expansao ao topo do fio de um jumper encaixado

/* [Caixa] */
par   = 2.4;
larg  = 82;
prof  = 40.6;      // face aberta p/ a fonte
apoio = 6;         // folga atras das soldas
arr_d = 13;        // arruela impressa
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

zc   = prof;                        // topo das paredes do corpo
zp   = par + apoio;                 // fundo das placas
py0  = par + cunha;                 // plaquinha
ym   = py0 + plq_l + vao/2;         // fileira do meio
ey0  = py0 + plq_l + vao;           // expansao
yt   = ey0 + exp_l + vao/2;         // fileira de cima
alt  = yt + arr_d/2 + 0.6 + par;     // altura total da caixa
ex0  = larg - par - 1 - exp_c;      // conectores junto a parede da porta
px0  = (larg - plq_c)/2;
post_x = [26, 54];  // longe dos cantos recortados e do conector redondo
e = 0.05;
echo(str("18_caixa v0.4 | externo ", larg, " x ", prof, " x ", alt, " | topo h = ", h_mdf + base_h + alt));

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
          cylinder(d=arr_d, h=apoio+e, $fn=40);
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
      // batente: segura a expansao ao empurrar o cabo USB
      translate([ex0-1-5, ey0+15, par-e]) cube([5, 24, apoio+pcb_t+2]);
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
    for (x = [-e, larg-ins_p-1.5]) translate([x, fix_y, fix_z]) rotate([0,90,0]) cylinder(d=ins_d, h=ins_p+1.5+2*e, $fn=28);
    // lado dos conectores aberto: USB do ESP32, USBs e conector da expansao.
    // Sobram 5 mm de parede embaixo, que seguram o canto da placa ao puxar o cabo.
    translate([larg-par-1, ey0+5, zp-3]) cube([par+2, exp_l-5+1.5, 99]);
    // ventilacao nas costas
    for (x = [30:6:52], y = [py0+8, ey0+8]) translate([x-1.25, y, -1]) cube([2.5, (y < ym ? plq_l : exp_l)-16, par+2]);
    // ventilacao no topo
    for (x = [30:6:52]) translate([x-1.25, alt-par-1, 18]) cube([2.5, par+2, 14]);
  }
}

bz0 = 4; bz1 = 33;                  // base termina antes das orelhas do berco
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
// teste rapido: so os apoios, para encaixar as duas placas antes da caixa inteira
module gabarito() difference() {
  intersection() { corpo(); translate([0,0,-1]) cube([larg, alt, 1+zp+pcb_t+2]); }
  translate([12, py0+12, -1]) cube([larg-24, plq_l-26, 9]);
  translate([ex0+6, ey0+12, -1]) cube([larg-ex0-18, exp_l-24, 9]);
}
module arruela() difference() { cylinder(d=arr_d, h=2.6, $fn=48); translate([0,0,-1]) cylinder(d=m3, h=9, $fn=28); }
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
  color("DarkOrange") { translate([px0+5, py0+5, zp-sob_plq]) cube([plq_c-10, plq_l-10, sob_plq]); translate([ex0+3, ey0+3, zp-sob_exp]) cube([exp_c-5, exp_l-6, sob_exp]); }
  // pecas altas, recuadas da borda
  color("DarkOliveGreen", 0.6) translate([px0+6, py0+6, zp+pcb_t]) cube([plq_c-12, plq_l-12, plq_alt-pcb_t]);
  color("DimGray", 0.6) translate([ex0+3, ey0+3, zp+pcb_t]) cube([49, exp_l-6, exp_alt-pcb_t]); // pinos + jumpers
  color("Black") translate([ex0+exp_c-14.5, ey0+exp_l-jack_lat-9, zp+pcb_t]) cube([14.5+exp_con, 9, 11]);  // conector redondo
  color("Silver") translate([ex0+exp_c-8, ey0+8.5, zp+pcb_t]) cube([8+exp_con, 9, 3.2]);                 // USB-C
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
module conj() { corpo(); base(); }
module manip_pos() translate([larg+4.5, fix_y, fix_z]) rotate([0,90,0]) manipulo();
module arr_pos() for (x = post_x, y = [ym, yt]) translate([x, y, zp+pcb_t]) arruela();

if (peca == "montagem") {
  color("LightSlateGray", 0.18) difference() { cesto_fundo_com_dentes(h_vis=225); translate([-200,-200,-10]) cube([400,200,400]); }
  mdf(); fonte(); color("Silver",0.5) motor(); reserva();
  no_cesto() { color("LimeGreen") corpo(); color("Gold") base(); placas(); color("White") arr_pos(); color("Gold") manip_pos(); }
} else if (peca == "explodido") {
  color("LimeGreen") corpo(); translate([0,0,12]) placas(); color("White") translate([0,0,24]) arr_pos();
  color("Gold") translate([0,-45,0]) { base(); translate([18,0,0]) manip_pos(); }
}
else if (peca == "corpo_imp") corpo();
else if (peca == "base_imp") translate([0,0,base_h]) rotate([90,0,0]) base();
else if (peca == "arruelas_imp") for (i=[0:3]) translate([i*18,0,0]) arruela();
else if (peca == "manipulo_imp") manipulo();
else if (peca == "gabarito_imp") gabarito();
else if (peca == "bandeja_imp") {
  corpo();
  translate([par, -6, base_h]) rotate([90,0,0]) translate([0,0,-bz0]) base();
  for (i=[0:3]) translate([larg+14, 10+i*18, 0]) arruela();
  translate([larg+14, 90, 0]) manipulo();
}
else if (peca == "t_fonte") intersection() { no_cesto() { conj(); manip_pos(); } fonte(); }
else if (peca == "t_cesto") intersection() { no_cesto() { conj(); manip_pos(); } union() { cesto_fundo_com_dentes(h_vis=225); mdf(); } }
else if (peca == "t_vizinhos") intersection() { no_cesto() { conj(); manip_pos(); } vizinhos(); }
else if (peca == "t_placas") intersection() { placas(); union() { translate([0,0,-0.02]) corpo(); translate([0,0,0.02]) arr_pos(); } }
else if (peca == "t_encaixe") { intersection() { base(); corpo(); } intersection() { corpo(); translate([0,0,0.02]) arr_pos(); } }
