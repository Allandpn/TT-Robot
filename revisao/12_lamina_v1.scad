// =====================================================================
// Robo de tenis de mesa - LAMINA DE SAIDA v3.0 (INVERTIDA, conforme rascunho do Allan) - 31/12/2026
// Base: lamina_invert.scad (rascunho do Allan = STL/lamina_40_new.stl), alinhado pela aba original (DEC-056):
//   - ABA e 3 FUROS IDENTICOS aos da v2.0: [[22, 68], [33, 42], [33, 68]] -> cesto ja furado, nao fura de novo.
//   - A lamina agora sai da mesma ponta da aba (14,5°) para o OUTRO lado, passando POR CIMA do furo de
//     saida (0°) ate -15,7°, na mesma linha de centro do rascunho (tabela eixo_lam).
//   - Mantido da v2.0: z = 41..76 mm (+1,0 mm acima da bola da cavidade) e impressao de cabeca p/ baixo
//     sem suporte. A base do rascunho (z = 24,5 mm) bateria na bola que esta saindo.
//   - SENTIDO DE GIRO: a face interna so desvia p/ o centro bolas que chegam com o disco girando no
//     sentido HORARIO visto de cima. No ANTI-HORARIO (sentido do projeto ate aqui) a bola encostada na
//     parede chega pela ponta e fica presa no vao ponta-parede (ver seletor "topo").
// Unidades: mm. z = 0 = face de cima do tabuleiro inferior. +angulo = anti-horario. Furo de saida em 0°.
// Precisa de 11_pedestal_v1.scad e 10_disco_v1.scad na mesma pasta. v2.0 no historico do Git (54c56ad).
//
// Seletores completos (peca = ...):
//   Montagens:  "lamina"                 (montagem completa: cesto + disco + 2 enxertos 65° + lamina + bolas)
//               | "topo"                 (vista de cima: lamina, furo, bola desviada e bola presa na ponta)
//   Impressao:  "lamina_imp"             (IMPRIMIR 1x em PETG — de cabeca p/ baixo z=76 em Z=0, zero suporte)
//               | "peca"                 (alias de lamina_imp)
//   Testes CGAL:"t_lamina_parede"        (deve sair VAZIO — lamina+aba vs parede externa do cesto)
//               | "t_lamina_bola_cavidade" (deve sair VAZIO — lamina+aba vs toro 360° da bola da cavidade Ø 41,0 mm)
//               | "t_lamina_contra"      (deve sair VAZIO — lamina+aba vs contra_chapa_sup + ressaltos M5 reais)
//               | "t_lamina_furos"       (deve sair VAZIO — lamina+aba vs pinos Ø 3,3 nos 3 furos do cesto + porcas)
//               | "t_lamina_disco"       (deve sair VAZIO — lamina+aba vs disco + cupula em qualquer giro)
// =====================================================================
include <11_pedestal_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "lamina"; // [lamina, lamina_imp, peca, topo, t_lamina_parede, t_lamina_bola_cavidade, t_lamina_contra, t_lamina_furos, t_lamina_disco]

/* [Lamina v3.0 invertida — cesto real DEC-052: R_cesto = 114,4, cone = 0,66°] */
lam_t   = 4.0;      // espessura da lamina espiral (ponta arredondada R = 2,0 mm sem quinas vivas)
z_l0    = 41.0;     // base da lamina espiral (+1,0 mm livre acima da bola da cavidade z = 0..40,0 mm!)
z_l1    = 76.0;     // topo (= aba_z1 -> 100% plano na mesa PEI em lamina_imp, ZERO suporte!)

/* [Aba de fixacao na parede (conica 0,66°, 3 furos ja furados no cesto PP)] */
aba_t   = 4.0;      // espessura radial da aba na parede
aba_a0  = 14.5;     // inicio da aba (+2,75 mm livre de y=25 e +0,75 mm livre do ressalto M5 Ø 14 em y=20, z=63!)
aba_a1  = 38.0;     // fim da aba
z_aba_0 = 36.5;     // base SOMENTE da aba na parede (5,5 mm abaixo do furo z=42; +4,7 mm livre da bola Ø 40!)
aba_z1  = 76.0;     // topo da aba (= z_l1)
furos   = [[22, 68], [33, 42], [33, 68]]; // [angulo, z] dos 3 furos M3 JA FURADOS no cesto PP!

function lp(r, a) = [r*cos(a), r*sin(a)];
// Linha de centro da lamina [angulo, raio], medida no rascunho do Allan (z = 10,3 mm do STL).
// O ultimo ponto (raiz) foi recuado alguns mm p/ dentro p/ ficar > 1 mm livre da contra_chapa_sup e do ressalto M5.
eixo_lam = [[-15.7, 73.6], [-14, 73.6], [-11, 74.3], [-8, 75.4], [-5, 76.9], [-2, 79.0],
            [1, 81.6], [4, 84.9], [7, 88.6], [15.1, 99.7]];
function r_lam(a) = lookup(a, eixo_lam);
raiz_a1  = 19.3;    // fim do bloco da raiz na aba (livre da porca/arruela do furo em 22°)

module coluna(a, r) {
    translate(concat(lp(r, a), [z_l0])) cylinder(d = lam_t, h = z_l1 - z_l0, $fn = 28);
}

module lamina() {
    r_z0  = r_cesto_z(z_aba_0);
    r_z1  = r_cesto_z(aba_z1);
    color("MediumSeaGreen") difference() {
        // Recorte obrigatorio dentro da parede interna conica do cesto (dr = 0 -> ZERO ressalto nas costas da aba!)
        intersection() {
            union() {
                // Lamina com altura constante z_l0..z_l1 (zero overhang de cabeca p/ baixo)
                for (i = [0 : len(eixo_lam) - 2]) hull() {
                    coluna(eixo_lam[i][0], eixo_lam[i][1]);
                    coluna(eixo_lam[i + 1][0], eixo_lam[i + 1][1]);
                }
                // Bloco macico da raiz: liga a lamina a aba e reforca o balanco
                hull() {
                    coluna(15.1, 99.7);
                    coluna(16.6, R_cesto - 2.0);
                    coluna(raiz_a1 - 1.05, R_cesto - 2.0);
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
module lamina_imp() {
    translate([-89, 25, aba_z1])
        rotate([180, 0, 0])
            lamina();
}

module parede_com_furo() {
    color("Gainsboro", 0.40) difference() {
        cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 95, fn = 180);
        cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 96, fn = 180);
        translate([R_cesto - 5, 0, furo_z]) rotate([0, 90, 0]) cylinder(d = furo_d, h = 14, $fn = 64);
    }
}

// Bola em cima do disco encostada na face interna da lamina (giro HORARIO: chega pelo lado da aba e vai p/ o centro)
module bola_desviada(am = 4) {
    d   = lp(r_lam(am + 0.5), am + 0.5) - lp(r_lam(am - 0.5), am - 0.5);
    nrm = [-d[1], d[0]] / norm(d);     // normal p/ o lado do centro do cesto
    p   = lp(r_lam(am), am) + (bola_d/2 + lam_t/2 + 0.3) * nrm;
    color("Gold") translate(concat(p, [gap + t + bola_d/2])) sphere(d = bola_d, $fn = 48);
}

// Giro ANTI-HORARIO: bola encostada na parede chega pela ponta e prende entre a ponta e a parede
module bola_presa() {
    rb = r_cesto_z(gap + t + bola_d/2) - bola_d/2;
    rp = eixo_lam[0][1];
    dc = bola_d/2 + lam_t/2;
    da = acos((rb*rb + rp*rp - dc*dc) / (2*rb*rp));
    color("Red", 0.7) translate(concat(lp(rb, eixo_lam[0][0] - da), [gap + t + bola_d/2])) sphere(d = bola_d, $fn = 48);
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
    // Bola em cima do disco sendo desviada pela lamina (z_centro = 43,15 mm, giro horario)
    bola_desviada();
    lamina();
}

// Teste CGAL 1: lamina+aba vs parede externa do cesto (DEVE SAIR VAZIO!)
// Garantido pelo recorte dr = 0 em lamina(): so acusa erro se esse recorte for removido.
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

// Teste CGAL 4: pinos Ø 3,3 nos 3 furos JA FEITOS no cesto + porca/arruela Ø 8 por dentro (DEVE SAIR VAZIO!)
furos_cesto = [[22, 68], [33, 42], [33, 68]]; // copia fixa dos furos do cesto: NAO alterar junto com "furos"
module t_lamina_furos() {
    intersection() {
        lamina();
        for (f = furos_cesto) translate(concat(lp(r_cesto_z(f[1]), f[0]), [f[1]])) rotate([0, 90, f[0]]) {
            translate([0, 0, -20]) cylinder(d = 3.3, h = 30, $fn = 20);
            translate([0, 0, -20]) cylinder(d = 8.0, h = 20 - aba_t - 0.4, $fn = 32);
        }
    }
}

// Teste CGAL 5: volume varrido pelo disco (Ø 224) e pela cupula (r = 67 + 1 mm de folga) (DEVE SAIR VAZIO!)
module t_lamina_disco() {
    intersection() {
        lamina();
        union() {
            translate([0, 0, gap]) cylinder(r = R_disco + 0.5, h = t + 0.5, $fn = 120);
            cylinder(r = 68, h = 100, $fn = 120);
        }
    }
}

module vista_topo() {
    color("Gainsboro") difference() {
        cylinder(r = R_cesto + cesto_par, h = 1, $fn = 160);
        translate([0, 0, -1]) cylinder(r = R_cesto, h = 3, $fn = 160);
    }
    color("LightGray") translate([0, 0, -1]) cylinder(r = R_disco, h = 1, $fn = 160);
    color("Red") translate([R_cesto, -furo_d/2, 0]) cube([4, furo_d, 2]);
    lamina();
    bola_desviada();
    bola_presa();
}

if (peca == "lamina")                       cena();
else if (peca == "lamina_imp")              lamina_imp();
else if (peca == "peca")                    lamina_imp();
else if (peca == "topo")                    vista_topo();
else if (peca == "t_lamina_parede")         t_lamina_parede();
else if (peca == "t_lamina_bola_cavidade")  t_lamina_bola_cavidade();
else if (peca == "t_lamina_contra")         t_lamina_contra();
else if (peca == "t_lamina_furos")          t_lamina_furos();
else if (peca == "t_lamina_disco")          t_lamina_disco();
