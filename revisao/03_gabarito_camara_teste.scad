// =====================================================================
// Robo de tenis de mesa - GABARITO DE TESTE DA CAMARA BETA (DEC-025)
// Versao 1.0 — 02/12/2026
// Berco rapido (PLA/PETG barato) que segura nariz_beta e tubo_beta na
// distancia exata do pivo em angulo fixo para testar a passagem de
// 4-5 bolas empurradas a mao ANTES de imprimir o restante da cabeca.
//
// Angulos sugeridos (mesma convencao da camara_beta: + = para baixo, - = para cima):
//   - ang_teste = -25  -> 25° PARA CIMA (caso mais critico do degrau ~49°!)
//   - ang_teste = -30  -> 30° PARA CIMA (limite maximo do firmware)
//   - ang_teste =  30  -> 30° PARA BAIXO (saque)
//   - ang_teste =   0  -> reto (referencia)
// Unidades: mm. Imprimir deitado na mesa (sem suporte).
// peca: "gabarito" | "montagem"
// =====================================================================

include <02_camara_beta.scad>

peca      = "gab_imp";
ang_teste = -25;    // -25 = 25° para cima (critico!)
folga_b   = 0.35;   // folga de encaixe do nariz (Ø 50) e tubo (Ø 54) nos bercos
base_h    = 6.0;    // espessura da base
y_eixo    = 36.0;   // altura do eixo da bola acima da mesa (caber o tubo inclinado)

module berco_u(r_peca, comp, z0) {
    // Sela em U que abraca a metade inferior do cilindro de raio r_peca
    r_i = r_peca + folga_b;
    r_e = r_i + 5.0;
    difference() {
        union() {
            translate([0, 0, z0]) cylinder(r=r_e, h=comp, $fn=72);
            translate([-r_e, -y_eixo, z0]) cube([2*r_e, y_eixo, comp]);
        }
        translate([0, 0, z0 - 1]) cylinder(r=r_i, h=comp + 2, $fn=72);
        // Aberto por cima para encaixar o tubo/nariz de cima para baixo
        translate([-r_i, 0, z0 - 1]) cube([2*r_i, r_e + 10, comp + 2]);
    }
}

module gabarito_teste(a=ang_teste) {
    // Coordenadas: eixo do nariz ao longo de +z, pivo em [0, 0, 0], mesa em y = -y_eixo
    // Rotacao no plano horizontal (em volta de y) para manter os dois bercos apoiados na mesa!
    color("Orange") difference() {
        union() {
            // Placa base ligando os dois bercos (no plano da mesa y = -y_eixo)
            hull() {
                translate([-30, -y_eixo, -46]) cube([60, base_h, 24]);
                rotate([0, a, 0]) translate([-32, -y_eixo, 24]) cube([64, base_h, 26]);
            }
            // Berco do nariz fixo (Ø 50, trecho cilindrico u = -45..-22)
            berco_u(r_nariz, 20, -44);
            // Berco do tubo movel (Ø 54, trecho cilindrico u = 24..48, girado de 'a')
            rotate([0, a, 0]) berco_u(r_ext, 22, 25);
        }
        // Corta qualquer sobra abaixo da mesa (y < -y_eixo)
        translate([-200, -y_eixo - 50, -200]) cube([400, 50, 400]);
    }
}

// Orientacao de impressao: +y vira +z (base plana em z = 0, sela em U aberta para cima!)
if (peca == "gab_imp") translate([0, 0, y_eixo]) rotate([90, 0, 0]) gabarito_teste(ang_teste);

if (peca == "gab_montagem") {
    translate([0, 0, y_eixo]) rotate([90, 0, 0]) {
        gabarito_teste(ang_teste);
        color("Gainsboro", 0.85) rotate_extrude($fn=96) nariz_2d();
        color("MediumAquamarine", 0.85) rotate([0, ang_teste, 0]) tubo_local();
    }
}
