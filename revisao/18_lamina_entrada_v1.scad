// =====================================================================
// Robo de tenis de mesa - LAMINA DE ENTRADA v1.0 - 31/12/2026 (DEC-060)
// Peca separada, presa na parede ANTES da lamina de saida v3.1 (que ja esta montada e nao muda).
// Separa a bola que esta em cima da bola da cavidade e manda ela PARA CIMA, por uma subida de 28 e depois 50 graus:
//   - TUNEL embaixo: a bola da cavidade (topo em z = 40) passa com 1,5 mm de folga.
//   - SUBIDA em cima: a bola de cima sobe pela rampa em vez de entrar no vao entre a ponta da lamina e a
//     contra_chapa_sup, onde travava. O corpo da peca ocupa esse caminho.
// z = 0 = face de cima do tabuleiro inferior. Giro anti-horario visto de cima (+angulo). Furo de saida em 0 graus.
// Precisa de 12_lamina_v1.scad, 11_pedestal_v1.scad e 10_disco_v1.scad na mesma pasta.
//
// Seletores completos (peca = ...):
//   Montagens:  "entrada_topo"      (disco + lamina v3.1 + lamina de entrada, sem parede)
//   Impressao:  "entrada_imp"       (IMPRIMIR 1x em PETG, em pe sobre a face do lado da saida)
//   Testes CGAL:"t_ent_bola"        (deve sair VAZIO — peca vs bola da cavidade Ø 41 encostada na parede ou no fundo da cava)
//               | "t_ent_disco"     (deve sair VAZIO — peca vs disco e cupula em qualquer giro)
//               | "t_ent_vizinhas"  (deve sair VAZIO — peca vs lamina v3.1 e contra_chapa_sup)
//               | "t_ent_parede"    (deve sair VAZIO — peca vs parede do cesto)
// =====================================================================
include <12_lamina_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "entrada_topo"; // [entrada_topo, entrada_imp, t_ent_bola, t_ent_disco, t_ent_vizinhas, t_ent_parede]

/* [Subida] */
e_ang1  = 28;     // inclinacao do bico, ate z = e_zq: suave, para pegar a bola de cima por baixo do meio dela
e_ang2  = 50;     // inclinacao dali para cima
e_ac    = -40;    // angulo onde a subida cruza z = 42 (logo acima da bola da cavidade)
e_zq    = 45;
e_z1    = 72;     // topo (contra_chapa_sup termina em z = 71)
e_r0    = 72;     // lado de dentro
e_y1    = -28.5;  // face do lado da saida: 1,5 mm antes do ressalto da contra_chapa_sup
e_folga = 0.6;    // folga para a parede do cesto
e_z0    = 34.5;   // fundo das duas pernas do tunel
e_fio   = 0.8;    // espessura minima do fio que separa as bolas

/* [Tunel da bola da cavidade] */
e_tun = 21.5;     // raio do tunel
e_rb0 = 89.5;     // centro da bola encostada no fundo da cava
e_rb1 = 94.4;     // centro da bola encostada na parede

/* [Fixacao] */
e_furos = [[-26, 58], [-26, 47], [-33, 47]];   // [graus, z]: insertos M3 na peca, furos Ø 3,4 no cesto

e_d1 = (e_zq - 42) / tan(e_ang1);
function e_zt(a) = let(d = (a - e_ac) * PI/180 * 92)
    min(e_z1, d < e_d1 ? 42 + d * tan(e_ang1) : e_zq + (d - e_d1) * tan(e_ang2));

module subida(dz = 0) {      // tudo que fica embaixo da rampa
    da = 1.5;
    for (a = [-59 : da : -11]) hull() for (b = [a, a + da])
        rotate(b) translate([e_r0, -0.005, 20]) cube([R_cesto + 3 - e_r0, 0.01, max(0.01, e_zt(b) - dz - 20)]);
}
module tunel(r = e_tun) {
    rotate(-75) rotate_extrude(angle = 75, $fn = 180) hull()
        for (x = [e_rb0, e_rb1]) translate([x, bola_d/2]) circle(r = r, $fn = 96);
}
module entrada() {
    color("DarkOrange") difference() {
        intersection() {
            subida();
            // tira a lasca do comeco: so fica onde ha pelo menos e_fio de espessura sobre o tunel
            translate([0, 0, e_z0]) linear_extrude(60) offset(r = 0.6) offset(delta = -0.6) projection()
                difference() { subida(e_fio); tunel(); translate([0, -150, 0]) cube([150, 150, e_z0]); }
            cesto_int_cone(dr = -e_folga, z0 = e_z0 - 1, z1 = e_z1 + 1, fn = 180);
            translate([0, -150, e_z0]) cube([150, 150 + e_y1, 60]);
        }
        tunel();
        for (f = e_furos) translate(concat(lp(r_cesto_z(f[1]) - e_folga - 6.7, f[0]), [f[1]]))
            rotate([0, 90, f[0]]) cylinder(d = ins_d, h = 12, $fn = 24);
    }
}
module entrada_imp() { rotate([-90, 0, 0]) translate([-95, -e_y1, -50]) entrada(); }

module cena_entrada() {
    anel(); cubo_disco();
    rotate(-36) { disco_cima(false); enxertos_disco(); }
    color("SteelBlue") ref_contra_chapa_sup_env();
    lamina();
    entrada();
}
module t_ent_bola() {
    intersection() { entrada(); tunel(20.5); }
}
module t_ent_disco() {
    intersection() {
        entrada();
        union() { cylinder(r = R_disco, h = gap + t + 1, $fn = 120); cylinder(r = 68.5, h = 100, $fn = 120); }
    }
}
module t_ent_vizinhas() {
    intersection() { entrada(); union() { lamina(); ref_contra_chapa_sup_env(1); } }
}
module t_ent_parede() {
    intersection() {
        entrada();
        difference() {
            cesto_int_cone(dr = 8, z0 = 0, z1 = 100, fn = 180);
            cesto_int_cone(dr = 0.02, z0 = -1, z1 = 101, fn = 180);
        }
    }
}

if (peca == "entrada_topo")         cena_entrada();
else if (peca == "entrada_imp")     entrada_imp();
else if (peca == "t_ent_bola")      t_ent_bola();
else if (peca == "t_ent_disco")     t_ent_disco();
else if (peca == "t_ent_vizinhas")  t_ent_vizinhas();
else if (peca == "t_ent_parede")    t_ent_parede();
