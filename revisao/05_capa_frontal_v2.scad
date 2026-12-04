// =====================================================================
// Robo de tenis de mesa - CAPA FRONTAL v2 + DISCO LED + SUPORTE ESCs
// Versao 2.0 — 03/12/2026
// Consolidacao imprimivel na Bambu Lab A1 (peca inteira < 240 mm):
//   - capa_frontal_inteira(): triangulo de pontas arredondadas (R 48)
//     liso na frente e laterais (ZERO parafusos aparentes), fixado por
//     6 parafusos M3 escareados entrando pelo fundo da base do corpo_v4
//     em 6 torres internas com rampa 45° (sem suporte). Possui 3 orelhas
//     internas (insertos M3 em 30°, 150°, 270°) para fixar o disco_led
//     por dentro do canal do LED e clipe do capacitor 1000 uF em 270°.
//   - disco_led(): disco com flange frontal Ø 84 (+5,0 mm de relevo),
//     bocal curto e conico (Ø 47,6 -> 50,0 mm, folga radial >= 5 mm p/
//     bola Ø 40), canal fundo de 12,2 mm (dupla-face 2,5-3 mm + anel
//     WS2812B 3,6 mm + vao optico ~5,6 mm), 3 furos M3 escareados
//     ocultos no piso do canal e 6 micro-ressaltos de encaixe p/ difusor.
//     Traseira plana (z = 34,0 -> 2 mm livre das rodas) imprime sem suporte.
//   - difusor_led(): anel separado em PETG branco/natural translucido
//     (1,6 mm) de encaixe frontal com folga justa (0,15 mm) + micro-travas
//     (compativel com gotas de silicone/cola leve).
//   - corpo_v4(): corpo_v3 (flange Ø 71) + 6 furos M3 escareados pelo
//     fundo p/ fixar a capa + bercos p/ 3 ESCs LittleBee 30A-S na
//     traseira (30°, 150°, 245°) + blindagem optica no sensor IR 5 mm.
//   - tampa_tras_escs(): cone turbina traseiro (15 mm, Hibrido B / DEC-042)
//     que cobre e ventila os 3 ESCs LittleBee 30A-S, fixado pelos mesmos
//     3 parafusos M3 x 14-16 de corpo_v4 (60°, 180°, 300° — zero suporte).
// Unidades: mm. Coordenadas da cabeca (z = 0 plano das rodas, +z saida).
// peca: "montagem" | "explodido" | "corte_capa" | "capa_imp" | "disco_imp"
//       | "difusor_imp" | "tampa_tras_imp" | "corpo_v4_imp"
//       | "t_colisao_capa" | "t_colisao_disco" | "t_colisao_escs"
//       | "t_colisao_tampa_tras"
// =====================================================================

include <91_camara_v1.scad>

peca = "montagem";
L = 125;

/* [Anel de LED WS2812B 24 LEDs (conferir em medicoes-reais.md)] */
anel_de     = 72.4;     // diametro externo (+0,4 folga impressao)
anel_di     = 53.6;     // diametro interno (-0,4 folga impressao)
anel_esp    = 3.6;      // espessura PCB + LEDs SMD
fita_esp    = 3.0;      // folga reservada p/ fita dupla-face espuma (2,5-3,0 mm)
difusor_t   = 1.6;      // espessura do anel difusor PETG translucido
difusor_fol = 0.15;     // folga radial justa p/ encaixe com ressaltos (+ cola leve opcional)
difusor_trava_n = 6;    // quantidade de micro-ressaltos de retencao no rebaixo do difusor

/* [Disco LED e Bocal curto conico de saida] */
disco_relevo   = 5.0;   // projecao frontal do disco a frente da capa (z_frente = 50,0)
disco_z_tras   = 34.0;  // face traseira plana do disco (rodas acabam em z = 32,0 -> 2,0 mm livres)
disco_piso_t   = 2.2;   // espessura do piso sob o canal LED (cabe M3 escareado rente)
disco_corpo_d  = 78.0;  // corpo cilindrico do disco que entra no furo da capa
capa_furo_d    = 78.6;  // furo central na capa (flange Ø 84 do disco cobre a emenda)
bocal_di_tras  = 47.6;  // entrada do bocal (bola = 40 mm -> 3,8 mm folga radial)
bocal_di_frente= 50.0;  // saida conica do bocal (5,0 mm folga radial -> ~7° de margem angular)
bocal_de       = 52.6;  // diametro externo do aro da boca (alinhado ao rebaixo interno do difusor)
bocal_h        = 1.5;   // ressalto curto de acabamento a frente do disco (saida em z = 51,5)

/* [Capacitor 1000 uF / 25 V (preso na face interna frontal da capa, em 270°)] */
cap_d       = 10.6;     // diametro + folga (conferir)
cap_l       = 17.5;
cap_r       = 56.5;     // raio no vao livre de 270° (orientado tangencial, livra a orelha de 270°)

/* [3x ESC LittleBee 30A-S na traseira do corpo (DEC-037 / DEC-044)] */
esc_l       = 36.0;
esc_w       = 18.0;
esc_h       = 6.0;
esc_r       = 60.5;             // afasta alca interna do furo Ø 7 do cabo LED
esc_angs    = [30 + ang_sim, 150 + ang_sim, 245 + ang_sim];   // [5,3°, 125,3°, 220,3°] -> livra furo 270°, M3 e tampa_rente!

/* [Fixacao do disco LED por dentro do canal (3 orelhas internas na capa)] */
disco_fix_angs = [30, 150, 270];
disco_fix_r    = (anel_de/2 + anel_di/2) / 2;   // 31,5 mm (centro do canal do LED)
orelha_h       = 7.0;                           // altura da orelha p/ inserto M3 (5,7 mm)
orelha_folga_z = 0.2;                           // folga p/ garantir assentamento do flange frontal

/* [Fixacao da capa pelo fundo da base (6 parafusos M3 escareados ocultos — acompanham ang_sim DEC-044)] */
// [angulo, raio] — 3 nos lados planos (35,3°/155,3°/275,3° -> tambem prendem tampa_tras_escs!) + 3 nos cantos (77,3°/197,3°/317,3°)
capa_fix_angs_int = [60 + ang_sim, 180 + ang_sim, 300 + ang_sim];
capa_fix_pts = [
    for (a = capa_fix_angs_int) [a, 73.0],
    for (a = [102, 222, 342])   [a + ang_sim, 99.4]
];
torre_tras_d = 10.0;    // diametro das 6 torres internas na traseira da capa
torre_tras_h = 10.0;    // altura reta da torre acima de z_base_topo (-36 -> -26)

/* [Padrao global de passagem de cabos — calha meia-cana + orificios colineares (padrao 08 / DEC-040)] */
abr_w       = 5.2;      // largura do orificio da abracadeira nylon (2,5-3,6 mm)
abr_h       = 2.6;      // espessura do orificio da abracadeira (ponte curta, zero suporte)
abr_par     = 2.4;      // parede estrutural externa nas bochechas (>= 2,4 mm DEC-040)

// Calha meia-cana padrao (base no plano z=0, aberta para +z, eixo do cabo ao longo de X)
// A abracadeira entra reta em Y por uma bochecha, passa atras do cabo e fecha pela frente (+z)!
module calha_meia_cana(d_cabo=11.0, comp=10.0, proj=6.0, meia_par=3.0) {
    larg = d_cabo + 2*meia_par;
    difference() {
        translate([-comp/2, -larg/2, 0])
            cube([comp, larg, proj]);
        // Calha semicircular aberta para +z (eixo do cabo em X)
        translate([-comp/2 - 1, 0, proj - 0.5])
            rotate([0, 90, 0]) cylinder(d=d_cabo, h=comp + 2, $fn=36);
        translate([-comp/2 - 1, -d_cabo/2, proj - 0.5])
            cube([comp + 2, d_cabo, d_cabo]);
        // 2 orificios colineares em Y atravessando as duas bochechas e cruzando o fundo da meia-cana
        translate([-abr_w/2, -larg/2 - 1, proj - abr_par - abr_h])
            cube([abr_w, larg + 2, abr_h]);
    }
}

// ---------------- 1. CAPA FRONTAL INTEIRA LISA (FIXADA PELO FUNDO) ----------------
module capa_frontal_inteira() {
    z_orelha_topo = disco_z_tras - orelha_folga_z;  // 33,8 mm
    z_orelha_base = z_orelha_topo - orelha_h;       // 26,8 mm
    z_capa_int    = capa_z1 - capa_parede;          // 42,6 mm

    difference() {
        union() {
            // Casca externa triangular arredondada 100% lisa (sem furos na frente)
            difference() {
                capa_solida(capa_parede);
                capa_solida(0);
            }

            // 6 torres traseiras internas com rampa 45° para impressao sem suporte (face frontal na mesa)
            intersection() {
                // Contorno exato da parede vertical da capa (abaixo do raio frontal R10): fusao solida sem vazar fora
                translate([0, 0, z_base - 2])
                    linear_extrude(40) triangulo(capa_folga + capa_parede - 0.6);
                union() {
                    for (pt = capa_fix_pts) rotate([0, 0, pt[0]]) {
                        // Corpo da torre apoiado em z_base_topo + 0,05 (-35,95) + ponte ate a parede da capa
                        hull() {
                            translate([pt[1],      0, z_base_topo + 0.05]) cylinder(d=torre_tras_d, h=torre_tras_h, $fn=24);
                            translate([pt[1] + 12, 0, z_base_topo + 0.05]) cylinder(d=torre_tras_d, h=torre_tras_h, $fn=24);
                        }
                        // Rampa 45° crescendo da parede da capa (na impressao invertida, cresce de -15 -> -26)
                        hull() {
                            translate([pt[1],      0, z_base_topo + torre_tras_h - 0.05]) cylinder(d=torre_tras_d, h=0.2, $fn=24);
                            translate([pt[1] + 12, 0, z_base_topo + torre_tras_h - 0.05]) cylinder(d=torre_tras_d, h=11.5, $fn=24);
                        }
                    }
                }
            }

            // 3 orelhas internas atras do furo central (em 30°, 150°, 270°) para prender o disco_led por dentro do canal
            for (a = disco_fix_angs) rotate([0, 0, a]) {
                // Coluna vertical ancorada na face interna frontal (fora do furo Ø 78,6)
                translate([capa_furo_d/2 + 2.8, 0, z_orelha_base])
                    cylinder(d=10.0, h=z_capa_int - z_orelha_base + 0.6, $fn=24);
                // Lingua interna onde entra o inserto M3 em r = 31,5 mm
                hull() {
                    translate([disco_fix_r,         0, z_orelha_base]) cylinder(d=10.0, h=orelha_h, $fn=24);
                    translate([capa_furo_d/2 + 2.8, 0, z_orelha_base]) cylinder(d=10.0, h=orelha_h, $fn=24);
                }
            }

            // Clipe do capacitor 1000 uF fundido na face interna frontal (em 270° tangencial, imprime reto sem suporte)
            rotate([0, 0, 270]) translate([cap_r, 0, z_capa_int - 5.4]) rotate([0, 0, 90]) difference() {
                cube([13, cap_d + 4, 11.4], center=true);
                rotate([0, 90, 0]) cylinder(d=cap_d, h=15, center=true, $fn=24);
                translate([0, 0, -4.5]) cube([15, cap_d - 2.2, 5.5], center=true);  // abertura snap-in voltada p/ tras
            }

            // Calha meia-cana Ø 6 mm + orificios colineares p/ fios do anel LED + capacitor (padrao 08 / DEC-040, em 250°)
            rotate([0, 0, 250]) translate([51.0, 0, z_capa_int + 0.4])
                mirror([0, 0, 1]) calha_meia_cana(d_cabo=6.0, comp=9.0, proj=6.4, meia_par=2.8);
        }

        // Furo central Ø 78,6 com chanfro 45° frontal p/ autocentragem do disco_led (Ø 78,6 -> 83,4)
        translate([0, 0, z_orelha_topo - 0.05]) cylinder(d=capa_furo_d, h=20, $fn=120);
        translate([0, 0, z_capa_int - 0.01]) cylinder(d1=capa_furo_d, d2=capa_furo_d + 2*capa_parede, h=capa_parede + 0.05, $fn=120);

        // 3 furos passantes de inserto M3 nas orelhas internas (acesso livre pela traseira p/ ferro de solda)
        for (a = disco_fix_angs) rotate([0, 0, a])
            translate([disco_fix_r, 0, z_orelha_base - 0.5])
                cylinder(d=inserto_d, h=orelha_h + 1.0, $fn=20);

        // 6 furos de inserto M3 nas torres traseiras (abrem em z_base_topo = -36, p/ parafusos vindos do fundo)
        for (pt = capa_fix_pts) rotate([0, 0, pt[0]])
            translate([pt[1], 0, z_base_topo - 0.2])
                cylinder(d=inserto_d, h=7.5, $fn=20);

        // Ventilacao: fendas laterais na frente de cada motor
        for (a = roda_ang) rotate([0, 0, a + 32]) for (k = [-3:3]) rotate([0, 0, k*4.5])
            translate([60, -1.5, -25]) cube([80, 3, 34]);

        // Traseira aberta (saia desce ate z_base - 0,5)
        translate([0, 0, z_base - 50]) cylinder(r=300, h=50 - 0.5);
    }
}

// ---------------- 2. DISCO FRONTAL + BERCO FUNDO LED + BOCAL CONICO ----------------
module disco_led() {
    z_frente   = capa_z1 + disco_relevo;            // 50,0 mm (+5,0 mm de relevo estetico)
    z_dif0     = z_frente - difusor_t;              // 48,4 mm (degrau de apoio do difusor)
    z_berco    = disco_z_tras + disco_piso_t;       // 36,2 mm (piso do canal LED -> 12,2 mm uteis ate o difusor!)
    z_capa_int = capa_z1 - capa_parede;             // 42,6 mm

    difference() {
        union() {
            // Corpo cilindrico que encaixa no furo Ø 78,6 da capa (traseira 100% plana em z = 34,0)
            translate([0, 0, disco_z_tras])
                cylinder(d=disco_corpo_d, h=z_frente - disco_z_tras, $fn=120);

            // Transicao 45° (imprime sem suporte, 0,35 mm de folga no chanfro da capa) + flange frontal Ø 84
            translate([0, 0, z_capa_int + 0.05])
                cylinder(d1=disco_corpo_d, d2=disco_d, h=(disco_d - disco_corpo_d)/2, $fn=120);
            translate([0, 0, z_capa_int + 0.05 + (disco_d - disco_corpo_d)/2])
                cylinder(d=disco_d, h=z_frente - (z_capa_int + 0.05 + (disco_d - disco_corpo_d)/2) - 0.8, $fn=120);
            // Chanfro estetico frontal de 0,8 mm na borda externa do disco
            translate([0, 0, z_frente - 0.8])
                cylinder(d1=disco_d, d2=disco_d - 1.6, h=0.8, $fn=120);

            // Bocal curto de acabamento (rente ao diametro interno do difusor)
            translate([0, 0, z_frente - 0.01])
                cylinder(d1=bocal_de, d2=bocal_de - 0.6, h=bocal_h + 0.01, $fn=120);
        }

        // Furo central conico de saida da bola (Ø 47,6 atras -> Ø 50,0 na ponta: folga radial 5,0 mm)
        translate([0, 0, disco_z_tras - 1.0])
            cylinder(
                d1=bocal_di_tras - (bocal_di_frente - bocal_di_tras)/(z_frente + bocal_h - disco_z_tras),
                d2=bocal_di_frente + (bocal_di_frente - bocal_di_tras)/(z_frente + bocal_h - disco_z_tras),
                h=z_frente + bocal_h - disco_z_tras + 2.0,
                $fn=120
            );

        // Rebaixo frontal do difusor (profundidade 1,6 mm; degrau de apoio 0,8 mm ext / 0,5 mm int)
        translate([0, 0, z_dif0]) difference() {
            cylinder(d=anel_de + 1.6, h=difusor_t + bocal_h + 2.0, $fn=120);
            translate([0, 0, -1.0]) cylinder(d=anel_di - 1.0, h=difusor_t + bocal_h + 4.0, $fn=120);
        }

        // Canal fundo do anel de LED (12,2 mm livres: 3 mm dupla-face + 3,6 mm LED + ~5,6 mm difusao)
        translate([0, 0, z_berco]) difference() {
            cylinder(d=anel_de, h=z_frente - z_berco + bocal_h + 2.0, $fn=120);
            translate([0, 0, -1.0]) cylinder(d=anel_di, h=z_frente - z_berco + bocal_h + 4.0, $fn=120);
        }

        // 3 furos M3 escareados ocultos no piso do canal do LED (em 30°, 150°, 270°)
        for (a = disco_fix_angs) rotate([0, 0, a]) translate([disco_fix_r, 0, 0]) {
            translate([0, 0, disco_z_tras - 1.0]) cylinder(d=3.4, h=disco_piso_t + 2.0, $fn=20);
            // Escareado 90° (Ø 6,4 -> 3,4 em 1,5 mm) fica rente ao piso para a dupla-face assentar plana
            translate([0, 0, z_berco - 1.5]) cylinder(d1=3.4, d2=6.4, h=1.55, $fn=24);
        }

        // Canal de saida dos 3 fios do anel de LED (em 250°, livrando a orelha de 270° e perto do capacitor)
        rotate([0, 0, 250]) translate([disco_fix_r, 0, disco_z_tras - 1.0])
            cylinder(d=6.5, h=disco_piso_t + 2.0, $fn=20);
    }

    // 6 micro-ressaltos de encaixe (snap-fit leve de 0,25 mm) na parede externa do rebaixo do difusor
    for (i = [0 : difusor_trava_n - 1]) rotate([0, 0, i * 360 / difusor_trava_n])
        translate([(anel_de + 1.6)/2 + 0.35, 0, z_frente - 0.45])
            scale([1, 2.2, 0.7]) sphere(r=0.60, $fn=16);
}

// ---------------- 3. DIFUSOR DO ANEL DE LED (PETG branco/natural translucido) ----------------
module difusor_led() {
    z_frente = capa_z1 + disco_relevo;
    translate([0, 0, z_frente - difusor_t])
        difference() {
            cylinder(d=anel_de + 1.6 - 2*difusor_fol, h=difusor_t, $fn=120);
            translate([0, 0, -0.5]) cylinder(d=anel_di - 1.0 + 2*difusor_fol, h=difusor_t + 1.0, $fn=120);
        }
}

// ---------------- 4. CORPO v4 (corpo_v3 + 6 furos M3 + bercos ESC + alca feixe + IR) ----------------
module bercos_escs() {
    for (a = esc_angs) rotate([0, 0, a]) translate([esc_r, 0, z_base]) {
        // 2 trilhos laterais + passador p/ abracadeira nylon (DEC-040: rasgo 5,0 x 2,4 mm) segurando o LittleBee 30A-S
        for (s = [-1, 1]) translate([s*(esc_w/2 + 1.5), 0, -esc_h/2]) cube([2.4, esc_l - 8, esc_h], center=true);
        // Alcas laterais para abracadeira nylon (enforca-gato)
        for (s = [-1, 1]) translate([s*(esc_w/2 + 3.4), 0, -3.0]) difference() {
            cube([4.0, abr_w + 2*abr_par, 6.0], center=true);
            cube([6.0, abr_w, abr_h], center=true);
        }
    }
}
module alca_feixe_base() {
    // Calha meia-cana Ø 11 mm + orificios colineares na traseira da base, alinhada radialmente ao furo Ø 11 (270°, padrao 08 / DEC-040)
    // Eixo do cabo ao longo do raio (X local); abracadeira entra reta transversalmente pelas bochechas!
    rotate([0, 0, 270]) translate([55.0, 0, z_base + 0.4])
        mirror([0, 0, 1]) calha_meia_cana(d_cabo=11.0, comp=10.0, proj=6.4, meia_par=3.0);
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
    difference() {
        union() {
            corpo_v3();
            bercos_escs();
            alca_feixe_base();
            blindagem_ir();
        }
        // 6 furos passantes M3 com escareado traseiro (faceados em z_base = -41, nao encostam na mira)
        for (pt = capa_fix_pts) rotate([0, 0, pt[0]]) translate([pt[1], 0, z_base]) {
            translate([0, 0, -1.0]) cylinder(d=3.4, h=base_t + 2.0, $fn=20);
            translate([0, 0, -0.05]) cylinder(d1=6.8, d2=3.4, h=1.80, $fn=24);
        }
    }
}

// ---------------- 5. TAMPA TRASEIRA DOS ESCs (Hibrido B v2 — cone turbina 15 mm c/ 3 carenagens de ESC) ----------------
// Cone turbina de 15,0 mm (r = 74,0 -> 52,0 mm, fecha o vao visual ate o colar sem aumentar o diametro nem peso!)
// + 3 carenagens radiais chanfradas 45° exatamente sobre os 3 ESCs (30°/150°/245°) + 3 torres M3 em 60°/180°/300°
// (r = 73 mm, reutiliza os mesmos parafusos M3 x 14-16 de corpo_v4 — ZERO insertos extras!).
// Imprime DE PE apoiada na face plana z_base (z = 0 na mesa da A1) com ZERO suporte (cone + pods + assentos M3 sobem a 45-55°)!
// Livra bercos_escs, alca_feixe_base, garfo + servo_incl (+2,0 mm), colar (+8,6 mm) e tampa_rente (+3,6 mm)!
tampa_tras_h     = 15.0;  // profundidade visual turbina (quase 2x mais fundo; livra servo_incl em todo tilt -27..+32!)
tampa_tras_r0    = 74.0;  // base encostada em z_base (-41), 100% inscrita em triangulo(0) (r_min = 78,25)
tampa_tras_r1    = 52.0;  // anel traseiro aberto (Ø 104 ext / Ø 97 int -> passa direto sobre flange Ø 71 e cabos!)
tampa_tras_pod_h = 8.2;   // altura externa das 3 carenagens de ESC (interno livre 6,6 mm vs bercos 6,0 mm)
tampa_tras_par   = 1.6;   // espessura uniforme da casca (~42 g PETG total)

module esc_pod_2d(o=0) {
    // Contorno suave sobre 1 ESC + alca externa da abracadeira (x ate 77,2 em y=+-7; x ate 75,0 em y=+-16,8)
    hull() {
        translate([62.1, 0]) square([25.8 - 2*o, 33.6 - 2*o], center=true);       // trilhos do ESC (r=49,2..75,0)
        translate([71.0, 0]) square([12.4 - 2*o, 13.6 - 2*o], center=true);       // alca externa (r=64,8..77,2)
    }
}
module tampa_tras_solida(o=0) {
    // Uniao do cone turbina 15 mm + 3 carenagens de ESC com rampa 45° integrada ao cone (ZERO suporte!)
    union() {
        translate([0, 0, z_base - tampa_tras_h + o])
            cylinder(r1=tampa_tras_r1 - o*0.65, r2=tampa_tras_r0 - o*0.65 + (o > 0 ? 0.8 : 0),
                     h=tampa_tras_h - o + (o > 0 ? 0.5 : 0), $fn=120);
        for (a = esc_angs) rotate([0, 0, a]) hull() {
            // Topo da carenagem inclinado suavemente p/ dentro do cone (evita teto horizontal na impressao!)
            translate([0, 0, z_base - tampa_tras_pod_h - 3.5 + o])
                linear_extrude(0.05) translate([56.0, 0]) square([12.0 - 2*o, 22.0 - 2*o], center=true);
            translate([0, 0, z_base - tampa_tras_pod_h + o])
                linear_extrude(0.05) esc_pod_2d(1.6 + o*0.41);
            translate([0, 0, z_base - tampa_tras_pod_h + 1.6 + o*0.41])
                linear_extrude(tampa_tras_pod_h - 1.6 - o*0.41 + (o > 0 ? 0.5 : 0)) esc_pod_2d(o);
        }
    }
}
module tampa_tras_escs() {
    difference() {
        union() {
            // Casca conica turbina + 3 carenagens dos ESCs
            difference() {
                tampa_tras_solida(0);
                tampa_tras_solida(tampa_tras_par);
            }
            // 3 torres M3 integradas (acompanham capa_fix_angs_int em r = 73 mm — rampa 45° ate a base do cone -> ZERO suporte!)
            for (a = capa_fix_angs_int) rotate([0, 0, a]) hull() {
                translate([73.0, 0, z_base - tampa_tras_pod_h]) cylinder(d=8.8, h=tampa_tras_pod_h, $fn=24);
                translate([66.8, 0, z_base - tampa_tras_h])     cylinder(d=6.0, h=tampa_tras_h, $fn=20);
            }
        }
        // Furo central Ø 74 mm no fundo do cone turbina (esconde trilhos internos dos ESCs e passa livre no flange Ø 71!)
        translate([0, 0, z_base - tampa_tras_h - 1.0])
            cylinder(d=2*flange_r + 3.0, h=tampa_tras_h + 2.0, $fn=96);
        // Passagem limpa do feixe de cabos Ø 10 mm em 270° (alinhado ao furo Ø 11 e alca_feixe_base)
        rotate([0, 0, 270]) translate([44.0, 0, z_base - tampa_tras_h - 1.0]) hull() {
            cylinder(d=13.0, h=tampa_tras_h + 2.0, $fn=24);
            translate([-10.0, 0, 0]) cylinder(d=13.0, h=tampa_tras_h + 2.0, $fn=24);
        }
        // 3 furos passantes M3 com poco Ø 6,4 + cone 45° auto-suportado (usar M3 x 14-16; ZERO suporte!)
        for (a = capa_fix_angs_int) rotate([0, 0, a]) translate([73.0, 0, z_base - tampa_tras_pod_h]) {
            translate([0, 0, -8.0]) cylinder(d=6.4, h=12.5, $fn=24);
            translate([0, 0,  4.4]) cylinder(d1=6.4, d2=3.4, h=1.6, $fn=24);
            translate([0, 0,  5.9]) cylinder(d=3.4, h=tampa_tras_pod_h - 5.0, $fn=20);
        }
        // Fendas radiais de ventilacao sobre os 3 ESCs (30°, 150°, 245° — rasgam o teto inclinado dos pods)
        for (a = esc_angs) rotate([0, 0, a]) for (dy = [-10, -5, 0, 5, 10])
            translate([53.5, dy - 1.2, z_base - tampa_tras_h - 1.0]) cube([14.5, 2.4, tampa_tras_h + 2.0]);
    }
}

// ---------------- Vistas e pecas de impressao ----------------
if (peca == "montagem") {
    color("Gainsboro") corpo_v4();
    color("#4a525d") render() tampa_tras_escs();
    em_cada_roda() modulo_roda();
    color("SlateGray", 0.5) render() capa_frontal_inteira();
    color("#1c1f24") render() disco_led();
    color("#35e0ff", 0.85) difusor_led();
}
if (peca == "explodido") {
    color("#4a525d")   translate([0, 0, -32]) render() tampa_tras_escs();
    color("Gainsboro") corpo_v4();
    em_cada_roda() modulo_roda();
    color("SlateGray") translate([0, 0, 40]) render() capa_frontal_inteira();
    color("#1c1f24")   translate([0, 0, 82]) render() disco_led();
    color("#35e0ff")   translate([0, 0, 108]) difusor_led();
}
if (peca == "corte_capa") {
    // Corte longitudinal passando por 30°/210° (mostra orelha interna M3 + canal LED + bocal conico)
    intersection() {
        union() {
            color("Gainsboro") corpo_v4();
            color("#4a525d") render() tampa_tras_escs();
            em_cada_roda() modulo_roda();
            color("SlateGray") render() capa_frontal_inteira();
            color("#1c1f24")   render() disco_led();
            color("#35e0ff", 0.85) difusor_led();
            color("orange", 0.7) translate([0, 0, 42]) sphere(d=bola_d, $fn=48);
        }
        rotate([0, 0, 30]) translate([-200, 0, -100]) cube([400, 200, 200]);
    }
}

// Orientacao pronta para fatiar no Bambu Studio:
// - capa_imp: frente plana na mesa (torres traseiras e clipe capacitor sem suporte; apenas 3 suportes em arvore sob as orelhas internas)
// - disco_imp: traseira 100% plana na mesa (ZERO suporte)
// - difusor_imp: plano na mesa (ZERO suporte)
// - tampa_tras_imp: fundo plano do cone turbina na mesa (z = 0), cone + pods + torres M3 crescem sem suporte (ZERO suporte!)
if (peca == "capa_imp")       translate([0, 0, capa_z1]) rotate([180, 0, 0]) capa_frontal_inteira();
if (peca == "disco_imp")      translate([0, 0, -disco_z_tras]) disco_led();
if (peca == "difusor_imp")    translate([0, 0, -(capa_z1 + disco_relevo - difusor_t)]) difusor_led();
if (peca == "tampa_tras_imp") translate([0, 0, -(z_base - tampa_tras_h)]) tampa_tras_escs();
if (peca == "corpo_v4_imp")   translate([0, 0, -z_base]) corpo_v4();

// Testes de colisao (VAZIO = ok)
if (peca == "t_colisao_capa") for (dx = [-curso, curso]) intersection() {
    capa_frontal_inteira();
    union() { corpo_v4(); em_cada_roda() { roda(dx); motor(0, dx); translate([R+dx, y_placa, 0]) placa(); } }
}
if (peca == "t_colisao_disco") for (dx = [-curso, curso]) intersection() {
    union() { disco_led(); difusor_led(); }
    union() { corpo_v4(); capa_frontal_inteira(); em_cada_roda() { roda(dx); motor(0, dx); translate([R+dx, y_placa, 0]) placa(); } }
}
if (peca == "t_colisao_escs") union() {
    for (dx = [-curso, curso]) intersection() {
        union() { bercos_escs(); alca_feixe_base(); }
        union() {
            em_cada_roda() { roda(dx); motor(0, dx); }
            translate([0, 0, z_base - 10]) cylinder(r=flange_r + 1, h=15);
            for (pt = capa_fix_pts) rotate([0, 0, pt[0]]) translate([pt[1], 0, z_base - 10]) cylinder(d=10, h=15);
        }
    }
    intersection() { bercos_escs(); alca_feixe_base(); }
}
if (peca == "t_colisao_tampa_tras") intersection() {
    translate([0, 0, -0.05]) tampa_tras_escs();
    union() { corpo_v4(); capa_frontal_inteira(); }
}


