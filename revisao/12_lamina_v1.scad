// =====================================================================
// Robo de tenis de mesa - LAMINA DE SAIDA v1 (RASCUNHO) - 25/11/2026
// Modelo TT-Robot: a bola da cavidade entra no furo empurrada pela espiral do disco;
// a lamina fica LOGO DEPOIS do furo, rente ao disco de cima, e desvia para o centro
// as bolas que estao EM CIMA do disco (para nao entalarem na parte de cima do furo).
// Lamina em espiral logaritmica: angulo "alfa" constante com o caminho da bola.
// z = 0 = face de cima do anel. Giro anti-horario visto de cima (+angulo). Furo em angulo 0.
// peca: "lamina" (montagem) | "peca" (1 lamina para imprimir) | "pecas" (30/40/50 lado a lado)
//       "topo" (vista de cima das 3 laminas sobrepostas) | "t_lamina_parede" (colisao parede: VAZIO)
// Precisa de pedestal_v1.scad e disco_v1.scad na mesma pasta.
// =====================================================================
include <11_pedestal_v1.scad>
peca = "lamina";

/* [Lamina — atualizada p/ cesto real DEC-052: R_cesto = 114,4, cone = 0,66°] */
alfa    = 40;                 // angulo com o caminho da bola (testar 30 / 40 / 50)
a_w     = 14;                 // angulo onde a lamina encosta na parede (borda do furo em ~12,6°)
r_ponta = 75.5;               // raio da ponta de dentro (acompanha R_cesto = 114,4)
lam_t   = 4;                  // espessura
folga_d = 1.5;                // vao entre a lamina e o disco de cima
z_l0    = gap + t + folga_d;  // 24,5 mm (p/ MDF 6 mm)
z_l1    = 52;                 // topo (bola em cima do disco tem centro em 43)
lab     = 3;                  // reforco no topo: alarga 3 mm PARA TRAS (lado de fora da bola), chanfro 45 graus, sem suporte

/* [Aba de fixacao na parede (conica 0,66° -> 100% rente na parede de 2,1 mm!)] */
aba_t  = 4;
aba_a0 = 13;                  // fora do furo e fora da contra_chapa_sup (<= 12,6° em 09_item4_interface.scad!)
aba_a1 = 38;
aba_z1 = 78;
furos  = [[22, 68], [33, 42], [33, 68]];   // [angulo, z] dos M3 flangeados (parafuso + porca/inserto)

function lp(r, a) = [r*cos(a), r*sin(a)];
// espiral: r(a) = r_w * exp(-(a - a_w)*tan(alfa)) -> angulo alfa constante com a tangente
function r_esp(a, al)  = (R_cesto - 1) * exp(-(a - a_w) * PI/180 * tan(al));
function a_fim(al)     = a_w + ln((R_cesto - 1) / r_ponta) / tan(al) * 180/PI;

module lamina(al = alfa) {
    n  = 24;
    af = a_fim(al);
    r_z0 = r_cesto_z(z_l0);
    r_z1 = r_cesto_z(aba_z1);
    color("MediumSeaGreen") difference() {
        // Recorte obrigatorio dentro da parede interna conica do cesto (dr = 0 -> ZERO ressalto nas costas da aba!)
        intersection() {
            union() {
                // corpo da lamina (cadeia de hulls ao longo da espiral)
                for (i = [0 : n - 1]) {
                    a1 = a_w + (af - a_w) * i / n;  a2 = a_w + (af - a_w) * (i + 1) / n;
                    hull() for (a = [a1, a2]) translate(concat(lp(r_esp(a, al), a), [z_l0])) {
                        cylinder(d = lam_t, h = z_l1 - z_l0 - lab, $fn = 20);
                        translate([0, 0, z_l1 - z_l0 - lab]) hull() { cylinder(d = lam_t, h = 0.01, $fn = 20);
                            translate(lab * (sin(al)*[-sin(a), cos(a)] + cos(al)*[cos(a), sin(a)])) translate([0,0,lab - 0.01]) cylinder(d = lam_t, h = 0.01, $fn = 20); }
                    }
                }
                // aba curva conica encostada na parede real (0,66°), acima do disco
                rotate(aba_a0) rotate_extrude(angle = aba_a1 - aba_a0, $fn = 120)
                    polygon([
                        [r_z0 - aba_t, z_l0],
                        [r_z0,         z_l0],
                        [r_z1,         aba_z1],
                        [r_z1 - aba_t, aba_z1]
                    ]);
                // mao-francesa: triangulo entre a aba e o topo da lamina
                hull() {
                    translate(concat(lp(r_cesto_z(z_l1) - aba_t/2, a_w + 1), [z_l1 - 1])) cylinder(d = 3, h = aba_z1 - z_l1 + 1, $fn = 12);
                    translate(concat(lp(r_esp(a_w + (af - a_w)*0.35, al), a_w + (af - a_w)*0.35), [z_l1 - 1])) cylinder(d = 3, h = 1, $fn = 12);
                }
            }
            cesto_int_cone(dr = 0, z0 = z_l0 - 1, z1 = aba_z1 + 1, fn = 180);
        }
        // 3 furos passantes M3 flangeados na aba
        for (f = furos) translate(concat(lp(r_cesto_z(f[1]) - 8, f[0]), [f[1]])) rotate([0, 90, f[0]])
            cylinder(d = 3.4, h = 14, $fn = 16);
    }
}

module parede_com_furo() {
    color("Gainsboro", 0.40) difference() {
        cesto_int_cone(dr = cesto_par, z0 = z_fundo - cesto_par, z1 = 95, fn = 180);
        cesto_int_cone(dr = 0, z0 = z_fundo - cesto_par - 1, z1 = 96, fn = 180);
        translate([R_cesto - 5, 0, furo_z]) rotate([0,90,0]) cylinder(d = furo_d, h = 14, $fn = 64);
    }
}

// bola em cima do disco encostada na face da lamina (centro z 43)
module bola_desviada(al = alfa) {
    am = a_w + (a_fim(al) - a_w) * 0.45;
    r  = r_esp(am, al);
    tt = [-sin(am), cos(am)];  rr = [cos(am), sin(am)];
    nrm = -sin(al) * tt - cos(al) * rr;          // normal do lado de onde a bola chega
    p  = lp(r, am) + (bola_d/2 + lam_t/2 + 0.3) * nrm;
    color("Gold") translate(concat(p, [gap + t + bola_d/2])) sphere(d = bola_d, $fn = 48);
}

ang_disco = 8;
module cena() {
    parede_com_furo();
    ressaltos_cesto();
    suportes_parede();
    ref_apoio_frontal();
    color("Gainsboro", 0.5) translate([0,0,z_fundo - cesto_par]) cylinder(r = r_cesto_z(z_fundo) + cesto_par, h = cesto_par, $fn = 120);
    circulo_motor(); anel(); pista(); cubo_disco();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { pedestal(); rolamento(); }
    rotate(ang_disco) disco_cima(false);
    color("Gold", 0.45) translate([R_cesto + 17, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);   // bola da cavidade ja no furo
    bola_desviada();
    lamina();
}

if (peca == "lamina") cena();
if (peca == "peca")   translate([0, 0, -z_l0]) lamina();
if (peca == "pecas")  for (i = [0 : 2]) translate([i * 70, -i*40, 0]) translate([-90, -40, -z_l0]) lamina([30, 40, 50][i]);
if (peca == "topo") {
    color("Gainsboro") difference() { cylinder(r = R_cesto + cesto_par, h = 1, $fn = 160); translate([0,0,-1]) cylinder(r = R_cesto, h = 3, $fn = 160); }
    color("LightGray") translate([0, 0, -1]) cylinder(r = R_disco, h = 1, $fn = 160);
    color("Red") translate([R_cesto, -furo_d/2, 0]) cube([4, furo_d, 2]);
    for (i = [0 : 2]) translate([0, 0, 2 + i]) color(["SeaGreen", "RoyalBlue", "DarkOrange"][i])
        linear_extrude(1) projection() lamina([30, 40, 50][i]);
}
if (peca == "t_lamina_parede") intersection() {
    lamina();
    difference() {
        cesto_int_cone(dr = cesto_par + 5, z0 = 0, z1 = 100, fn = 180);
        cesto_int_cone(dr = 0.02, z0 = -1, z1 = 101, fn = 180);
    }
}
