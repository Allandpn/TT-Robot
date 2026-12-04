// =====================================================================
// Robo de tenis de mesa - PEDESTAIS DO DISCO DOSADOR v1 (RASCUNHO) - 25/11/2026
// Versao MDF (Kit c/ 2 tabuleiros 25 cm x 6 mm): anel de piso r 65-115 + circulo interno
// (motor) no fundo do cesto + disco de cima apoiado em 4 rolamentos 683ZZ.
// Cada pedestal: pe no fundo do cesto (insertos M3, parafuso por baixo),
// prateleira sob a borda interna do anel (inserto M3, parafuso por cima),
// braco para dentro e garfo com o 683ZZ (eixo radial, M3 + porca) que rola
// numa pista de PETG colada sob o disco de cima.
// z = 0 = face de cima do anel (piso da bola). Unidades: mm.
// peca: "pedestal_montagem" | "aberta" | "corte" | "pedestal" | "centro" | "explodido" (precisa de 10_disco_v1.scad na mesma pasta)
// =====================================================================
include <10_disco_v1.scad>
peca = "pedestal_montagem";      // desliga a montagem do disco_v1
t    = 6;                        // MDF 6 mm -> face de baixo do disco de cima em gap = 17,0 mm

/* [Pedestais] */
n_ped    = 4;
ang_ped  = 45;                   // primeiro pedestal (o furo de saida fica em 0)
H        = 155;                  // DEC-034 (02/12): face de cima do anel ate fundo do cesto -> furo de saida a 180 mm (Modo Mesa livre ate -30°)
mdf      = 6;                    // espessura real do tabuleiro MDF 6 mm (Kit c/ 2 de 25 cm)
r_anel_i = 65;                   // borda interna do anel
r_circ   = 63.5;                 // circulo interno (motor), descontado o corte
/* [Rolamento 683ZZ 3x7x3] */
rol_d = 7; rol_l = 3; rol_furo = 3.4;
r_rol = 57;                      // raio de contato do rolamento
pista_t = 1.5;                   // pista de PETG colada sob o disco de cima
/* [Insertos M3] */
ins_d = 4.0; ins_p = 6.7;

z_disco = gap;                   // face de baixo do disco de cima (17,5)
z_eixo  = z_disco - pista_t - rol_d/2;
z_prat  = -mdf;                  // topo da prateleira = face de baixo do anel
z_fundo = -H;

echo(str("eixo do rolamento em z = ", z_eixo, " ; disco de cima em z = ", z_disco));

module pedestal() {
    difference() {
        union() {
            // pe (no fundo do cesto, fora do circulo do motor)
            translate([66, -14, z_fundo]) cube([26, 28, 8]);
            // coluna reforçada para H = 155 mm (12 x 16 mm + mao-francesa no pe)
            translate([66, -8, z_fundo]) cube([12, 16, H - mdf]);
            hull() {
                translate([66, -3, z_fundo + 8]) cube([24, 6, 1]);
                translate([66, -3, z_fundo + 55]) cube([12, 6, 1]);
            }
            // prateleira sob o anel (r 66-80) + braco para dentro ate o garfo
            translate([51, -8, z_prat - 8]) cube([30, 16, 8]);
            // garfo: 2 bochechas (eixo do rolamento na direcao do raio)
            for (x = [r_rol - rol_l/2 - 3.6, r_rol + rol_l/2 + 0.6])
                hull() {
                    translate([x, -5, z_prat - 8]) cube([3, 10, 1]);
                    translate([x, 0, z_eixo]) rotate([0,90,0]) cylinder(d = 10, h = 3, $fn = 32);
                }
            // nervura entre coluna e braco
            hull() {
                translate([66, -3, z_prat - 30]) cube([10, 6, 1]);
                translate([56, -3, z_prat - 9]) cube([20, 6, 1]);
            }
        }
        // vao do rolamento entre as bochechas
        translate([r_rol - rol_l/2 - 0.6, -10, z_eixo - rol_d/2 - 1.5]) cube([rol_l + 1.2, 20, 30]);
        // furo do eixo M3
        translate([40, 0, z_eixo]) rotate([0,90,0]) cylinder(d = rol_furo, h = 40, $fn = 20);
        // insertos no pe (parafusos por baixo, atravessando o fundo do cesto)
        for (y = [-8, 8]) translate([84, y, z_fundo - 1]) cylinder(d = ins_d, h = ins_p + 1, $fn = 20);
        // inserto na prateleira (parafuso escareado por cima do anel)
        translate([73, 0, z_prat - ins_p]) cylinder(d = ins_d, h = ins_p + 1, $fn = 20);
    }
}

module rolamento() {
    color("Silver") translate([r_rol - rol_l/2, 0, z_eixo]) rotate([0,90,0]) difference() {
        cylinder(d = rol_d, h = rol_l, $fn = 32); translate([0,0,-1]) cylinder(d = 3, h = 5, $fn = 16);
    }
    color("DimGray") translate([r_rol - 12, 0, z_eixo]) rotate([0,90,0]) cylinder(d = 3, h = 22, $fn = 12);  // parafuso M3
}

module pista() {   // anel de PETG colado sob o disco de cima
    color("SteelBlue") translate([0,0,z_disco - pista_t]) difference() {
        cylinder(r = r_rol + 6, h = pista_t, $fn = 120); translate([0,0,-1]) cylinder(r = r_rol - 6, h = 5, $fn = 120);
    }
}

module anel() {
    color("BurlyWood") translate([0,0,-mdf]) difference() {
        cylinder(r = R_disco, h = mdf, $fn = 240); translate([0,0,-1]) cylinder(r = r_anel_i, h = mdf + 2, $fn = 120);
    }
}
/* [Acoplamento com folga vertical: flange rigida 6 mm + 2 pinos M3] */
fl_d = 22;  fl_t = 4;  fl_hub_d = 12;  fl_hub_h = 13;   // flange rigida (conferir a comprada)
pino_r = 8;                      // furos M3 da flange (circulo de 16)
z_fl   = 1;                      // topo da flange
folga_v = 2;                     // vao entre flange e cubo (o disco pode descer 2 e subir ~12)
pino_l  = 14;                    // pino acima da flange
cubo_d  = 30;  cubo_aba_d = 50;  cubo_aba_t = 3;
mot_l   = 70;                    // JGB37-520 com redutor e encoder (conferir)
z_mot   = z_fl - fl_t - fl_hub_h - 1;   // face do redutor
module motor_e_flange() {
    color("DimGray") translate([0,0,z_mot - mot_l]) cylinder(d = 37, h = mot_l, $fn = 48);
    color("Silver") translate([0,0,z_mot]) cylinder(d = 6, h = fl_hub_h + 1, $fn = 16);          // eixo
    color("LightSteelBlue") {                                                              // flange
        translate([0,0,z_fl - fl_t - fl_hub_h]) cylinder(d = fl_hub_d, h = fl_hub_h, $fn = 32);
        translate([0,0,z_fl - fl_t]) difference() {
            cylinder(d = fl_d, h = fl_t, $fn = 48);
            for (a = [0:90:270]) rotate(a) translate([pino_r,0,-1]) cylinder(d = 3, h = 6, $fn = 12);
        }
    }
    color("DimGray") for (a = [0, 180]) rotate(a) translate([pino_r,0,z_fl - fl_t - 2]) {    // 2 pinos = M3 x 20 por baixo
        cylinder(d = 5.5, h = 2, $fn = 16); cylinder(d = 3, h = fl_t + 2 + pino_l, $fn = 12);
    }
}
module suporte_motor() {    // copo impresso: segura o JGB37 pela face do redutor, apoiado no circulo
    color("Orange") difference() {
        translate([0,0,z_fundo + mdf]) cylinder(d = 52, h = z_mot - z_fundo - mdf, $fn = 64);
        translate([0,0,z_fundo + mdf - 1]) cylinder(d = 38, h = z_mot - z_fundo - mdf - 3 + 1, $fn = 64);
        translate([0,0,z_mot - 4]) cylinder(d = 14, h = 6, $fn = 32);
        for (a = [0:60:300]) rotate(a) translate([0, 0, z_fundo + mdf - 1]) translate([22,0,0]) cylinder(d = 8, h = 15, $fn = 16);
    }
}
module cubo_disco() {       // cubo impresso preso embaixo do MDF do disco de cima (sanduiche com a cupula)
    color("SteelBlue") difference() {
        union() {
            translate([0,0,z_fl + folga_v]) cylinder(d = cubo_d, h = gap - z_fl - folga_v, $fn = 64);
            translate([0,0,gap - cubo_aba_t]) cylinder(d = cubo_aba_d, h = cubo_aba_t, $fn = 64);
        }
        for (a = [0, 180]) rotate(a) translate([pino_r,0,z_fl + folga_v - 1]) cylinder(d = 3.6, h = pino_l + 1, $fn = 16);
        translate([0,0,z_fl + folga_v - 1]) cylinder(d = 7, h = 5, $fn = 24);
        for (a = ang_fix_sand) rotate(a) translate([r_fix_sand, 0, gap - 10]) cylinder(d = 3.4, h = 20, $fn = 24);
    }
}
module circulo_motor() {
    color("Tan") translate([0,0,z_fundo]) cylinder(r = r_circ, h = mdf, $fn = 120);
    suporte_motor(); motor_e_flange();
}
module centro_corte() {     // corte do centro: motor, flange, pinos, cubo, disco
    intersection() {
        union() {
            color("Tan") translate([0,0,z_fundo]) cylinder(r = 40, h = mdf, $fn = 120);
            suporte_motor(); motor_e_flange(); cubo_disco();
            color("BurlyWood", 0.8) translate([0,0,gap]) cylinder(r = 40, h = t, $fn = 120);
        }
        translate([-60, -100, -200]) cube([120, 100, 400]);
    }
}
module fundo_e_parede() {
    color("Gainsboro", 0.5) {
        translate([0,0,z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
        rotate([0,0,-100]) rotate_extrude(angle = 200, $fn = 200) translate([R_cesto, z_fundo - 3]) square([3, H + 70]);
    }
}

module montagem_ped() {
    fundo_e_parede();
    circulo_motor();
    anel();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { color("Orange") pedestal(); rolamento(); }
    pista();
    cubo_disco();
    disco_cima(false);
    color("Gold") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 48);
}

if (peca == "pedestal_montagem") montagem_ped();
// disco de cima translucido (para ver os pedestais)
module disco_vidro() {
    color("SteelBlue", 0.35) {
        translate([0,0,gap]) linear_extrude(height = t) disco2d();
        translate([0,0,gap+t]) rotate_extrude($fn = 120) polygon([[0,0],[r_dome,0],[r_topo,dome_h],[0,dome_h]]);
    }
}
// vista em corte: um pedestal, fatia y < 0 de tudo (sem parede da frente)
module corte() {
    color("Gainsboro") translate([0,-60,z_fundo-3]) cube([R_cesto+3, 60, 3]);
    color("Gainsboro") translate([R_cesto,-60,z_fundo-3]) cube([3, 60, H+70]);
    color("Tan") translate([0,-60,z_fundo]) cube([r_circ, 60, mdf]);
    
    color("BurlyWood") translate([r_anel_i,-60,-mdf]) cube([R_disco-r_anel_i, 60, mdf]);
    color("SteelBlue", 0.5) translate([0,-60,gap]) cube([R_disco, 60, t]);
    color("SteelBlue") translate([r_rol-6,-60,gap-pista_t]) cube([12, 60, pista_t]);
    color("Orange") pedestal(); rolamento();
    color("Gold", 0.6) translate([97, -20, bola_d/2]) sphere(d = bola_d, $fn = 48);
}
module montagem_aberta() {
    color("Gainsboro", 0.5) translate([0,0,z_fundo - 3]) cylinder(r = R_cesto + 3, h = 3, $fn = 120);
    circulo_motor(); anel(); pista(); cubo_disco(); disco_vidro();
    for (i = [0 : n_ped - 1]) rotate(ang_ped + i * 360 / n_ped) { color("Orange") pedestal(); rolamento(); }
}
if (peca == "corte") corte();
if (peca == "aberta") montagem_aberta();
if (peca == "pedestal") pedestal();
if (peca == "centro") centro_corte();
module centro_explodido() {
    suporte_motor();
    color("DimGray") translate([0,0,z_mot - mot_l]) cylinder(d = 37, h = mot_l, $fn = 48);
    color("Silver") translate([0,0,z_mot]) cylinder(d = 6, h = fl_hub_h + 1, $fn = 16);
    translate([0,0,25]) { 
        color("LightSteelBlue") { translate([0,0,z_fl - fl_t - fl_hub_h]) cylinder(d = fl_hub_d, h = fl_hub_h, $fn = 32);
            translate([0,0,z_fl - fl_t]) cylinder(d = fl_d, h = fl_t, $fn = 48); }
        color("DimGray") for (a = [0, 180]) rotate(a) translate([pino_r,0,z_fl - fl_t - 2]) { cylinder(d = 5.5, h = 2, $fn = 16); cylinder(d = 3, h = fl_t + 2 + pino_l, $fn = 12); }
    }
    translate([0,0,40]) cubo_disco();
}
if (peca == "explodido") centro_explodido();
