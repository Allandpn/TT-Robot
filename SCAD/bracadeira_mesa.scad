// =====================================================================
// Robo de tenis de mesa - BRACADEIRA DUPLA DA MESA (Modo Chao)
// Versao 1.0 — 02/12/2026
// Modelo inspirado no TT-Robot by CBTM (docs/imagens/referencias/):
//   - Peca de CIMA (fixa no cano PVC DN 50): colar bipartido com
//     aperto M3 + aba larga que apoia SOBRE o tampo da mesa (feltro).
//   - Peca de BAIXO (deslizavel no cano): abraça o cano + sobe pelos
//     2 manipulos M6 x 110 mm (ja comprados), apertando POR BAIXO da
//     saia da mesa (Klopf 1084: saia 42 mm alt x 30 mm esp; tampo 18 mm).
//   - Porcas: buchas americanas M6 (ja disponiveis) ou porcas M6 na
//     peca de cima; furos passantes na peca de baixo.
//   - Curso util: atende bordas de 15 a 75 mm de espessura total.
// Unidades: mm.
// peca: "montagem" | "cima" | "baixo" | "explodido"
// =====================================================================

peca = "montagem";

/* [Cano PVC DN 50 (conferir em medicoes-reais.md)] */
cano_de      = 50.2;    // diametro externo do PVC DN 50 (+ folga ajuste)
folga_desl   = 0.6;     // folga extra na peca deslizavel de baixo

/* [Mesa Klopf 1084 (medido 19/11/2026)] */
tampo_esp    = 18;      // tampo MDF 18 mm
saia_h       = 42;      // altura da saia na cabeceira (42 mm; conferir se soma ou inclui tampo)
saia_esp     = 30;      // profundidade da saia
feltro_t     = 2.0;     // espessura da fita de feltro adesiva

/* [Manipulos M6 x 110 mm e buchas americanas M6] */
m6_pass      = 6.6;     // furo passante M6 na peca de baixo
bucha_m6_d   = 8.6;     // furo piloto p/ bucha americana M6 (ajustar no cupom!)
m6_x_off     = 36;      // meia-distancia lateral entre os 2 manipulos (72 mm entre centros)
m6_y_off     = 18;      // recuo dos manipulos para tras do eixo do cano (ou ao lado do cano)

/* [Dimensoes da bracadeira] */
parede       = 7.0;     // espessura do anel em volta do cano
colar_h      = 24;      // altura de cada colar (rigidez contra momento fletor da cabeca)
aba_comp     = 52;      // quanto a aba entra sobre o tampo/saia da mesa (a partir da parede do cano)
aba_larg     = 90;      // largura da aba (cobre os 2 manipulos em +-36 mm)
aba_t        = 12;      // espessura da aba superior (suporta aperto M6 e peso da cabeca)
aba_b_t      = 12;      // espessura da aba inferior
fenda_w      = 3.0;     // rasgo de aperto na peca de cima (parafuso M3/M4)
ins_m3_d     = 4.0;

$fn = 72;

r_ext = cano_de/2 + parede;
y_cano = -(cano_de/2 + 4);   // eixo do cano: 4 mm de folga atras da borda da mesa (y = 0 = borda da mesa)

// Posicoes dos 2 manipulos M6 x 110: ao lado do cano, logo atras da borda da mesa
// Assim a haste M6 nao atravessa a mesa, passa rente por fora da borda (y = -8)!
pos_m6 = [[-m6_x_off, -10], [m6_x_off, -10]];

// ---------------- PECA DE CIMA (fixa no cano + apoia sobre o tampo) ----------------
module bracadeira_cima() {
    difference() {
        union() {
            // Colar no cano
            translate([0, y_cano, 0]) cylinder(r=r_ext, h=colar_h);
            // Orelha de aperto atras do cano (para travar a altura no PVC)
            translate([-11, y_cano - r_ext - 12, 0]) cube([22, 16, colar_h]);
            // Aba larga que apoia SOBRE a mesa (z = 0..aba_t) + orelhas dos manipulos
            hull() {
                translate([0, y_cano, 0]) cylinder(r=r_ext, h=aba_t);
                translate([-aba_larg/2, -18, 0]) cube([aba_larg, aba_comp + 18, aba_t]);
            }
            // Nervuras laterais ligando o colar a aba superior (fora dos furos M6 em +-36)
            for (s = [-1, 1]) hull() {
                translate([s*(r_ext - 8) - 2, y_cano + 6, aba_t]) cube([4, 12, colar_h - aba_t]);
                translate([s*22 - 3, 12, aba_t]) cube([6, 26, 2]);
            }
        }
        // Furo do cano PVC DN 50
        translate([0, y_cano, -1]) cylinder(d=cano_de, h=colar_h + 2);
        // Rasgo de aperto na traseira do colar
        translate([-fenda_w/2, y_cano - r_ext - 15, -1]) cube([fenda_w, r_ext + 15, colar_h + 2]);
        // 2 furos M3 transversais na orelha de aperto (1 lado passante, outro inserto M3)
        for (z = [6, colar_h - 6]) {
            translate([-15, y_cano - r_ext - 6, z]) rotate([0, 90, 0]) cylinder(d=3.4, h=15);
            translate([0,   y_cano - r_ext - 6, z]) rotate([0, 90, 0]) cylinder(d=ins_m3_d, h=15);
        }
        // Furos para buchas americanas M6 (ou porca M6 embutida) nos 2 pontos de aperto
        for (p = pos_m6) {
            translate([p[0], p[1], -1]) cylinder(d=bucha_m6_d, h=aba_t + 2);
        }
        // Rebaixo de 1 mm sob a aba na zona da mesa (alojamento opcional da fita de feltro)
        translate([-aba_larg/2 + 4, 2, -0.01]) cube([aba_larg - 8, aba_comp - 4, 1.0]);
    }
}

// ---------------- PECA DE BAIXO (deslizavel no cano + aperta por baixo da saia) ----------------
module bracadeira_baixo() {
    difference() {
        union() {
            // Colar deslizavel no cano (altura maior para nao travar/engripar ao apertar)
            translate([0, y_cano, -colar_h]) cylinder(r=r_ext, h=colar_h);
            // Aba inferior que empurra por baixo da saia da mesa
            hull() {
                translate([0, y_cano, -aba_b_t]) cylinder(r=r_ext, h=aba_b_t);
                translate([-aba_larg/2, -18, -aba_b_t]) cube([aba_larg, aba_comp + 18, aba_b_t]);
            }
            // Nervuras sob a aba (fora dos furos M6 em +-36)
            for (s = [-1, 1]) hull() {
                translate([s*(r_ext - 8) - 2, y_cano + 6, -colar_h]) cube([4, 12, colar_h - aba_b_t]);
                translate([s*22 - 3, 12, -aba_b_t - 2]) cube([6, 26, 2]);
            }
        }
        // Furo deslizavel do cano PVC DN 50
        translate([0, y_cano, -colar_h - 1]) cylinder(d=cano_de + folga_desl, h=colar_h + 2);
        // Furos passantes M6 para os 2 manipulos
        for (p = pos_m6) {
            translate([p[0], p[1], -colar_h - 1]) cylinder(d=m6_pass, h=colar_h + 2);
            // Assento plano para arruela M6 / base do manipulo embaixo
            translate([p[0], p[1], -colar_h - 1]) cylinder(d=14, h=colar_h - aba_b_t + 1);
        }
    }
}

// ---------------- Referencias visuais (mesa + cano + manipulos) ----------------
module ref_mesa() {
    color("#1e5b88", 0.45) translate([-120, 0, -tampo_esp]) cube([240, 120, tampo_esp]);
    color("#222", 0.5)     translate([-120, 0, -saia_h])    cube([240, saia_esp, saia_h - tampo_esp]);
}
module ref_cano() {
    color("WhiteSmoke", 0.7) translate([0, y_cano, -160]) difference() {
        cylinder(d=50, h=300);
        translate([0,0,-1]) cylinder(d=47.5, h=302);
    }
}
module ref_manipulos() {
    for (p = pos_m6) {
        color("Silver") translate([p[0], p[1], -saia_h - aba_b_t - 15]) cylinder(d=6, h=110);
        color("#111")   translate([p[0], p[1], -saia_h - aba_b_t - 32]) cylinder(d=28, h=18);
    }
}

if (peca == "montagem") {
    ref_mesa(); ref_cano(); ref_manipulos();
    color("SlateGray") translate([0, 0, feltro_t]) bracadeira_cima();
    color("DimGray")   translate([0, 0, -saia_h - feltro_t]) bracadeira_baixo();
}
if (peca == "explodido") {
    color("SlateGray") translate([0, 0, 25]) bracadeira_cima();
    color("DimGray")   translate([0, 0, -45]) bracadeira_baixo();
}
if (peca == "cima")  bracadeira_cima();
if (peca == "baixo") translate([0, 0, colar_h]) bracadeira_baixo();
