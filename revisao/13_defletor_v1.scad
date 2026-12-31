// =====================================================================
// Robo de tenis de mesa - DEFLETOR DE ALIMENTACAO + LAMINA DE SAIDA (RASCUNHO) - 25/11/2026
// Duas pecas fixas, uma de cada lado do cesto:
//  - LAMINA (lamina_v1.scad), logo depois do furo (0 graus): tira a bola de cima do disco.
//  - DEFLETOR, do lado oposto (~180 graus): pega as bolas soltas na cupula e leva ate a
//    faixa da cavidade (r ~92), para garantir que caia uma bola em cada cavidade.
//    Espiral com a mao contraria a da lamina (empurra para FORA), angulo "beta" constante.
//    Nao chega na parede (ponta em r 70): nao prende bola e nao bate na bola da cavidade.
//    Fixado por um BRACO alto (acima da 1a camada de bolas) vindo da parede.
// z = 0 = face de cima do anel. Giro anti-horario visto de cima (+angulo). Furo em 0 graus.
// peca: "montagem" | "defletor" (cena so do defletor) | "pecas_defletor" (para imprimir)
//       "vista_topo" (vista de cima) | "teste" (colisao: deve sair vazio)
// Precisa de lamina_v1.scad, pedestal_v1.scad e disco_v1.scad na mesma pasta.
// =====================================================================
include <12_lamina_v1.scad>
peca = "montagem";

/* [Defletor — atualizado p/ cesto real DEC-052: R_cesto = 114,4, r_dome = 67] */
beta    = 35;          // angulo com o caminho da bola
d_r0    = 35;          // raio da ponta de dentro
d_r1    = 67;          // raio da ponta de fora (acompanha r_dome = 67; bola da cavidade ocupa r >= 74,4)
d_amid  = 180;         // o defletor fica centrado no lado oposto ao furo
d_t     = 4;           // espessura
d_folga = 1.5;         // vao acima das estrias da cupula
d_top   = 58;          // topo (bola em cima da cupula tem centro em ~43-52)

/* [Braco e aba] */
b_z0 = 72;  b_z1 = 80; // braco acima da 1a camada de bolas sobre a cupula
b_w  = 10;             // largura do braco
s_d  = 10;             // haste (coluna) entre o defletor e o braco
ab_t = 4;  ab_da = 12; ab_z0 = 62; ab_z1 = 100;   // aba conica na parede (+-12 graus em volta do braco)

// espiral: r cresce com o angulo -> a face de tras (de onde vem a bola) empurra para fora
d_span = ln(d_r1 / d_r0) / tan(beta) * 180 / PI;          // ~53 graus para beta 35
d_a0   = d_amid - d_span / 2;
function rd(a)   = d_r0 * exp((a - d_a0) * PI / 180 * tan(beta));
function zb(r)   = gap + t + max(0, z_dome(r)) + (r < r_dome ? estria_h : 0) + d_folga;   // fundo do defletor

// ponto da haste: no meio do defletor
s_a = d_a0 + d_span * 0.5;
s_p = lp(rd(s_a), s_a);
a_w2 = atan2(s_p[1], s_p[0]);          // braco sai da parede no mesmo angulo da haste (radial)

module defletor() {
    n = 24;
    color("Tomato") {
        for (i = [0 : n - 1]) {
            a1 = d_a0 + d_span * i / n;  a2 = d_a0 + d_span * (i + 1) / n;
            z0 = max(zb(rd(a1)), zb(rd(a2)));
            hull() for (a = [a1, a2]) translate(concat(lp(rd(a), a), [z0])) cylinder(d = d_t, h = d_top - z0, $fn = 20);
        }
        // haste ate o braco (furo para inserto M3 no topo)
        difference() {
            translate(concat(s_p, [d_top - 4])) cylinder(d = s_d, h = b_z0 - d_top + 4, $fn = 32);
            translate(concat(s_p, [b_z0 - 7])) cylinder(d = ins_d, h = 8, $fn = 20);
        }
    }
}

module braco() {
    r_ab0 = r_cesto_z(ab_z0);
    r_ab1 = r_cesto_z(ab_z1);
    r_b   = r_cesto_z(b_z0);
    color("Coral") difference() {
        intersection() {
            union() {
                hull() {
                    translate(concat(lp(r_b - ab_t, a_w2), [b_z0])) cylinder(d = b_w, h = b_z1 - b_z0, $fn = 24);
                    translate(concat(s_p, [b_z0])) cylinder(d = b_w + 2, h = b_z1 - b_z0, $fn = 24);
                }
                // mao-francesa embaixo do braco, junto a parede
                hull() {
                    translate(concat(lp(r_ab0 - ab_t - 1, a_w2), [ab_z0 + 2])) cylinder(d = 4, h = b_z1 - ab_z0 - 2, $fn = 12);
                    translate(concat(lp(r_b - 25, a_w2), [b_z0])) cylinder(d = 4, h = 1, $fn = 12);
                }
                // aba curva conica na parede
                rotate(a_w2 - ab_da) rotate_extrude(angle = 2 * ab_da, $fn = 120)
                    polygon([
                        [r_ab0 - ab_t, ab_z0],
                        [r_ab0,        ab_z0],
                        [r_ab1,        ab_z1],
                        [r_ab1 - ab_t, ab_z1]
                    ]);
            }
            cesto_int_cone(dr = 0, z0 = ab_z0 - 1, z1 = ab_z1 + 1, fn = 180);
        }
        for (f = [[-8, 70], [8, 70], [0, 93]]) translate(concat(lp(r_cesto_z(f[1]) - 8, a_w2 + f[0]), [f[1]]))
            rotate([0, 90, a_w2 + f[0]]) cylinder(d = 3.4, h = 14, $fn = 16);
    }
}
// parafuso M3 do braco na haste
module parafuso_haste() { color("DimGray") translate(concat(s_p, [b_z0 - 6])) cylinder(d = 3, h = b_z1 - b_z0 + 8, $fn = 12); }

module parede_toda() {
    color("Gainsboro", 0.35) difference() {
        cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 110, fn = 180);
        cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 111, fn = 180);
        translate([R_cesto - 5, 0, furo_z]) rotate([0,90,0]) cylinder(d = furo_d, h = 14, $fn = 64);
    }
}

// bola na cupula encostada na face do defletor (lado de onde vem a bola)
module bola_no_defletor() {
    am = d_a0 + d_span * 0.3;
    r  = rd(am);
    tt = [-sin(am), cos(am)];  rr = [cos(am), sin(am)];
    nn  = -sin(beta) * tt + cos(beta) * rr;              // lado de onde a bola chega (para tras e para fora)
    p  = lp(r, am) + (bola_d/2 + d_t/2 + 0.3) * nn;
    rp = norm(p);
    color("Gold") translate(concat(p, [gap + t + max(0, z_dome(rp)) + estria_h + bola_d/2])) sphere(d = bola_d, $fn = 48);
}
// bola na cavidade passando embaixo do defletor (centro r = xc = 92,5, z 20)
module bola_cavidade(a = 180) { color("Gold") translate(concat(lp(xc, a), [bola_d/2])) sphere(d = bola_d, $fn = 48); }

module cena_completa(parede = true) {
    if (parede) parede_toda();
    ressaltos_cesto();
    suportes_parede();
    ref_apoio_frontal();
    color("Gainsboro", 0.5) translate([0,0,z_fundo - cesto_par]) cylinder(r = r_cesto_z(z_fundo) + cesto_par, h = cesto_par, $fn = 120);
    circulo_motor(); anel(); pista(); cubo_disco();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    rotate(ang_disco) disco_cima(false);
    lamina(); bolas_cavidade();
    color("Gold", 0.45) translate([R_cesto + 17, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    defletor(); braco(); parafuso_haste(); bola_no_defletor();
    bola_cavidade(rotate_cav);
}
rotate_cav = 180 + ang_disco + 3;   // so ilustrativo

if (peca == "montagem") cena_completa(false);
if (peca == "defletor") cena_completa(true);
if (peca == "pecas_defletor") {
    // defletor de cabeca para baixo (topo plano na mesa); braco+aba deitado de lado
    translate([0, 0, d_top + (b_z0 - d_top)]) rotate([180, 0, 0]) translate(concat(-s_p, [0])) defletor();
    translate([90, 0, 0]) rotate([0, 0, 0]) translate(concat(-lp(r_cesto_z(ab_z0), a_w2), [-ab_z0])) braco();
}
if (peca == "vista_topo") {
    color("Gainsboro") difference() { cylinder(r = R_cesto + cesto_par, h = 1, $fn = 160); translate([0,0,-1]) cylinder(r = R_cesto, h = 3, $fn = 160); }
    color("LightSteelBlue") translate([0, 0, -1]) linear_extrude(1) rotate(ang_disco) disco2d();
    color("Red") translate([R_cesto, -furo_d/2, 0]) cube([4, furo_d, 2]);
    color("MediumSeaGreen") translate([0,0,2]) linear_extrude(1) projection() lamina();
    color("Coral") translate([0,0,3]) linear_extrude(1) projection() braco();
    color("Tomato") translate([0,0,4]) linear_extrude(1) projection() defletor();
    for (a = [0 : 30 : 330]) color("Gray") translate(concat(lp(106, a + 15), [5])) rotate(a + 15 + 90) linear_extrude(1)
        polygon([[-5, -2], [5, 0], [-5, 2]]);   // setas do giro
}
if (peca == "teste") {
    // nada pode aparecer: defletor x bola da cavidade (r = xc e R_cesto-20), defletor x cupula
    intersection() { defletor(); union() { for (a = [d_a0 - 10 : 3 : d_a0 + d_span + 10]) for (r = [xc, R_cesto - bola_d/2]) translate(concat(lp(r, a), [bola_d/2])) sphere(d = bola_d, $fn = 32); } }
    intersection() { defletor(); disco_cima(false); }
    intersection() { defletor(); bola_no_defletor(); }
}
