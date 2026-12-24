// =====================================================================
// Robo de tenis de mesa - CAPA FRONTAL v2.4 + DISCO LED + SUPORTE ESCs
// Versao 2.4 — 24/12/2026 (rasgo de cabos de disco_led ampliado p/ ~28 mm x 8,4 mm em 266°..302°)
// Consolidacao imprimivel na Bambu Lab A1 (peca inteira < 240 mm):
//   - capa_frontal_inteira(): triangulo de pontas arredondadas (R 48) com
//     borda frontal R10 + chanfro tangente C1 44° (ZERO overhang na mesa!),
//     liso na frente e laterais (ZERO parafusos aparentes), fixado por
//     6 parafusos M3 escareados entrando pelo fundo da base do corpo_v4
//     em 6 torres internas com rampa 42,7° (ZERO suporte). Possui 3 orelhas
//     internas nos vaos reais entre as rodas ([5,3°, 125,3°, 245,3°]) com
//     rampa/mao-francesa auto-suportada a 42,7° (ZERO suporte em capa_imp!),
//     insertos M3 (usar M3 x 20-22 escareado pelo canal LED) e clipe do
//     capacitor 1000 uF em 270° + calha meia-cana DEC-040 em 286°.
//   - disco_led(): disco com flange frontal Ø 84 (+5,0 mm de relevo),
//     corpo Ø 78,6 (furo capa Ø 79,2 -> parede 1,9 mm no rebaixo do difusor),
//     bocal curto conico (Ø 46,6 -> 48,6 mm, parede >= 1,45 mm na ponta,
//     folga radial >= 4,3 mm p/ bola Ø 40), canal fundo de 12,2 mm para
//     anel WS2812B real (Ø 72,7 / 52,8 / esp. 3,0 mm -> canal 73,2 / 52,3),
//     rasgo curvo continuo 266°..302° (~28 mm x 8,4 mm) p/ soldas/conector
//     traseiro do anel LED (alinhado ao capacitor 270° e calha 286°), 3 furos
//     M3 escareados ocultos no piso e 6 micro-ressaltos.
//     Traseira plana (z = 34,0 -> 1,75 mm livre das rodas 64,5) imprime ZERO suporte.
//   - difusor_led(): anel separado em PETG branco/natural translucido
//     (1,6 mm) de encaixe frontal (rebaixo 74,8 / 51,5; degrau 0,8 ext / 0,4 int).
//   - corpo_v4(): corpo_v3 (flange Ø 71) + 6 furos M3 escareados pelo fundo
//     p/ fixar a capa + blindagem optica IR 5,1 mm (rampa 42°, corte unico
//     $fn=72 -> 100% manifold!). Traseira z = z_base (-41,0) 100% PLANA na mesa!
//   - tampa_tras_escs(): cone turbina traseiro 11,0 mm (r1=52 -> r0=62,5 = 43,7°
//     ZERO suporte!) + 3 carenagens arredondadas R3,5 em r=57,5 ([5,3°, 133,3°,
//     220,3°], vao interno 19,6 x 41,6 mm p/ ESC LittleBee-Spring 30A real
//     38,0 x 18,0 x 5,5 mm + guias internas + 2 furos DEC-040 5,2 x 2,6 mm,
//     rampa 43,2° ZERO suporte!) + amarracao DEC-040 do feixe Ø 11 em 270° +
//     3 torres M3 em 35,3°/155,3°/275,3° (43,2° ZERO suporte). Livra 100%
//     garfo_b, suporte_servo_incl, colar_c e tampa_rente em todos os extremos!
// Unidades: mm. Coordenadas da cabeca (z = 0 plano das rodas, +z saida).
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem" | "explodido" | "corte_capa"
//   Impressao:  "capa_imp" | "disco_imp" | "difusor_imp" | "tampa_tras_imp"
//               | "corpo_v4_imp"
//   Testes:     "t_colisao_capa" | "t_colisao_disco" | "t_colisao_escs"
//               | "t_colisao_tampa_tras"
// =====================================================================

include <91_camara_v1.scad>

/* [Visualizacao / Peca] */
// Selecione a montagem, peca imprimivel ou teste CGAL
peca = "montagem"; // [montagem, explodido, corte_capa, capa_imp, disco_imp, difusor_imp, tampa_tras_imp, corpo_v4_imp, t_colisao_capa, t_colisao_disco, t_colisao_escs, t_colisao_tampa_tras]
L = 125;

/* [Anel de LED WS2812B 24 LEDs REAL (paquimetro 24/12/2026: 72,7 / 52,8 / 3,0 mm)] */
anel_de     = 73.2;     // diametro externo (+0,5 folga impressao sobre 72,7 real)
anel_di     = 52.3;     // diametro interno (-0,5 folga impressao sobre 52,8 real)
anel_esp    = 3.0;      // espessura real PCB + LEDs SMD
fita_esp    = 3.0;      // folga reservada p/ fita dupla-face espuma (2,5-3,0 mm)
difusor_t   = 1.6;      // espessura do anel difusor PETG translucido
difusor_fol = 0.15;     // folga radial justa p/ encaixe com ressaltos (+ cola leve opcional)
difusor_trava_n = 6;    // quantidade de micro-ressaltos de retencao no rebaixo do difusor

/* [Disco LED e Bocal curto conico de saida] */
disco_relevo   = 5.0;   // projecao frontal do disco a frente da capa (z_frente = 50,0)
disco_z_tras   = 34.0;  // face traseira plana do disco (rodas 64,5 acabam em z = 32,25 -> 1,75 mm livres)
disco_piso_t   = 2.2;   // espessura do piso sob o canal LED (cabe M3 escareado rente)
disco_corpo_d  = 78.6;  // corpo cilindrico do disco (parede 1,9 mm no rebaixo difusor Ø 74,8)
capa_furo_d    = 79.2;  // furo central na capa (flange Ø 84 do disco cobre 2,4 mm cada lado)
bocal_di_tras  = 46.6;  // entrada do bocal (bola = 40 mm -> 3,3 mm folga radial)
bocal_di_frente= 48.6;  // saida conica do bocal (4,3 mm folga radial -> parede >= 1,45 mm na ponta!)
bocal_de       = 51.5;  // diametro externo do aro da boca (alinhado ao rebaixo interno anel_di - 0,8 = 51,5)
bocal_h        = 1.5;   // ressalto curto de acabamento a frente do disco (saida em z = 51,5)

/* [Capacitor 1000 uF / 25 V (preso na face interna frontal da capa, em 270°)] */
cap_d       = 10.6;     // diametro + folga (clipe aberto 13 mm aceita Ø 10 x 17-20 mm)
cap_l       = 17.5;
cap_r       = 56.5;     // raio no vao livre de 270° (orientado tangencial, livra orelha de 245,3°)

/* [3x ESC LittleBee-Spring 30A REAIS alojados em tampa_tras_escs (24/12/2026: 38,0 x 18,0 x 5,5 mm)] */
esc_l       = 38.0;
esc_w       = 18.0;
esc_h       = 5.5;
esc_r       = 57.5;             // livra flange Ø 71 (+12 mm), furo LED Ø 7 (+6,8 mm) e tampa_rente em todos os extremos!
esc_angs    = [30 + ang_sim, 154 + ang_sim, 245 + ang_sim];   // [5,33°, 129,33°, 220,33°] -> livra tampa_rente e torres M3!

/* [Fixacao do disco LED por dentro do canal (3 orelhas internas com rampa 42,7° ZERO suporte)] */
// Posicionadas nos 3 vaos reais entre as rodas [65,3°, 185,3°, 305,3°] -> > 8 mm livres de rodas/motores/placas!
disco_fix_angs  = [30 + ang_sim, 150 + ang_sim, 270 + ang_sim];   // [5,33°, 125,33°, 245,33°]
disco_fix_r     = (anel_de/2 + anel_di/2) / 2;                    // 31,375 mm (centro do canal do LED)
orelha_d        = 9.0;                                            // diametro da orelha (parede 2,5 mm ao redor do inserto Ø 4,0)
orelha_r_col    = capa_furo_d/2 + orelha_d/2;                     // 44,1 mm (borda interna tangente exata ao furo Ø 79,2!)
orelha_rampa_dz = 13.8;                                           // rampa 42,68° (dr = 12,725 mm em dz = 13,8 mm -> ZERO suporte!)
orelha_h        = 7.0;                                            // altura do bloco p/ inserto M3 (5,7 mm)
orelha_folga_z  = 0.2;                                            // folga p/ garantir assentamento do flange frontal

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

// ---------------- 1. CAPA FRONTAL INTEIRA LISA (FIXADA PELO FUNDO — 100% ZERO SUPORTE!) ----------------
module capa_frontal_inteira() {
    z_orelha_rampa0 = disco_z_tras - orelha_folga_z;          // 33,8 mm (inicio da rampa 42,7° abaixo do disco)
    z_orelha_topo   = z_orelha_rampa0 - orelha_rampa_dz;      // 20,0 mm (topo do bloco do inserto M3)
    z_orelha_base   = z_orelha_topo - orelha_h;               // 13,0 mm (base plana do bloco -> 7,0 mm p/ inserto 5,7 mm)
    z_capa_int      = capa_z1 - capa_parede;                  // 42,6 mm

    difference() {
        union() {
            // Casca externa triangular arredondada 100% lisa (sem furos na frente)
            difference() {
                capa_solida(capa_parede);
                capa_solida(0);
            }

            // 6 torres traseiras internas com rampa 42,7° para impressao sem suporte (face frontal na mesa)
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
                        // Rampa 42,7° crescendo da parede da capa (na impressao invertida, cresce de -13 -> -26: dr=12 em dz=13!)
                        hull() {
                            translate([pt[1],      0, z_base_topo + torre_tras_h - 0.05]) cylinder(d=torre_tras_d, h=0.2, $fn=24);
                            translate([pt[1] + 12, 0, z_base_topo + torre_tras_h - 0.05]) cylinder(d=torre_tras_d, h=13.0, $fn=24);
                        }
                    }
                }
            }

            // 3 orelhas internas nos vaos reais entre rodas ([5,3°, 125,3°, 245,3°]) com rampa 42,7° (ZERO suporte!)
            for (a = disco_fix_angs) rotate([0, 0, a]) {
                // Coluna vertical ancorada na face interna frontal (borda interna tangente exata ao furo Ø 79,2)
                translate([orelha_r_col, 0, z_orelha_rampa0])
                    cylinder(d=orelha_d, h=z_capa_int - z_orelha_rampa0 + 0.6, $fn=28);
                // Rampa/mao-francesa auto-suportada a 42,68° (em capa_imp: sobe de Z_imp=11,2 ate 25,0 avancando dr=12,725!)
                hull() {
                    translate([orelha_r_col, 0, z_orelha_rampa0]) cylinder(d=orelha_d, h=0.2, $fn=28);
                    translate([disco_fix_r,  0, z_orelha_topo])   cylinder(d=orelha_d, h=0.2, $fn=28);
                    translate([orelha_r_col, 0, z_orelha_topo])   cylinder(d=orelha_d, h=0.2, $fn=28);
                }
                // Bloco vertical do inserto M3 (7,0 mm de altura, unido a coluna traseira p/ rigidez maxima)
                hull() {
                    translate([disco_fix_r,  0, z_orelha_base]) cylinder(d=orelha_d, h=orelha_h + 0.2, $fn=28);
                    translate([orelha_r_col, 0, z_orelha_base]) cylinder(d=orelha_d, h=orelha_h + 0.2, $fn=28);
                }
            }

            // Clipe do capacitor 1000 uF fundido na face interna frontal (em 270° tangencial, imprime reto sem suporte)
            rotate([0, 0, 270]) translate([cap_r, 0, z_capa_int - 5.4]) rotate([0, 0, 90]) difference() {
                cube([13, cap_d + 4, 11.4], center=true);
                rotate([0, 90, 0]) cylinder(d=cap_d, h=15, center=true, $fn=24);
                translate([0, 0, -4.5]) cube([15, cap_d - 2.2, 5.5], center=true);  // abertura snap-in voltada p/ tras
            }

            // Calha meia-cana Ø 6 mm + orificios colineares p/ fios do anel LED + capacitor (padrao 08 / DEC-040, em 286°)
            rotate([0, 0, 286]) translate([51.0, 0, z_capa_int + 0.4])
                mirror([0, 0, 1]) calha_meia_cana(d_cabo=6.0, comp=9.0, proj=6.4, meia_par=2.8);
        }

        // Furo central Ø 79,2 com chanfro 45° frontal p/ autocentragem do disco_led (Ø 79,2 -> 84,0)
        translate([0, 0, z_orelha_rampa0 - 0.05]) cylinder(d=capa_furo_d, h=20, $fn=120);
        translate([0, 0, z_capa_int - 0.01]) cylinder(d1=capa_furo_d, d2=capa_furo_d + 2*capa_parede, h=capa_parede + 0.05, $fn=120);

        // 3 furos passantes de inserto M3 nas orelhas internas (acesso livre pela traseira p/ ferro de solda;
        // usar parafusos M3 x 20-22 escareados no piso do canal LED -> ~4-5 mm de rosca util no inserto!)
        for (a = disco_fix_angs) rotate([0, 0, a])
            translate([disco_fix_r, 0, z_orelha_base - 0.5])
                cylinder(d=inserto_d, h=orelha_h + orelha_rampa_dz + 1.0, $fn=20);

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

            // Bocal curto de acabamento (parede cheia >= 1,45 mm na ponta, alinhado ao rebaixo interno do difusor)
            translate([0, 0, z_frente - 0.01])
                cylinder(d1=bocal_de, d2=bocal_de, h=bocal_h + 0.01, $fn=120);
        }

        // Furo central conico de saida da bola (Ø 46,6 atras -> Ø 48,6 na ponta: folga radial 4,3 mm)
        translate([0, 0, disco_z_tras - 1.0])
            cylinder(
                d1=bocal_di_tras - (bocal_di_frente - bocal_di_tras)/(z_frente + bocal_h - disco_z_tras),
                d2=bocal_di_frente + (bocal_di_frente - bocal_di_tras)/(z_frente + bocal_h - disco_z_tras),
                h=z_frente + bocal_h - disco_z_tras + 2.0,
                $fn=120
            );

        // Rebaixo frontal do difusor (profundidade 1,6 mm; degrau de apoio 0,8 mm ext / 0,4 mm int -> Ø 74,8 / 51,5)
        translate([0, 0, z_dif0]) difference() {
            cylinder(d=anel_de + 1.6, h=difusor_t + bocal_h + 2.0, $fn=120);
            translate([0, 0, -1.0]) cylinder(d=anel_di - 0.8, h=difusor_t + bocal_h + 4.0, $fn=120);
        }

        // Canal fundo do anel de LED (12,2 mm livres: 3 mm dupla-face + 3,0 mm LED real + ~6,2 mm difusao)
        translate([0, 0, z_berco]) difference() {
            cylinder(d=anel_de, h=z_frente - z_berco + bocal_h + 2.0, $fn=120);
            translate([0, 0, -1.0]) cylinder(d=anel_di, h=z_frente - z_berco + bocal_h + 4.0, $fn=120);
        }

        // 3 furos M3 escareados ocultos no piso do canal do LED (usar M3 x 20-22 escareado p/ alcancar orelhas 42,7°)
        for (a = disco_fix_angs) rotate([0, 0, a]) translate([disco_fix_r, 0, 0]) {
            translate([0, 0, disco_z_tras - 1.0]) cylinder(d=3.4, h=disco_piso_t + 2.0, $fn=20);
            // Escareado 90° (Ø 6,4 -> 3,4 em 1,5 mm) fica rente ao piso para a dupla-face assentar plana
            translate([0, 0, z_berco - 1.5]) cylinder(d1=3.4, d2=6.4, h=1.55, $fn=24);
        }

        // Rasgo curvo continuo de saida dos cabos/soldas/conector traseiro do anel LED (266°..302°, ~28,1 mm x 8,4 mm)
        for (a = [266 : 4 : 298]) hull() {
            rotate([0, 0, a])     translate([disco_fix_r, 0, disco_z_tras - 1.0]) cylinder(d=8.4, h=disco_piso_t + 2.0, $fn=24);
            rotate([0, 0, a + 4]) translate([disco_fix_r, 0, disco_z_tras - 1.0]) cylinder(d=8.4, h=disco_piso_t + 2.0, $fn=24);
        }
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
            translate([0, 0, -0.5]) cylinder(d=anel_di - 0.8 + 2*difusor_fol, h=difusor_t + 1.0, $fn=120);
        }
}

// ---------------- 4. CORPO v4 (corpo_v3 + 6 furos M3 + blindagem IR 42°; traseira 100% plana em Z=0!) ----------------
module esc_fantasma() {
    // Volume real dos 3 ESCs LittleBee-Spring 30A (38,0 x 18,0 x 5,5 mm) apoiados em z_base (-0,05 evita coplanaridade CGAL)
    for (a = esc_angs) rotate([0, 0, a]) translate([esc_r, 0, z_base - esc_h/2 - 0.05])
        cube([esc_w, esc_l, esc_h], center=true);
}
module blindagem_ir_solida() {
    // Casulo externo solido (+4,0 mm fora do tubo -> tunel optico total 7,0 mm) com rampa 42° embaixo ate a parede do tubo.
    // Inicia por dentro do canal da bola (r = tubo_di/2 - 1,5 = 19,5 mm) preenchendo 100% o furo IR antigo herdado de corpo_v3()
    // para que corpo_v4() corte o furo IR + canal da bola uma unica vez em $fn=72 -> 100% manifold (0 arestas degeneradas)!
    // Limitado a r = 28,0 mm p/ livrar com folga o furo M3 do flange em (150°, r = 30,5)!
    r_ir_in  = tubo_di/2 - 1.5;   // 19,5 mm (preenche completamente o furo antigo sem coplanaridade)
    r_ir_out = tubo_de/2 + 4.0;   // 28,0 mm
    dz_ir    = 4.0 / tan(42);     // 4,44 mm (rampa 42° ate r = 24,0)
    intersection() {
        translate([0, 0, z_base_topo - 0.5]) cylinder(r=40, h=30, $fn=72);
        for (s = [0, 180]) rotate([0, 0, ir_ang + s]) hull() {
            translate([r_ir_in, 0, ir_z]) rotate([0, 90, 0])
                cylinder(d=ir_d + 4.0, h=r_ir_out - r_ir_in, $fn=72);
            translate([r_ir_in, 0, ir_z - dz_ir]) rotate([0, 90, 0])
                cylinder(d=ir_d + 4.0, h=(tubo_de/2) - r_ir_in, $fn=72);
        }
    }
}
module corpo_v4() {
    difference() {
        union() {
            corpo_v3();
            blindagem_ir_solida();
        }
        // Furo unico passante do sensor IR 5 mm + limpeza do canal da bola ($fn=72 -> 100% manifold!)
        translate([0, 0, ir_z]) rotate([0, 0, ir_ang]) rotate([0, 90, 0])
            cylinder(d=ir_d, h=tubo_de + 18, center=true, $fn=72);
        translate([0, 0, z_base - 1]) cylinder(d=tubo_di, h=20, $fn=72);
        // 6 furos passantes M3 com escareado traseiro (faceados em z_base = -41, nao encostam na mira)
        for (pt = capa_fix_pts) rotate([0, 0, pt[0]]) translate([pt[1], 0, z_base]) {
            translate([0, 0, -1.0]) cylinder(d=3.4, h=base_t + 2.0, $fn=24);
            translate([0, 0, -0.05]) cylinder(d1=6.8, d2=3.4, h=1.80, $fn=24);
        }
    }
}

// ---------------- 5. TAMPA TRASEIRA DOS ESCs (Hibrido B v2.2 — 11 mm, 100% ZERO suporte + ESCs & Feixe DEC-040!) ----------------
// Cone turbina de 11,0 mm (r1 = 52,0 -> r0 = 62,5 = 43,7° ZERO suporte!) + 3 carenagens arredondadas R3,5
// em esc_r = 57,5 ([5,33°, 133,33°, 220,33°], vao interno 19,6 x 41,6 mm p/ ESC real 38,0 x 18,0 x 5,5 mm + fios,
// com nervuras-guia internas, batentes de fundo e 2 orificios colineares DEC-040 5,2 x 2,6 mm no piso!)
// + amarracao DEC-040 do feixe Ø 11 em 270° + 3 torres M3 em 35,3°/155,3°/275,3° (43,2° ZERO suporte).
// Imprime apoiada no fundo plano (z_base - 11,0 -> Z = 0 na A1): cavidade abre p/ cima, 100% paredes <= 43,7°!
tampa_tras_h     = 11.0;  // profundidade visual turbina (livra suporte_servo_incl em tilt +32° e colar/tampa_rente!)
tampa_tras_r0    = 62.5;  // base em z_base (-41): (62,5 - 52,0)/11,0 -> 43,67° ZERO suporte!
tampa_tras_r1    = 52.0;  // anel traseiro aberto (Ø 104 ext / Ø 74 int -> livra flange Ø 71 e servo_incl!)
tampa_pod_reta_h = 6.2;   // parede vertical externa do pod (z_base - 6,2..z_base -> interno livre >= 6,2 mm vs ESC 5,5 mm)
tampa_tras_par   = 1.6;   // espessura uniforme da casca
tampa_pod_shrink = 4.5;   // encolhimento na rampa dz = 4,8 mm (z_base - 11 -> z_base - 6,2) -> 43,15° ZERO suporte!
tampa_pod_r      = 3.5;   // raio de arredondamento externo nos 4 cantos de cada pod ESC

module esc_pod_2d(o=0) {
    // Contorno arredondado R3,5 p/ 1 ESC real (38,0 x 18,0 x 5,5 mm): ext 22,8 x 44,8 | int (o=1,6) 19,6 x 41,6 (+1,8 mm/ponta p/ fios!)
    translate([esc_r, 0]) offset(r=max(0.4, tampa_pod_r - o), $fn=24)
        square([22.8 - 2*tampa_pod_r, 44.8 - 2*tampa_pod_r], center=true);
}
module esc_pod_top_2d(o=0) {
    // Secao no plano de apoio Z_imp = 0 (z_base - 11): encolhida 4,5 mm em dz = 4,8 mm -> rampa 43,15° (ZERO suporte!)
    translate([esc_r, 0]) offset(r=max(0.4, tampa_pod_r - o), $fn=24)
        square([22.8 - 2*tampa_pod_r - 2*tampa_pod_shrink, 44.8 - 2*tampa_pod_r - 2*tampa_pod_shrink], center=true);
}
module feixe_pod_2d(o=0) {
    // Carenagem da saida/amarracao DEC-040 do feixe Ø 11 em 270° (ext r=41..59, y=+-11 | int r=42,6..57,4, y=+-9,4)
    translate([50.0, 0]) offset(r=max(0.4, 2.0 - o), $fn=20)
        square([14.0, 18.0], center=true);
}
module feixe_pod_top_2d(o=0) {
    translate([50.0, 0]) offset(r=max(0.4, 2.0 - o), $fn=20)
        square([14.0 - 2*tampa_pod_shrink, 18.0 - 2*tampa_pod_shrink], center=true);
}
module tampa_tras_solida(o=0) {
    // Uniao do cone turbina 43,7° + 3 carenagens ESC 43,2° + carenagem feixe 270° 43,2° (100% <= 43,7° ZERO suporte!)
    z_pod_reta = z_base - tampa_pod_reta_h;   // z_base - 6,2 (Z_imp = 4,8 mm)
    o_rampa    = o * 1.414;                   // espessura normal uniforme 1,6 mm na parede inclinada ~43,5°
    union() {
        // Cone turbina 43,7° (piso solido 1,6 mm na mesa Z_imp = 0..1,6; cavidade abre p/ cima sem teto!)
        translate([0, 0, z_base - tampa_tras_h + o])
            cylinder(r1=tampa_tras_r1 - o_rampa + o * (tampa_tras_r0 - tampa_tras_r1)/tampa_tras_h,
                     r2=tampa_tras_r0 - o_rampa + (o > 0 ? 0.5 : 0),
                     h=tampa_tras_h - o + (o > 0 ? 0.5 : 0), $fn=120);
        // 3 carenagens dos ESCs (sobem a 43,2° desde Z_imp = 0 ate Z_imp = 4,8, depois verticais ate z_base)
        for (a = esc_angs) rotate([0, 0, a]) {
            hull() {
                translate([0, 0, z_base - tampa_tras_h + o])
                    linear_extrude(0.05) esc_pod_top_2d(o);
                translate([0, 0, z_pod_reta])
                    linear_extrude(0.05) esc_pod_2d(o);
            }
            translate([0, 0, z_pod_reta])
                linear_extrude(tampa_pod_reta_h + (o > 0 ? 0.5 : 0)) esc_pod_2d(o);
        }
        // Carenagem da passagem/amarracao DEC-040 do feixe Ø 11 em 270° (rampa 43,2° ZERO suporte!)
        rotate([0, 0, 270]) {
            hull() {
                translate([0, 0, z_base - tampa_tras_h + o])
                    linear_extrude(0.05) feixe_pod_top_2d(o);
                translate([0, 0, z_pod_reta])
                    linear_extrude(0.05) feixe_pod_2d(o);
            }
            translate([0, 0, z_pod_reta])
                linear_extrude(tampa_pod_reta_h + (o > 0 ? 0.5 : 0)) feixe_pod_2d(o);
        }
    }
}
module tampa_tras_escs() {
    z_piso_int = z_base - tampa_tras_h + tampa_tras_par;   // z_base - 9,4 (Z_imp = 1,6 mm)
    difference() {
        union() {
            // Casca conica turbina + 3 carenagens dos ESCs + carenagem do feixe
            difference() {
                tampa_tras_solida(0);
                tampa_tras_solida(tampa_tras_par);
            }
            // Guias internas de posicionamento justo (0,2 mm/lado) e batentes de fundo p/ os 3 ESCs (ancorados no piso -> 1 solido, 0° overhang!)
            intersection() {
                tampa_tras_solida(0.2);   // garante que guias nunca vazem p/ fora da casca
                for (a = esc_angs) rotate([0, 0, a]) {
                    // 4 nervuras-guia longitudinais crescendo desde o piso solido (Z_imp=0,8) ate z_base (vao interno 18,4 mm p/ ESC 18,0 mm!)
                    for (sx = [-1, 1]) for (sy = [-1, 1])
                        translate([esc_r + sx*(esc_w/2 + 0.2 + 0.5), sy*10.0, z_base - (tampa_tras_h - 0.8)/2])
                            cube([1.0, 8.0, tampa_tras_h - 0.8], center=true);
                    // 2 batentes de apoio de fundo ancorados no piso solido (encostam a 0,30 mm abaixo do ESC, travando-o contra z_base!)
                    for (sy = [-1, 1])
                        let(z_bat_bot = z_base - tampa_tras_h + 0.8, z_bat_top = z_base - esc_h - 0.35)
                        translate([esc_r, sy*12.5, (z_bat_bot + z_bat_top)/2])
                            cube([10.0, 2.4, z_bat_top - z_bat_bot], center=true);
                }
            }
            // Bochechas DEC-040 internas p/ amarracao do feixe Ø 11 em 270° (parede 2,8 mm, crescem de Z=0 -> ZERO suporte!)
            intersection() {
                tampa_tras_solida(0.2);
                rotate([0, 0, 270]) for (sy = [-1, 1])
                    translate([50.5, sy*(11.0/2 + 2.8/2), z_base - tampa_tras_h/2])
                        cube([9.0, 2.8, tampa_tras_h], center=true);
            }
            // 3 torres M3 integradas (em capa_fix_angs_int r = 73 mm — rampa 43,2° ate a mesa -> ZERO suporte!)
            for (a = capa_fix_angs_int) rotate([0, 0, a]) hull() {
                translate([73.0, 0, z_base - 6.0])          cylinder(d=9.6, h=6.0, $fn=24);
                translate([68.3, 0, z_base - tampa_tras_h]) cylinder(d=8.0, h=tampa_tras_h, $fn=24);
                translate([61.5, 0, z_base - tampa_tras_h]) cylinder(d=6.5, h=tampa_tras_h, $fn=24);
            }
        }
        // Furo central Ø 74 mm no fundo do cone turbina (passa livre no flange Ø 71!)
        translate([0, 0, z_base - tampa_tras_h - 1.0])
            cylinder(d=2*flange_r + 3.0, h=tampa_tras_h + 2.0, $fn=96);
        // Passagem limpa do feixe de cabos Ø 11 mm em 270° (alinhado ao furo Ø 11 em r = 42,0)
        rotate([0, 0, 270]) translate([44.0, 0, z_base - tampa_tras_h - 1.0]) hull() {
            cylinder(d=13.0, h=tampa_tras_h + 2.0, $fn=24);
            translate([-10.0, 0, 0]) cylinder(d=13.0, h=tampa_tras_h + 2.0, $fn=24);
        }
        // 2 orificios colineares DEC-040 (5,2 x 2,6 mm) nas bochechas do feixe em 270° (ponte curta 5,2 mm -> ZERO suporte!)
        rotate([0, 0, 270]) translate([50.5, 0, z_base - tampa_tras_h + 3.0 + abr_h/2])
            cube([abr_w, 24.0, abr_h], center=true);
        // 3 furos passantes M3 com poco Ø 6,4 + cone 43,2° auto-suportado (usar M3 x 12-14; ZERO suporte!)
        for (a = capa_fix_angs_int) rotate([0, 0, a]) translate([73.0, 0, z_base]) {
            translate([0, 0, -tampa_tras_h - 2.0]) cylinder(d=6.4, h=tampa_tras_h - 5.2 + 2.0, $fn=24);
            translate([0, 0, -5.25])               cylinder(d1=6.4, d2=3.4, h=1.65, $fn=24);
            translate([0, 0, -3.7])                cylinder(d=3.4, h=4.7, $fn=20);
        }
        // 2 orificios colineares DEC-040 (5,2 x 2,6 mm) no piso plano de cada pod ESC p/ abracadeira opcional (0° overhang!)
        for (a = esc_angs) rotate([0, 0, a]) for (sx = [-1, 1])
            translate([esc_r + sx*7.8, 0, z_base - tampa_tras_h - 1.0])
                cube([abr_h, abr_w, tampa_tras_h + 2.0], center=true);
        // 6 fendas radiais de ventilacao sobre cada ESC de 38 mm (cortes verticais -> 0° overhang!)
        for (a = esc_angs) rotate([0, 0, a]) for (dy = [-14.5, -10.0, -5.5, 5.5, 10.0, 14.5])
            translate([esc_r - 5.5, dy - 1.0, z_base - tampa_tras_h - 1.0]) cube([11.0, 2.0, tampa_tras_h + 2.0]);
    }
}

// ---------------- Vistas e pecas de impressao ----------------
if (peca == "montagem") {
    color("Gainsboro") corpo_v4();
    color("LimeGreen", 0.7) esc_fantasma();
    color("#4a525d") render() tampa_tras_escs();
    em_cada_roda() modulo_roda();
    color("SlateGray", 0.5) render() capa_frontal_inteira();
    color("#1c1f24") render() disco_led();
    color("#35e0ff", 0.85) difusor_led();
}
if (peca == "explodido") {
    color("#4a525d")   translate([0, 0, -32]) render() tampa_tras_escs();
    color("LimeGreen", 0.7) translate([0, 0, -14]) esc_fantasma();
    color("Gainsboro") corpo_v4();
    em_cada_roda() modulo_roda();
    color("SlateGray") translate([0, 0, 40]) render() capa_frontal_inteira();
    color("#1c1f24")   translate([0, 0, 82]) render() disco_led();
    color("#35e0ff")   translate([0, 0, 108]) difusor_led();
}
if (peca == "corte_capa") {
    // Corte longitudinal passando pelo eixo da orelha interna 0 (5,33° -> mostra rampa 42,7° + canal LED + bocal conico)
    intersection() {
        union() {
            color("Gainsboro") corpo_v4();
            color("LimeGreen", 0.7) esc_fantasma();
            color("#4a525d") render() tampa_tras_escs();
            em_cada_roda() modulo_roda();
            color("SlateGray") render() capa_frontal_inteira();
            color("#1c1f24")   render() disco_led();
            color("#35e0ff", 0.85) difusor_led();
            color("orange", 0.7) translate([0, 0, 42]) sphere(d=bola_d, $fn=48);
        }
        rotate([0, 0, disco_fix_angs[0]]) translate([-200, 0, -100]) cube([400, 200, 200]);
    }
}

// Orientacao pronta para fatiar no Bambu Studio (100% base plana em Z = 0):
// - capa_imp: frente plana na mesa (chanfro C1 44° + torres 42,7° + orelhas 42,7° + clipe capacitor -> 100% ZERO suporte!)
// - disco_imp: traseira 100% plana na mesa (ZERO suporte)
// - difusor_imp: plano na mesa (ZERO suporte)
// - tampa_tras_imp: fundo plano do cone turbina + pods na mesa (Z = 0), cone 43,7° + pods 43,2° + torres 43,2° -> 100% ZERO suporte!
// - corpo_v4_imp: traseira 100% plana z = z_base na mesa (Z = 0, apoio > 18.000 mm²!)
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
        esc_fantasma();
        union() {
            corpo_v4();
            em_cada_roda() { roda(dx); motor(0, dx); }
            translate([0, 0, z_base - 10]) cylinder(r=flange_r + 1, h=15);
            for (pt = capa_fix_pts) rotate([0, 0, pt[0]]) translate([pt[1], 0, z_base - 10]) cylinder(d=10, h=15);
        }
    }
}
if (peca == "t_colisao_tampa_tras") intersection() {
    translate([0, 0, -0.05]) tampa_tras_escs();
    union() { corpo_v4(); capa_frontal_inteira(); esc_fantasma(); }
}


