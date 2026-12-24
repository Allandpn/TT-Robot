// =====================================================================
// Robo de tenis de mesa - CARENAGEM TRASEIRA DA MIRA B (Hibrido B v2.1 — 23/12/2026)
// Colar redondo recuado com boca frontal chanfrada 45° limpa (ZERO dentes de
// varre_capa/varre_incl!) + Tampa rente continua acompanhando o chanfro.
// Depende apenas de 06_mira_b.scad v3.1 (Secao 2 REAL: DS3218 PRO 40x20,4x40,5,
// braco 25T alav=20/arm_t=5,9, XL4015 51,5x27x13,6 e cesto DEC-052 r=116,5).
//
// Geometria Hibrido B (validada em todo o curso giro +-30, tilt -27..+32):
//   - Fundo plano com borda arredondada R 12 (z = -30..-18, r = 104 / 105,8)
//   - Corpo cilindrico (z = -18..+21,2, r = 104 / 105,8) cobrindo os 4 bracos radiais e servo giro
//   - Boca frontal chanfrada 45° limpa (z = +21,2..+21,7, r = 104->103,5 / 105,8->105,3),
//     aberta em circulo simetrico Ø 207 mm — folga livre em TODOS os extremos (incl. tilt +32°)!
//   - 4 reforcos internos locais (parede 3,5 mm) p/ parafusos M3 escareados radiais
//   - tampa_rente() lisa acompanhando o corpo + chanfro 45°, parafusada por cima
//     com 2x M3 x 14 na ponte (y = 72, [-8,-24] e [+8,-24]).
//
// Seletores completos (peca = ...):
//   Montagens:  "b_montagem" | "b_cabos_colar" | "b_explodido_completo"
//               | "b_bandeja_tudo" (+ herda todos os seletores de 06_mira_b!)
//   Impressao:  "x_colar_imp" | "b_tampa_rente_imp"
//   Pecas ref:  "x_colar" | "b_tampa_rente"
//   Testes:     "b_t_colar_cabeca" | "b_t_colar_garfo" | "b_t_colar_fixo"
//               | "b_t_colar_mov" | "b_t_biela_colar" | "b_t_tampa_colar"
//               | "b_t_tampa_cabeca" | "b_t_tampa_garfo" | "b_t_tampa_fixo"
//               | "b_t_domo_garfo" | "b_t_incl_fora"
// =====================================================================

include <06_mira_b.scad>

/* [Visualizacao / Peca] */
// Selecione a montagem, carenagem imprimivel ou teste CGAL
peca       = "b_montagem"; // [b_montagem, b_cabos_colar, b_explodido_completo, b_bandeja_tudo, x_colar_imp, b_tampa_rente_imp, x_colar, b_tampa_rente, b_t_colar_cabeca, b_t_colar_garfo, b_t_colar_fixo, b_t_colar_mov, b_t_biela_colar, b_t_tampa_colar, b_t_tampa_cabeca, b_t_tampa_garfo, b_t_tampa_fixo, b_t_domo_garfo, b_t_incl_fora]
usar_stl_b = false;   // true apenas se gerar cache local em ../STL/mira/
colar_stl  = "../STL/mira/colar_125r.stl";
tampa_stl  = "../STL/mira/tampa_rente.stl";

/* [Perfil Hibrido B v2 — boca frontal usinada 45° + curva traseira R 12] */
colar_ombro_z = 21.2;   // fim do trecho cilindrico interno (chanfro interno 45° exato de 104,0->103,5 ate 21,7!)
colar_boca_z  = 21.7;   // ponta da boca frontal chanfrada 45° limpa (livra capa + cone turbina em -27..+32 e giro +-30!)
colar_boca_ri = 103.5;  // raio interno da boca circular limpa (Ø 207 mm -> +0,83 mm livre p/ haste_incl em tilt +32°!)
colar_r_tras  = 12.0;   // raio traseiro suavizado (antes 10 mm; folga livre no servo_giro)
bezel_dr      = 3.2;    // engrossamento externo da moldura frontal (r_out = 105,8 -> 109,0; Ø 218 mm, 1 peca na A1!)
bezel_z0      = 10.0;   // inicio da rampa 45° do anel usinado frontal
bezel_z1      = 17.0;   // inicio do chanfro frontal 34° largo (ate r = 105,3 em z = 22,45 -> zero overhang!)
fn_colar      = $preview ? 72 : 120;
varre_passo   = $preview ? 10 : 6;

// =====================================================================
// 1. CASCA DE REVOLUCAO DO COLAR E RECORTES TRASEIROS (varre_giro)
// =====================================================================
// Perfil fechado de revolucao (o = 0: cavidade interna; o > 0: face externa com moldura frontal usinada!)
module colar_solido(o=0) {
    zb = c2_zb - o;
    rc = colar_r_tras;
    if (o == 0) {
        rotate_extrude($fn=fn_colar) polygon(concat(
            [[0, zb], [c3_r - rc, zb]],
            [for (t = [90:-15:0]) [c3_r - rc + rc*cos(t), zb + rc - rc*sin(t)]],
            [[c3_r, colar_ombro_z],
             [colar_boca_ri, colar_boca_z],
             [0, colar_boca_z]]
        ));
    } else {
        zf = colar_boca_z + o * 0.414;
        rb = c3_r + o + bezel_dr;          // 109,0 mm (Ø 218 mm -> cabe com 38 mm de sobra na A1!)
        rotate_extrude($fn=fn_colar) polygon(concat(
            [[0, zb], [c3_r + o - rc, zb]],
            [for (t = [90:-15:0]) [c3_r + o - rc + rc*cos(t), zb + rc - rc*sin(t)]],
            [[c3_r + o, bezel_z0],
             [rb,       bezel_z0 + bezel_dr],
             [rb,       bezel_z1],
             [colar_boca_ri + o, zf],
             [0, zf]]
        ));
    }
}
// Volume das pecas fixas com folga (atualizado para u_cesto_def ate y = -65 e ponte_y1 = 76)
module fixo_partes2() {
    translate([-42, placa_y0 - 2, z_placa - pf_t - 2]) cube([84, placa_y1 - placa_y0 + 4, pf_t + 4]);
    translate([-17, ponte_y0 - 2, z_placa - pf_t - 2]) cube([34, ponte_y1 - ponte_y0 + 4, -z_placa + pf_t + 19]);
    translate([0, 0, u_tras - 2]) cylinder(r=r_nariz + folga_m, h=-u_tras + 4, $fn=36);
    // Suporte U do cesto (incluindo aba inferior das costas ate y = -65)
    translate([-placa_w/2 - u_trilho_w - 2, placa_y0 - 8, z_parede - 2])
        cube([placa_w + 2*u_trilho_w + 4, 102, u_base_t + pf_t + trilho_p/2 + 4]);
    translate([-40, placa_y0 - 22, z_parede - 12]) cube([80, 30, 14]);
}
module cesto_env() {
    translate([0, 0, z_parede - cesto_r]) rotate([-90, 0, 0]) cylinder(r=cesto_r, h=360, center=true, $fn=fn_colar);
}
module chapeu_env() {
    translate([0, ch_y0 - 2, 0]) rotate([-90, 0, 0])
        cylinder(r=ch_r + c2_t + folga_m, h=ch_y1 - ch_y0 + 20, $fn=fn_colar);
}
module varre_giro() {
    angs = concat([for (a = [-giro_max:varre_passo:giro_max]) a], [giro_max]);
    for (i = [0:len(angs)-2]) {
        hull() { rotate([0, -angs[i], 0]) fixo_partes2(); rotate([0, -angs[i+1], 0]) fixo_partes2(); }
        hull() { rotate([0, -angs[i], 0]) cesto_env();    rotate([0, -angs[i+1], 0]) cesto_env(); }
    }
    chapeu_env();
}

// =====================================================================
// 2. COLAR REDONDO HIBRIDO B v2 (MOLDURA USINADA 45° + 4 REFORCOS M3)
// =====================================================================
module colar_base() {
    difference() {
        colar_solido(c2_t);
        colar_solido(0);
        // Boca frontal circular 100% limpa e simetrica (sem cortes mordidos!)
        translate([0, 0, colar_boca_z - 2.0]) cylinder(r=colar_boca_ri, h=20, $fn=fn_colar);
        varre_giro();
    }
}
module colar_furado() {
    color("#1e2126", 0.96) difference() {
        union() {
            colar_base();
            // 4 reforcos internos locais (+1,7 mm -> parede total 3,5 mm p/ escareado M3 sem trincar!)
            intersection() {
                colar_solido(c2_t);
                for (f = fix_col) {
                    ang = col_ang(f[0], f[1]);
                    zc  = (f[2] + f[3]) / 2;
                    rotate([0, 0, ang]) translate([c3_r - col_ref_t, 0, zc]) rotate([0, 90, 0])
                        cylinder(d=12.0, h=col_ref_t + c2_t + 0.5, $fn=28);
                }
            }
        }
        // 4 furos passantes M3 + escareado DIN 7991 90° (sobra 2,0 mm de PETG solido sob a cabeca!)
        for (f = fix_col) {
            ang = col_ang(f[0], f[1]);
            zc  = (f[2] + f[3]) / 2;
            rotate([0, 0, ang]) translate([c3_r - col_ref_t - 1.0, 0, zc]) rotate([0, 90, 0]) {
                cylinder(d=m3_d, h=col_ref_t + c2_t + 3.0, $fn=20);
                translate([0, 0, col_ref_t + 1.0 + c2_t - 1.45])
                    cylinder(d1=m3_d, d2=6.3, h=1.6, $fn=20);
            }
        }
    }
}

// =====================================================================
// 3. TAMPA RENTE FIXA CONTINUA (ACOMPANHA O ANEL USINADO — PARAFUSADA POR CIMA)
// =====================================================================
// Acompanha exatamente o cilindro + moldura frontal 45°; fresta radial 0,8 mm no furo r=45,8.
// 2 parafusos M3 x 14 entram por cima pelos pocos Ø 6,4 direto nos insertos da ponte (y = 66).
module tampa_rente() {
    color("#2c313a") difference() {
        union() {
            // Casca curva rente ao colar (acompanha continuamente a moldura frontal usinada!)
            intersection() {
                translate([0, ch_y0, 0]) rotate([-90, 0, 0])
                    cylinder(r=ch_r + c2_t + folga_m - 0.8, h=80, $fn=fn_colar);
                difference() {
                    colar_solido(c2_t);
                    colar_solido(0);
                    translate([0, 0, colar_boca_z - 2.0]) cylinder(r=colar_boca_ri, h=20, $fn=fn_colar);
                }
            }
            // 2 colunas assentadas na face superior da ponte (y = ponte_topo_y = 72, d = 9,0 -> folga 1 mm p/ parede XL4015)
            intersection() {
                for (p = tampa_cols) translate([p[0], ponte_topo_y, p[1]]) rotate([-90, 0, 0])
                    cylinder(d=9.0, h=40.0, $fn=28);
                colar_solido(c2_t - 0.2);
            }
        }
        // Passagem M3 (y = 71..80) + poco superior Ø 6,4 (y = 80..115) p/ cabeca M3 + chave Allen!
        for (p = tampa_cols) {
            translate([p[0], ponte_topo_y - 1.0, p[1]]) rotate([-90, 0, 0]) cylinder(d=m3_d, h=12.0, $fn=16);
            translate([p[0], ponte_topo_y + 8.0, p[1]]) rotate([-90, 0, 0]) cylinder(d=6.4,  h=40.0, $fn=20);
        }
    }
}

// =====================================================================
// 4. CONEXAO COM A MONTAGEM DE 06_mira_b.scad E SELETORES
// =====================================================================
module colar_c() { if (usar_stl_b) color("#1e2126", 0.96) import(colar_stl); else render() colar_furado(); }
module tampa_c() { if (usar_stl_b) color("#2c313a")       import(tampa_stl); else render() tampa_rente(); }

module colar_cena() { colar_c(); }
module tampa_cena() { tampa_c(); }

if (peca == "x_colar")           colar_furado();
if (peca == "b_tampa_rente")     tampa_rente();
// Prontos p/ fatiar no Bambu Studio (apoiados em z = 0; moldura 45° cresce sem suporte!)
if (peca == "x_colar_imp")       translate([0, 0, -(c2_zb - c2_t)]) colar_furado();
if (peca == "b_tampa_rente_imp") translate([0, 0, -ponte_topo_y]) rotate([90, 0, 0]) tampa_rente();

if (peca == "b_cabos_colar") de_lado2() {
    cena_b(capas=false);
    cabos();
    em_giro(giro) no_pivo() color("#1e2126", 0.25) colar_c();
}
// Explodido completo de TODA a Mira B (12 pecas imprimiveis: 10 da mecanica + colar + tampa rente)
if (peca == "b_explodido_completo") de_lado2() no_pivo() {
    explodido_mira_b();
    translate([0, -25, 245]) colar_c();
    translate([0, 148, -20]) tampa_c();
}
// Bandeja plana em z = 0 com TODAS as 12 pecas imprimiveis da Mira B + carenagem traseira (100% PETG!)
if (peca == "b_bandeja_tudo") {
    bandeja_pecas_mira_b();
    translate([330,  35, 0]) translate([0, 0, -(c2_zb - c2_t)]) colar_c();
    translate([330, -135, 0]) translate([0, 0, -ponte_topo_y]) rotate([90, 0, 0]) tampa_c();
}

// =====================================================================
// 5. TESTES DE COLISAO DA CARENAGEM (VAZIO = ok)
// =====================================================================
// Inclui envelope exato de tampa_tras_escs() v2.2 (h=11 mm, r1=52->r0=62,5 + 3 pods R3,5 em r=57,5 + feixe 270° + 3 torres M3)
module tampa_tras_env() {
    t_h = 11.0; t_r1 = 52.0; t_r0 = 62.5; t_pod_z = z_base - 6.2; t_sh = 4.5; t_pr = 3.5;
    union() {
        translate([0, 0, z_base - t_h]) cylinder(r1=t_r1, r2=t_r0, h=t_h, $fn=60);
        for (a = [30 + ang_sim, 154 + ang_sim, 245 + ang_sim]) rotate([0, 0, a]) {
            hull() {
                translate([0, 0, z_base - t_h]) linear_extrude(0.05)
                    translate([57.5, 0]) offset(r=t_pr, $fn=20) square([22.8 - 2*t_pr - 2*t_sh, 44.8 - 2*t_pr - 2*t_sh], center=true);
                translate([0, 0, t_pod_z]) linear_extrude(0.05)
                    translate([57.5, 0]) offset(r=t_pr, $fn=20) square([22.8 - 2*t_pr, 44.8 - 2*t_pr], center=true);
            }
            translate([0, 0, t_pod_z]) linear_extrude(6.2)
                translate([57.5, 0]) offset(r=t_pr, $fn=20) square([22.8 - 2*t_pr, 44.8 - 2*t_pr], center=true);
        }
        rotate([0, 0, 270]) {
            hull() {
                translate([0, 0, z_base - t_h]) linear_extrude(0.05)
                    translate([50.0, 0]) offset(r=2.0, $fn=16) square([14.0 - 2*t_sh, 18.0 - 2*t_sh], center=true);
                translate([0, 0, t_pod_z]) linear_extrude(0.05)
                    translate([50.0, 0]) offset(r=2.0, $fn=16) square([14.0, 18.0], center=true);
            }
            translate([0, 0, t_pod_z]) linear_extrude(6.2)
                translate([50.0, 0]) offset(r=2.0, $fn=16) square([14.0, 18.0], center=true);
        }
        for (a = [60 + ang_sim, 180 + ang_sim, 300 + ang_sim]) rotate([0, 0, a]) hull() {
            translate([73.0, 0, z_base - 6.0]) cylinder(d=9.6, h=6.0, $fn=20);
            translate([68.3, 0, z_base - t_h]) cylinder(d=8.0, h=t_h, $fn=20);
            translate([61.5, 0, z_base - t_h]) cylinder(d=6.5, h=t_h, $fn=20);
        }
    }
}
module cab_t_hb(t=tilt) {
    no_pivo() rotate([t, 0, 0]) translate([0, 0, L]) { cabeca_envelope_mira(); tampa_tras_env(); }
}

if (peca == "b_t_colar_cabeca")  intersection() { no_pivo() colar_c(); cab_t_hb(tilt); }
if (peca == "b_t_colar_garfo")   intersection() { no_pivo() colar_c(); garfo_b(); }
if (peca == "b_t_colar_fixo")    intersection() { em_giro(giro) no_pivo() colar_c(); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_colar_mov")     intersection() { no_pivo() colar_c(); no_pivo() { haste_incl(tilt); braco_incl(tilt); rotate([tilt,0,0]) alavanca_incl(); } }
if (peca == "b_t_biela_colar")   intersection() { no_pivo() biela(giro); em_giro(giro) no_pivo() colar_c(); }
if (peca == "b_t_tampa_colar")   intersection() { no_pivo() tampa_c(); em_giro(giro) no_pivo() colar_c(); }
if (peca == "b_t_tampa_cabeca")  intersection() { no_pivo() tampa_c(); em_giro(giro) cab_t_hb(tilt); }
if (peca == "b_t_tampa_garfo")   intersection() { no_pivo() tampa_c(); em_giro(giro) garfo_b(); }
if (peca == "b_t_tampa_fixo")    intersection() { no_pivo() translate([0, 0.05, 0]) tampa_c(); no_pivo() { servo_giro(); ponte_giro(); xl4015_ref(); braco_giro(giro); } }
if (peca == "b_t_domo_garfo")    intersection() { no_pivo() rotate([tilt, 0, 0]) translate([0, 0, L]) tampa_tras_env(); union() { garfo_b(); no_pivo() { servo_incl2(); haste_incl(tilt); braco_incl(tilt); } } }
if (peca == "b_t_incl_fora")     difference()   { no_pivo() { servo_incl2(); suporte_servo_incl(); haste_incl(tilt); } no_pivo() union() { colar_solido(0); translate([0, 0, colar_boca_z - 0.5]) cylinder(r=c3_r, h=40, $fn=fn_colar); } }
