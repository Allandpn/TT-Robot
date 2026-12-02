// =====================================================================
// Robo de tenis de mesa - CUPOM DE TESTE DE FOLGAS (peca 1 a imprimir)
// Pequeno e rapido: descobre, na propria A1 e no PETG, qual folga usar
// em cada tipo de encaixe do projeto. Depois do teste, os valores
// escolhidos entram nos parametros dos outros arquivos.
// Unidades: mm. Imprimir com as mesmas configuracoes das pecas finais
// (bico 0,4, altura de camada 0,2, mesmas paredes), tudo deitado.
//
// peca: "tudo" | "furos" | "ranhuras" | "chave"
//
//   FUROS    - insertos M3, passagem M3/M4/M8, sedes dos rolamentos
//              608ZZ e 683ZZ. Cada furo tem o numero (diametro) gravado.
//   RANHURAS - 5 ranhuras (trilho da placa do motor / cunha) e 5 furos
//              redondos (espiga do tubo no rebaixo da base do corpo).
//   CHAVE    - peca-macho: 5 linguetas Ø/largura nominal e 5 pinos
//              redondos; entra nas RANHURAS. O encaixe bom desliza com
//              a mao, sem folga visivel e sem forcar.
// Leitura: o numero gravado e a FOLGA em cada lado (ranhura) ou o
// diametro do furo (furos redondos).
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
t_placa  = 9;         // espessura da placa de furos (cabe a sede do 608: 7,2)
passo    = 26;        // distancia entre furos grandes
txt_h    = 0.6;       // profundidade da gravacao
$fn = 64;

// ---------------- utilitarios ----------------
module rotulo(s, x, y, tam=3.2) {      // texto gravado na face de cima da placa
    translate([x, y, t_placa - txt_h]) linear_extrude(txt_h + 0.01)
        text(s, size=tam, halign="center", valign="center");
}
function fmt(v) = str(v);

// ---------------- 1) FURO: insertos, passagens, rolamentos ----------------
ins_d   = [3.8, 3.9, 4.0, 4.1, 4.2];            // inserto M3, cego 6,7
m3_d    = [3.2, 3.4, 3.6];                       // passagem M3 (atravessa)
m4_d    = [4.2, 4.5, 4.8];                       // passagem M4/M5 -> mantido para consulta
m8_d    = [8.2, 8.4, 8.6];                       // eixo M8 (atravessa)
r608_d  = [22.0, 22.1, 22.2, 22.3];              // sede 608 (cega, 7,2)
r683_d  = [7.0, 7.1, 7.2];                       // sede 683ZZ (cega, 3,2)

placa_w = 4*passo + 14;                          // 118
placa_h = 70;

module furos() {
    difference() {
        translate([0, 0, 0]) cube([placa_w, placa_h, t_placa]);
        // linha 1: insertos M3 (y = 60)
        for (i = [0:len(ins_d)-1]) {
            x = 11 + i*14;
            translate([x, 60, t_placa - ins_prof]) cylinder(d=ins_d[i], h=ins_prof + 1);
            rotulo(fmt(ins_d[i]), x, 52.5);
        }
        // linha 1 (direita): passagem M3
        for (i = [0:len(m3_d)-1]) {
            x = 82 + i*12;
            translate([x, 60, -1]) cylinder(d=m3_d[i], h=t_placa + 2);
            rotulo(fmt(m3_d[i]), x, 52.5, 2.8);
        }
        // linha 2: M8 e M4
        for (i = [0:len(m8_d)-1]) {
            x = 14 + i*18;
            translate([x, 40, -1]) cylinder(d=m8_d[i], h=t_placa + 2);
            rotulo(fmt(m8_d[i]), x, 31.5, 2.8);
        }
        for (i = [0:len(m4_d)-1]) {
            x = 72 + i*14;
            translate([x, 40, -1]) cylinder(d=m4_d[i], h=t_placa + 2);
            rotulo(fmt(m4_d[i]), x, 33.5, 2.8);
        }
        // linha 3: sedes dos 683ZZ (pequenas)
        for (i = [0:len(r683_d)-1]) {
            x = 12 + i*14;
            translate([x, 17, t_placa - (rol683_b + 0.2)]) cylinder(d=r683_d[i], h=rol683_b + 1);
            rotulo(fmt(r683_d[i]), x, 9.5, 2.8);
        }
    }
}

// sedes dos 608: placa propria (cabem 4 de 22 mm)
module furos_608() {
    w = 4*26 + 6; h = 34;
    difference() {
        cube([w, h, t_placa]);
        for (i = [0:3]) {
            x = 16 + i*26;
            translate([x, 19, t_placa - (rol608_b + 0.2)]) cylinder(d=r608_d[i], h=rol608_b + 1);
            rotulo(fmt(r608_d[i]), x, 5, 2.8);
        }
    }
}

// ---------------- 2) RANHURAS: trilho (lingueta) e espiga redonda ----------------
fold_tr  = [0.10, 0.15, 0.20, 0.25, 0.30];       // folga POR LADO da ranhura
fold_pino = [0.10, 0.20, 0.25, 0.30, 0.40];      // folga POR LADO no furo redondo
bloco_w  = 6*20 + 10;
rp_t     = 8;       // espessura do bloco
rp_prof  = 5.5;     // profundidade da ranhura (a lingueta tem 5)

module ranhuras() {
    difference() {
        cube([bloco_w, 44, rp_t]);
        // 5 ranhuras abertas no topo, na face da frente (y = 0...30)
        for (i = [0:4]) {
            x = 14 + i*22;
            w = trilho_nom + 2*fold_tr[i];
            translate([x - w/2, -1, rp_t - rp_prof]) cube([w, 32, rp_prof + 1]);
            translate([x, 36, rp_t - txt_h]) linear_extrude(txt_h + 0.01)
                text(str(fold_tr[i]), size=3.2, halign="center", valign="center");
        }
    }
}
module furos_redondos() {
    difference() {
        cube([bloco_w, 36, rp_t]);
        for (i = [0:4]) {
            x = 14 + i*22;
            d = pino_nom + 2*fold_pino[i];
            translate([x, 18, rp_t - 4]) cylinder(d=d, h=5);     // cego, 4 mm
            translate([x, 31, rp_t - txt_h]) linear_extrude(txt_h + 0.01)
                text(str(fold_pino[i]), size=3.2, halign="center", valign="center");
        }
    }
}

// ---------------- 3) CHAVE: macho que entra nas ranhuras ----------------
module chave() {
    // coluna (espinha) + 5 linguetas nominais
    cube([bloco_w, 6, rp_t - 3]);
    for (i = [0:4]) {
        x = 14 + i*22;
        translate([x - trilho_nom/2, 6 - 0.01, 0]) cube([trilho_nom, 28, rp_t - 3]);
    }
}
module chave_pinos() {
    // base fina de 2 mm com 5 pinos de 3,5 mm que entram nos furos redondos
    cube([bloco_w, 36, 2]);
    for (i = [0:4]) {
        x = 14 + i*22;
        translate([x, 18, 2 - 0.01]) cylinder(d=pino_nom, h=3.5);
    }
}

// ---------------- saidas ----------------
if (peca == "furos")    { furos(); translate([0, placa_h + 8, 0]) furos_608(); }
if (peca == "ranhuras") { ranhuras(); translate([0, 52, 0]) furos_redondos(); }
if (peca == "chave")    { chave(); translate([0, 44, 0]) chave_pinos(); }
if (peca == "tudo") {
    furos();
    translate([0, placa_h + 8, 0]) furos_608();
    translate([placa_w + 12, 0, 0]) { ranhuras(); translate([0, 52, 0]) furos_redondos(); }
    translate([placa_w + 12, 100, 0]) { chave(); translate([0, 44, 0]) chave_pinos(); }
}
