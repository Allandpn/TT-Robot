// u_cunha.scad — esquema dos trilhos em CUNHA + lingueta (22/11). Medidas do U/placa atuais (placa 80 x 117 x 8).
// y para cima, z para a frente (cabeca), x lateral. Placa entra por cima.
peca = "explodido";
pw = 80; pt = 8; py0 = -45; py1 = 72;        // placa (largura no topo do U)
uy0 = -51; uy1 = 46; ub = 6; lip = 8; uw = 8; fol = 0.3;
cunha = 1/40;                                // estreita 1 mm a cada 40 mm, de cada lado (1:20 na largura)
zrampa = 0.5;                                // abas da frente: 0,5 mm de rampa (empurra a placa contra o fundo)
function meia(y) = pw/2 - (uy1 - y)*cunha;   // meia-largura do canal/placa na altura y
module canal(e) {                            // vao do U (e = folga); mais estreito e mais raso embaixo
    hull() {
        translate([-(meia(uy1) + e), uy1, 0]) cube([2*(meia(uy1) + e), 0.01, pt + e + zrampa]);
        translate([-(meia(py0) + e), py0, 0]) cube([2*(meia(py0) + e), 0.01, pt + e]);
    }
}
module u() {
    color("DimGray") difference() {
        translate([-pw/2 - uw, uy0, -ub]) cube([pw + 2*uw, uy1 - uy0, ub + pt + 4]);
        translate([0,0,0]) hull() { translate([0, 0, 0]) canal(fol); translate([0, 100, 0]) canal(fol); }   // canal aberto em cima
        hull() for (y=[py0, uy1 + 50]) translate([-(meia(min(y,uy1)) - lip), y, pt]) cube([2*(meia(min(y,uy1)) - lip), 0.01, 10]);   // boca da frente
        translate([0, 0, -ub - 1]) cylinder(d=47.5, h=30, $fn=64);                                            // passagem da bola
        // lingueta: rasgo em U no topo do trilho direito -> haste flexivel
        translate([pw/2 + fol + 1.2, uy1 - 30, -ub - 1]) cube([1.2, 31, ub + pt + 6]);
        translate([pw/2 + fol + 1.2, uy1 - 30, -ub - 1]) cube([uw - 1.2, 1.2, ub + pt + 6]);
    }
    // dente da lingueta (entra no entalhe da lateral da placa)
    color("Orange") translate([meia(uy1 - 6) + fol - 1.5, uy1 - 8, 1]) cube([1.6, 5, pt - 2]);
}
module placa_c() {
    color("Gainsboro") difference() {
        hull() { translate([-meia(py1 > uy1 ? uy1 : py1), uy1, 0]) cube([2*meia(uy1), py1 - uy1, pt]); translate([-meia(py0), py0, 0]) cube([2*meia(py0), 0.01, pt]); }
        translate([0,0,-1]) cylinder(d=47.5, h=20, $fn=64);
        translate([meia(uy1 - 6) - 2, uy1 - 8.5, -1]) cube([3, 6, pt + 2]);      // entalhe da lingueta
    }
}
if (peca == "explodido") { u(); translate([0, 70, 0]) placa_c(); }
if (peca == "montado")   { u(); placa_c(); }
