// =====================================================================
// Robo de tenis de mesa - CARENAGEM TRASEIRA DA MIRA B (revisao 2 — 03/12/2026)
// Colar redondo (r = 104, parede 1,8 mm) + Tampa rente fixa no furo superior.
// Depende apenas de 06_mira_b.scad (elimina cadeia obsoleta 92/93/94 e STLs ausentes).
//
// Melhorias desta revisao:
//   1. Reforcos internos locais (+1,7 mm -> parede total 3,5 mm) nos 4 furos
//      escareados M3 radiais do colar (DEC-038), evitando trincar a casca de 1,8 mm.
//   2. Recorte traseiro (varre_giro) atualizado para o u_cesto_def real (y = -65)
//      e para a ponte_giro revisada.
//   3. tampa_rente() com colunas livres da borda arredondada traseira e rebaixo
//      superior M3 (parafuso M3 x 14 entra por CIMA direto nos insertos da ponte
//      em y = 66 -> acesso rapido ao trimpot do XL4015 e ao servo do giro!).
//   4. Seletores prontos p/ Bambu Studio ("x_colar_imp" e "b_tampa_rente_imp")
//      + modo cache opcional (usar_stl_b = false por padrao, nunca falha!).
//
// Seletores principais (peca = ...):
//   Montagens:  "b_montagem" | "b_cabos_colar"
//   Impressao:  "x_colar_imp" | "b_tampa_rente_imp" | "x_colar" | "b_tampa_rente"
//   Testes:     "b_t_*" (cada intersecao deve retornar geometria VAZIA)
// =====================================================================

include <06_mira_b.scad>

peca       = "b_montagem";
usar_stl_b = false;   // true apenas se gerar cache local em ../STL/mira/
colar_stl  = "../STL/mira/colar_125r.stl";
tampa_stl  = "../STL/mira/tampa_rente.stl";

// =====================================================================
// 1. ENVELOPES DE VARREDURA DO COLAR (giro +-30, inclinacao -27..+32)
// =====================================================================
z_capa0     = L + z_base - 1;
fn_colar    = $preview ? 64 : 96;
varre_passo = $preview ? 10 : 6;

module colar_solido(o=0) {
    zb = c2_zb - o;
    rotate_extrude($fn=fn_colar) polygon(concat(
        [[0, zb], [c3_r + o - c2_r, zb]],
        [for (t = [90:-15:0]) [c3_r + o - c2_r + c2_r*cos(t), zb + c2_r - c2_r*sin(t)]],
        [[c3_r + o, c2_zf + o], [0, c2_zf + o]]
    ));
}
module triangulo_env(o=0) {
    hull() for (a = roda_ang) rotate([0, 0, ang_lobo(a)]) translate([tri_d, 0])
        circle(r=tri_rc + o, $fn=($preview ? 28 : 40));
}
module capa_caixa(e=0) {
    translate([0, 0, z_capa0 - folga_m - e])
        linear_extrude(100) triangulo_env(capa_folga + capa_parede + folga_m + e);
}
module tubo_env() {
    translate([0, 0, 9]) cylinder(r=r_ext + folga_m, h=L + z_base - 9 + 2, $fn=36);
    translate([0, 0, L + z_base - flange_t - 1]) cylinder(r=flange_r + folga_m, h=flange_t + 3, $fn=36);
}
module orelha_env(s) {
    hull() {
        translate([s*(orelha_x0 - folga_m), 0, 0]) rotate([0, s*90, 0])
            cylinder(r=12 + folga_m, h=orelha_x1 - orelha_x0 + 2*folga_m, $fn=20);
        translate([s > 0 ? r_ext - 3 - folga_m : -r_ext - 3 - folga_m, -12 - folga_m, 22 - folga_m])
            cube([6 + 2*folga_m, 24 + 2*folga_m, 24 + 2*folga_m]);
    }
}
module varre_capa(e=0) {
    angs = concat([for (a = [incl_min:varre_passo:incl_max]) a], [incl_max]);
    for (i = [0:len(angs)-2]) hull() {
        rotate([angs[i], 0, 0])   capa_caixa(e);
        rotate([angs[i+1], 0, 0]) capa_caixa(e);
    }
}
module varre_incl() {
    angs = concat([for (a = [incl_min:varre_passo:incl_max]) a], [incl_max]);
    for (i = [0:len(angs)-2]) {
        hull() { rotate([angs[i],0,0]) tubo_env(); rotate([angs[i+1],0,0]) tubo_env(); }
        for (s = [-1, 1]) hull() {
            rotate([angs[i],0,0])   orelha_env(s);
            rotate([angs[i+1],0,0]) orelha_env(s);
        }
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
// 2. COLAR REDONDO COM 4 FUROS RADIAIS ESCAREADOS REFORCADOS (DEC-038)
// =====================================================================
module colar_base() {
    difference() {
        difference() { colar_solido(c2_t); varre_capa(0); }
        difference() { colar_solido(0);    varre_capa(c2_t); }
        varre_incl();
        varre_giro();
    }
}
module colar_furado() {
    color("MediumPurple", 0.90) difference() {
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
        // 4 furos passantes M3 + escareado DIN 7991 90 deg (sobra 2,0 mm de PETG solido sob a cabeca!)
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
// 3. TAMPA RENTE FIXA (DEC-022 / DEC-037) — PARAFUSADA POR CIMA NA PONTE
// =====================================================================
// Parafusos M3 x 14 entram por cima pelos pocos Ø 6,4 das 2 colunas direto nos
// 2 insertos M3 da ponte em y = 66 ([-10,-24] e [10,-24]): acesso em 5 segundos!
module tampa_rente() {
    color("Gainsboro") difference() {
        union() {
            // Casca rente ao colar (fresta radial 0,8 mm no furo de r = 45,8)
            intersection() {
                translate([0, ch_y0, 0]) rotate([-90, 0, 0])
                    cylinder(r=ch_r + c2_t + folga_m - 0.8, h=80, $fn=120);
                difference() {
                    difference() { colar_solido(c2_t); varre_capa(0); }
                    difference() { colar_solido(0);    varre_capa(c2_t); }
                }
            }
            // 2 colunas assentadas na face superior da ponte (y = 66, d=9,0 -> folga 1 mm p/ parede do XL4015!)
            intersection() {
                for (p = tampa_cols) translate([p[0], 66.0, p[1]]) rotate([-90, 0, 0])
                    cylinder(d=9.0, h=45.0, $fn=28);
                colar_solido(c2_t - 0.2);
            }
        }
        // Passagem M3 (y = 65..74) + poco superior Ø 6,4 (y = 74..115) p/ cabeca M3 + chave Allen!
        for (p = tampa_cols) {
            translate([p[0], 65.0, p[1]]) rotate([-90, 0, 0]) cylinder(d=m3_d, h=12.0, $fn=16);
            translate([p[0], 74.0, p[1]]) rotate([-90, 0, 0]) cylinder(d=6.4,  h=45.0, $fn=20);
        }
        // Recorte frontal p/ a capa da frente subindo em qualquer giro
        for (g = [-30:10:30]) rotate([0, g, 0]) varre_capa(0.8);
    }
}

// =====================================================================
// 4. CONEXAO COM A MONTAGEM DE 06_mira_b.scad E SELETORES
// =====================================================================
module colar_c() { if (usar_stl_b) color("MediumPurple", 0.90) import(colar_stl); else render() colar_furado(); }
module tampa_c() { if (usar_stl_b) color("Gainsboro")          import(tampa_stl); else render() tampa_rente(); }

module colar_cena() { colar_c(); }
module tampa_cena() { tampa_c(); }

if (peca == "x_colar")           colar_furado();
if (peca == "b_tampa_rente")     tampa_rente();
// Prontos p/ fatiar no Bambu Studio (apoiados em z = 0)
if (peca == "x_colar_imp")       translate([0, 0, -(c2_zb - c2_t)]) colar_furado();   // fundo plano em z = 0
if (peca == "b_tampa_rente_imp") translate([0, 0, -66.0]) rotate([90, 0, 0]) tampa_rente(); // pes das colunas em z = 0

if (peca == "b_cabos_colar") de_lado2() {
    cena_b(capas=false);
    cabos();
    em_giro(giro) no_pivo() color("MediumPurple", 0.25) colar_c();
}

// =====================================================================
// 5. TESTES DE COLISAO DA CARENAGEM (VAZIO = ok)
// =====================================================================
if (peca == "b_t_colar_cabeca")  intersection() { no_pivo() colar_c(); cab_t(tilt); }
if (peca == "b_t_colar_garfo")   intersection() { no_pivo() colar_c(); garfo_b(); }
if (peca == "b_t_colar_fixo")    intersection() { em_giro(giro) no_pivo() colar_c(); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_colar_mov")     intersection() { no_pivo() colar_c(); no_pivo() { haste_incl(tilt); braco_incl(tilt); rotate([tilt,0,0]) { alavanca_incl(); came_incl(); } } }
if (peca == "b_t_biela_colar")   intersection() { no_pivo() biela(giro); em_giro(giro) no_pivo() colar_c(); }
if (peca == "b_t_tampa_colar")   intersection() { no_pivo() tampa_c(); em_giro(giro) no_pivo() colar_c(); }
if (peca == "b_t_tampa_cabeca")  intersection() { no_pivo() tampa_c(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_tampa_garfo")   intersection() { no_pivo() tampa_c(); em_giro(giro) garfo_b(); }
if (peca == "b_t_tampa_fixo")    intersection() { no_pivo() translate([0, 0.05, 0]) tampa_c(); no_pivo() { servo_giro(); ponte_giro(); xl4015_ref(); braco_giro(giro); } }
if (peca == "b_t_incl_fora")     difference()   { no_pivo() { servo_incl2(); suporte_servo_incl(); haste_incl(tilt); } no_pivo() colar_solido(0); }
