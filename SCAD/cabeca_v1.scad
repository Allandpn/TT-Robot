// =====================================================================
// Robo de tenis de mesa - CABECA v1 (item 1.4, parte 1)
// Corpo da cabeca: tubo guia + base + 3 abas de motor com rasgos radiais
// + gabarito de aperto + previa de montagem (bola, rodas, motores).
// Unidades: mm. Base: claude/geometria-cabeca.md v1.1
//
// Sistema de coordenadas:
//   z = eixo da bola (a bola sai para +z); z = 0 e o plano das rodas.
//   Rodas a 120 graus: 90 (em cima), 210 e 330 (embaixo).
//   Pivo da mira (centro da bola na camara) em z = -L.
//
// Como usar: escolha "peca" abaixo e aperte F5 (previa) ou F6 (render).
//   "montagem" -> previa com bola, rodas e motores (nao imprimir)
//   "corpo"    -> peca para imprimir (de pe, base na mesa)
//   "gabarito" -> pino-padrao do aperto (delta_gabarito)
//   "colisao"  -> mostra so as sobreposicoes entre rodas/motores/corpo
//                 (vazio = sem colisao)
// =====================================================================

peca = "montagem"; // [montagem, corpo, gabarito, colisao]

/* [Bola] */
bola_d = 40.0;

/* [Rodas - Kyosho 36237 (conferir quando chegar)] */
roda_d = 64;
roda_l = 26;
delta  = 1.25;       // compressao da espuma em cada roda (aperto)
// distancia eixo da bola -> eixo da roda
R = bola_d/2 + roda_d/2 - delta;   // 50.75 com delta 1.25
roda_ang = [90, 210, 330];

/* [Motor A2212 (conferir)] */
motor_d   = 27.5;
motor_l   = 30;
folga_adaptador = 4;   // roda -> frente do motor (adaptador de helice)
cruz_a    = 16;        // par de furos no eixo radial
cruz_b    = 19;        // par de furos no eixo z
furo_m3   = 3.4;
furo_centro = 12;      // passagem do eixo/anel traseiro do motor

/* [Corpo] */
parede     = 3;
tubo_di    = 42;               // tubo guia (folga solta, como o Rhea)
tubo_de    = tubo_di + 2*parede;
curso      = 3;                // regulagem radial +/- (rasgos)
aba_t      = 5;                // espessura da aba do motor
aba_meia_l = 22;               // meia largura da aba (direcao radial)
aba_topo   = 20;               // aba sobe ate z = +aba_topo
folga_roda_base = 4;           // roda -> topo da base
base_t     = 5;
nervura_t  = 4;
L          = 60;               // pivo -> plano das rodas (referencia)

/* [Sensor IR] */
ir_d   = 5.2;
ir_z   = -30;
ir_ang = 0;                    // atravessa 0 -> 180 graus (longe das rodas)

/* [Gabarito] */
delta_gabarito = 1.25;         // imprimir 0.75 / 1.25 / 1.75 / 2.25
folga_encaixe  = 0.25;

/* [Impressora] */
max_peca = 200;               // toda peca cabe em 20 x 20 x 20 cm

$fn = 96;

// ---------------- grandezas derivadas ----------------
roda_r   = roda_d/2;
y_motor0 = roda_l/2 + folga_adaptador;      // frente do motor (lado +y local)
y_aba    = y_motor0 + motor_l;              // face da aba encostada no motor
z_base_topo = -(roda_r + folga_roda_base);  // topo da base
z_base   = z_base_topo - base_t;
// ate onde o tubo pode subir sem tocar nas rodas (roda com o maior curso para dentro)
r_tubo_ext = tubo_de/2;
R_min = R - curso;
z_tubo_fim = -sqrt(max(0, pow(roda_r + 1, 2) - pow(R_min - r_tubo_ext, 2)));

echo(str("R = ", R, " mm ; aperto = ", bola_d - 2*delta, " mm"));
echo(str("tubo termina em z = ", z_tubo_fim, " ; base em z = ", z_base, ".. ", z_base_topo));
echo(str("aba em y local = ", y_aba, " .. ", y_aba + aba_t));

assert(R_min - roda_r > 0, "roda invade o eixo da bola no curso minimo");
assert(z_tubo_fim < -bola_d/2 + 11, "tubo sobe demais: a bola precisa ser pega ~11 mm antes do plano");
// envelope do corpo visto de cima (raio do canto mais distante da aba)
r_canto = norm([R + aba_meia_l, y_aba + aba_t + nervura_t + 4]);
echo(str("corpo cabe num circulo de diametro ", 2*r_canto, " mm"));
assert(2*r_canto <= max_peca + 30, "corpo pode passar de 20 cm - conferir");
assert(aba_meia_l >= curso + cruz_a/2 + 4, "aba estreita demais para os rasgos");

// ---------------- utilitarios ----------------
module em_cada_roda() { for (a = roda_ang) rotate([0,0,a]) children(); }
// moldura local da roda: x = radial, y = tangencial (lado do motor), z = eixo da bola
module rasgo(d, comp) {   // rasgo ao longo de x local, atravessando a aba (eixo y)
    rotate([-90,0,0]) hull() for (s=[-1,1]) translate([s*comp/2,0,0]) cylinder(d=d, h=40, center=true);
}

// ---------------- pecas compradas (previa) ----------------
module bola(z=-11) { color("orange") translate([0,0,z]) sphere(d=bola_d); }
module roda()  { color("DodgerBlue", 0.8) translate([R,0,0]) rotate([-90,0,0]) cylinder(d=roda_d, h=roda_l, center=true); }
module motor(f=0) { color("DimGray") translate([R, y_motor0 + f, 0]) rotate([-90,0,0]) cylinder(d=motor_d, h=motor_l - 2*f); }

// ---------------- corpo ----------------
module pegada_aba() {  // contorno da aba visto de cima (para a base)
    translate([R - aba_meia_l, y_aba - 6, 0]) square([2*aba_meia_l, aba_t + 6 + nervura_t + 4]);
}

module aba() {
    difference() {
        union() {
            translate([R - aba_meia_l, y_aba, z_base])
                cube([2*aba_meia_l, aba_t, aba_topo - z_base]);
            // 2 nervuras atras da aba (lado de fora), nas bordas
            for (s=[-1,1]) translate([R + s*(aba_meia_l - nervura_t/2), y_aba + aba_t, z_base])
                rotate([0,-90,0]) translate([0,0,-nervura_t/2])
                linear_extrude(nervura_t) polygon([[0,0],[aba_topo - z_base - 6,0],[0,14]]);
        }
        // rasgos radiais: furos da cruzeta e passagem central
        translate([R, y_aba, 0]) {
            for (s=[-1,1]) translate([s*cruz_a/2, 0, 0]) rasgo(furo_m3, 2*curso);
            for (s=[-1,1]) translate([0, 0, s*cruz_b/2]) rasgo(furo_m3, 2*curso);
            rasgo(furo_centro, 2*curso);
        }
    }
}

module corpo() {
    difference() {
        union() {
            // tubo guia
            translate([0,0,z_base]) cylinder(d=tubo_de, h=z_tubo_fim - z_base);
            // base: envolve o tubo e as 3 pegadas das abas
            translate([0,0,z_base]) linear_extrude(base_t)
                hull() { circle(d=tubo_de + 10); em_cada_roda() pegada_aba(); }
            em_cada_roda() aba();
        }
        // furo da bola, com chanfro de entrada
        translate([0,0,z_base - 1]) cylinder(d=tubo_di, h=200);
        translate([0,0,z_tubo_fim - 2]) cylinder(d1=tubo_di, d2=tubo_di + 4, h=2.01);
        // sensor IR atravessando o tubo
        translate([0,0,ir_z]) rotate([0,0,ir_ang]) rotate([0,90,0]) cylinder(d=ir_d, h=tubo_de + 2, center=true);
        // alivio na base entre as abas (sob cada roda nao ha nada; deixa passar ar/cabos)
        em_cada_roda() translate([R + 8, 0, z_base - 1]) cylinder(d=24, h=base_t + 2);
        // 3 furos M3 para a camara/tubo movel (parte 3) por baixo
        for (a=[30,150,270]) rotate([0,0,a]) translate([tubo_de/2 + 5, 0, z_base - 1]) cylinder(d=4.0, h=7.5); // inserto M3
    }
}

// ---------------- gabarito de aperto ----------------
// Pino com o diametro de aperto (bola - 2*delta) no plano das rodas,
// guiado pelo tubo. Ajustar as 3 rodas ate encostarem no pino.
module gabarito() {
    d_aperto = bola_d - 2*delta_gabarito;
    comp_guia = 22;
    difference() {
        union() {
            cylinder(d=tubo_di - 2*folga_encaixe, h=comp_guia);              // guia no tubo
            translate([0,0,comp_guia]) cylinder(d=d_aperto, h=-z_tubo_fim + 8); // pino de aperto
            translate([0,0,-4]) cylinder(d=tubo_di + 12, h=4);                  // batente na base
        }
        translate([0,0,-5]) linear_extrude(1.2) mirror([1,0,0])
            text(str(d_aperto), size=6, halign="center", valign="center");
    }
}

// ---------------- saidas ----------------
if (peca == "montagem") {
    color("Gainsboro") corpo();
    bola();
    em_cada_roda() { roda(); motor(); }
    %translate([0,0,-L]) sphere(d=4); // marca do pivo
}
if (peca == "corpo")    translate([0,0,-z_base]) corpo();
if (peca == "gabarito") gabarito();
if (peca == "colisao") {
    // cada par roda/motor contra o corpo e contra os vizinhos
    for (i=[0:2]) for (j=[0:2]) if (i != j) intersection() {
        rotate([0,0,roda_ang[i]]) { roda(); motor(0.2); }
        rotate([0,0,roda_ang[j]]) { roda(); motor(0.2); }
    }
    intersection() { corpo(); em_cada_roda() { roda(); motor(0.2); } }
}
