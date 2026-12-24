// =====================================================================
// Robo de tenis de mesa - CABECA v2.1 (item 1.4, parte 1) — Secao 3 REAL (24/12/2026)
// Corpo da cabeca + PLACA DE MOTOR SEPARADA com PARAFUSO DE REGULAGEM
// + gabarito de aperto + previa de montagem.
// Unidades: mm. Base: claude/geometria-cabeca.md (v1.4) + medicoes-reais.md (Secao 3)
//
// Atualizacoes v2.1 (paquimetro 24/12/2026 — Opcao B Pinca M5 + Sextavado 12 mm):
//   - Rodas Kyosho 36237-42B reais: roda_d = 64,5 (3 melhores: 64,3/64,5/64,6),
//     roda_l = 26,0; folga_roda_base = 3,75 -> z_base_topo = -36,0 e z_base = -41,0
//     (u_flange = 84,0 mm 100% preservado p/ b_tubo_orelhas_imp.stl JA IMPRESSO!).
//   - Contorno lobo_c = [52,25, 24] preservado -> triangulo(0), tri_d e ang_sim
//     100% compativeis com x_colar_imp.stl e 06_mira_b.scad / 07_mira_b125r.scad!
//   - Motor A2212 1000KV real: Ø 27,6 x 27,6 mm; folga_adaptador = 12,0 mm (pinca M5
//     11,0 + hex 12 mm esp. 5-6 - rebaixo roda 4,5); furo_centro = 9,0 mm (eixo Ø 3
//     + trava Ø 6 -> 1,5 mm radial livre e parede 1,8 mm p/ furos M3 em +-8,0).
//   - Furacao da base do motor em placa() a prova de erro (16x16 OU 16x19):
//     par X exato em +-8,0 + par Z em mini-rasgos +-8,0..+-9,5 (usar M3 x 6 mm p/
//     respeitar profundidade maxima segura 4,0 mm da bobina!).
//   - Sensor IR 5 mm real: ir_d = 5,1 (bulbo 4,8 mm, aba 5,6 mm como batente).
//   - placa impressa em Z=0 com face do motor na mesa (rebaixos/insertos p/ cima, ZERO suporte).
//
// Sistema de coordenadas: z = eixo da bola (sai para +z); z = 0 e o
// plano das rodas. Rodas a 65,33°, 185,33° e 305,33° (ang_sim = -24,67°
// -> pontas da capa em 90°, 210° e 330°, DEC-047). Pivo em z = -L.
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem" | "explodido" | "ajuste" | "trilho" | "capa"
//               | "capa_explodida" | "corpo_contorno"
//   Impressao:  "corpo" | "placa" | "gabarito" | "capa_lateral" | "capa_frente"
//   Testes:     "colisao" | "colisao_capa" | "teste_contorno" | "teste_corte"
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a montagem, peca imprimivel ou teste CGAL
peca = "montagem"; // [montagem, explodido, ajuste, corpo, placa, gabarito, colisao, trilho, capa, capa_explodida, capa_lateral, capa_frente, colisao_capa, teste_contorno, teste_corte, corpo_contorno]

/* [Bola] */
bola_d = 40.0;

/* [Rodas - Kyosho 36237-42B REAIS (paquimetro 24/12/2026)] */
roda_d = 64.5;         // 3 melhores rodas: 64,3 / 64,5 / 64,6 mm
roda_l = 26.0;
delta  = 1.25;
R = bola_d/2 + roda_d/2 - delta;   // 51.00
// Alinhamento simetrico da capa triangular (DEC-047): gira as 3 rodas em -24,67° para que
// 1 ponta da capa fique EXATAMENTE no topo (90°) e a base inferior fique 100% horizontal (270°)!
// lobo_c preservado em [52.25, 24] para manter triangulo(0) e tri_d 100% compativeis com x_colar_imp!
lobo_c   = [52.25, 24];            // centro do lobulo (preserva tri_d = 60,498 e ang_sim = -24,671°)
ang_sim  = -atan2(lobo_c[1], lobo_c[0]);   // -24,671°
roda_ang = [90 + ang_sim, 210 + ang_sim, 330 + ang_sim];   // [65,33°, 185,33°, 305,33°] -> pontas em [90°, 210°, 330°]

/* [Motor A2212 1000KV REAL + Pinca M5 / Hex 12 mm (Opcao B — 24/12/2026)] */
motor_d   = 27.6;
motor_l   = 27.6;
folga_adaptador = 12.0; // pinca M5 (11,0) + hex 12 mm esp. 5-6 - rebaixo 4,5 da roda Kyosho -> 11,5-12,5 (centro 12,0)
cruz_a    = 16;         // par de furos exato no eixo radial (+-8,0)
cruz_b    = 19;         // par de mini-rasgos no eixo z (+-8,0..+-9,5 -> cobre 16x16 e 16x19!)
furo_m3   = 3.4;
cabeca_m3 = 6.2;        // rebaixo para cabeca de parafuso M3 (usar M3 x 6 mm -> <= 2,2 mm na base do motor!)
furo_centro = 9.0;      // eixo traseiro real Ø 3 + trava Ø 6 (1,5 mm radial livre + reforca parede M3!)

/* [Placa do motor] */
placa_t     = 7;       // cabe o inserto M3 (5,7 mm)
placa_x0    = -20;     // borda de dentro (relativa ao eixo do motor)
placa_x1    = 14;      // borda de fora (onde o parafuso de regulagem encosta)
placa_z     = 21;      // meia altura
fix_pos     = [[-13, 13.0], [-13, -13.0]];   // parafusos de fixacao [x, z] (deixa 1,6 mm de parede ate o chanfro 45° do trilho!)
inserto_d   = 4.0;     // furo para inserto M3 (O 4,6 x 5,7) - capa
inserto_p   = 6.2;
// Fixacao e ajuste da placa: M3 (22/11/2026, aprovado pelo Allan; antes M4)
furo_fix    = 3.4;     // passagem M3 (rasgos da aba)
ins_fix_d   = 4.0;     // furo para inserto M3 (O 4,6 x 5,7)
ins_fix_p   = 6.7;     // profundidade (placa de 7 mm)

/* [Corpo] */
parede     = 3;
tubo_di    = 42;
tubo_de    = tubo_di + 2*parede;
curso      = 3;
aba_t      = 7;      // 7 mm: cabe o inserto da capa no topo
aba_x0     = -24;      // aba, relativa ao eixo do motor
batente_l  = 9;        // espessura do batente (direcao radial)
batente_folga = 1;     // folga entre placa (no curso maximo p/ fora) e batente
aba_topo   = 27;      // acima do trilho de cima
folga_roda_base = 3.75; // preserva z_base_topo = -36,0 e z_base = -41,0 com roda_d = 64,5 (u_flange = 84,0!)
base_t     = 5;
nervura_t  = 4;
L          = 60;

/* [Trilho da placa] */
trilho_w     = 4;      // largura de cada guia (direcao z)
trilho_folga = 0.25;   // folga placa x guia (de cada lado)
trilho_h     = 4.0;    // engate do trilho na placa de 7 mm (rabo-de-andorinha 44° no trilho superior -> ZERO cantilever!)

/* [Previsao: capa com LED (fase futura)] */
capa_inserto = true;   // 2 insertos M3 no topo de cada aba para fixar a capa
capa_parede  = 2.4;
capa_folga   = 1.0;    // folga entre capa e corpo
capa_z1      = 45;     // face da frente da capa
capa_raio_frente = 14; // arredondamento (chanfro) da borda da frente
capa_saida_d = 46;     // furo de saida da bola
moldura_d    = 96;     // peca da frente (moldura + LEDs), separada
led_r        = 33;     // raio dos LEDs (nos vaos entre as rodas)
led_ang      = [30, 150, 270];
furo_cabo_led = 7;     // passagem de cabo na base (LED / sensores da capa)
furo_feixe    = 11;    // passagem do feixe principal (embaixo, 270 graus) - 22/11

/* [Sensor IR 5 mm REAL (bulbo 4,8 mm, aba 5,6 mm como batente)] */
ir_d   = 5.1;
ir_z   = -30;
ir_ang = ang_sim;      // acompanha rotacao das rodas (-24,67° -> livra 30° de cada roda!)

/* [Gabarito] */
delta_gabarito = 1.25;
folga_encaixe  = 0.25;

/* [Contorno em 3 lobulos] */
r_corpo  = 99;         // (versao redonda, nao usada)
lobo_r   = 51;              // raio do lobulo da base
cubo_r   = 40;              // circulo central (tubo + saida)
lobo_cil = 41;              // raio da "roda" da capa (vista de lado), em volta do eixo do motor

/* [Contorno triangular com pontas arredondadas (aprovado 21/11; alinhado simetrico DEC-044)] */
tri_rc = 48;           // raio das pontas (48: roda no curso maximo ainda nao encosta na lateral)
tri_d  = norm(lobo_c) + lobo_r - tri_rc;   // centro do arredondamento: ponta tangente ao lobulo
function ang_lobo(a) = a + atan2(lobo_c[1], lobo_c[0]);

/* [Impressora] */
max_peca = 240;        // Bambu Lab A1 propria (mesa 256): limite de peca 240 mm (antes 210, servico)

$fn = 72;

// ---------------- derivadas ----------------
roda_r   = roda_d/2;
y_motor0 = roda_l/2 + folga_adaptador;
y_placa  = y_motor0 + motor_l;          // placa encosta na traseira do motor
y_aba    = y_placa + placa_t;           // aba encosta na placa
z_base_topo = -(roda_r + folga_roda_base);
z_base   = z_base_topo - base_t;
r_tubo_ext = tubo_de/2;
R_min = R - curso;
z_tubo_fim = -sqrt(max(0, pow(roda_r + 1, 2) - pow(R_min - r_tubo_ext, 2)));
x_batente0 = placa_x1 + curso + batente_folga;     // face interna do batente
x_aba1     = x_batente0 + batente_l;               // fim da aba (com batente)

echo(str("R = ", R, " ; aperto = ", bola_d - 2*delta));
echo(str("placa y local = ", y_placa, "..", y_aba, " ; aba ", y_aba, "..", y_aba + aba_t));

assert(R_min - roda_r > 0);
assert(z_tubo_fim < -bola_d/2 + 11);

// ---------------- utilitarios ----------------
module em_cada_roda() { for (a = roda_ang) rotate([0,0,a]) children(); }
module furo_y(d, comp=0, h=60) {   // furo/rasgo atravessando em y, alongado em x
    rotate([-90,0,0]) hull() for (s=[-1,1]) translate([s*comp/2,0,0]) cylinder(d=d, h=h, center=true);
}

// ---------------- compradas ----------------
module bola(z=-11) { color("orange") translate([0,0,z]) sphere(d=bola_d); }
module roda(dx=0)  { color("DodgerBlue", 0.85) translate([R+dx,0,0]) rotate([-90,0,0]) cylinder(d=roda_d, h=roda_l, center=true); }
module motor(f=0, dx=0) { color("DimGray") translate([R+dx, y_motor0 + f, 0]) rotate([-90,0,0]) cylinder(d=motor_d, h=motor_l - 2*f); }
module parafuso_m3(l) { color("Silver") { cylinder(d=3, h=l); translate([0,0,-3]) cylinder(d=5.5, h=3); } }

// ---------------- placa do motor (move junto com o motor) ----------------
// moldura local: origem no eixo do motor (x = R), y = face da placa do lado do motor
module placa() {
    difference() {
        translate([placa_x0, 0, -placa_z]) cube([placa_x1 - placa_x0, placa_t, 2*placa_z]);
        // Par de furos exato em X (cruz_a = 16 -> +-8,0): usar M3 x 6 mm (3,8 mm PETG -> <= 2,2 mm no motor, < 4,0 mm bobina)
        for (sx = [-1, 1]) translate([sx * cruz_a/2, 0, 0]) {
            furo_y(furo_m3);
            translate([0, placa_t - 3.2, 0]) rotate([-90, 0, 0]) cylinder(d=cabeca_m3, h=4);
        }
        // Par de mini-rasgos em Z (cobre 16x16 e 16x19 sem folga lateral: z = +-8,0 .. +-9,5)
        for (sz = [-1, 1]) {
            hull() for (rz = [cruz_a/2, cruz_b/2]) translate([0, 0, sz * rz]) furo_y(furo_m3);
            hull() for (rz = [cruz_a/2, cruz_b/2]) translate([0, placa_t - 3.2, sz * rz]) rotate([-90, 0, 0]) cylinder(d=cabeca_m3, h=4);
        }
        furo_y(furo_centro);
        // insertos M3 dos 2 parafusos de fixacao (entram pelo lado da aba)
        for (p = fix_pos) translate([p[0], placa_t - ins_fix_p, p[1]]) rotate([-90,0,0]) cylinder(d=ins_fix_d, h=ins_fix_p + 1);
        // chanfro 45° na aresta superior-traseira (encaixa no rabo-de-andorinha 44° do trilho superior -> ZERO suporte em corpo e placa!)
        translate([placa_x0 - 1, placa_t, placa_z])
            rotate([0, 90, 0]) linear_extrude(placa_x1 - placa_x0 + 2)
            polygon([[-0.01, 0.01], [-0.01, -4.4], [4.4, 0.01]]);
        // marca de referencia na borda de fora (onde o parafuso encosta)
        translate([placa_x1 - 0.6, -1, -0.5]) cube([1, placa_t + 2, 1]);
    }
}

// ---------------- aba fixa (parte do corpo) ----------------
module aba() {
    difference() {
        union() {
            // chapa da aba
            translate([R + aba_x0, y_aba, z_base]) cube([x_aba1 - aba_x0, aba_t, aba_topo - z_base]);
            // batente: sobe da aba em direcao ao motor, cobrindo a espessura da placa
            translate([R + x_batente0, y_placa - 2, -10]) cube([batente_l, placa_t + 2 + 0.01, 20]);
            translate([R + x_batente0, y_placa - 2, z_base]) cube([batente_l, placa_t + 2 + 0.01, 10 - z_base - 20]);
            // trilho inferior: guia plana + mao-francesa 42° continua por baixo (ZERO overhang!)
            translate([R + aba_x0, y_aba - trilho_h, -placa_z - trilho_folga - trilho_w])
                cube([x_batente0 - aba_x0 + 0.01, trilho_h + 0.01, trilho_w]);
            let(z_tr_inf = -placa_z - trilho_folga - trilho_w, h_mf = trilho_h / tan(42))
            translate([R + aba_x0, y_aba, z_tr_inf + 0.01])
                rotate([0, 90, 0]) linear_extrude(x_batente0 - aba_x0 + 0.01)
                polygon([[0, 0], [0, -trilho_h], [h_mf, 0]]);
            // trilho superior: rabo-de-andorinha 44° (encosta na aba em z=17,11 -> sobe a 44° ate z=21,25: ZERO cantilever 90°!)
            let(z_tr_sup = placa_z + trilho_folga, h_sup = trilho_h / tan(44))
            translate([R + aba_x0, y_aba, z_tr_sup])
                rotate([0, 90, 0]) linear_extrude(x_batente0 - aba_x0 + 0.01)
                polygon([[-trilho_w, 0.01], [-trilho_w, -trilho_h], [0, -trilho_h], [h_sup, 0.01]]);
            // nervuras atras
            // nervura de fora junto ao batente; a borda segue o lado do triangulo
            for (x = [aba_x0 + nervura_t/2, x_batente0 - nervura_t/2]) translate([R + x, y_aba + aba_t, z_base])
                rotate([0,-90,0]) translate([0,0,-nervura_t/2])
                linear_extrude(nervura_t) polygon([[0,0],[aba_topo - z_base - 6,0],[0,14]]);
        }
        translate([R, y_aba, 0]) {
            // rasgos dos 2 parafusos de fixacao (M3)
            for (p = fix_pos) translate([p[0], 0, p[1]]) furo_y(furo_fix, 2*curso);
            // janela central com teto em gota 42° (acesso as cabecas da cruzeta 16x19, ZERO overhang no topo!)
            let(r_jan = max(22, furo_centro + 10) / 2, ag = 42)
            union() {
                furo_y(2*r_jan, 2*curso);
                hull() for (sx = [-1, 1]) translate([sx*curso, 0, 0])
                    rotate([-90, 0, 0]) linear_extrude(60, center=true)
                    polygon([[0, -r_jan/sin(ag)], [-r_jan*cos(ag), -r_jan*sin(ag)], [r_jan*cos(ag), -r_jan*sin(ag)]]);
            }
        }
        // previsao da capa: 2 insertos M3 no topo da aba
        if (capa_inserto) for (x=[aba_x0 + 8, x_aba1 - 8]) translate([R + x, y_aba + aba_t/2, aba_topo - inserto_p]) cylinder(d=inserto_d, h=inserto_p + 1);
        // inserto M3 do parafuso de regulagem (radial, entra por fora do batente)
        translate([R + x_batente0 - 1, y_placa + placa_t/2, 0]) rotate([0,90,0]) cylinder(d=ins_fix_d, h=batente_l + 2);
    }
}

module pegada_aba() {
    translate([R + aba_x0, y_placa - 2, 0]) square([x_aba1 - aba_x0, (y_aba + aba_t + 14) - (y_placa - 2)]);
}

module corpo() {
    intersection() { corpo_bruto(); translate([0,0,-200]) linear_extrude(400) triangulo(0); }
}
module corpo_bruto() {
    difference() {
        union() {
            translate([0,0,z_base]) cylinder(d=tubo_de, h=z_tubo_fim - z_base);
            translate([0,0,z_base]) linear_extrude(base_t)
                triangulo(0);   // base no mesmo contorno da capa (alinhada com o triangulo)
            em_cada_roda() aba();
        }
        translate([0,0,z_base - 1]) cylinder(d=tubo_di, h=200);
        translate([0,0,z_tubo_fim - 2]) cylinder(d1=tubo_di, d2=tubo_di + 4, h=2.01);
        translate([0,0,ir_z]) rotate([0,0,ir_ang]) rotate([0,90,0]) cylinder(d=ir_d, h=tubo_de + 2, center=true);
        for (a=[30,150,270]) rotate([0,0,a]) translate([30.5, 0, z_base - 1]) cylinder(d=4.0, h=7.5); // DEC-024: alinhado a r_furo_flange = 30,5 mm em 91_camara_v1
        // previsao: passagem do cabo da capa/LED
        rotate([0,0,30]) translate([tubo_de/2 + 18, 0, z_base - 1]) cylinder(d=furo_cabo_led, h=base_t + 2);
        // 22/11: passagem do feixe principal (12 V + cabos de rede), embaixo, vindo pela parte de baixo do tubo movel
        rotate([0,0,270]) translate([tubo_de/2 + 18, 0, z_base - 1]) cylinder(d=furo_feixe, h=base_t + 2);
    }
}

// ---------------- conjunto de uma roda (move junto: roda + motor + placa) ----------------
module modulo_roda(dx=0, e=0) {
    // e = afastamento para a vista explodida (0 = montado)
    translate([0, -e, 0]) { roda(dx); motor(0, dx); color("Gold") translate([R + dx, y_placa, 0]) placa(); }
    // 2 parafusos de fixacao: entram por tras da aba e roscam nos insertos da placa
    for (p = fix_pos) translate([R + dx + p[0], y_aba + aba_t + 0.01 + e, p[1]]) rotate([90,0,0]) parafuso_m3(12);
    // parafuso de regulagem: rosca no inserto do batente; a ponta encosta na borda da placa
    translate([R + x_aba1 + 0.01 + e, y_placa + placa_t/2, 0]) rotate([0,-90,0]) parafuso_m3(batente_l + curso + batente_folga - dx);
}

module gabarito() {
    d_aperto = bola_d - 2*delta_gabarito;
    comp_guia = 22;
    difference() {
        union() {
            cylinder(d=tubo_di - 2*folga_encaixe, h=comp_guia);
            translate([0,0,comp_guia]) cylinder(d=d_aperto, h=-z_tubo_fim + 8);
            translate([0,0,-4]) cylinder(d=tubo_di + 12, h=4);
        }
        // Gravacao 0,4 mm (2 camadas de 0,20 mm) na base plana p/ leitura nitida na PEI texturizada
        translate([0,0,-4.2]) linear_extrude(0.6) mirror([1,0,0]) text(str(d_aperto), size=6, halign="center", valign="center");
    }
}

// ---------------- saidas ----------------
if (peca == "montagem") {
    color("Gainsboro") corpo();
    bola();
    em_cada_roda() modulo_roda();
}
if (peca == "explodido" || peca == "ajuste") {   // uma roda (a de 330 graus) vista no proprio referencial
    e = (peca == "explodido") ? 22 : 0;
    color("Gainsboro") { aba(); translate([R + aba_x0, y_placa - 2, z_base]) cube([x_aba1 - aba_x0, y_aba + aba_t - y_placa + 2, base_t]); }
    modulo_roda(0, e);
    if (peca == "ajuste") { // pino do gabarito no lugar da bola
        color("Tomato") translate([0,0,-15]) cylinder(d=bola_d - 2*delta_gabarito, h=30);
    }
}
if (peca == "corpo")    translate([0,0,-z_base]) corpo();
if (peca == "placa")    rotate([90,0,0]) placa();   // face do motor plana em Z=0; rebaixos e insertos p/ cima (ZERO suporte!)
if (peca == "gabarito") translate([0,0,4]) gabarito();
if (peca == "colisao") {
    for (dx = [-curso, curso]) {
        for (i=[0:2]) for (j=[0:2]) if (i != j) intersection() {
            rotate([0,0,roda_ang[i]]) { roda(dx); motor(0.2, dx); }
            rotate([0,0,roda_ang[j]]) { roda(dx); motor(0.2, dx); }
        }
        intersection() { corpo(); em_cada_roda() { roda(dx); motor(0.2, dx); translate([R+dx, y_placa+0.2, 0]) scale([1,(placa_t-0.4)/placa_t,1]) placa(); } }
    }
}

// vista do trilho: aba + placa afastada, sem motor e roda
if (peca == "trilho") {
    color("Gainsboro") { aba(); translate([R + aba_x0, y_placa - 2, z_base]) cube([x_aba1 - aba_x0, y_aba + aba_t - y_placa + 2, base_t]); }
    color("Gold") translate([R, y_placa - 30, 0]) placa();
    translate([R + x_aba1 + 0.01, y_placa + placa_t/2, 0]) rotate([0,-90,0]) parafuso_m3(batente_l + curso + batente_folga);
}


module lobo_2d(o) { translate(lobo_c) circle(r=lobo_r + o, $fn=120); }
module triangulo(o) { hull() for (a = roda_ang) rotate([0,0,ang_lobo(a)]) translate([tri_d,0]) circle(r=tri_rc + o, $fn=96); }
module trilobo(o) { union() { circle(r=cubo_r + o, $fn=120); em_cada_roda() lobo_2d(o); } }

// ======================= CAPA (fase futura) — triangulo com pontas arredondadas =======================
// Aprovada pelo Allan em 21/11/2026. Frente plana, borda arredondada, 3 tercos
// (emendas no meio dos lados) + disco central com a saida e os 3 LEDs.
// (22/11: layout final da frente = disco O 84 com anel de LED 72/54 + aro na boca: ver claude/cad/estetica.scad)
capa_borda_r = 10;     // arredondamento da borda da frente
disco_d      = 84;     // furo da frente para o disco central
pos_parafusos_capa = [ for (a = roda_ang) for (x = [aba_x0 + 8, x_aba1 - 8])
    let(p = [R + x, y_aba + aba_t/2]) [p[0]*cos(a) - p[1]*sin(a), p[0]*sin(a) + p[1]*cos(a)] ];
module capa_solida(o) {   // triangulo extrudado com borda frontal R10 + chanfro tangente C1 44° (ZERO overhang > 45° em capa_imp!)
    zf   = capa_z1 - capa_parede + o;             // frente (o = capa_parede -> face externa z = 45,0)
    angc = 44;                                    // angulo maximo na borda frontal (<= 44° -> ZERO suporte / ZERO azul!)
    z_c  = capa_borda_r * (1 - sin(angc));        // altura do trecho chanfrado 44° (~3,05 mm junto a mesa)
    dr_c = capa_borda_r * (1 - cos(angc));        // recuo radial no ponto tangente (~2,81 mm)
    dr_f = dr_c + z_c * tan(angc);                // recuo radial total na face frontal zf (~5,76 mm)
    hull() {
        translate([0, 0, z_base - 1]) linear_extrude(0.01) triangulo(capa_folga + o);
        for (t = [0:4:angc]) translate([0, 0, zf - capa_borda_r + capa_borda_r*sin(t)])
            linear_extrude(0.01) triangulo(capa_folga + o - capa_borda_r + capa_borda_r*cos(t));
        translate([0, 0, zf - 0.01]) linear_extrude(0.01) triangulo(capa_folga + o - dr_f);
    }
}
module capa_inteira() {
    difference() {
        union() {
            difference() { capa_solida(capa_parede); capa_solida(0); }
            for (p = pos_parafusos_capa) translate([p[0], p[1], aba_topo + 0.2]) cylinder(d=9, h=capa_z1 - aba_topo - 0.3);
        }
        translate([0,0,capa_z1 - 10]) cylinder(d=disco_d, h=20);          // furo do disco central
        for (p = pos_parafusos_capa) translate([p[0], p[1], aba_topo - 1]) {
            cylinder(d=3.4, h=60);
            translate([0,0,capa_z1 - aba_topo + 1 - 2]) cylinder(d1=3.4, d2=7, h=2.01);
        }
        // ventilacao: fendas na lateral, na frente de cada motor
        for (a = roda_ang) rotate([0,0,a + 32]) for (k=[-3:3]) rotate([0,0,k*4.5])
            translate([60, -1.5, -25]) cube([80, 3, 34]);
        translate([0,0,z_base - 50]) cylinder(r=300, h=50 - 0.5);       // aberta atras
    }
}
module disco_frente() {   // peca 4: disco plano com saida, anel e LEDs; aba atras segura no furo
    difference() {
        union() {
            translate([0,0,capa_z1 - capa_parede]) cylinder(d=disco_d - 0.4, h=capa_parede);
            translate([0,0,capa_z1 - capa_parede - 2]) cylinder(d=disco_d + 8, h=2);   // aba de apoio por dentro
            translate([0,0,capa_z1]) difference() { cylinder(d=capa_saida_d + 12, h=3); translate([0,0,-1]) cylinder(d=capa_saida_d, h=5); }
        }
        translate([0,0,-1]) cylinder(d=capa_saida_d, h=200);
        for (a = led_ang) rotate([0,0,a]) translate([led_r, 0, capa_z1 - 10]) hull() for (s=[-1,1]) translate([s*5,0,0]) cylinder(d=5, h=20);
    }
}
module capa_terco(i) {    // setor centrado na ponta i, emendas no meio dos lados
    a = ang_lobo(roda_ang[i]);
    intersection() {
        capa_inteira();
        rotate([0,0,a - 60]) linear_extrude(height=400, center=true) polygon([[0,0], for (t=[0:10:120]) 400*[cos(t), sin(t)]]);
    }
}
cores_capa = ["SlateGray", "LightSlateGray", "DarkGray"];
if (peca == "capa") {
    color("Gainsboro") render() corpo();
    bola();
    em_cada_roda() modulo_roda();
    for (i=[0:2]) color(cores_capa[i]) render() capa_terco(i);
    color("#333333") render() disco_frente();
    for (a = led_ang) color("OrangeRed") rotate([0,0,a]) translate([led_r, 0, capa_z1 - 1]) hull() for (s=[-1,1]) translate([s*5,0,0]) cylinder(d=4.6, h=1.5);
}
if (peca == "capa_explodida") {
    for (i=[0:2]) let(a = ang_lobo(roda_ang[i])) color(cores_capa[i]) translate([30*cos(a), 30*sin(a), 0]) render() capa_terco(i);
    color("#333333") translate([0,0,35]) render() disco_frente();
    color("Gainsboro") render() corpo();
    em_cada_roda() modulo_roda();
}
if (peca == "capa_lateral") capa_terco(0);
if (peca == "capa_frente") disco_frente();
if (peca == "colisao_capa") for (dx=[-curso, curso]) intersection() { union() { capa_inteira(); disco_frente(); } union() { corpo(); em_cada_roda() { roda(dx); motor(0, dx); translate([R+dx, y_placa, 0]) placa(); } } }

if (peca == "teste_contorno") linear_extrude(1) difference() { trilobo(0); triangulo(0); }
if (peca == "teste_corte") difference() { corpo_bruto(); translate([0,0,-200]) linear_extrude(400) triangulo(0); }
if (peca == "corpo_contorno") { color("Gainsboro") render() corpo(); %translate([0,0,z_base]) linear_extrude(1) triangulo(0); }
