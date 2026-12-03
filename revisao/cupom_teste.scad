// =====================================================================
// Robo de tenis de mesa - CUPOM DE TESTE DE FOLGAS (peca 1 a imprimir)
// Revisao 2 — 02/12/2026 (ajustado para Bambu Lab A1, mesa 256 x 256 mm)
// Pequeno e rapido: descobre, na propria A1 e no PETG, qual folga usar
// em cada tipo de encaixe do projeto. Depois do teste, os valores
// escolhidos entram nos parametros dos outros arquivos.
// Unidades: mm. Imprimir com as mesmas configuracoes das pecas finais
// (bico 0,4, camada 0,20, 4 paredes, 20% gyroid, Arachne), tudo deitado.
//
// peca: "tudo" | "furos" | "ranhuras" | "chave"
//
//   FUROS    - insertos M3, passagem M3/M4/M6/M8 (e piloto bucha M6),
//              sedes dos rolamentos 608ZZ e 683ZZ com furo de extracao.
//   RANHURAS - 5 ranhuras (trilho da placa do motor / cunha) e 5 furos
//              redondos (espiga do tubo no rebaixo, com furo de extracao).
//   CHAVE    - 1 lingueta-macho individual (8,0 mm) + 1 pino-macho
//              individual (Ø 20 mm) com pegador firme para testar cada
//              ranhura e cada furo separadamente.
// Leitura: o numero gravado e a FOLGA POR LADO (ranhuras / furos redondos)
// ou o diametro do furo (placa de furos / sedes 608ZZ).
// Area total em peca="tudo": 234 x 160 mm (cabe folgado na Bambu Lab A1).
// =====================================================================

peca = "tudo";

/* [Parametros dos encaixes reais (os mesmos do projeto)] */
ins_alvo   = 4.0;     // furo do inserto M3 (Ø 4,6 x 5,7)
ins_prof   = 6.7;
rol608_d   = 22;  rol608_b = 7;
rol683_d   = 7;   rol683_b = 3;
trilho_nom = 8;       // largura nominal da lingueta/ranhura (trilho do U)
pino_nom   = 20;      // diametro nominal do pino (espiga / rebaixo)

/* [Geometria do cupom] */
t_placa  = 9;         // espessura da placa de furos (cabe sede 608: 7,2 + fundo 1,8)
passo    = 26;        // distancia entre furos grandes (608ZZ)
txt_h    = 0.6;       // profundidade da gravacao (3 camadas a 0,20 mm)
$fn = 64;

// ---------------- utilitarios ----------------
module texto_topo(s, x, y, z_topo, tam=2.8) {
    translate([x, y, z_topo - txt_h]) linear_extrude(txt_h + 0.01)
        text(s, size=tam, font=":style=Bold", halign="center", valign="center", $fn=6);
}
module rotulo(s, x, y, tam=2.8) {      // texto gravado na face de cima da placa de furos
    texto_topo(s, x, y, t_placa, tam);
}
function fmt(v) = str(v);

// ---------------- 1) FUROS: insertos, passagens, rolamentos ----------------
ins_d   = [3.8, 3.9, 4.0, 4.1, 4.2];            // inserto M3, cego 6,7 (fundo 2,3)
m3_d    = [3.2, 3.4, 3.6];                       // passagem M3 (atravessa)
m8_d    = [8.2, 8.4, 8.6, 8.8];                  // eixo M8 e piloto bucha americana M6 (atravessa)
m4_d    = [4.2, 4.5, 4.8];                       // passagem M4 (atravessa)
r683_d  = [7.0, 7.1, 7.2, 7.3];                  // sede 683ZZ (cega 3,2 + extracao Ø 3,5)
m6_d    = [6.2, 6.4, 6.6];                       // passagem M6 (manipulos bracadeira da mesa)
r608_d  = [22.0, 22.1, 22.2, 22.3];              // sede 608ZZ (cega 7,2 + extracao Ø 12)

placa_w = 4*passo + 14;                          // 118
placa_h = 70;

module furos() {
    difference() {
        cube([placa_w, placa_h, t_placa]);
        // titulos discretos dos grupos
        rotulo("INS M3", 39.0, 66.5, 2.6);
        rotulo("M3",     94.0, 66.5, 2.6);
        rotulo("M8/BM6", 34.5, 47.6, 2.4);
        rotulo("M4",     90.0, 47.6, 2.4);
        rotulo("683ZZ",  33.0, 25.0, 2.5);
        rotulo("M6",     90.0, 25.0, 2.5);

        // linha 1 (esquerda): insertos M3 (y = 60, cego 6,7 mm)
        for (i = [0:len(ins_d)-1]) {
            x = 11 + i*14;
            translate([x, 60, t_placa - ins_prof]) cylinder(d=ins_d[i], h=ins_prof + 1);
            rotulo(fmt(ins_d[i]), x, 52.5, 2.8);
        }
        // linha 1 (direita): passagem M3
        for (i = [0:len(m3_d)-1]) {
            x = 82 + i*12;
            translate([x, 60, -1]) cylinder(d=m3_d[i], h=t_placa + 2);
            rotulo(fmt(m3_d[i]), x, 52.5, 2.8);
        }
        // linha 2 (esquerda): M8 e piloto bucha americana M6
        for (i = [0:len(m8_d)-1]) {
            x = 12 + i*15;
            translate([x, 40, -1]) cylinder(d=m8_d[i], h=t_placa + 2);
            rotulo(fmt(m8_d[i]), x, 31.5, 2.8);
        }
        // linha 2 (direita): passagem M4
        for (i = [0:len(m4_d)-1]) {
            x = 76 + i*14;
            translate([x, 40, -1]) cylinder(d=m4_d[i], h=t_placa + 2);
            rotulo(fmt(m4_d[i]), x, 32.5, 2.8);
        }
        // linha 3 (esquerda): sedes 683ZZ (cega 3,2 + furo passante Ø 3,5 p/ sacar rolamento)
        for (i = [0:len(r683_d)-1]) {
            x = 12 + i*14;
            translate([x, 17, t_placa - (rol683_b + 0.2)]) cylinder(d=r683_d[i], h=rol683_b + 1);
            translate([x, 17, -1]) cylinder(d=3.5, h=t_placa + 2);
            rotulo(fmt(r683_d[i]), x, 9.0, 2.8);
        }
        // linha 3 (direita): passagem M6 (bracadeira da mesa)
        for (i = [0:len(m6_d)-1]) {
            x = 76 + i*14;
            translate([x, 17, -1]) cylinder(d=m6_d[i], h=t_placa + 2);
            rotulo(fmt(m6_d[i]), x, 9.0, 2.8);
        }
    }
}

// sedes dos 608ZZ: placa propria (cabem 4 de 22 mm, fundo 1,8 mm + furo extracao Ø 12)
module furos_608() {
    w = 4*26 + 6; h = 34;       // 110 x 34
    difference() {
        cube([w, h, t_placa]);
        for (i = [0:len(r608_d)-1]) {
            x = 16 + i*26;
            translate([x, 19, t_placa - (rol608_b + 0.2)]) cylinder(d=r608_d[i], h=rol608_b + 1);
            translate([x, 19, -1]) cylinder(d=12, h=t_placa + 2);
            rotulo(fmt(r608_d[i]), x, 4.5, 2.8);
        }
    }
}

// ---------------- 2) RANHURAS: trilho (lingueta) e espiga redonda ----------------
fold_tr   = [0.10, 0.15, 0.20, 0.25, 0.30];      // folga POR LADO da ranhura
fold_pino = [0.10, 0.20, 0.25, 0.30, 0.40];      // folga POR LADO no furo redondo
rp_t      = 8;                                   // espessura dos blocos
rp_prof   = 5.5;                                 // profundidade da ranhura (lingueta tem 5,0)
ranh_w    = 108;                                 // passo 20 mm, simetrico (parede >= 11,4 mm)
red_w     = 130;                                 // passo 25 mm, simetrico (parede >= 4,3 mm)

module ranhuras() {
    difference() {
        cube([ranh_w, 44, rp_t]);
        // 5 ranhuras abertas no topo e na frente (y = 0..31)
        for (i = [0:len(fold_tr)-1]) {
            x = 14 + i*20;
            w = trilho_nom + 2*fold_tr[i];
            translate([x - w/2, -1, rp_t - rp_prof]) cube([w, 32, rp_prof + 1]);
            texto_topo(str(fold_tr[i]), x, 37.5, rp_t, 3.0);
        }
    }
}

module furos_redondos() {
    difference() {
        cube([red_w, 40, rp_t]);
        for (i = [0:len(fold_pino)-1]) {
            x = 15 + i*25;
            d = pino_nom + 2*fold_pino[i];
            translate([x, 16, rp_t - 4]) cylinder(d=d, h=5);      // cego, 4 mm (fundo 4 mm)
            translate([x, 16, -1]) cylinder(d=8, h=rp_t + 2);     // furo extracao Ø 8 mm
            texto_topo(str(fold_pino[i]), x, 33.5, rp_t, 3.0);
        }
    }
}

// ---------------- 3) CHAVE: machos individuais com pegador ----------------
chave_t = 5;            // espessura da lingueta (folga 0,5 mm no fundo da ranhura de 5,5)

module chave() {
    // 1 lingueta nominal (8,0 mm) com pegador em T para testar cada ranhura isoladamente
    difference() {
        union() {
            cube([26, 12, chave_t]);
            translate([13 - trilho_nom/2, 12 - 0.01, 0]) cube([trilho_nom, 28, chave_t]);
        }
        texto_topo(fmt(trilho_nom), 13, 6, chave_t, 3.2);
    }
}

module chave_pinos() {
    // 1 pino nominal (Ø 20 mm, h 4,5 mm) sobre pegador firme 26 x 26 x 6 mm (cantos R5)
    base_h = 6;
    pino_h = 4.5;
    difference() {
        union() {
            linear_extrude(base_h) hull() for (cx = [5, 21], cy = [5, 21])
                translate([cx, cy]) circle(r=5, $fn=32);
            translate([13, 13, base_h - 0.01]) cylinder(d=pino_nom, h=pino_h + 0.01);
        }
        texto_topo(fmt(pino_nom), 13, 13, base_h + pino_h, 3.6);
    }
}

// ---------------- saidas ----------------
if (peca == "furos")    { furos(); translate([0, placa_h + 8, 0]) furos_608(); }
if (peca == "ranhuras") { ranhuras(); translate([0, 52, 0]) furos_redondos(); }
if (peca == "chave")    { chave(); translate([34, 0, 0]) chave_pinos(); }
if (peca == "tudo") {
    // Layout compacto: 234 x 160 mm (folga >= 8 mm entre pecas; cabe na A1 256 x 256)
    furos();                                       // x:   0..118, y:   0..70
    translate([0, placa_h + 8, 0]) furos_608();    // x:   0..110, y:  78..112
    translate([0, 120, 0]) furos_redondos();       // x:   0..130, y: 120..160
    translate([placa_w + 8, 0, 0]) ranhuras();     // x: 126..234, y:   0..44
    translate([placa_w + 8, 52, 0]) chave();       // x: 126..152, y:  52..92
    translate([placa_w + 44, 52, 0]) chave_pinos();// x: 162..188, y:  52..78
}

