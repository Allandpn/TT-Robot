// =====================================================================
// Robo de tenis de mesa - DEFLETOR DE ALIMENTACAO v2.0 (peca unica) - 31/12/2026
// Fica do lado oposto ao furo de saida (180 graus) e empurra p/ FORA, para a faixa da cavidade (r ~92), as bolas
// que estao sobre a cupula, para a cavidade vazia chegar com bola no meio da volta (DEC-060).
//   - Uma peca so: aba na parede + braco + aleta em espiral. A v1 eram 2 pecas e um parafuso.
//   - Aleta curta, ate r = 55: na simulacao, aletas ate r = 60 a 69 chegavam a prender bolas contra a parede com o
//     cesto cheio. Entre a ponta e a parede sobra mais de uma bola.
//   - Braco em z = 86..94: a bola que anda em cima da bola da cavidade (topo em z = 80) passa por baixo.
// z = 0 = face de cima do tabuleiro inferior. Giro anti-horario visto de cima (+angulo). Furo em 0 graus.
// Precisa de 12_lamina_v1.scad, 11_pedestal_v1.scad e 10_disco_v1.scad na mesma pasta.
//
// Seletores completos (peca = ...):
//   Montagens:  "cesto"            (cesto + disco com enxertos + lamina + defletor + bolas)
//               | "vista_topo"     (vista de cima)
//   Impressao:  "defletor_imp"     (IMPRIMIR 1x em PETG, de cabeca para baixo: topo z = 94 na mesa, sem suporte)
//   Testes CGAL:"t_def_disco"      (deve sair VAZIO — defletor vs disco + cupula em qualquer giro)
//               | "t_def_bolas"    (deve sair VAZIO — defletor vs bola da cavidade e bola em cima dela)
//               | "t_def_parede"   (deve sair VAZIO — defletor vs parede do cesto)
//               | "t_def_furos"    (deve sair VAZIO — defletor vs parafusos M3 + porcas flangeadas)
// =====================================================================
include <12_lamina_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "cesto"; // [cesto, vista_topo, defletor_imp, t_def_disco, t_def_bolas, t_def_parede, t_def_furos]

/* [Aleta] */
d_r0    = 35;     // raio da ponta de dentro
d_r1    = 55;     // raio da ponta de fora
d_span  = 45;     // graus que a aleta ocupa
d_amid  = 180;    // centro da aleta e do braco: lado oposto ao furo
d_t     = 4;      // espessura
d_folga = 1.5;    // vao acima das estrias da cupula
d_top   = 94;     // aleta, braco e aba terminam no mesmo plano: e a base de impressao

/* [Braco e aba] */
b_h   = 8;        // altura do braco
b_w   = 12;       // largura do braco
ab_t  = 4;
ab_da = 13;       // aba: +- graus em volta do braco
ab_z0 = 69;     // acima do meio da bola que anda em cima da bola da cavidade
d_furos = [[-9, 81], [9, 81]];   // [graus a partir do centro, z] dos 2 furos M3

function rd(f) = d_r0 * pow(d_r1 / d_r0, f);              // f = 0..1 ao longo da aleta
function ad(f) = d_amid - d_span/2 + d_span * f;
function zb(r) = gap + t + z_dome(min(r, r_dome)) + estria_h + d_folga;

module defletor() {
    n  = 16;
    r0 = r_cesto_z(ab_z0);
    r1 = r_cesto_z(d_top);
    color("Tomato") difference() {
        union() {
            for (i = [0 : n - 1]) hull() for (f = [i / n, (i + 1) / n])
                translate(concat(lp(rd(f), ad(f)), [zb(rd(i / n))]))
                    cylinder(d = d_t, h = d_top - zb(rd(i / n)), $fn = 24);
            intersection() {
                union() {
                    // braco, da aleta ate a parede
                    hull() for (r = [rd(0.5), r1]) translate(concat(lp(r, d_amid), [d_top - b_h]))
                        cylinder(d = b_w, h = b_h, $fn = 32);
                    // maos-francesas embaixo do braco: na parede e na aleta
                    hull() {
                        translate(concat(lp(r1 - 5, d_amid), [d_top - b_h - 10])) cylinder(d = 5, h = 10, $fn = 16);
                        translate(concat(lp(r1 - 16, d_amid), [d_top - b_h - 0.5])) cylinder(d = 5, h = 1, $fn = 16);
                    }
                    hull() {
                        translate(concat(lp(rd(0.5), d_amid), [d_top - b_h - 14])) cylinder(d = 4, h = 14, $fn = 16);
                        translate(concat(lp(rd(0.5) + 14, d_amid), [d_top - b_h - 0.5])) cylinder(d = 5, h = 1, $fn = 16);
                    }
                    // aba curva na parede
                    rotate(d_amid - ab_da) rotate_extrude(angle = 2 * ab_da, $fn = 180)
                        polygon([[r0 - ab_t, ab_z0], [r0 + 1, ab_z0], [r1 + 1, d_top], [r1 - ab_t, d_top]]);
                }
                cesto_int_cone(dr = 0, z0 = ab_z0 - 1, z1 = d_top + 1, fn = 180);
            }
        }
        for (f = d_furos) translate(concat(lp(r_cesto_z(f[1]) - 9, d_amid + f[0]), [f[1]]))
            rotate([0, 90, d_amid + f[0]]) cylinder(d = 3.4, h = 14, $fn = 20);
    }
}

module defletor_imp() { rotate([180, 0, 0]) translate([80, 0, -d_top]) defletor(); }

module parede_toda() {
    color("Gainsboro", 0.35) difference() {
        cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 110, fn = 180);
        cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 111, fn = 180);
        translate([R_cesto - 5, 0, furo_z]) rotate([0,90,0]) cylinder(d = furo_d, h = 14, $fn = 64);
    }
}

module cena_disco() {
    anel(); cubo_disco();
    rotate(ang_disco) { disco_cima(false); enxertos_disco(); }
    color("SteelBlue") ref_contra_chapa_sup_env();
    lamina();
    defletor();
    color("Orange") {
        rotate(ang_disco + 180) translate([92, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);   // cavidade cheia a meia volta
        rotate(-50) translate([R_cesto - bola_d/2 - 14, 0, gap + t + bola_d/2]) sphere(d = bola_d, $fn = 48); // desviada pela rampa
    }
}

// Volume varrido pelo disco e pela cupula (com as estrias) em uma volta
module t_def_disco() {
    intersection() {
        defletor();
        union() {
            translate([0, 0, gap]) cylinder(r = R_disco, h = t + 0.5, $fn = 120);
            translate([0, 0, gap + t]) rotate_extrude($fn = 120) polygon([[0, 0], [r_dome, 0],
                [r_dome, dome_borda + estria_h + 1], [r_topo, dome_h + estria_h + 1], [0, dome_h + estria_h + 1]]);
        }
    }
}
// Bola na cavidade e bola andando em cima dela, encostadas na parede, por toda a frente do defletor
module t_def_bolas() {
    intersection() {
        defletor();
        for (z = [bola_d/2, bola_d/2 + bola_d]) rotate(140) rotate_extrude(angle = 80, $fn = 120)
            translate([92, z]) circle(d = bola_d + 1, $fn = 48);
    }
}
module t_def_parede() {
    intersection() {
        defletor();
        difference() {
            cesto_int_cone(dr = 8, z0 = 0, z1 = 100, fn = 180);
            cesto_int_cone(dr = 0.02, z0 = -1, z1 = 101, fn = 180);
        }
    }
}
module t_def_furos() {
    intersection() {
        defletor();
        for (f = d_furos) translate(concat(lp(r_cesto_z(f[1]), d_amid + f[0]), [f[1]])) rotate([0, 90, d_amid + f[0]]) {
            translate([0, 0, -20]) cylinder(d = 3.2, h = 30, $fn = 20);
            translate([0, 0, -ab_t - 0.4 - 6]) cylinder(d = 8, h = 6, $fn = 32);
        }
    }
}

if (peca == "cesto")              { parede_toda(); cena_disco(); }
else if (peca == "vista_topo")    cena_disco();
else if (peca == "defletor_imp")  defletor_imp();
else if (peca == "t_def_disco")   t_def_disco();
else if (peca == "t_def_bolas")   t_def_bolas();
else if (peca == "t_def_parede")  t_def_parede();
else if (peca == "t_def_furos")   t_def_furos();
