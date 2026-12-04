// =====================================================================
// estetica.scad — Visual completo da cabeca (Hibrido B — 04/12/2026)
// Frente: triangulo liso c/ fendas laterais, disco Ø 84 (+5 mm relevo),
//         anel LED WS2812B 72/54, bocal curto conico Ø 47,6->50,0 e
//         domo traseiro chanfrado dos ESCs (tampa_tras_escs).
// Traseira: colar redondo recuado com boca frontal chanfrada 45° limpa
//           (ZERO cortes mordidos!) e tampa rente continua no topo.
// peca: "est" | "est_tilt" (mostra inclinacao extrema com folga limpa)
// =====================================================================
include <07_mira_b125r.scad>

peca = "est";

cor_tri   = "#525b68";   // PETG cinza grafite (capa frontal)
cor_tras  = "#3f4652";   // PETG cinza escuro (domo traseiro ESCs)
cor_colar = "#1c1f24";   // PETG preto fosco (colar + disco + suporte U)
cor_tampa = "#2a2f38";   // PETG preto/grafite (tampa rente)
cor_led   = "#35e0ff";   // difusor PETG translucido c/ LED ciano aceso
cor_aro   = "#c9ced6";   // detalhe bocal (opcional cinza claro/prata)

anel_de = 72.4;
anel_di = 53.6;

module frente_hb() {
    // Capa frontal lisa com fendas de ventilacao laterais (fiel a 05_capa_frontal_v2.scad)
    color(cor_tri) render() difference() {
        capa_frente_vista();
        translate([0, 0, capa_z1 - 12]) cylinder(d=78.6, h=20, $fn=96);
        for (a = roda_ang) rotate([0, 0, a + 32]) for (k = [-3:3]) rotate([0, 0, k*4.5])
            translate([60, -1.5, -25]) cube([80, 3, 34]);
    }
    // Base do corpo + cone turbina 15 mm c/ 3 carenagens dos ESCs (Hibrido B v2, r=74->52, h=15)
    color(cor_tras) render() difference() {
        union() {
            translate([0, 0, z_base]) linear_extrude(base_t) triangulo(capa_folga - 0.5);
            translate([0, 0, z_base - 15.0]) cylinder(r1=52.0, r2=74.0, h=15.0, $fn=96);
            for (a = [30 + ang_sim, 150 + ang_sim, 245 + ang_sim]) rotate([0, 0, a]) hull() {
                translate([0, 0, z_base - 11.7]) linear_extrude(0.05) translate([56.0, 0]) square([12.0, 22.0], center=true);
                translate([0, 0, z_base - 8.2]) linear_extrude(0.05) hull() {
                    translate([62.1, 0]) square([22.6, 30.4], center=true);
                    translate([71.0, 0]) square([9.2, 10.4], center=true);
                }
                translate([0, 0, z_base - 6.6]) linear_extrude(6.6) hull() {
                    translate([62.1, 0]) square([25.8, 33.6], center=true);
                    translate([71.0, 0]) square([12.4, 13.6], center=true);
                }
            }
            for (a = [60 + ang_sim, 180 + ang_sim, 300 + ang_sim]) rotate([0, 0, a]) hull() {
                translate([73.0, 0, z_base - 8.2])  cylinder(d=8.8, h=8.2, $fn=24);
                translate([66.8, 0, z_base - 15.0]) cylinder(d=6.0, h=15.0, $fn=20);
            }
        }
        translate([0, 0, z_base - 16.0]) cylinder(d=2*flange_r + 3.0, h=17.5, $fn=72);
        rotate([0, 0, 270]) translate([44.0, 0, z_base - 16.0]) hull() {
            cylinder(d=13.0, h=17.5, $fn=24);
            translate([-10.0, 0, 0]) cylinder(d=13.0, h=17.5, $fn=24);
        }
        for (a = [60 + ang_sim, 180 + ang_sim, 300 + ang_sim]) rotate([0, 0, a])
            translate([73.0, 0, z_base - 16.0]) cylinder(d=6.4, h=12.5, $fn=20);
        for (a = [30 + ang_sim, 150 + ang_sim, 245 + ang_sim]) rotate([0, 0, a]) for (dy = [-10, -5, 0, 5, 10])
            translate([53.5, dy - 1.2, z_base - 16.0]) cube([14.5, 2.4, 17.5]);
    }
    // Disco frontal Ø 84 (+5 mm relevo), anel LED ciano e bocal curto conico (DEC-039)
    z_f = capa_z1 + 5.0;
    translate([0, 0, capa_z1 - 1.0]) {
        color(cor_colar) render() difference() {
            union() {
                cylinder(d=disco_d, h=5.2, $fn=96);
                translate([0, 0, 5.2]) cylinder(d1=disco_d, d2=disco_d - 1.6, h=0.8, $fn=96);
            }
            translate([0, 0, -1]) cylinder(d=49.0, h=10, $fn=96);
            translate([0, 0, 4.4]) difference() {
                cylinder(d=anel_de + 1.6, h=4, $fn=96);
                cylinder(d=anel_di - 1.0, h=10, center=true, $fn=96);
            }
        }
        color(cor_led) translate([0, 0, 4.6]) difference() {
            cylinder(d=anel_de + 1.2, h=1.4, $fn=96);
            translate([0, 0, -1]) cylinder(d=anel_di - 0.6, h=4, $fn=96);
        }
        color(cor_aro) translate([0, 0, 5.9]) difference() {
            cylinder(d1=52.6, d2=52.0, h=1.6, $fn=96);
            translate([0, 0, -1]) cylinder(d1=47.6, d2=50.0, h=3.6, $fn=96);
        }
        color("#0a0a0a") translate([0, 0, -20]) cylinder(d=47.2, h=26, $fn=64);
    }
}

module cena_est(t=tilt, g=giro) {
    // Parte fixa no suporte U do cesto (preto fosco + servos anodizados escuros)
    no_pivo() color(cor_colar) suporte_u();
    no_pivo() color(cor_tras)  placa_fixa();
    no_pivo() color("#16181d") { servo_giro(); biela(g); }
    no_pivo() color(cor_tampa) tampa_c();
    // Conjunto que gira em Y (colar limpo + garfo + servo incl + cabeca lancadora)
    em_giro(g) {
        no_pivo() color(cor_colar) colar_c();
        no_pivo() color("#252a32") {
            garfo_corpo();
            suporte_servo_incl();
            batentes_incl_tpu();
            haste_incl(t);
        }
        no_pivo() color("#16181d") servo_incl2();
        no_pivo() rotate([t, 0, 0]) {
            translate([0, 0, L]) frente_hb();
            color("#252a32") tubo_com_orelhas_local();
        }
    }
}

if (peca == "est")      de_lado2() cena_est(t=tilt, g=giro);
if (peca == "est_tilt") de_lado2() cena_est(t=25, g=15);
