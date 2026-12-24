// =====================================================================
// Robo de tenis de mesa - CAMARA DE TRANSFERENCIA v1 (item 1.4, parte 2)
// Nariz fixo (com funil 47,5 -> 42) + tubo movel (concha + flange no corpo)
// + ajuste no corpo v2 (ressaltos dos insertos + rebaixo de centragem).
// Base: claude/proxima-sessao-cad.md (21/11/2026): L = 100, desvio 35 graus.
//
// Coordenadas da cabeca (iguais a v2): z = eixo da bola, z = 0 plano das
// rodas, pivo em z = -L. u = z + L (coordenada a partir do pivo).
// Inclinacao = rotacao em x; giro = rotacao em y (em volta do pivo).
//
// peca: "corte" | "nariz" | "tubo" | "corpo_v3" | "teste_*" (ver no fim)
// =====================================================================
include <04_cabeca_v2.scad>

peca = "corte";
L = 100;                 // aprovado pelo Allan em 21/11 (antes 60)
tilt = 0;                // inclinacao (graus) para as vistas
giro = 0;

/* [Camara] */
desvio   = 35;           // desvio combinado de projeto
r_furo   = tubo_di/2;    // 21
r_bola_t = 19.9;         // bola para os testes (20 - 0,1 de tolerancia numerica)
Rn       = 23;           // esfera do nariz (fixo, por dentro)
Rs       = 24;           // concha do tubo movel (folga 1)
beta     = 65;           // borda de tras do tubo movel: cone de 65 graus a partir da frente
gama     = 77;           // limite do nariz fixo: cone de 77 graus a partir de tras
r_ext    = 27;           // raio externo do tubo movel (Ø 54)
r_nariz  = 25;           // raio externo do nariz (Ø 50): folga para as orelhas no giro
u_flange = L + z_base;   // 59: base do corpo, medida a partir do pivo
flange_r = 35.5;         // DEC-024 (23/11): Ø 71 (antes 66) para afastar furos da parede do tubo
r_furo_flange = 30.5;    // DEC-024: antes tubo_de/2 + 5 = 29 (poco Ø 6,2 mordia 1,1 mm na parede r=27)
flange_t = 4;
espiga_h = 1.4;          // entra no rebaixo da base do corpo
rebaixo_d = 2*r_ext + 0.5;
rebaixo_h = 1.5;

/* [Funil (vai para a placa fixa no item 4)] */
r_cano   = 47.5/2;       // DI do cano DN 50
u_tras   = -45;
u_funil0 = -42;
u_funil1 = -32;

// ponto do labio do nariz: chanfro (limite de 35 graus) encontrando a esfera Rn
function chanfro_u(r) = (r*cos(desvio) - 20)/sin(desvio);
labio = let(rs=[for (i=[0:400]) 21 + i*0.005], ok=[for (r=rs) if (r*r + pow(chanfro_u(r),2) <= Rn*Rn) r]) ok[len(ok)-1];
echo(str("labio do nariz: r = ", labio, " u = ", chanfro_u(labio)));
t_labio = atan2(labio, -chanfro_u(labio));   // angulo a partir de tras

module nariz_2d() {
    polygon(concat(
        [[r_furo, u_funil1], [r_furo, chanfro_u(r_furo)], [labio, chanfro_u(labio)]],
        [for (t=[t_labio:-1:gama]) [Rn*sin(t), -Rn*cos(t)]],
        [[r_nariz, -r_nariz/tan(gama)], [r_nariz, u_tras], [r_cano, u_tras], [r_cano, u_funil0]]
    ));
}
module tubo_2d() {
    a0 = sqrt(Rs*Rs - r_furo*r_furo);   // onde a concha encontra o furo
    t0 = asin(r_furo/Rs);
    polygon(concat(
        [[r_furo, a0]],
        [for (t=[t0:1:beta]) [Rs*sin(t), Rs*cos(t)]],
        [[r_ext, r_ext/tan(beta)], [r_ext, u_flange - flange_t], [flange_r, u_flange - flange_t],
         [flange_r, u_flange], [r_ext, u_flange], [r_ext, u_flange + espiga_h], [r_furo, u_flange + espiga_h]]
    ));
}
module no_pivo() { translate([0,0,-L]) children(); }
module nariz() { no_pivo() rotate_extrude($fn=120) nariz_2d(); }
module tubo() {
    no_pivo() difference() {
        rotate_extrude($fn=120) tubo_2d();
        for (a=[30,150,270]) rotate([0,0,a]) translate([r_furo_flange, 0, 0]) {
            cylinder(d=3.4, h=200);
            translate([0,0,u_flange - flange_t - 1]) cylinder(d=6.2, h=1 + 2);   // cabeca do M3 por baixo
        }
    }
}
// corpo v2 + 3 ressaltos (insertos M3 com 8 mm) + rebaixo de centragem
module corpo_v3() {
    difference() {
        union() {
            corpo();
            for (a=[30,150,270]) rotate([0,0,a]) translate([r_furo_flange, 0, z_base + base_t - 0.01]) cylinder(d=9, h=3);
        }
        for (a=[30,150,270]) rotate([0,0,a]) translate([r_furo_flange, 0, z_base - 1]) cylinder(d=4.0, h=base_t + 3 + 0.5);
        translate([0,0,z_base - 0.01]) cylinder(d=rebaixo_d, h=rebaixo_h + 0.01);
    }
}
module mira(t=tilt, g=giro) { no_pivo() rotate([0,g,0]) rotate([t,0,0]) translate([0,0,L]) children(); }
module caminho_fixo()  { no_pivo() hull() { sphere(r=r_bola_t); translate([0,0,u_tras]) sphere(r=r_bola_t); } }
module caminho_movel() { no_pivo() hull() { sphere(r=r_bola_t); translate([0,0,L]) sphere(r=r_bola_t); } }
module cabeca_envelope() { corpo_v3(); capa_solida(capa_parede); }

// ---------------- vistas ----------------
module meia(cor, a=1) { color(cor, a) intersection() { children(); translate([-300,-300,-300]) cube([300,600,600]); } }
// para as imagens: eixo da bola na horizontal (para a direita), cima para cima
module de_lado() { multmatrix([[0,0,1,0],[-1,0,0,0],[0,1,0,0],[0,0,0,1]]) children(); }
if (peca == "corte") de_lado() {
    meia("Gainsboro") nariz();
    mira() { meia("MediumAquamarine") tubo(); meia("LightSteelBlue") corpo_v3(); meia("SlateGray", 0.25) capa_solida(capa_parede); em_cada_roda() { roda(); } }
    no_pivo() color("orange") sphere(r=20);
    mira() color("orange", 0.5) translate([0,0,-11]) sphere(r=20);
}
if (peca == "nariz")    rotate_extrude($fn=120) nariz_2d();
if (peca == "tubo")     translate([0,0,L - u_flange - espiga_h]) rotate([180,0,0]) tubo();
if (peca == "corpo_v3") translate([0,0,-z_base]) corpo_v3();

// ---------------- testes (cada um deve dar objeto VAZIO) ----------------
if (peca == "teste_nariz_tubo")     intersection() { nariz(); mira() tubo(); }
if (peca == "teste_nariz_bola")     intersection() { nariz(); mira() caminho_movel(); }
if (peca == "teste_tubo_bola")      intersection() { caminho_fixo(); mira() tubo(); }
if (peca == "teste_estatico")       union() { intersection() { nariz(); caminho_fixo(); } intersection() { tubo(); caminho_movel(); } }
if (peca == "teste_ressaltos")      for (dx=[-curso, curso]) intersection() { corpo_v3(); em_cada_roda() { roda(dx); motor(0, dx); } }
if (peca == "teste_folga_bolha")    intersection() { mira() cabeca_envelope(); no_pivo() sphere(r=55); }
