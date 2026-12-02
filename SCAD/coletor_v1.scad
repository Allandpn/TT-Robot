// =====================================================================
// Robo de tenis de mesa - COLETOR DA SAIDA v1 (RASCUNHO) - 25/11/2026
// Substitui a orelha simples. Uma peca so, presa na parede do cesto, em volta do furo:
//  - CHAPEU em cunha (aba por cima): planta triangular com a PONTA voltada para o eixo; a face de
//    baixo fica a z 41,5 (0,9 mm acima do topo da bola da cavidade, 40,6). A borda de ataque corta
//    a bola que vem em cima do disco (centro a z 42,5) na altura do equador e a empurra para o centro.
//    O topo e inclinado (desce para o eixo): bola que cair em cima rola de volta para dentro.
//  - PAREDE/ORELHA logo depois do furo, face INCLINADA PARA DENTRO (12 graus): abraca a metade de
//    cima da bola da cavidade, segura a bola contra o disco/anel e desvia ela para o furo.
//  - ASAS curvas aparafusadas na parede (fora da area do furo).
// z = 0 = face de cima do anel. Giro anti-horario visto de cima (+angulo). Furo em angulo 0.
// peca: "coletor" | "vidro" (chapeu translucido) | "peca" | "teste" (colisao da bola parada; deve sair vazio)
// Precisa de pedestal_v1.scad e disco_v1.scad na mesma pasta.
// =====================================================================
include <pedestal_v1.scad>
peca = "coletor";

/* [Chapeu] */
z_hat   = 41.5;                  // face de baixo do chapeu
hat_t   = 3;                     // espessura na ponta
a_up    = -36;                   // onde a borda de ataque encontra a parede
a_dn    = 16;                    // borda de fuga (acima da orelha)
T_r     = 74;  T_a = 18;         // PONTA voltada para o eixo [r, angulo]
topo_parede = 52;                // altura do topo junto da parede (desce ate a ponta)

/* [Orelha com parede inclinada] */
e_a0 = 15;                       // na parede (logo depois da borda do furo, 12,3)
e_p1r = 82; e_p1a = 18;          // ponta de dentro
e_z0 = gap + t + 1.5;            // 24: 1,5 mm acima do disco de cima
ear_t = 4;
lean  = 12;                      // graus: face inclinada para dentro (o topo avanca para o lado da bola)

/* [Asas de fixacao] */
asa_t = 4;  asa_h = 26;

function pol(r, a) = [r*cos(a), r*sin(a)];
T   = pol(T_r, T_a);
e_p0 = pol(R_cesto - 1, e_a0);   e_p1 = pol(e_p1r, e_p1a);
d_e = (e_p1 - e_p0) / norm(e_p1 - e_p0);
n0  = [-d_e[1], d_e[0]];
nb  = (n0 * (pol(100, 0) - (e_p0 + e_p1) / 2) > 0) ? n0 : -n0;   // aponta para o lado de onde vem a bola
off = (z_hat - e_z0) * tan(lean);
echo(str("face da orelha avanca ", off, " mm para o lado da bola no topo"));

module hat2d() { polygon(concat([for (a = [a_up : 4 : a_dn]) pol(R_cesto, a)], [T])); }
module hat() {
    intersection() {
        translate([0,0,z_hat]) linear_extrude(30) hat2d();
        rotate_extrude($fn = 200) polygon([[0,0],[R_cesto+3,0],[R_cesto+3,topo_parede],[T_r,z_hat+hat_t],[0,z_hat+hat_t]]);
    }
}
module ear2d(o) { hull() { translate(e_p0 + nb*o) circle(d = ear_t, $fn = 16); translate(e_p1 + nb*o) circle(d = ear_t, $fn = 16); } }
module ear() {
    hull() {
        translate([0,0,e_z0]) linear_extrude(0.01) ear2d(0);
        translate([0,0,z_hat]) linear_extrude(0.01) ear2d(off);
    }
}
module asas() {
    // asa de tras da orelha (de 14 a 30 graus), do disco ate acima do chapeu
    translate([0,0,e_z0]) rotate(14) rotate_extrude(angle = 16, $fn = 120) translate([R_cesto - asa_t, 0]) square([asa_t, z_hat + asa_h - e_z0]);
    // asa de ataque (de -36 a -14), na altura do chapeu
    translate([0,0,z_hat]) rotate(a_up) rotate_extrude(angle = a_up * -1 - 14, $fn = 120) translate([R_cesto - asa_t, 0]) square([asa_t, asa_h]);
}
module coletor() {
    difference() {
        color("MediumSeaGreen") union() { hat(); ear(); asas(); }
        // 2 furos M3 por asa (parafusos/rebites pela parede)
        for (p = [[-30, z_hat + 13], [-20, z_hat + 13], [20, z_hat], [27, z_hat + 10]])
            translate(concat(pol(R_cesto - asa_t - 1, p[0]), [p[1]])) rotate([0, 90, p[0]]) cylinder(d = 3.4, h = 12, $fn = 16);
    }
}

module parede_com_furo() {
    color("Gainsboro", 0.45) difference() {
        rotate(-110) rotate_extrude(angle = 220, $fn = 220) translate([R_cesto, z_fundo - 3]) square([3, H + 90]);
        translate([R_cesto - 5, 0, furo_z]) rotate([0,90,0]) cylinder(d = furo_d, h = 12, $fn = 64);
    }
}

ang_disco = 20;
bola_rep = pol(104, 2.5);          // bola da cavidade parada na orelha (testado: sem colisao em 2,5; a 4 graus ja bate)
module cena(alfa = 1) {
    parede_com_furo();
    color("Gainsboro", 0.5) translate([0,0,z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
    circulo_motor(); anel(); pista(); cubo_disco();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { color("Orange") pedestal(); rolamento(); }
    rotate(ang_disco) disco_cima();
    color("Gold") translate([bola_rep[0], bola_rep[1], bola_d/2]) sphere(d = bola_d, $fn = 48);
    color("Gold", 0.3) translate([134, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    // bola em cima do disco, chegando na borda de ataque do chapeu
    b2 = pol(100, -40);
    color("Khaki") translate([b2[0], b2[1], gap + t + bola_d/2]) sphere(d = bola_d, $fn = 40);
    color("MediumSeaGreen", alfa) union() { hat(); ear(); asas(); }
}
if (peca == "coletor") cena();
if (peca == "vidro") cena(0.3);
if (peca == "peca") coletor();
if (peca == "teste") intersection() {       // deve sair vazio: bola parada na orelha nao pode invadir o coletor
    translate([bola_rep[0], bola_rep[1], bola_d/2]) sphere(d = 40.6, $fn = 48);
    union() { hat(); ear(); asas(); }
}
