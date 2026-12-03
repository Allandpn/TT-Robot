// =====================================================================
// Robo de tenis de mesa - CAPA FRONTAL v2 + DISCO LED + SUPORTE ESCs
// Versao 1.0 — 02/12/2026
// Consolidacao imprimivel na Bambu Lab A1 (peca inteira < 240 mm):
//   - capa_frontal_inteira(): triangulo de pontas arredondadas (R 48)
//     imprimivel numa peca so, com 3 orelhas internas (insertos M3)
//     para fixar o disco frontal por tras sem parafusos aparentes.
//   - disco_led(): disco Ø 84 com bocal curto conico (Ø 46 -> 50),
//     berco traseiro para o anel WS2812B 24 LEDs (Ø 72/54 mm, ~6,5 mm
//     atras do difusor), canal de 3 fios e clipe p/ capacitor 1000 uF
//     (no vao livre de 270° entre as duas rodas inferiores).
//   - difusor_led(): anel separado em PETG branco/natural translucido
//     (1,6 mm) de encaixe frontal.
//   - corpo_v4(): corpo_v3 (flange Ø 71) + berços p/ 3 ESCs LittleBee
//     30A-S na traseira (30°, 150°, 245° — livrando o furo Ø 11 em 270°)
//     + blindagem optica em volta do sensor IR 5 mm.
// Unidades: mm. Coordenadas da cabeca (z = 0 plano das rodas, +z saida).
// peca: "montagem" | "explodido" | "capa_imp" | "disco_imp" | "difusor_imp"
//       | "corpo_v4_imp" | "t_colisao_disco" | "t_colisao_escs"
// =====================================================================

include <91_camara_v1.scad>

peca = "montagem";
L = 125;

/* [Anel de LED WS2812B 24 LEDs (conferir em medicoes-reais.md)] */
anel_de     = 72.4;     // diametro externo (+0,4 folga impressao)
anel_di     = 53.6;     // diametro interno (-0,4 folga impressao)
anel_esp    = 3.6;      // espessura PCB + LEDs SMD
difusor_t   = 1.6;      // espessura do anel difusor PETG translucido
difusor_fol = 0.25;     // folga radial do encaixe do difusor
recuo_led   = 6.5;      // distancia LED -> frente do difusor (luz continua sem pontos)

/* [Bocal curto de saida] */
bocal_di    = 46.0;     // abertura interna (bola = 40 mm -> 3 mm folga radial)
bocal_de    = 52.0;     // diametro externo do aro
bocal_h     = 6.5;      // projecao suave a frente do disco

/* [Capacitor 1000 uF / 25 V (atras do disco, em 270° entre as rodas de baixo)] */
cap_d       = 10.6;     // diametro + folga (conferir)
cap_l       = 17.5;

/* [3x ESC LittleBee 30A-S na traseira do corpo (DEC-037)] */
esc_l       = 36.0;
esc_w       = 18.0;
esc_h       = 6.0;
esc_r       = 57.0;
esc_angs    = [30, 150, 245];   // 245° livra o furo Ø 11 do feixe de cabos em 270°

/* [Fixacao do disco na capa (3 orelhas internas nos vaos livres)] */
disco_fix_angs = [30, 150, 270];
disco_fix_r    = 46.5;

// ---------------- 1. CAPA FRONTAL INTEIRA (Bambu Lab A1) ----------------
module capa_frontal_inteira() {
    difference() {
        union() {
            capa_inteira();
            // 3 orelhas internas atras do furo Ø 84 com inserto M3 (sobrepoe 0,6 mm na parede para fusao solida)
            for (a = disco_fix_angs) rotate([0, 0, a])
                translate([disco_fix_r, 0, capa_z1 - capa_parede - 7.0])
                    cylinder(d=9.5, h=7.6, $fn=24);
        }
        // Furos para insertos M3 nas 3 orelhas (entram por tras)
        for (a = disco_fix_angs) rotate([0, 0, a])
            translate([disco_fix_r, 0, capa_z1 - capa_parede - 7.2])
                cylinder(d=inserto_d, h=6.2, $fn=16);
        // Garante que o furo Ø 84 esteja limpo
        translate([0, 0, capa_z1 - 12]) cylinder(d=disco_d, h=20, $fn=120);
    }
}

// ---------------- 2. DISCO FRONTAL + BERCO LED + BOCAL + CLIPE CAPACITOR ----------------
module disco_led() {
    z_frente = capa_z1 + 1.5;                   // face frontal do disco (1,5 mm de relevo estetico)
    z_berco  = z_frente - difusor_t - recuo_led;// ~36,9 mm (fundo onde o anel WS2812B apoia; rodas acabam em 32,0!)
    z_tras   = z_berco - 1.8;                   // parede traseira do berco (~35,1 mm -> >3 mm livre das rodas!)

    difference() {
        union() {
            // Corpo principal do disco que encaixa no furo Ø 84 da capa
            translate([0, 0, z_tras]) cylinder(d=disco_d - 0.5, h=z_frente - z_tras, $fn=120);
            // Aba traseira de apoio (Ø 92) + 3 abinhas nos furos M3 (r = 46,5)
            translate([0, 0, capa_z1 - capa_parede - 2.2]) cylinder(d=disco_d + 7, h=2.2, $fn=120);
            for (a = disco_fix_angs) rotate([0, 0, a])
                hull() {
                    translate([disco_d/2 - 2, 0, capa_z1 - capa_parede - 2.2]) cylinder(d=9, h=2.2, $fn=20);
                    translate([disco_fix_r,   0, capa_z1 - capa_parede - 2.2]) cylinder(d=9, h=2.2, $fn=20);
                }
            // Bocal curto de saida (aro levemente conico, sem tocar na bola)
            translate([0, 0, z_frente - 0.01]) cylinder(d=bocal_de, h=bocal_h, $fn=120);
            // Clipe traseiro fundido na face z_tras para o capacitor 1000 uF (em 270°, entre as 2 rodas inferiores)
            rotate([0, 0, 270]) translate([35, 0, z_tras - 5.2]) difference() {
                cube([13, cap_d + 4, 11.4], center=true);
                rotate([0, 90, 0]) cylinder(d=cap_d, h=15, center=true, $fn=24);
                translate([0, 0, -4.5]) cube([15, cap_d - 2.2, 5.5], center=true);  // abertura snap-in
            }
        }
        // Furo central de saida da bola (Ø 46 + leve alargamento conico na ponta)
        translate([0, 0, z_tras - 2]) cylinder(d=bocal_di, h=z_frente - z_tras + bocal_h + 4, $fn=120);
        translate([0, 0, z_frente + bocal_h - 3.5]) cylinder(d1=bocal_di, d2=bocal_di + 4.0, h=3.6, $fn=120);

        // Cavidade frontal do difusor (degrau de 1,6 mm + recuo optico de 6,5 mm para o anel LED)
        translate([0, 0, z_frente - difusor_t]) difference() {
            cylinder(d=anel_de + 1.6, h=difusor_t + 1, $fn=120);
            cylinder(d=anel_di - 1.0, h=difusor_t + 2, center=true, $fn=120);
        }
        translate([0, 0, z_berco]) difference() {
            cylinder(d=anel_de, h=z_frente - z_berco + 1, $fn=120);
            cylinder(d=anel_di, h=2*(z_frente - z_berco) + 2, center=true, $fn=120);
        }

        // Canal de saida dos 3 fios do anel de LED (em 250°, ao lado do clipe do capacitor em 270°)
        rotate([0, 0, 250]) translate([31, -4, z_tras - 2]) cube([8, 8, 6]);

        // 3 furos passantes M3 nas abinhas traseiras
        for (a = disco_fix_angs) rotate([0, 0, a])
            translate([disco_fix_r, 0, capa_z1 - capa_parede - 4]) cylinder(d=3.4, h=6, $fn=16);
    }
}

// ---------------- 3. DIFUSOR DO ANEL DE LED (PETG branco/natural translucido) ----------------
module difusor_led() {
    z_frente = capa_z1 + 1.5;
    translate([0, 0, z_frente - difusor_t])
        difference() {
            cylinder(d=anel_de + 1.6 - 2*difusor_fol, h=difusor_t, $fn=120);
            translate([0, 0, -0.5]) cylinder(d=anel_di - 1.0 + 2*difusor_fol, h=difusor_t + 1, $fn=120);
        }
}

// ---------------- 4. CORPO v4 (corpo_v3 + bercos 3x ESC + blindagem optica IR) ----------------
module bercos_escs() {
    for (a = esc_angs) rotate([0, 0, a]) translate([esc_r, 0, z_base]) {
        // 2 trilhos laterais + passador p/ abracadeira nylon (enforca-gato) segurando o LittleBee 30A-S
        for (s = [-1, 1]) translate([s*(esc_w/2 + 1.5), 0, -esc_h/2]) cube([2.4, esc_l - 8, esc_h], center=true);
        // Alcas laterais para enforca-gato
        for (s = [-1, 1]) translate([s*(esc_w/2 + 3.2), 0, -2.5]) difference() {
            cube([3.5, 8, 5], center=true);
            cube([5, 4.5, 2.2], center=true);
        }
    }
}
module blindagem_ir() {
    // Casulo externo de 6 mm nos 2 lados do tubo guia (em ir_ang e ir_ang + 180)
    // protege o receptor IR 5 mm contra luz ambiente e luz do anel de LED
    for (s = [0, 180]) rotate([0, 0, ir_ang + s]) translate([tubo_de/2 - 0.5, 0, ir_z]) rotate([0, 90, 0])
        difference() {
            cylinder(d=ir_d + 4.0, h=7.0, $fn=24);
            translate([0, 0, -1]) cylinder(d=ir_d, h=9.0, $fn=24);
        }
}
module corpo_v4() {
    corpo_v3();
    bercos_escs();
    blindagem_ir();
}

// ---------------- Vistas e pecas de impressao ----------------
if (peca == "montagem") {
    color("Gainsboro") corpo_v4();
    em_cada_roda() modulo_roda();
    color("SlateGray", 0.5) render() capa_frontal_inteira();
    color("#1c1f24") render() disco_led();
    color("#35e0ff", 0.85) difusor_led();
}
if (peca == "explodido") {
    color("Gainsboro") corpo_v4();
    em_cada_roda() modulo_roda();
    color("SlateGray") translate([0, 0, 35]) render() capa_frontal_inteira();
    color("#1c1f24")   translate([0, 0, 68]) render() disco_led();
    color("#35e0ff")   translate([0, 0, 92]) difusor_led();
}

// Orientacao pronta para fatiar no Bambu Studio (sem suporte):
if (peca == "capa_imp")     translate([0, 0, capa_z1]) rotate([180, 0, 0]) capa_frontal_inteira();  // frente plana na mesa
if (peca == "disco_imp")    translate([0, 0, -(capa_z1 - capa_parede - 2.2)]) disco_led();         // aba traseira na mesa
if (peca == "difusor_imp")  translate([0, 0, -(capa_z1 + 1.5 - difusor_t)]) difusor_led();         // plano na mesa
if (peca == "corpo_v4_imp") translate([0, 0, -z_base]) corpo_v4();                                 // base na mesa (escs p/ baixo -> nota: imprimir bercos ou usar suporte leve)

// Testes de colisao (VAZIO = ok)
if (peca == "t_colisao_disco") for (dx = [-curso, curso]) intersection() {
    union() { disco_led(); difusor_led(); }
    union() { corpo_v3(); em_cada_roda() { roda(dx); motor(0, dx); translate([R+dx, y_placa, 0]) placa(); } }
}
if (peca == "t_colisao_escs") for (dx = [-curso, curso]) intersection() {
    bercos_escs();
    union() { em_cada_roda() { roda(dx); motor(0, dx); } translate([0, 0, z_base - 10]) cylinder(r=flange_r + 1, h=15); }
}
