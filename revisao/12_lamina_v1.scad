// =====================================================================
// Robo de tenis de mesa - LAMINA DE SAIDA v2.0 (Elevada Zero-Travamento + Zero-Suporte) - 31/12/2026
// Modelo TT-Robot (DEC-050 / DEC-052):
//   - A bola da cavidade (z = 0..40,0 mm) passa 100% LIVRE por baixo da lamina espiral
//     (z_l0 = 41,0 mm -> +1,0 mm livre acima da bola da cavidade; -2,15 mm abaixo do equador
//     z = 43,15 mm das bolas em cima do disco -> desvia 100% as bolas de cima sem tocar na de baixo!).
//   - Topo da lamina espiral nivelado com o topo da aba (z_l1 = aba_z1 = 76,0 mm): elimina mao-francesa
//     pendente e reforco superior, aumenta rigidez, impede bolas da 2a camada de pular e permite
//     impressao DE CABECA P/ BAIXO (Z_imp = 0 no topo plano z = 76,0 -> 0,0% overhang, ZERO suporte!).
//   - 100% compativel com os 3 furos JA FURADOS no cesto PP: [[22, 68], [33, 42], [33, 68]].
//   - Aba desce ate z_aba_0 = 36,5 mm (5,5 mm abaixo do furo inferior em z = 42 mm), SOMENTE na
//     parede (r = 110,5..114,5 mm -> +4,7 mm livre da bola da cavidade, +4,0 mm livre do toro Ø 41!).
//   - aba_a0 = 14,5° / a_w = 15,5°: > 2,75 mm livres do corpo (+-25 mm) e +0,75 mm livres dos ressaltos
//     M5 reais (Ø 14 em y = +-20, z = 63) da contra_chapa_sup de 09_item4_interface.scad!
// Unidades: mm. z = 0 = face de cima do tabuleiro inferior. Giro anti-horario (+angulo). Furo em 0°.
// Precisa de 11_pedestal_v1.scad e 10_disco_v1.scad na mesma pasta.
//
// Seletores completos (peca = ...):
//   Montagens:  "lamina"                 (montagem completa: cesto + disco + 2 enxertos 65° + lamina + bolas)
//               | "topo"                 (vista de cima comparando 30° / 40° / 50° sobrepostas)
//   Impressao:  "lamina_imp"             (IMPRIMIR 1x em PETG — de cabeca p/ baixo z=76 em Z=0, 0% overhang, zero suporte)
//               | "peca"                 (alias de lamina_imp)
//               | "pecas"                (30° / 40° / 50° lado a lado em Z=0 p/ teste comparativo)
//   Testes CGAL:"t_lamina_parede"        (deve sair VAZIO — lamina+aba vs parede externa do cesto)
//               | "t_lamina_bola_cavidade" (deve sair VAZIO — lamina+aba vs toro 360° da bola da cavidade Ø 41,0 mm)
//               | "t_lamina_contra"      (deve sair VAZIO — lamina+aba vs contra_chapa_sup + ressaltos M5 reais)
// =====================================================================
include <11_pedestal_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "lamina"; // [lamina, lamina_imp, peca, pecas, topo, t_lamina_parede, t_lamina_bola_cavidade, t_lamina_contra]

/* [Lamina v2.0 — cesto real DEC-052: R_cesto = 114,4, cone = 0,66°, zero-travamento] */
alfa    = 40;       // angulo constante da espiral com o caminho da bola (testar 30 / 40 / 50)
a_w     = 15.5;     // angulo onde a espiral nasce na aba (> 2,75 mm da contra_chapa_sup e livre do ressalto M5 Ø 14!)
r_ponta = 75.5;     // raio da ponta interna arredondada (acompanha R_cesto = 114,4)
lam_t   = 4.0;      // espessura da lamina espiral (ponta arredondada R = 2,0 mm sem quinas vivas)
z_l0    = 41.0;     // base da lamina espiral (+1,0 mm livre acima da bola da cavidade z = 0..40,0 mm!)
z_l1    = 76.0;     // topo da lamina espiral (= aba_z1 -> 100% plano na mesa PEI em lamina_imp, ZERO suporte!)

/* [Aba de fixacao na parede (conica 0,66°, 3 furos ja furados no cesto PP)] */
aba_t   = 4.0;      // espessura radial da aba na parede
aba_a0  = 14.5;     // inicio da aba (+2,75 mm livre de y=25 e +0,75 mm livre do ressalto M5 Ø 14 em y=20, z=63!)
aba_a1  = 38.0;     // fim da aba
z_aba_0 = 36.5;     // base SOMENTE da aba na parede (5,5 mm abaixo do furo z=42; +4,7 mm livre da bola Ø 40!)
aba_z1  = 76.0;     // topo da aba (= z_l1)
furos   = [[22, 68], [33, 42], [33, 68]]; // [angulo, z] dos 3 furos M3 JA FURADOS no cesto PP!

function lp(r, a) = [r*cos(a), r*sin(a)];
// Espiral logaritmica: r(a) = (R_cesto - 1) * exp(-(a - a_w)*tan(alfa)) -> angulo alfa constante com a tangente
function r_esp(a, al) = (R_cesto - 1) * exp(-(a - a_w) * PI/180 * tan(al));
function a_fim(al)    = a_w + ln((R_cesto - 1) / r_ponta) / tan(al) * 180/PI;

module lamina(al = alfa) {
    n     = 28;
    af    = a_fim(al);
    r_z0  = r_cesto_z(z_aba_0);
    r_z1  = r_cesto_z(aba_z1);
    color("MediumSeaGreen") difference() {
        // Recorte obrigatorio dentro da parede interna conica do cesto (dr = 0 -> ZERO ressalto nas costas da aba!)
        intersection() {
            union() {
                // Corpo da lamina espiral (altura constante z_l0..z_l1 = 41..76 mm -> ZERO overhang de cabeca p/ baixo!)
                for (i = [0 : n - 1]) {
                    a1 = a_w + (af - a_w) * i / n;
                    a2 = a_w + (af - a_w) * (i + 1) / n;
                    hull() for (a = [a1, a2])
                        translate(concat(lp(r_esp(a, al), a), [z_l0]))
                            cylinder(d = lam_t, h = z_l1 - z_l0, $fn = 28);
                }
                // Ponte radial na raiz garantindo uniao solida 100% sem micro-frestas com a aba (recortada em dr = 0)
                hull() {
                    translate(concat(lp(r_esp(a_w, al), a_w), [z_l0]))
                        cylinder(d = lam_t, h = z_l1 - z_l0, $fn = 28);
                    translate(concat(lp(r_cesto_z(aba_z1) + 1.0, a_w + 0.5), [z_l0]))
                        cylinder(d = lam_t, h = z_l1 - z_l0, $fn = 28);
                }
                // Aba curva conica encostada na parede real (0,66°), descendo ate z_aba_0 = 36,5 mm SOMENTE na parede
                rotate(aba_a0) rotate_extrude(angle = aba_a1 - aba_a0, $fn = 120)
                    polygon([
                        [r_z0 - aba_t, z_aba_0],
                        [r_z0,         z_aba_0],
                        [r_z1,         aba_z1],
                        [r_z1 - aba_t, aba_z1]
                    ]);
            }
            cesto_int_cone(dr = 0, z0 = z_aba_0 - 1, z1 = aba_z1 + 1, fn = 180);
        }
        // 3 furos passantes M3 flangeados na aba (100% compativeis com os furos ja feitos no cesto PP)
        for (f = furos)
            translate(concat(lp(r_cesto_z(f[1]) - 8, f[0]), [f[1]]))
                rotate([0, 90, f[0]])
                    cylinder(d = 3.4, h = 14, $fn = 20);
    }
}

// Orientacao imprimivel: DE CABECA PARA BAIXO (topo plano z = 76,0 em Z = 0, centralizada em XY, 0% overhang, ZERO suporte!)
module lamina_imp(al = alfa) {
    translate([-83, 49, aba_z1])
        rotate([180, 0, 0])
            lamina(al);
}

module parede_com_furo() {
    color("Gainsboro", 0.40) difference() {
        cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 95, fn = 180);
        cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 96, fn = 180);
        translate([R_cesto - 5, 0, furo_z]) rotate([0, 90, 0]) cylinder(d = furo_d, h = 14, $fn = 64);
    }
}

// Bola em cima do disco encostada na face da lamina (centro z = 43,15 mm -> lamina 41..76 desvia 2,15 mm abaixo do equador!)
module bola_desviada(al = alfa) {
    am  = a_w + (a_fim(al) - a_w) * 0.45;
    r   = r_esp(am, al);
    tt  = [-sin(am), cos(am)];
    rr  = [cos(am), sin(am)];
    nrm = -sin(al) * tt - cos(al) * rr; // normal do lado de onde a bola chega
    p   = lp(r, am) + (bola_d/2 + lam_t/2 + 0.3) * nrm;
    color("Gold") translate(concat(p, [gap + t + bola_d/2])) sphere(d = bola_d, $fn = 48);
}

// Envelope real da contra_chapa_sup de 09_item4_interface.scad no referencial de 12_lamina_v1 (furo em +X):
//   - Casca: y = -25..+25 mm, z = furo_z + 31 .. furo_z + 46 = 56..71 mm, r = r_cesto_z(z)-10 .. r_cesto_z(z)+1
//   - 2 ressaltos M5 reais: Ø 14,0 mm em y = +-20, z = furo_z + 38 = 63 mm (estendem ate y = +-27,0 mm!)
module ref_contra_chapa_sup_env() {
    union() {
        intersection() {
            translate([0, -25, furo_z + 31]) cube([130, 50, 15]);
            difference() {
                cesto_int_cone(dr = 1.0, z0 = furo_z + 30, z1 = furo_z + 47, fn = 180);
                cesto_int_cone(dr = -10.0, z0 = furo_z + 29, z1 = furo_z + 48, fn = 180);
            }
        }
        intersection() {
            cesto_int_cone(dr = 1.0, z0 = furo_z + 30, z1 = furo_z + 47, fn = 180);
            for (sy = [-1, 1])
                translate([r_cesto_z(furo_z + 38) - 10.0, sy * 20.0, furo_z + 38])
                    rotate([0, 90, 0])
                        cylinder(d = 14.0, h = 14.0, $fn = 32);
        }
    }
}

ang_disco = 8;
module cena() {
    parede_com_furo();
    ressaltos_cesto();
    suportes_parede();
    ref_apoio_frontal();
    color("SteelBlue", 0.50) ref_contra_chapa_sup_env();
    color("Gainsboro", 0.5) translate([0, 0, z_fundo - cesto_par])
        cylinder(r = r_cesto_z(z_fundo) + cesto_par, h = cesto_par, $fn = 120);
    circulo_motor(); anel(); cubo_disco();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    rotate(ang_disco) {
        disco_cima(false);
        enxertos_disco();
    }
    // Bola da cavidade ja no furo (0°)
    color("Gold", 0.45) translate([R_cesto + 17, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    // Bola da cavidade passando LIVRE (+1,0 mm abaixo da lamina!) em +18°
    color("Orange") rotate([0, 0, 18]) translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    // Bola em cima do disco sendo desviada pela lamina (z_centro = 43,15 mm)
    bola_desviada();
    lamina();
}

// Teste CGAL 1: lamina+aba vs parede externa do cesto (DEVE SAIR VAZIO!)
module t_lamina_parede() {
    intersection() {
        lamina();
        difference() {
            cesto_int_cone(dr = cesto_par + 5, z0 = 0, z1 = 100, fn = 180);
            cesto_int_cone(dr = 0.02, z0 = -1, z1 = 101, fn = 180);
        }
    }
}

// Teste CGAL 2: lamina+aba vs toro 360° da bola da cavidade Ø 41,0 mm (Ø 40 + 0,5 mm folga/lado, r = 94,4, z = 20,0)
// PROVA matematica que a bola da cavidade NUNCA pode tocar na lamina nem na aba em nenhum angulo 0..360°! (DEVE SAIR VAZIO!)
module t_lamina_bola_cavidade() {
    intersection() {
        lamina();
        rotate_extrude($fn = 180)
            translate([R_cesto - bola_d/2, bola_d/2])
                circle(d = bola_d + 1.0, $fn = 48);
    }
}

// Teste CGAL 3: lamina+aba vs envelope real da contra_chapa_sup + 2 ressaltos M5 reais de 09_item4_interface.scad (DEVE SAIR VAZIO!)
module t_lamina_contra() {
    intersection() {
        lamina();
        ref_contra_chapa_sup_env();
    }
}

if (peca == "lamina")                       cena();
else if (peca == "lamina_imp")              lamina_imp();
else if (peca == "peca")                    lamina_imp();
else if (peca == "pecas")                   for (i = [0 : 2]) translate([(i - 1) * 75, 0, 0]) lamina_imp([30, 40, 50][i]);
else if (peca == "topo") {
    color("Gainsboro") difference() { cylinder(r = R_cesto + cesto_par, h = 1, $fn = 160); translate([0,0,-1]) cylinder(r = R_cesto, h = 3, $fn = 160); }
    color("LightGray") translate([0, 0, -1]) cylinder(r = R_disco, h = 1, $fn = 160);
    color("Red") translate([R_cesto, -furo_d/2, 0]) cube([4, furo_d, 2]);
    for (i = [0 : 2]) translate([0, 0, 2 + i]) color(["SeaGreen", "RoyalBlue", "DarkOrange"][i])
        linear_extrude(1) projection() lamina([30, 40, 50][i]);
}
else if (peca == "t_lamina_parede")         t_lamina_parede();
else if (peca == "t_lamina_bola_cavidade")  t_lamina_bola_cavidade();
else if (peca == "t_lamina_contra")         t_lamina_contra();
