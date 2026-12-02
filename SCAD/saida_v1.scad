// =====================================================================
// Robo de tenis de mesa - SAIDA DO DISCO DOSADOR v2 (RASCUNHO) - 25/11/2026
// Modelo TT-Robot: so uma ORELHA fixa na parede, logo depois do furo, acima do disco de cima.
// A metade de cima da bola que esta na cavidade (z 22,5-40) bate na orelha e e desviada para fora,
// pelo furo. Disco de cima na altura original (face de baixo a 17,5).
// z = 0 = face de cima do anel. Giro anti-horario visto de cima (+angulo). Furo em angulo 0.
// peca: "saida" | "peca"  (precisa de pedestal_v1.scad e disco_v1.scad na mesma pasta)
// =====================================================================
include <pedestal_v1.scad>
peca = "saida";

/* [Orelha] */
o_z0  = gap + t + 1.5;           // 1,5 mm acima do disco de cima (24)
o_z1  = 46;                      // topo da parte que bate na bola
o_t   = 5;                       // espessura
o_p0  = [88, 26];                // [r, angulo] ponta de dentro (depois do furo)
o_p1  = [116, 12.5];             // [r, angulo] encontra a parede na borda do furo
aba_a = [13.5, 34];              // aba de fixacao na parede (angulos) - fora do furo (borda em 12,3)
aba_z = [o_z0, 70];

function pol(r, a) = [r*cos(a), r*sin(a)];
module orelha() {
    color("MediumSeaGreen") {
        translate([0,0,o_z0]) linear_extrude(o_z1 - o_z0) hull() {
            translate(pol(o_p0[0], o_p0[1])) circle(d = o_t, $fn = 20);
            translate(pol(o_p1[0], o_p1[1])) circle(d = o_t, $fn = 20);
        }
        difference() {   // aba curva encostada na parede, acima do disco (2 parafusos M3 / rebites)
            translate([0,0,aba_z[0]]) rotate(aba_a[0]) rotate_extrude(angle = aba_a[1] - aba_a[0], $fn = 120)
                translate([R_cesto - 4, 0]) square([4, aba_z[1] - aba_z[0]]);
            for (z = [36, 60]) translate(concat(pol(R_cesto - 6, 26), [z])) rotate([0, 90, 26]) cylinder(d = 3.4, h = 12, $fn = 16);
        }
    }
}

module parede_com_furo() {
    color("Gainsboro", 0.45) difference() {
        rotate(-110) rotate_extrude(angle = 220, $fn = 220) translate([R_cesto, z_fundo - 3]) square([3, H + 90]);
        translate([R_cesto - 5, 0, furo_z]) rotate([0,90,0]) cylinder(d = furo_d, h = 12, $fn = 64);
    }
}

ang_disco = -12;     // cavidade chegando ao furo
module cena() {
    parede_com_furo();
    color("Gainsboro", 0.5) translate([0,0,z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
    circulo_motor(); anel(); pista(); cubo_disco();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { color("Orange") pedestal(); rolamento(); }
    rotate(ang_disco) disco_cima();
    color("Gold") translate(concat(pol(100, 6), [bola_d/2])) sphere(d = bola_d, $fn = 48);
    color("Gold", 0.35) translate([132, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    orelha();
}
if (peca == "saida") cena();
if (peca == "peca") orelha();
