// =====================================================================
// Robo de tenis de mesa - LAMINA DE SAIDA v3.2 (v3.1 invertida + RAMPA contra o travamento da bola de cima) - 31/12/2026
// Base: lamina_40_imp (a peca impressa e usada pelo Allan na furacao do cesto) + rascunho lamina_invert.scad (DEC-056):
//   - ABA ANTIGA SEM MUDANCA: 13°..38°, z = 24,5..78, 3 furos [[22, 68], [33, 42], [33, 68]]. Mesma distancia do
//     disco (base em z = 24,5 mm) e mesma distancia da contra_chapa_sup da peca impressa.
//   - LAMINA ANTIGA (espiral 40°, z = 24,5..52, reforco de 3 mm no topo + mao-francesa) girada inteira 77,133°,
//     exatamente como no rascunho (diferenca maxima de 0,0002 mm entre os vertices).
//   - Acrescentado: emenda macica entre a lamina e a aba (no rascunho estavam soltas), alivio na contra_chapa_sup
//     e alivio na face de fora (sem ele a bola da cavidade aperta 2 a 3 mm entre a lamina e a borda do furo).
//     A face de dentro engrossa 3,5 mm p/ a lamina nao ficar fina no alivio.
//   - A lamina passa na frente do furo: com giro ANTI-HORARIO, a bola da cavidade entra por fora da ponta e e
//     empurrada para o furo de saida.
//   - v3.2 (DEC-060): RAMPA macica da ponta da lamina ate a parede, z = 42..78, por cima da bola da cavidade
//     (topo em z = 40). Desvia p/ o centro a bola de cima que entrava entre a ponta e a contra_chapa_sup e
//     travava o disco. A lamina sobe ate z = 78. Abaixo de z = 42 o corte e o empurrao da v3.1 nao mudam.
// Unidades: mm. z = 0 = face de cima do tabuleiro inferior. +angulo = anti-horario. Furo de saida em 0°.
// Precisa de 11_pedestal_v1.scad e 10_disco_v1.scad na mesma pasta. v2.0 (54c56ad) e v3.0 (f3d4c20) no Git.
//
// Seletores completos (peca = ...):
//   Montagens:  "lamina"                 (montagem completa: cesto + disco + 2 enxertos 65° + lamina + bolas)
//               | "topo"                 (vista de cima: lamina, furo e bola da cavidade entrando e saindo)
//   Impressao:  "lamina_imp"             (IMPRIMIR 1x em PETG, de CABECA PARA BAIXO: topo z = 78 na mesa, sem suporte)
//               | "peca"                 (alias de lamina_imp)
//   Testes CGAL:"t_lamina_parede"        (deve sair VAZIO — lamina+aba vs parede externa do cesto)
//               | "t_lamina_contra"      (deve sair VAZIO — so a parte NOVA vs contra_chapa_sup; a aba e a antiga)
//               | "t_lamina_furos"       (deve sair VAZIO — lamina+aba vs pinos Ø 3,3 nos 3 furos do cesto + porcas)
//               | "t_lamina_disco"       (deve sair VAZIO — lamina+aba vs disco + cupula em qualquer giro)
//               | "t_lamina_entrada"     (deve sair VAZIO — lamina vs bola da cavidade Ø 40 no caminho ate o furo)
//               | "t_aba_antiga"         (deve sair VAZIO — aba da peca impressa que falte na v3.2)
//               | "t_rampa_vao"          (deve sair VAZIO — lugar onde a bola de cima travava, que a rampa tem de preencher)
// =====================================================================
include <11_pedestal_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "lamina"; // [lamina, lamina_imp, peca, topo, t_lamina_parede, t_lamina_contra, t_lamina_furos, t_lamina_disco, t_lamina_entrada, t_aba_antiga, t_rampa_vao]

/* [Peca ja impressa (lamina_40_imp) — NAO MUDAR: o cesto foi furado por ela] */
alfa    = 40;       // angulo da espiral
a_w     = 14;       // inicio da espiral na peca antiga
r_ponta = 75.5;     // raio da ponta na peca antiga
lam_t   = 4;        // espessura
z_l0    = 24.5;     // base da lamina e da aba (mesma altura sobre o disco)
z_l1    = 52;       // topo da lamina
lab     = 3;        // reforco no topo, chanfro 45°
aba_t   = 4;
aba_a0  = 13;
aba_a1  = 38;
aba_z1  = 78;
furos   = [[22, 68], [33, 42], [33, 68]]; // [angulo, z] dos 3 furos M3 JA FURADOS no cesto PP

/* [Inversao — giro e posicao medidos no rascunho lamina_invert.scad] */
inv_ang = 77.133;
inv_pos = [107.794, -85.480, 0];
folga_c = 1.0;      // folga da parte nova para a contra_chapa_sup
folga_b = 0.5;      // folga por lado para a bola da cavidade
costas  = 3.5;      // engrossa a face interna p/ compensar o alivio da face externa
r_cup   = 68.6;     // raio livre da cupula (r = 67)

/* [Rampa contra o travamento da bola de cima (v3.2)] */
rampa_z0    = 42;     // 2 mm acima da bola da cavidade (topo em z = 40); a bola de cima tem o centro em z = 43
rampa_ang   = 40;     // angulo da rampa com o giro (mesmo da lamina)
rampa_r     = 68.7;   // onde a rampa encontra a ponta da lamina
rampa_a     = -16;
rampa_folga = 0.6;    // folga para a parede do cesto
z_topo      = aba_z1; // tudo termina no mesmo plano: e a base de impressao

function lp(r, a) = [r*cos(a), r*sin(a)];
function r_esp(a) = (R_cesto - 1) * exp(-(a - a_w) * PI/180 * tan(alfa));
a_fim = a_w + ln((R_cesto - 1) / r_ponta) / tan(alfa) * 180/PI;

// Fatia vertical da lamina antiga na posicao angular a
// (costas = quanto a face que fica virada p/ o centro do cesto engrossa)
module fatia(a, costas = 0) {
    translate(concat(lp(r_esp(a), a), [z_l0])) {
        if (costas > 0) hull() for (k = [0, costas])
            translate(k * (sin(alfa)*[-sin(a), cos(a)] + cos(alfa)*[cos(a), sin(a)]))
                cylinder(d = lam_t, h = z_l1 - z_l0, $fn = 16);
        cylinder(d = lam_t, h = z_l1 - z_l0 - lab, $fn = 16);
        translate([0, 0, z_l1 - z_l0 - lab]) hull() {
            cylinder(d = lam_t, h = z_topo - z_l1 + lab, $fn = 16);
            translate(lab * (sin(alfa)*[-sin(a), cos(a)] + cos(alfa)*[cos(a), sin(a)]))
                translate([0, 0, lab - 0.01]) cylinder(d = lam_t, h = z_topo - z_l1, $fn = 16);
        }
    }
}

module inverte() { translate(inv_pos) rotate(inv_ang) children(); }

// Aba da peca impressa, sem mudanca
module aba_antiga() {
    r_z0 = r_cesto_z(z_l0);
    r_z1 = r_cesto_z(aba_z1);
    difference() {
        intersection() {
            rotate(aba_a0) rotate_extrude(angle = aba_a1 - aba_a0, $fn = 120)
                polygon([[r_z0 - aba_t, z_l0], [r_z0, z_l0], [r_z1, aba_z1], [r_z1 - aba_t, aba_z1]]);
            cesto_int_cone(dr = 0, z0 = z_l0 - 1, z1 = aba_z1 + 1, fn = 180);
        }
        furos_m3();
    }
}

module furos_m3() {
    for (f = furos)
        translate(concat(lp(r_cesto_z(f[1]) - 8, f[0]), [f[1]])) rotate([0, 90, f[0]])
            cylinder(d = 3.4, h = 14, $fn = 16);
}

// Coluna encostada na aba, para a emenda
module coluna_aba(a, z0, z1) {
    translate(concat(lp(r_cesto_z(z0) - aba_t/2 - 0.3, a), [z0])) cylinder(d = 3, h = z1 - z0, $fn = 20);
}

// Engrossa a ligacao por dentro, atras do alivio da contra_chapa_sup
module reforco(z0, z1) {
    translate(concat(lp(r_cesto_z(z_l1) - 9, aba_a0 + 4.5), [z0])) cylinder(d = 3, h = z1 - z0, $fn = 20);
}

// Rampa: espiral que comeca na parede, antes da ponta, e leva a bola de cima ate a ponta da lamina
rampa_da = ln(R_cesto / rampa_r) / tan(rampa_ang) * 180/PI;
module rampa_2d() {
    n = 16;
    offset(r = 1) offset(delta = -1) polygon(concat(
        [for (i = [0 : n]) let(f = i / n) lp(rampa_r * pow((R_cesto + 1) / rampa_r, f), rampa_a - rampa_da * f)],
        [for (i = [0 : n]) let(a = rampa_a - rampa_da + (rampa_da + rampa_a + 14.6) * i / n) lp(R_cesto + 1, a)],
        [[104, -28.5], [85, -17], [77, -12]]));
}
module rampa() {
    intersection() {
        translate([0, 0, rampa_z0]) linear_extrude(z_topo - rampa_z0) rampa_2d();
        cesto_int_cone(dr = -rampa_folga, z0 = rampa_z0 - 1, z1 = z_topo + 1, fn = 180);
    }
}

// Tudo que e novo: lamina girada, emenda e mao-francesa, com os alivios
module parte_nova() {
    n   = 12;
    a_g = a_w + (a_fim - a_w) * 0.35;
    difference() {
        intersection() {
            union() {
                inverte() for (i = [0 : n - 1]) hull() {
                    fatia(a_w + (a_fim - a_w) * i / n, costas * min(1, i / 3));
                    fatia(a_w + (a_fim - a_w) * (i + 1) / n, costas * min(1, (i + 1) / 3));
                }
                rampa();
                // Emenda macica da raiz na aba, em toda a altura da lamina
                hull() {
                    inverte() fatia(a_w);
                    inverte() fatia(a_w + 2.5);
                    coluna_aba(aba_a0 + 1.6, z_l0, z_l1);
                    coluna_aba(aba_a0 + 5.5, z_l0, z_l1);
                    reforco(z_l0, z_l1);
                }
                // Mao-francesa antiga girada, ligada na aba acima da lamina
                hull() {
                    inverte() translate(concat(lp(r_cesto_z(z_l1) - aba_t/2, a_w + 1), [z_l1 - 1]))
                        cylinder(d = 3, h = aba_z1 - z_l1 + 1, $fn = 12);
                    inverte() translate(concat(lp(r_esp(a_g), a_g), [z_l1 - 1])) cylinder(d = 3, h = 1, $fn = 12);
                    coluna_aba(aba_a0 + 3.5, z_l1 - 1, aba_z1);
                    coluna_aba(aba_a0 + 5.5, z_l1 - 1, aba_z1);
                    reforco(z_l1 - 1, aba_z1);
                }
            }
            cesto_int_cone(dr = 0, z0 = z_l0 - 1, z1 = aba_z1 + 1, fn = 180);
        }
        furos_m3();
        ref_contra_chapa_sup_env(folga_c);
        for (dz = [6.1, 14]) translate([0, 0, dz]) ref_contra_chapa_sup_env(folga_c);   // abre o alivio ate o topo
        bola_entrando(bola_d + 2 * folga_b);
        cylinder(r = r_cup, h = 100, $fn = 120);
    }
}

module lamina() {
    color("MediumSeaGreen") union() { aba_antiga(); parte_nova(); }
}

// Caminho do centro da bola da cavidade: encostada na parede e depois saindo pelo furo Ø 50 sem apertar
// na borda dele (y = -24,5). A lamina so pode empurrar a bola p/ fora a partir desta linha.
caminho = [[84.0, -43.1], [89.5, -30.0], [91.8, -22.0], [92.4, -18.0], [94.2, -14.0], [97.4, -10.0], [101.4, -7.0], [106.0, -4.5]];
module bola_entrando(d = bola_d) {
    for (i = [0 : len(caminho) - 2]) hull() for (c = [caminho[i], caminho[i + 1]])
        translate([c[0], c[1], bola_d/2]) sphere(d = d / cos(180/24), $fn = 24);   // poligono por fora da bola
}

// De cabeca para baixo: aba, lamina e rampa terminam no mesmo plano z = 78, que vai na mesa
module lamina_imp() { rotate([180, 0, 0]) translate([-89, 0, -z_topo]) lamina(); }

module parede_com_furo() {
    color("Gainsboro", 0.40) difference() {
        cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 95, fn = 180);
        cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 96, fn = 180);
        translate([R_cesto - 5, 0, furo_z]) rotate([0, 90, 0]) cylinder(d = furo_d, h = 14, $fn = 64);
    }
}

// Envelope real da contra_chapa_sup de 09_item4_interface.scad no referencial de 12_lamina_v1 (furo em +X):
//   - Casca: y = -25..+25 mm, z = furo_z + 31 .. furo_z + 46 = 56..71 mm, r = r_cesto_z(z)-10 .. r_cesto_z(z)+1
//   - 2 ressaltos M5 reais: Ø 14,0 mm em y = +-20, z = furo_z + 38 = 63 mm (estendem ate y = +-27,0 mm!)
module ref_contra_chapa_sup_env(e = 0) {   // e = folga extra em volta
    union() {
        intersection() {
            translate([0, -25 - e, furo_z + 31 - e]) cube([130, 50 + 2*e, 15 + 2*e]);
            difference() {
                cesto_int_cone(dr = 1.0, z0 = furo_z + 30 - e, z1 = furo_z + 47 + e, fn = 180);
                cesto_int_cone(dr = -10.0 - e, z0 = furo_z + 29 - e, z1 = furo_z + 48 + e, fn = 180);
            }
        }
        intersection() {
            cesto_int_cone(dr = 1.0, z0 = furo_z + 30 - e, z1 = furo_z + 47 + e, fn = 180);
            for (sy = [-1, 1])
                translate([r_cesto_z(furo_z + 38) - 10.0 - e, sy * 20.0, furo_z + 38])
                    rotate([0, 90, 0])
                        cylinder(d = 14.0 + 2*e, h = 14.0 + e, $fn = 32);
        }
    }
}

// Bola da cavidade entrando por fora da ponta e ja no furo de saida
module bolas_cavidade() {
    color("Orange") rotate(-24) translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
    color("Gold") translate([R_cesto + 17, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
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
    bolas_cavidade();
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

// Teste CGAL 2: parte nova vs contra_chapa_sup + ressaltos M5 (DEVE SAIR VAZIO!). A aba fica fora: e igual a da peca ja montada.
module t_lamina_contra() {
    intersection() { parte_nova(); ref_contra_chapa_sup_env(); }
}

// Teste CGAL 3: bola da cavidade Ø 40 no caminho ate o furo de saida (DEVE SAIR VAZIO!)
module t_lamina_entrada() {
    intersection() { lamina(); bola_entrando(); }
}

// Teste CGAL 6: aba da peca impressa que falte na v3.2 (DEVE SAIR VAZIO!)
module t_aba_antiga() {
    difference() { aba_antiga(); lamina(); }
}

// Teste CGAL 7: a rampa fecha a entrada da bola de cima (DEVE SAIR VAZIO!)
// O miolo da bola que travava (centro x = 89, y = -31, medido na simulacao) tem de estar todo dentro da rampa.
module t_rampa_vao() {
    difference() {
        translate([89, -31, 44]) cylinder(d = 10, h = 30, $fn = 48);
        lamina();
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
    bolas_cavidade();
}

if (peca == "lamina")                       cena();
else if (peca == "lamina_imp")              lamina_imp();
else if (peca == "peca")                    lamina_imp();
else if (peca == "topo")                    vista_topo();
else if (peca == "t_lamina_parede")         t_lamina_parede();
else if (peca == "t_lamina_entrada")        t_lamina_entrada();
else if (peca == "t_aba_antiga")            t_aba_antiga();
else if (peca == "t_rampa_vao")             t_rampa_vao();
else if (peca == "t_lamina_contra")         t_lamina_contra();
else if (peca == "t_lamina_furos")          t_lamina_furos();
else if (peca == "t_lamina_disco")          t_lamina_disco();
