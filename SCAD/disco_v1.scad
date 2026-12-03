// =====================================================================
// Robo de tenis de mesa - DISCO DOSADOR v1 (RASCUNHO GROSSO) - 22/11/2026
// Dois discos finos: BASE FIXA (madeira, piso) + DISCO DE CIMA giratorio
// (impresso, na meia altura da bola) com 2 cavidades; a bola cai na
// cavidade e a face inclinada (espiral a 30 graus) empurra ela pelo furo.
// Unidades: mm. z = 0 e a face de cima da base fixa.
// peca: "montagem" | "disco" | "dxf2d"
// =====================================================================
peca = "montagem";

/* [Bola e cesto] */
bola_d    = 40;
R_cesto   = 117;     // metade do diametro interno (~234, conferir)
R_disco   = 115;     // folga de 2 mm para a parede

/* [Disco de cima — versao mista MDF 5 mm + PETG (DEC-029)] */
t         = 5;       // espessura da chapa MDF 5 mm (antes 6; face de baixo em gap = 17,5)
dome_h    = 9;       // altura da cupula acima da chapa
r_dome    = 70;      // a cupula comeca aqui; de r_dome para fora e plano
r_topo    = 20;      // raio do topo plano da cupula
r_hub     = 14;      // cubo central
n_estrias = 12;      // estrias na cupula (agitam as bolas ao girar); 0 = sem estrias
curva     = 20;      // angulo da estria com o raio (graus): 0 = radial; 20 = curva varrida para tras
estria_w  = 3;       // largura da estria
estria_h  = 2.5;     // altura acima da cupula
estria_r0 = 8;       // raio onde comecam (a parte plana r > r_dome fica lisa para a bola cair na cavidade)
r_fix_sand = 20;     // raio dos 3 parafusos M3 do sanduiche cupula/MDF/cubo

/* [Cavidade] */
xc        = 95;      // centro do arco do fundo (raio)
r_arco    = 22;      // fundo R22 -> largura 44
a_face    = 30;      // inclinacao da face de empurrao em relacao ao giro (graus)
ponta_r   = 1.5;     // ponta da cunha ~3 mm de largura (MDF 5 mm endurecido com cola/CA)
canto_r   = 2;       // raio dos cantos internos

/* [Saida] */
furo_d    = 50;
furo_z    = 25;      // centro do furo acima da base fixa

// ---------------- derivados ----------------
gap   = bola_d/2 - t/2;                 // face de baixo do disco de cima (17,5 mm p/ t=5)
k     = tan(90 - a_face);               // espiral logaritmica: angulo constante com a tangente
alfa0 = 175.6;                          // onde a face encontra o arco do fundo
P0    = [xc + r_arco*cos(alfa0), r_arco*sin(alfa0)];
r0    = norm(P0);
ph0   = atan2(P0[1], P0[0]);
function ph(r) = ph0 - k*ln(r/r0)*180/PI;   // angulo (graus) da face no raio r
r_fim = 128;
n_f   = 24;
face  = [for (i=[0:n_f]) let(r = r0 + (r_fim-r0)*i/n_f, a = ph(r)) [r*cos(a), r*sin(a)]];
ph_f  = ph(r_fim);
ph_L  = atan2(r_arco, 140);
fora  = [for (a=[ph_f : (ph_L-ph_f)/12 : ph_L+0.001]) [140*cos(a), 140*sin(a)]];
arco  = [for (a=[90 : (alfa0-90)/16 : alfa0+0.001]) [xc + r_arco*cos(a), r_arco*sin(a)]];
cav   = concat(face, fora, [[140, r_arco]], arco);

// angulo da ponta (borda) e fim do curso da bola, no referencial do disco
ph_tip = ph(R_disco);
echo(str("ponta da cunha no angulo ", ph_tip, " graus; recuo angular ~", ph0 - ph_tip, " graus"));

module cavidade2d() { polygon(cav); }

module disco2d() {
    offset(r = -canto_r) offset(delta = canto_r)          // cantos internos (concavos)
    offset(r = ponta_r) offset(delta = -ponta_r)          // ponta da cunha arredondada (~3 mm)
    difference() {
        circle(r = R_disco, $fn = 240);
        for (a = [0, 180]) rotate(a) cavidade2d();
        circle(r = 4, $fn = 32);                          // centro de referencia
        for (a = [0, 120, 240]) rotate(a) translate([r_fix_sand, 0]) circle(d = 3.4, $fn = 20);
    }
}

// estrias em espiral (angulo constante "curva" com o raio), varridas PARA TRAS do giro
function z_dome(r) = r <= r_topo ? dome_h : dome_h * (r_dome - r) / (r_dome - r_topo);
function th_e(r)   = -tan(curva) * ln(r / estria_r0) * 180 / PI;
module estrias() {
    z0 = gap + t;
    r1 = r_dome - 2;
    n  = 16;
    pts = [for (i = [0:n]) let(r = estria_r0 + (r1 - estria_r0) * i / n) [r, th_e(r), z_dome(r)]];
    for (k = [0 : n_estrias-1]) rotate(k * 360 / n_estrias)
        for (i = [0 : n-1]) hull() for (p = [pts[i], pts[i+1]])
            translate([p[0]*cos(p[1]), p[0]*sin(p[1]), z0 + p[2] - 1.5])
                cylinder(d = estria_w, h = estria_h + 1.5, $fn = 16);
}

// Cupula separada imprimivel em PETG (com 3 furos escareados M3 p/ sanduiche com o MDF e cubo)
module cupula_separada() {
    difference() {
        union() {
            rotate_extrude($fn = 120) polygon([[0,0],[r_dome,0],[r_topo,dome_h],[0,dome_h]]);
            if (n_estrias > 0) translate([0, 0, -(gap + t)]) estrias();
        }
        for (a = [0, 120, 240]) rotate(a) translate([r_fix_sand, 0, -1]) {
            cylinder(d = 3.4, h = dome_h + 4, $fn = 20);
            translate([0, 0, dome_h - 1.5]) cylinder(d1 = 3.4, d2 = 6.4, h = 2.0, $fn = 20);
        }
    }
}

// Gabarito fino (2 mm, PLA) para riscar as 2 cavidades e furos no prato de bolo de MDF 25 cm
module gabarito_mdf() {
    linear_extrude(height = 2.0) disco2d();
}

module disco_cima() {
    color("SteelBlue") {
        translate([0,0,gap]) linear_extrude(height = t) disco2d();
        translate([0,0,gap+t]) cupula_separada();
        cylinder(r = r_hub, h = gap + 0.01, $fn = 60);
    }
}

module base_fixa() {
    color("BurlyWood") translate([0,0,-t]) difference() {
        cylinder(r = R_disco, h = t, $fn = 240);
        translate([0,0,-1]) cylinder(r = 5, h = t + 2, $fn = 32);
    }
}

module parede_cesto() {
    color("Gainsboro", 0.55) rotate([0,0,-80]) difference() {
        rotate_extrude(angle = 160, $fn = 240) translate([R_cesto,0]) square([3, 70]);
        rotate([0,0,80]) translate([R_cesto-5, 0, furo_z]) rotate([0,90,0]) cylinder(d = furo_d, h = 12, $fn = 64);
    }
}

// fim do curso da bola, no referencial do disco (calculado a mao: contato na ponta + 20 mm na normal)
tip_pt  = [R_disco*cos(ph_tip), R_disco*sin(ph_tip)];
rh      = [cos(ph_tip), sin(ph_tip)];
th      = [-sin(ph_tip), cos(ph_tip)];
n_ponta = [cos(a_face)*rh[0] + sin(a_face)*th[0], cos(a_face)*rh[1] + sin(a_face)*th[1]];
fim_loc = tip_pt + (bola_d/2) * n_ponta;
ang_fim = atan2(fim_loc[1], fim_loc[0]);
echo(str("bola no fim: r = ", norm(fim_loc), " angulo ", ang_fim));

module montagem() {
    base_fixa();
    rotate([0,0,-ang_fim]) {          // gira o disco para a bola do fim ficar no eixo do furo (+x)
        disco_cima();
        // bola no inicio (na cavidade, encostada na parede do cesto)
        color("Orange") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 60);
    }
    // bola no fim do curso (fantasma), no furo
    color("Orange", 0.35) translate([norm(fim_loc), 0, bola_d/2]) sphere(d = bola_d, $fn = 60);
    parede_cesto();
}

if (peca == "montagem")     montagem();
else if (peca == "disco")   disco_cima();
else if (peca == "dxf2d")   disco2d();
else if (peca == "cupula")  cupula_separada();
else if (peca == "gabarito") gabarito_mdf();
