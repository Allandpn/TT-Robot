// =====================================================================
// Robo de tenis de mesa - MIRA B (revisao 3.3 — 29/12/2026, bielas 683ZZ + buchas M3 escalonadas)
// Servos DS3218 PRO ligados por bielas em paralelogramo 1:1 com 683ZZ
// (angulo de transmissao mu = 60..90 deg em todo o curso, ZERO ponto morto!).
//
// Coordenadas no PIVO (no_pivo): x lateral (+x direita), y para cima,
// z para a frente (eixo da bola). tilt > 0 = para baixo; tilt < 0 = para cima.
//
// Atualizacoes v3.3 (correcao definitiva do travamento axial dos 683ZZ — 29/12/2026):
//   - Furo da borda retentora aberto para r683_borda_d = 5,90 mm (retem SO anel externo Ø 5,9..7,0,
//     100% livre da blindagem!) mantendo r683_furo = 7,15 mm validado na bancada.
//   - Sedes 2,8 mm nas 2 bielas (biela_giro bi_y0=43,4, bi_borda=0,6, bi_t=3,4; haste_incl
//     hi_x0=71,0, hi_borda=0,8, hi_t=3,6) -> 683ZZ (3,0 mm) projeta +0,2 mm sobre a face aberta!
//   - 7 buchas M3 calibradas p/ Bambu Lab A1 (b683_nariz_d = 4,40 -> ~4,10 mm real, b683_id = 3,20)
//     via bucha_683_esc() (base larga plana em Z=0 + cone <=45 deg, 0% overhang), tocando
//     EXCLUSIVAMENTE o anel interno do 683ZZ, incluindo buchas externas sob cabeca/porca M3!
//   - Pino A do giro: bucha topo 0,5 mm + porca M3 (2,3 mm, y=47,55..49,85) 100% livre da ponte_giro (y=50,0).
//   - Novos seletores "b_buchas_m3_imp" (somente as 7 buchas M3 novas), "b_kit_bielas_imp" (placa
//     completa Perfil C com 10 solidos: biela_giro + haste_incl + 7 buchas M3 + 8a bucha pino giro)
//     e "b_buchas_imp" atualizado (15 buchas).
//   - Pecas grandes JA IMPRESSAS preservadas 100% INTACTAS: placa_cunha, nariz_encaixe, ponte_giro,
//     garfo_corpo, suporte_servo_incl, alavanca_incl e tubo_com_orelhas_local!
//
// Atualizacoes v3.1/v3.2 (medicoes reais Secao 2 + correcao overhang b_garfo_imp — 23/12/2026):
//   - DS3218 PRO real: 40,0 x 20,4 x 40,5 mm, abas t=3,0 em h=27,6 mm, furos 48,8 x 9,6 mm,
//     eixo h=5,1 mm e 2 ressaltos centrais (1,4 x 6,2 x 2,5 mm) na face superior (+z) das abas
//     -> 2 rasgos de alivio em ponte_giro() garantindo assentamento 100% plano!
//   - Braco aluminio 25T real: alav = 20,0 mm (furo roscado M3), espessura 5,9 mm nos extremos
//     e 3,8 mm no meio.
//   - Buck XL4015 CC/CV real: 51,5 x 27,0 x 13,6 mm (xl_x0 = -30,1, parede interna preservada).
//   - Cesto real DEC-052: cesto_r = 116,5 mm.
//   - v3.2 garfo_corpo(): mao-francesa de fix_col[3] estendida ate y = -54 mm (overhang 36..43°,
//     ZERO suporte / ZERO azul no Bambu Studio) + furo do inserto M3 cortado apos a uniao!
//
// Melhorias estruturais herdadas da v3 (DEC-048):
//   1. Transmissao POSITIVA de torque na inclinacao (2x M3 na orelha +x, ZERO torque no M8!).
//   2. Batentes 100% mecanicos (sulco em arco no garfo +-32,7 deg + pino M3; incl -26/+33 deg).
//   3. Tubo com orelhas reforcado e 100% sem suporte (b_tubo_orelhas_imp).
//   4. Suporte do servo da inclinacao em x = 43..50 (acesso livre por +x, base plana A1).
//   5. Garfo e Ponte 100% planos na mesa A1 + sedes 608ZZ exatas (7,0 mm) + jogo completo de buchas.
//
// Seletores completos (peca = ...):
//   Montagens:  "b_montagem" | "b_zoom" | "b_cabos" | "b_explodido" | "b_explodido_pecas"
//   Impressao:  "b_placa_cunha_imp" | "b_nariz_imp" | "b_ponte_imp"
//               | "b_garfo_imp" | "b_suporte_incl_imp" | "b_tubo_orelhas_imp"
//               | "b_biela_giro_imp" | "b_haste_incl_imp"
//               | "b_alavanca_incl_imp" | "b_buchas_imp" | "b_buchas_m3_imp"
//               | "b_kit_bielas_imp"
//   Testes:     "b_t_sgiro_ponte" | "b_t_xl_ponte" | "b_t_sincl_suporte"
//               | "b_t_sgiro_garfo" | "b_t_sgiro_cabeca" | "b_t_biela"
//               | "b_t_sincl_cabeca" | "b_t_alav_garfo" | "b_t_sincl_fixo"
//               | "b_t_haste" | "b_t_haste_fixo" | "b_t_garfo_cabeca"
//               | "b_t_fixob_cabeca" | "b_t_garfo_fixo" | "bt_giro" | "bt_incl"
//               | "b_t_caboF" | "b_t_caboG" | "b_t_caboH" | "b_t_caboH_fixo"
// =====================================================================

include <02_camara_beta.scad>

/* [Visualizacao / Peca] */
// Selecione a montagem, peca imprimivel ou teste CGAL
peca          = "b_montagem"; // [b_montagem, b_zoom, b_cabos, b_explodido, b_explodido_pecas, b_placa_cunha_imp, b_nariz_imp, b_ponte_imp, b_garfo_imp, b_suporte_incl_imp, b_tubo_orelhas_imp, b_biela_giro_imp, b_haste_incl_imp, b_alavanca_incl_imp, b_buchas_imp, b_buchas_m3_imp, b_kit_bielas_imp, b_t_sgiro_ponte, b_t_xl_ponte, b_t_sincl_suporte, b_t_sgiro_garfo, b_t_sgiro_cabeca, b_t_biela, b_t_sincl_cabeca, b_t_alav_garfo, b_t_sincl_fixo, b_t_haste, b_t_haste_fixo, b_t_garfo_cabeca, b_t_fixob_cabeca, b_t_garfo_fixo, bt_giro, bt_incl, b_t_caboF, b_t_caboG, b_t_caboH, b_t_caboH_fixo]
tilt          = 0;
giro          = 0;
explo         = 0;
mostrar_capas = true;

/* [Limites de movimento (graus)] */
giro_max = 30;
incl_min = -27;
incl_max = 32;

/* [Ferragens e tolerancias (calibrar em 01_cupom_teste.scad)] */
ins_d      = 4.0;      // furo inserto M3 (Ø 4,6 x 5,7)
ins_p      = 6.7;
m3_d       = 3.4;      // passagem M3
m3_cab     = 6.2;      // rebaixo cabeca M3
m8_d       = 8.4;      // passagem parafuso M8
m8_ch      = 12.9;     // chave M8 real medida 12,7 mm + 0,20 folga justa (encaixe sob pressao em b_garfo_imp; tubo ja impresso em 13,0 segue compativel)
m8_hex_d   = m8_ch / cos(30);  // ~14,90 mm
m8_porca_h = 6.8;
m8_cab_h   = 5.6;

rol_d      = 22.0;     // 608ZZ nominal
rol_furo   = 22.15;    // sede impressa 608ZZ (ajustar no cupom)
rol_b      = 7.0;
eixo_d     = 8.0;
caixa_r    = 15.0;

r683_d       = 7.0;      // 683ZZ nominal
r683_furo    = 7.15;     // sede impressa 683ZZ (validado bancada 24/12: gira livre!)
r683_b       = 3.0;
r683_borda_d = 5.90;     // furo borda retentora (retem SO anel externo Ø 5,9..7,0 -> 100% livre da blindagem!)
b683_nariz_d = 4.40;     // OD nariz bucha M3 (alvo fisico ~4,10 mm na A1 -> toca SO anel interno Ø 3,0..4,2!)
b683_id      = 3.20;     // furo passante M3 da bucha (alvo fisico ~3,10 mm na A1, validado 24/12)

/* [Servo DS3218 PRO + Braco 25T REAIS (paquimetro 23/12/2026)] */
sv_l          = 40.0;  // comprimento REAL do corpo (23/12/2026)
sv_w          = 20.4;  // largura REAL do corpo (23/12/2026)
sv_h          = 40.5;  // altura REAL do corpo (23/12/2026)
sv_eixo       = 10.0;  // centro do eixo a 10,0 mm da ponta (confirmado!)
sv_eixo_h     = 5.1;   // altura REAL do ressalto + eixo 25T acima da tampa superior
sv_orelha_l   = 54.5;  // comprimento total REAL das abas (confirmado!)
sv_orelha_t   = 3.0;   // espessura REAL das abas (23/12/2026)
sv_orelha_h   = 27.6;  // fundo do servo -> face inferior REAL das abas (face sup. em 30,6 mm)
sv_rib_w      = 1.4;   // largura do ressalto central na face superior (+z) de cada aba
sv_rib_l      = 6.2;   // comprimento do ressalto central na aba
sv_rib_h      = 2.5;   // altura do ressalto central na face superior (+z) da aba
furos_servo   = [-14.4, 34.4]; // 48,8 mm entre pares (paquimetro 23/12/2026)
furos_servo_w = 4.8;           // +-4,8 = 9,6 mm na largura (paquimetro 23/12/2026)

alav          = 20.0;  // raio REAL adotado do braco aluminio 25T (furos roscados M3 em 20,0 e 24,0 mm)
arm_t         = 5.9;   // espessura REAL do braco 25T no cubo e nos furos M3
arm_mid_t     = 3.8;   // espessura REAL no meio da haste do braco 25T
arm_z0        = 1.0;   // folga do cubo 25T acima da tampa superior do servo
arm_ext       = arm_z0 + arm_t; // 6,9 mm (face externa do braco alem da tampa do servo!)

/* [Encaixe padrao U em cunha 1:20 (alinhado com 09_item4_interface.scad — DEC-045)] */
pf_t       = 8.0;
z_placa    = -45.0;
placa_w    = 80.0;
placa_y0   = -45.0;
placa_y1   = 72.0;
u_trilho_w = 8.0;
trilho_p   = 8.0;
u_base_t   = 6.0;
folga_u    = 0.3;
cunha_m    = 1/40;     // estreita 1 mm a cada 40 mm por lado (1:20 total)
y_u1_m     = 46.0;
pino_y_m   = 38.0;     // alojamento trava seguranca M3 x 12 no trilho (DEC-032/045)
pino_z_m   = z_placa - pf_t/2;
pino_d_m   = 4.2;

function meia_w_m(y) = placa_w/2 - (y_u1_m - min(y, y_u1_m)) * cunha_m;

/* [Geometria da ponte, garfo e orelhas] */
ponte_y0     = 50.0;
ponte_topo_y = 72.0;   // viga principal 30 x 22 mm (y=50..72 -> 2,6x mais rigida, nivelada com placa_y1!)
ponte_y1     = 76.0;   // 2x 608ZZ a 19 mm entre centros (DEC-021)
garfo_y0  = 36.0;      // barra de cima 7 mm (y 36..43): 100% plana na mesa da A1!
garfo_y1  = 43.0;
cubo_g_r  = 11.0;
orelha_x0 = 36.5;      // orelha 11,5 mm -> 4,7 mm de PETG solido sob a porca M8 + livra nariz em giro +-30!
orelha_x1 = 48.0;
braco_x0  = 50.0;
braco_x1  = 59.5;      // 2,5 mm parede interna + 7,0 mm sede exata do 608ZZ (ZERO folga!)
braco_z   = 12.0;

/* [Colar redondo e tampa rente (fonte unica p/ 06 e 07 — DEC-022/037/038/052)] */
c3_r     = 104.0;
c2_t     = 1.8;
c2_r     = 10.0;
c2_zb    = -30.0;
c2_zf    = L + z_base - 1 - 4;   // 79 mm
folga_m  = 2.5;
ch_r     = 41.5;       // furo superior do colar: r = 41,5 + 1,8 + 2,5 = 45,8 mm
ch_y0    = ponte_topo_y + 1.0;   // 73,0 mm (+1,0 mm livre sobre a viga reforcada da ponte!)
ch_y1    = 114.0;
cesto_r  = 116.5;      // raio externo REAL do cesto na altura da saida (DEC-052)
z_parede = z_placa - pf_t - u_base_t;

/* [Cinematica das bielas 1:1 (Opcao A — mu = 60..90 deg)] */
// GIRO: servo em (27, 56, +10), corpo virado para tras (-z), alavanca para tras (-z)
gb_x  = 27.0;
gb_z  = 10.0;
gb_y  = 56.0;          // face do eixo; corpo y = 56..96,5 (livre do teto da tampa rente!)
fl_y  = gb_y + sv_h - sv_orelha_h;   // topo das abas (68,9); base das abas em fl_y - sv_orelha_t = 65,9
bi_y0    = 43.4;       // biela y = 43,4..46,8 (0,4 mm livre acima de garfo_y1 = 43,0!)
bi_borda = 0.6;        // borda retentora inferior (y = 43,4..44,0; furo Ø 5,90 retem SO anel externo!)
bi_t     = 3.4;        // 0,6 mm borda + 2,8 mm sede -> 683ZZ (y = 44,0..47,0) projeta +0,2 mm acima da face sup. (46,8)!
phi_g = atan2(gb_z, gb_x) - 90;      // ~-69,7 deg (perpendicular ao vetor servo -> pivo)

// INCLINACAO: servo c/ eixo em (+62,9, -57, +7), corpo virado p/ +z; entra por FORA (+x) sobre chapa em x=43..50!
sv_incl_x = braco_x0 + sv_h - sv_orelha_h;   // 62,9 mm -> mantem fl_x = 50,0 mm EXATO rente ao braco +x!
ib_y      = -57.0;
ib_z      = 7.0;
fl_x      = sv_incl_x - sv_h + sv_orelha_h;  // base das abas x = 50,0..53,0 -> chapa do suporte em x = 43,0..50,0!
phi_i     = atan2(ib_z, ib_y) - 90 - 2.5;    // ~80,5 deg (mu = 62,5..90 deg em -25..+30)
hi_x0     = 71.0;                            // haste_incl x = 71,0..74,6 (+1,2 mm livre do braco 25T em 69,8!)
hi_borda  = 0.8;                             // borda retentora interna (x = 71,0..71,8; furo Ø 5,90 retem SO anel externo!)
hi_t      = 3.6;                             // 0,8 mm borda + 2,8 mm sede -> 683ZZ (x = 71,8..74,8) projeta +0,2 mm acima da face ext. (74,6)!

// Fixacao positiva da alavanca_incl direto na orelha +x do tubo (2x M3 x 16, ZERO torque no M8!)
alav_fix_pts = [[-6.0, 33.5], [6.0, 33.5]];  // [y_local, z_local] na face x = +48 da orelha +x

/* [XL4015 REAL (51,5 x 27,0 x 13,6 mm — paquimetro 23/12/2026) — HORIZONTAL no lado -x da ponte (DEC-037)] */
xl_l  = 51.5;          // eixo z (real)
xl_w  = 27.0;          // eixo y (real)
xl_h  = 13.6;          // eixo x (real)
xl_x0 = -16.5 - xl_h;  // -30,1 -> x: -30,1..-16,5 (parede interna em -16,5..-13,5 -> folga 1 mm p/ coluna da tampa!)
xl_y0 = 52.0;          // y: 52..79 (piso 2,0 mm solido sobre ponte_y0 = 50!)
xl_z0 = -28.0;         // z: -28..+23,5

/* [Batentes 100% mecanicos: sulco em arco no garfo +-32,5 deg + pino M3 na ponte; incl -26/+33 deg] */
giro_pino_x     = -12.0;  // pino fixo na viga da ponte (-12, -12, r=16,97 mm -> +3,9 mm do 608ZZ, +3,3 mm da biela!)
giro_pino_z     = -12.0;
giro_pino_d     = 5.5;    // cabeca cilindrica M3 x 16 DIN 912 + bucha travante Ø 5,5 x 6,8 mm (y = 40,2..50,0)
giro_sulco_w    = 6.5;    // largura folgada do sulco (+0,50 mm livre/lado -> ZERO atrito no giro!)
giro_sulco_prof = 4.0;    // profundidade do sulco (y = 39,0..43,0; fundo solido 3,0 mm + 1,2 mm livre sob o pino!)
giro_arc_max    = 31.0;   // arco dos centros (+-31,0 + 1,69 deg folga = parada limpa em +-32,7 deg!)
bat_incl_sup    = -26.0;  // angulo exato de parada p/ cima (trava o dedo em -26 deg ANTES do tubo tocar o garfo!)
bat_incl_inf    =  33.0;  // angulo exato de parada p/ baixo (face integrada no braco -x paralela ao dedo em +33 deg!)

/* [Colunas da tampa rente na ponte (y = ponte_topo_y = 72)] */
tampa_cols = [[-8.0, -24], [8.0, -24]];

/* [Fixacao radial do colar no garfo (DEC-038)] */
// Reforco interno de 1,7 mm nos 4 furos do colar (parede local 3,5 mm p/ escareado M3 seguro)
col_ref_t = 1.7;
col_ri    = c3_r;
fix_col = [ // [lado x, y, z0, z1]
    [ 1,  40,   0, 12],
    [-1,  40,   0, 12],
    [ 1, -78, -10, 22],   // 10,8 mm ABAIXO do corpo real do servo (y=-67,2..-46,8) -> +1,44 mm folga no braco!
    [-1, -76,  -6,  6]
];
function col_ang(s, y) = atan2(y, s * sqrt(col_ri*col_ri - y*y));

// =====================================================================
// 1. UTILITARIOS E PECAS COMPRADAS (somente referencia visual / testes)
// =====================================================================
module de_lado2() { multmatrix([[0,0,1,0],[-1,0,0,0],[0,1,0,0],[0,0,0,1]]) children(); }
module meia2()    { intersection() { children(); translate([-300,-300,-300]) cube([300,600,600]); } }
module em_giro(g=giro) { no_pivo() rotate([0,g,0]) translate([0,0,L]) children(); }
module capa_frente_vista() { difference() { capa_solida(capa_parede); capa_solida(0); translate([0,0,z_base - 50]) cylinder(r=300, h=50 - 0.5); } }

module rol608() {
    color("Silver") difference() {
        cylinder(d=rol_d, h=rol_b, $fn=32);
        translate([0,0,-0.5]) cylinder(d=eixo_d, h=rol_b + 1, $fn=20);
    }
}
module rol683() {
    color("Silver") difference() {
        cylinder(d=r683_d, h=r683_b, center=true, $fn=24);
        cylinder(d=3.0, h=r683_b + 1, center=true, $fn=12);
    }
}
module parafuso_m8(comp) {
    color("Silver") {
        cylinder(d=8.0, h=comp, $fn=24);
        translate([0,0,-5.3]) cylinder(d=13.0/cos(30), h=5.3, $fn=6);
    }
}
module porca_m8() {
    color("Silver") difference() {
        cylinder(d=13.0/cos(30), h=6.5, $fn=6);
        translate([0,0,-1]) cylinder(d=8.0, h=9, $fn=24);
    }
}
module porca_m3() {
    color("Silver") difference() {
        cylinder(d=5.5/cos(30), h=2.3, $fn=6);
        translate([0,0,-0.5]) cylinder(d=3.0, h=3.3, $fn=16);
    }
}
// Bucha M3 escalonada p/ anel interno do 683ZZ (base larga plana em Z=0, cone suave <=45 deg ate b683_nariz_d -> 0% overhang!)
module bucha_683_esc(h_tot, d_base=b683_nariz_d, h_base=0, h_cone=0) {
    difference() {
        if (d_base <= b683_nariz_d || h_cone <= 0) {
            cylinder(d=b683_nariz_d, h=h_tot, $fn=24);
        } else {
            union() {
                if (h_base > 0)
                    cylinder(d=d_base, h=h_base + 0.01, $fn=24);
                translate([0, 0, h_base])
                    cylinder(d1=d_base, d2=b683_nariz_d, h=h_cone, $fn=24);
                if (h_tot > h_base + h_cone)
                    translate([0, 0, h_base + h_cone - 0.01])
                        cylinder(d=b683_nariz_d, h=h_tot - h_base - h_cone + 0.01, $fn=24);
            }
        }
        translate([0, 0, -0.5]) cylinder(d=b683_id, h=h_tot + 1.0, $fn=24);
    }
}
module servo_sb() {   // eixo na origem saindo em +z; corpo em -z; comprimento em +x (-10..+30,0)
    z_ab_sup = -sv_h + sv_orelha_h + sv_orelha_t;
    color("#222222") translate([-sv_eixo, -sv_w/2, -sv_h]) cube([sv_l, sv_w, sv_h]);
    color("#333333") {
        translate([-sv_eixo - (sv_orelha_l - sv_l)/2, -sv_w/2, -sv_h + sv_orelha_h]) cube([sv_orelha_l, sv_w, sv_orelha_t]);
        // 2 ressaltos centrais na face superior (+z) das abas (1,4 x 6,2 x 2,5 mm — paquimetro 23/12/2026)
        translate([-sv_eixo - sv_rib_l, -sv_rib_w/2, z_ab_sup - 0.01]) cube([sv_rib_l, sv_rib_w, sv_rib_h + 0.01]);
        translate([-sv_eixo + sv_l,     -sv_rib_w/2, z_ab_sup - 0.01]) cube([sv_rib_l, sv_rib_w, sv_rib_h + 0.01]);
    }
    color("Silver") cylinder(d=6, h=sv_eixo_h, $fn=20);
}
module braco_25t(p0, p1, ax="y") {
    r = ax == "y" ? [-90,0,0] : [0,90,0];
    color("Silver") {
        translate(p0) rotate(r) cylinder(d=10, h=arm_t, center=true, $fn=24);
        translate(p1) rotate(r) cylinder(d=7,  h=arm_t, center=true, $fn=20);
        hull() {
            translate(p0) rotate(r) cylinder(d=9.0, h=arm_mid_t, center=true, $fn=20);
            translate(p1) rotate(r) cylinder(d=6.5, h=arm_mid_t, center=true, $fn=16);
        }
    }
}
module xl4015_ref() {
    color("DarkGreen", 0.85) translate([xl_x0, xl_y0, xl_z0]) cube([xl_h, xl_w, xl_l]);
}
// Referencia fiel dos 3 ESCs LittleBee-Spring 30A reais (38x18x5,5 mm) em 05_capa_frontal_v2.scad v2.2
module escs_ref() {
    for (a = [30 + ang_sim, 154 + ang_sim, 245 + ang_sim]) rotate([0, 0, a]) translate([57.5, 0, z_base - 2.8])
        color("#1f4e78", 0.9) cube([18.0, 38.0, 5.5], center=true);
}
// Referencia fiel do suporte U do cesto (09_item4_interface.scad, desce ate y = -65)
module suporte_u() {
    w_ext = placa_w + 2*u_trilho_w;
    y_u0  = placa_y0 - 6;
    z_u0  = z_placa - pf_t - u_base_t;
    color("DimGray") difference() {
        union() {
            translate([-w_ext/2, y_u0, z_u0]) cube([w_ext, y_u1_m - y_u0, u_base_t + pf_t]);
            translate([-placa_w/2, y_u0, z_placa - 0.01]) cube([placa_w, y_u1_m - y_u0, 4.2]);
            translate([-38, y_u0 - 14, z_u0 - 10]) cube([76, y_u1_m - y_u0 + 14, 10.01]);
        }
        hull() {
            translate([-(meia_w_m(y_u1_m)+folga_u), y_u1_m+80, z_placa-pf_t-folga_u]) cube([2*(meia_w_m(y_u1_m)+folga_u), 0.01, pf_t+2*folga_u+0.5]);
            translate([-(meia_w_m(placa_y0)+folga_u), placa_y0-folga_u, z_placa-pf_t-folga_u]) cube([2*(meia_w_m(placa_y0)+folga_u), 0.01, pf_t+2*folga_u]);
        }
        hull() {
            translate([-(meia_w_m(y_u1_m)-7.5), y_u1_m+80, z_placa-1]) cube([2*(meia_w_m(y_u1_m)-7.5), 0.01, 10]);
            translate([-(meia_w_m(placa_y0)-7.5), placa_y0, z_placa-1]) cube([2*(meia_w_m(placa_y0)-7.5), 0.01, 10]);
        }
        translate([0, 0, z_u0 - 20]) cylinder(r=r_cano, h=40, $fn=64);
    }
}
module cesto() {
    translate([0, 0, z_parede - cesto_r]) rotate([-90,0,0]) cylinder(r=cesto_r, h=400, center=true, $fn=180);
}

// =====================================================================
// 2. CONJUNTO FIXO MODULAR (placa_cunha + nariz_encaixe + ponte_giro)
// =====================================================================
ponte_fix_pts = [[-10.5, 53.5], [10.5, 53.5], [-10.5, 68.0], [10.5, 68.0]];
nariz_fix_angs = [30, 150, 270];
nariz_fix_r    = 28.0;

// 2A. Placa macho em cunha 1:20 (imprime deitada em z = z_placa - pf_t, ZERO suporte)
module placa_cunha() {
    color("Gainsboro") difference() {
        hull() {
            translate([-meia_w_m(y_u1_m), y_u1_m, z_placa - pf_t])
                cube([2*meia_w_m(y_u1_m), placa_y1 - y_u1_m, pf_t]);
            translate([-meia_w_m(placa_y0), placa_y0, z_placa - pf_t])
                cube([2*meia_w_m(placa_y0), 0.01, pf_t]);
        }
        // Passagem da bola
        translate([0, 0, z_placa - pf_t - 1]) cylinder(r=r_cano, h=pf_t + 2, $fn=96);
        // Rebaixo circular original (1,5 mm) — mantido compativel com placa_cunha ja impressa
        translate([0, 0, z_placa - 1.5]) cylinder(r=r_nariz + 0.25, h=2.0, $fn=96);
        // 3 insertos M3 para prender o nariz_encaixe (entram pela frente)
        for (a = nariz_fix_angs) rotate([0, 0, a])
            translate([nariz_fix_r, 0, z_placa - ins_p]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);
        // Rasgo de centragem (chaveta 2 mm) da ponte_giro (absorve cisalhamento vertical!)
        translate([-12.2, 57.5, z_placa - 2.0]) cube([24.4, 6.4, 2.5]);
        // 4 furos M3 escareados/rebaixados pelas costas para aparafusar a ponte_giro
        for (p = ponte_fix_pts) translate([p[0], p[1], z_placa - pf_t - 0.5]) {
            cylinder(d=m3_d, h=pf_t + 2, $fn=16);
            cylinder(d=m3_cab, h=3.6, $fn=20);   // cabeca M3 100% rente atras
        }
        // Alojamento cego do pino/parafuso M3/M4 de seguranca (+x, DEC-032/045)
        translate([meia_w_m(pino_y_m) - 9, pino_y_m, pino_z_m]) rotate([0, 90, 0])
            cylinder(d=pino_d_m, h=11, $fn=24);
    }
}

// 2B. Nariz destacavel com perfil 02_camara_beta (chanfro 45 deg + labio R 0,5)
// Base 100% plana em z = z_placa (flange anelar oco Ø 53 mm + 3 orelhas M3 apoiados direto na PEI, ZERO suporte!)
module nariz_encaixe() {
    color("LightSteelBlue") difference() {
        union() {
            // Perfil beta completo (z_placa = u_tras = -45 ate labio, 100% vazado Ø 47,5 -> Ø 42,0 mm)
            rotate_extrude($fn=120) nariz_2d();
            // Flange continuo (r = 26,5 mm, h=2,7 + chanfro 45 deg ate 4,2 mm) + 3 orelhas M3, vazados em r >= 24,2 mm
            // para soldar apenas na parede externa sem obstruir o canal da bola nem as cabecas M3 em z = z_placa + 4,2!
            difference() {
                union() {
                    translate([0, 0, z_placa]) cylinder(r=r_nariz + 1.5, h=2.7, $fn=96);
                    translate([0, 0, z_placa + 2.7 - 0.01]) cylinder(r1=r_nariz + 1.5, r2=r_nariz, h=1.51, $fn=96);
                    for (a = nariz_fix_angs) rotate([0, 0, a]) hull() {
                        translate([r_nariz - 1.0, 0, z_placa]) cylinder(d=9.0, h=4.2, $fn=24);
                        translate([nariz_fix_r, 0, z_placa]) cylinder(d=9.0, h=4.2, $fn=24);
                    }
                }
                translate([0, 0, z_placa - 1]) cylinder(r=r_nariz - 0.8, h=8.0, $fn=96);
            }
        }
        for (a = nariz_fix_angs) rotate([0, 0, a]) {
            translate([nariz_fix_r, 0, z_placa - 1]) cylinder(d=m3_d, h=7, $fn=16);
            // Alivio livre Ø 6,2 mm acima da face da orelha (z_placa + 4,2) p/ cabeca M3 DIN 912 / abaulada
            translate([nariz_fix_r, 0, z_placa + 4.2]) cylinder(d=m3_cab, h=10, $fn=20);
        }
    }
}

// 2C. Servo do giro (eixo em [gb_x, gb_y, gb_z] apontando -y, corpo virado para -z!)
// Transformacao: rotZ(-90) -> (y, -x, z); rotX(90) -> (y, -z, -x) => corpo +x vira -z!
module servo_giro() {
    translate([gb_x, gb_y, gb_z]) rotate([90, 0, 0]) rotate([0, 0, -90]) servo_sb();
}
function giro_pin_a(g) = [alav * cos(phi_g - g), 0, alav * sin(phi_g - g)];
function giro_pin_b(g) = [gb_x + alav * cos(phi_g - g), 0, gb_z + alav * sin(phi_g - g)];
module braco_giro(g=giro) {
    y_arm = gb_y - (arm_z0 + arm_t/2);   // 52,05 mm (face voltada p/ biela em gb_y - arm_ext = 49,1 mm!)
    p0 = [gb_x, y_arm, gb_z];
    p1 = [gb_x + alav*cos(phi_g - g), y_arm, gb_z + alav*sin(phi_g - g)];
    braco_25t(p0, p1, "y");
}

// 2D. Ponte do giro + mesa do servo de giro + suporte horizontal do XL4015
// Imprime 100% PLANA em y = ponte_y0 (50) -> furos dos 608ZZ 100% VERTICAIS e ZERO mesa flutuando!
// Recomendado fatiar b_ponte_imp e b_garfo_imp com 4 paredes + 25-30% gyroid e rol_furo prensado (cupom 01).
module ponte_giro() {
    mesa_y0 = fl_y - sv_orelha_t - 4.0;   // 61,9..65,9 (apoia por baixo das abas 65,9..68,9!)
    color("Gainsboro") difference() {
        union() {
            // Viga principal em largura total (30 x 22 mm, y = 50..72) ligando placa_cunha (z=-45) a z=-18:
            // aumenta rigidez a flexao do balanco em 2,6x (h^3) + cria pouso plano em y=72 p/ colunas da tampa!
            translate([-caixa_r, ponte_y0, z_placa]) cube([2*caixa_r, ponte_topo_y - ponte_y0, -18.0 - z_placa]);
            // Transicao em largura total da viga (z=-18, y=50..72) para o topo da torre 608ZZ (z=0, y=50..76 -> 3,8x)!
            hull() {
                translate([-caixa_r, ponte_y0, -18.0]) cube([2*caixa_r, ponte_topo_y - ponte_y0, 0.5]);
                translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=ponte_y1 - ponte_y0, $fn=48);
            }
            // Chaveta traseira chanfrada 45 deg contra placa_cunha (absorve cisalhamento vertical sem suporte!)
            hull() {
                translate([-12.0, 57.7, z_placa - 1.9]) cube([24.0, 6.0, 2.0]);
                translate([-12.0, 55.8, z_placa - 0.1]) cube([24.0, 7.9, 0.2]);
            }
            // Caixa alta dos 2x 608ZZ (y = 50..76)
            translate([0, ponte_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=ponte_y1 - ponte_y0, $fn=48);

            // --- Mesa do servo do giro (lado +x, corpo virado p/ -z) ---
            // Chapa superior sob as abas (y = 61,9..65,9) + pilares dianteiro/traseiro descendo ate y = 50 (100% plano na mesa!)
            hull() {
                translate([0, mesa_y0, 0]) rotate([-90,0,0]) cylinder(r=caixa_r, h=4.0, $fn=48);
                translate([gb_x - sv_w/2 - 3.5, mesa_y0, gb_z - 37.5]) cube([sv_w + 6.5, 4.0, sv_orelha_l + 1.6]);
            }
            // Parede interna (-x do servo) ate y = 50 + pilares dianteiro (z=+20,6..+28,6) e traseiro (z=-27,5..-20,5) ate y = 50!
            // (Lado +x da janela fica aberto em y=50..61,9 para braco_giro girar livre ate -33 deg!)
            translate([caixa_r - 2, ponte_y0, -18]) cube([gb_x - sv_w/2 - 0.5 - caixa_r + 2, mesa_y0 - ponte_y0 + 4.0, 38]);
            translate([gb_x - sv_w/2 - 3.5, ponte_y0, gb_z + 10.6]) cube([sv_w + 6.5, mesa_y0 - ponte_y0 + 4.0, 18.0]);
            translate([gb_x - sv_w/2 - 3.5, ponte_y0, gb_z - 37.5]) cube([sv_w + 6.5, mesa_y0 - ponte_y0 + 4.0, 16.5]);

            // --- Suporte HORIZONTAL do XL4015 REAL (lado -x, x=-30,1..-16,5, y=52..79, z=-28..+23,5) ---
            translate([xl_x0 + xl_h, xl_y0 - 2.0, xl_z0 - 1.0]) cube([3.0, xl_w + 2.0, xl_l - 4.0]);
            // Piso solido de 2,0 mm nivelado em y = ponte_y0 (50..52) -> ZERO suporte!
            translate([xl_x0 - 2.0, ponte_y0, xl_z0 - 1.0]) cube([xl_h + 5.0, xl_y0 - ponte_y0, xl_l - 2.0]);
            translate([xl_x0 - 2.0, ponte_y0, xl_z0 + 4.0]) cube([1.8, 10.0, xl_l - 12.0]);
            translate([-caixa_r - 1.5, ponte_y0, -24]) cube([4.0, ponte_topo_y - ponte_y0, 34.0]);
        }

        // Sedes dos 2x 608ZZ (y = 50..57 e y = 69..76) + furo central Ø 14 (passa a bucha Ø 12 livre)
        for (y = [ponte_y0, ponte_y1 - rol_b])
            translate([0, y - 0.05, 0]) rotate([-90,0,0]) cylinder(d=rol_furo, h=rol_b + 0.1, $fn=48);
        translate([0, ponte_y0 - 1, 0]) rotate([-90,0,0]) cylinder(d=14.0, h=40, $fn=32);

        // 4 insertos M3 traseiros (ligacao com placa_cunha)
        for (p = ponte_fix_pts) translate([p[0], p[1], z_placa - 0.5])
            cylinder(d=ins_d, h=ins_p + 0.5, $fn=16);

        // 2 insertos M3 no topo da ponte (y = ponte_topo_y = 72) para prender tampa_rente POR CIMA (facil acesso!)
        for (p = tampa_cols) translate([p[0], ponte_topo_y - ins_p, p[1]]) rotate([-90,0,0])
            cylinder(d=ins_d, h=ins_p + 1, $fn=16);

        // 1 inserto M3 na face inferior (y = ponte_y0 = 50, em [-12, -12]) p/ pino batente do giro (M3 x 16 + bucha Ø 5,5)
        translate([giro_pino_x, ponte_y0 - 0.5, giro_pino_z]) rotate([-90,0,0])
            cylinder(d=ins_d, h=ins_p + 0.5, $fn=16);

        // Janela do corpo do servo do giro (y = 50..72, x = 16,3..37,7, z = -20,5..+20,5)
        translate([gb_x - sv_w/2 - 0.5, ponte_y0 - 1, gb_z - (sv_l - sv_eixo) - 0.5])
            cube([sv_w + 1.0, 22, sv_l + 1.0]);
        // 2 rasgos de alivio na face de apoio y = fl_y - sv_orelha_t (65,9) p/ os 2 ressaltos centrais das abas do DS3218 PRO!
        // Em servo_giro(), +x local vira -z: ressaltos ficam em z = +20,0..+26,2 e -26,2..-20,0 (larg 2,6 x comp 8,0 x prof 3,2 -> ZERO overhang!)
        for (zc_rib = [gb_z - (-sv_eixo - 3.6), gb_z - (-sv_eixo + sv_l + 3.6)])
            translate([gb_x - 1.3, fl_y - sv_orelha_t - 3.2, zc_rib - 4.0])
                cube([2.6, 3.7, 8.0]);
        // 4 furos de insertos M3 das abas do servo do giro (48,8 x 9,6 mm; entram por cima em y = 65,9)
        for (f = furos_servo, s = [-furos_servo_w, furos_servo_w])
            translate([gb_x + s, fl_y - sv_orelha_t - ins_p, gb_z - f])
                rotate([-90,0,0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);

        // 2 rasgos para abracadeira nylon (padrao DEC-040: >= 5,0 x 2,4 mm) travando o XL4015
        for (z = [xl_z0 + 10, xl_z0 + 34])
            translate([xl_x0 + xl_h - 1, xl_y0 + 3, z]) cube([5, xl_w - 6, 5.2]);
    }
}

// Modulo combinado placa_fixa() (mantem compatibilidade com 90_estetica.scad e testes)
module placa_fixa() {
    placa_cunha();
    nariz_encaixe();
    ponte_giro();
}

module eixo_giro() {
    // Parafuso M8 x 45 de cima p/ baixo + arruela/bucha sup + 2x 608ZZ + bucha central + bucha inf + porca M8 no garfo
    translate([0, ponte_y1 + 1.5, 0]) rotate([90,0,0]) parafuso_m8(45);
    translate([0, garfo_y0 - 0.5, 0]) rotate([-90,0,0]) porca_m8();
    for (y = [ponte_y0, ponte_y1 - rol_b]) translate([0, y, 0]) rotate([-90,0,0]) rol608();
    bucha_giro();
}
// 3 buchas de anel interno do giro (central h=12 + inferior garfo->608 h=7 + superior arruela h=1,5)
module bucha_giro() {
    color("Gold") {
        translate([0, ponte_y0 + rol_b, 0]) rotate([-90,0,0]) difference() {
            cylinder(d=12.0, h=ponte_y1 - ponte_y0 - 2*rol_b, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=20, $fn=24);
        }
        translate([0, garfo_y1, 0]) rotate([-90,0,0]) difference() {
            cylinder(d=12.0, h=ponte_y0 - garfo_y1, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=12, $fn=24);
        }
        translate([0, ponte_y1, 0]) rotate([-90,0,0]) difference() {
            cylinder(d=12.0, h=1.5, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=5, $fn=24);
        }
    }
}

// 2E. Biela do giro (1:1, 2x 683ZZ; borda retentora 0,6 mm furo Ø 5,90 + sede 2,8 mm -> 683ZZ projeta +0,2 mm!)
// Montagem Pino A: parafuso M3 por baixo do garfo -> bucha interna 1,0 mm -> 683ZZ -> bucha topo 0,5 mm -> porca M3 (y=47,55..49,85, livre da ponte em 50,0).
// Montagem Pino B: parafuso M3 x 10 mm entra POR CIMA atraves do braco 25T (com trava-rosca azul), passa pela bucha interna 2,1 mm
//                  e para rente dentro do 683ZZ sem porca/cabeca abaixo de y = 43,4 (100% livre do garfo em -32,5..+32,5 deg).
module biela_giro_corpo(g=giro) {
    a = giro_pin_a(g);
    b = giro_pin_b(g);
    translate([0, bi_y0, 0]) color("Tomato") difference() {
        hull() { for (p=[a,b]) translate(p) rotate([-90,0,0]) cylinder(r=5.8, h=bi_t, $fn=32); }
        for (p=[a,b]) {
            // Sede prensada do 683ZZ (h=2,8 -> rolamento projeta +0,2 mm) + borda retentora inferior 0,6 mm (furo Ø 5,90)
            translate(p + [0, bi_borda, 0]) rotate([-90,0,0]) cylinder(d=r683_furo, h=bi_t, $fn=28);
            translate(p + [0, -0.5, 0])     rotate([-90,0,0]) cylinder(d=r683_borda_d, h=bi_t + 1, $fn=24);
        }
    }
}
module biela(g=giro) {
    a = giro_pin_a(g);
    b = giro_pin_b(g);
    y_r0 = bi_y0 + bi_borda;           // 44,0 mm (face inferior do 683ZZ)
    y_r1 = bi_y0 + bi_borda + r683_b;  // 47,0 mm (face superior do 683ZZ)
    biela_giro_corpo(g);
    color("Gold") {
        // Bucha Pino A interna (garfo y=43,0 -> 683ZZ y=44,0; h real = 1,0 mm; folga 0,05/ponta p/ CGAL)
        translate(a + [0, garfo_y1 + 0.05, 0]) rotate([-90,0,0])
            bucha_683_esc(y_r0 - garfo_y1 - 0.1);
        // Bucha Pino A topo sob porca M3 (683ZZ y=47,0 -> 47,5; h real = 0,5 mm; y = 47,05..47,50)
        translate(a + [0, y_r1 + 0.05, 0]) rotate([-90,0,0])
            bucha_683_esc(0.45);
        // Bucha Pino B interna (683ZZ y=47,0 -> braco_giro y=49,1; h real = 2,1 mm; base larga em y=49,05, nariz em y=47,05)
        translate(b + [0, gb_y - arm_ext - 0.05, 0]) rotate([90,0,0])
            bucha_683_esc((gb_y - arm_ext) - y_r1 - 0.1, d_base=5.6, h_base=0.75, h_cone=0.6);
    }
    // Referencia visual da porca M3 padrao (h=2,3 mm, chave 5,5 mm) no Pino A em y=47,55..49,85 (prova 0 colisao com ponte_giro em y=50,0!)
    translate(a + [0, y_r1 + 0.55, 0]) rotate([-90,0,0]) porca_m3();
    translate([0, y_r0 + r683_b/2, 0])
        for (p=[a,b]) translate(p) rotate([-90,0,0]) rol683();
}

// =====================================================================
// 3. GARFO MODULAR (garfo_corpo + suporte_servo_incl) E INCLINACAO
// =====================================================================
sup_incl_fix_pts = [[braco_x0, -27, 0], [braco_x0, -40, 0]];  // 2x M3 entrando por +x (acesso livre!)

// 3A. Servo da inclinacao (eixo em [sv_incl_x=62,9, ib_y, ib_z] apontando +x, entra por FORA +x!)
module servo_incl2() {
    translate([sv_incl_x, ib_y, ib_z]) rotate([0, 90, 0]) rotate([0, 0, 180]) servo_sb();
}
function incl_pin_a(t) = [0, alav * cos(t + phi_i), alav * sin(t + phi_i)];
function incl_pin_b(t) = [0, ib_y + alav * cos(t + phi_i), ib_z + alav * sin(t + phi_i)];
module braco_incl(t=tilt) {
    x_arm = sv_incl_x + (arm_z0 + arm_t/2);   // 66,85 mm (face voltada p/ haste em sv_incl_x + arm_ext = 69,8 mm!)
    p0 = [x_arm, ib_y, ib_z];
    p1 = [x_arm, ib_y + alav*cos(t + phi_i), ib_z + alav*sin(t + phi_i)];
    braco_25t(p0, p1, "x");
}

// Pino batente fixo do giro (na face inferior y=50 da ponte em [-12,-12]: M3 x 16 DIN 912 + bucha travante Ø 5,5 x 6,8 mm)
module pino_batente_giro() {
    // Bucha travante PETG (y = 43,2..50,0, tambem impressa em b_buchas_imp) + cabeca cilindrica M3 (y = 40,2..43,2)
    color("Gold")   translate([giro_pino_x, garfo_y1 + 0.2, giro_pino_z]) rotate([-90,0,0])
        cylinder(d=giro_pino_d, h=ponte_y0 - (garfo_y1 + 0.2), $fn=24);
    color("Silver") translate([giro_pino_x, garfo_y1 - 2.8, giro_pino_z]) rotate([-90,0,0])
        cylinder(d=giro_pino_d, h=3.0, $fn=24);
}
// Arco curvo suave (oblongo circular em torno do eixo Y do giro) p/ aba e sulco do batente no garfo
module arco_sulco_giro(d_arco, y0, h, ang_max = giro_arc_max, passo = 5.3) {
    angs = concat([for (a = [-ang_max : passo : ang_max]) a], [ang_max]);
    for (i = [0 : len(angs) - 2]) hull() {
        rotate([0, -angs[i],   0]) translate([giro_pino_x, y0, giro_pino_z]) rotate([-90, 0, 0]) cylinder(d=d_arco, h=h, $fn=24);
        rotate([0, -angs[i+1], 0]) translate([giro_pino_x, y0, giro_pino_z]) rotate([-90, 0, 0]) cylinder(d=d_arco, h=h, $fn=24);
    }
}

// 3B. Garfo estrutural principal (100% PLANO em y = garfo_y1 = 43 na mesa A1! Sedes 608ZZ exatas 7,0 mm!)
module garfo_corpo() {
    pa = giro_pin_a(0);
    color("MediumPurple") difference() {
        union() {
            // Barra superior (y = 36..43, z = -12..+12) + cubo M8 (y=35,5..43 -> 3,5 mm PETG solido sobre porca M8)
            translate([-braco_x1, garfo_y0, -braco_z]) cube([2*braco_x1, garfo_y1 - garfo_y0, 2*braco_z]);
            translate([0, garfo_y0 - 0.5, 0]) rotate([-90,0,0]) cylinder(r=10.0, h=garfo_y1 - (garfo_y0 - 0.5), $fn=36);
            // Plataforma traseira continua (y = 36..43) fundindo barra superior, berco do sulco em arco e alavanca pino A (ZERO brecha!)
            hull() {
                translate([-24.0, garfo_y0, -braco_z]) cube([38.0, garfo_y1 - garfo_y0, braco_z]);
                arco_sulco_giro(giro_sulco_w + 5.6, garfo_y0, garfo_y1 - garfo_y0);
                translate([pa[0], garfo_y0, pa[2]]) rotate([-90,0,0]) cylinder(r=6.2, h=garfo_y1 - garfo_y0, $fn=24);
            }

            // Bracos +x e -x (espessura exata 9,5 mm = 2,5 mm parede + 7,0 mm 608ZZ!) + caixas 608ZZ
            for (s = [-1, 1]) {
                translate([s > 0 ? braco_x0 : -braco_x1, -caixa_r, -braco_z])
                    cube([braco_x1 - braco_x0, garfo_y1 + caixa_r, 2*braco_z]);
                translate([s*braco_x0, 0, 0]) rotate([0, s*90, 0])
                    cylinder(r=caixa_r, h=braco_x1 - braco_x0, $fn=48);
                // Maos-francesas internas 45 deg (10 x 10 mm) nos ombros superiores -> rigidez ~2x, ZERO suporte!
                hull() {
                    translate([s > 0 ? braco_x0 - 10.0 : -braco_x0, garfo_y0, -braco_z]) cube([10.0, 1.0, 2*braco_z]);
                    translate([s > 0 ? braco_x0 - 1.0  : -braco_x0, garfo_y0 - 10.0, -braco_z]) cube([1.0, 11.0, 2*braco_z]);
                }
            }
            // Prolongamento do braco +x (y = -44..-14, z = -8..+8) onde aparafusa suporte_servo_incl por +x!
            translate([braco_x0, -44, -8]) cube([braco_x1 - braco_x0, 44 - caixa_r + 1, 16]);
            // Prolongamento do braco -x: mantem z=-12..+12 ate y=-28 (aloja batente inferior!) e afina a 45 deg ate y=-80
            translate([-braco_x1, -28, -braco_z]) cube([braco_x1 - braco_x0, 28 - caixa_r + 1, 2*braco_z]);
            hull() {
                translate([-braco_x1, -28, -braco_z]) cube([braco_x1 - braco_x0, 1.0, 2*braco_z]);
                translate([-braco_x1, -35, -6])       cube([braco_x1 - braco_x0, 1.0, 12]);
            }
            translate([-braco_x1, -80, -6]) cube([braco_x1 - braco_x0, 46, 12]);
            // 2 calhas meia-cana Ø 11 mm com orificios colineares p/ abracadeira (padrao 08 / DEC-040) no braco -x p/ cabo_G
            // Rampa 45° no lado +y (base na orientacao de impressao b_garfo_imp) -> ZERO suporte!
            for (yc = [-54, -32]) hull() {
                translate([-braco_x0 - 0.5, yc - 5.5, -8.3]) cube([6.0, 11.0, 16.6]);
                translate([-braco_x0 - 0.5, yc + 5.5, -6.0]) cube([0.6,  5.5, 12.0]);
            }

            // 3 bracos radiais do colar integrados ao garfo (+x cima, -x cima, -x baixo c/ mao-francesa <=39 deg!)
            for (idx = [0, 1, 3]) braco_colar_unico(fix_col[idx]);
            // Mao-francesa real <= 39 deg sob fix_col[3] (ancorada de y=-76 ate y=-54 -> overhang 36..43°, ZERO azul na A1!)
            hull() {
                translate([-braco_x1, -76, -5]) cube([3.0, 22.0, 10.0]);
                rotate([0, 0, col_ang(-1, -76)]) translate([col_ri - col_ref_t - 0.1 - 8.5, -5, -5]) cube([8.5, 10, 10]);
            }
            // 2 batentes de inclinacao integrados no braco -x, no angulo exato (-26/+33 deg) e chanfrados sem suporte!
            batentes_incl_garfo();
        }

        // Garante face superior 100% plana em y = garfo_y1 (43,0 -> Z = 0,00 exato na mesa da A1!)
        translate([-120, garfo_y1, -30]) cube([240, 10, 60]);

        // Garante furo do inserto M3 de fix_col[3] 100% desobstruido apos a uniao da mao-francesa!
        let(f3 = fix_col[3], r_alvo3 = col_ri - col_ref_t - 0.1, zc3 = (f3[2] + f3[3]) / 2)
            rotate([0, 0, col_ang(f3[0], f3[1])]) translate([r_alvo3 - ins_p, 0, zc3]) rotate([0, 90, 0])
                cylinder(d=ins_d, h=ins_p + 2, $fn=16);

        // Furo passante M8 + sextavado 4,0 mm da porca M8 (sobram 3,5 mm de PETG solido acima da porca!)
        translate([0, garfo_y0 - 2.5, 0]) rotate([-90,0,0]) cylinder(d=m8_d, h=15, $fn=24);
        translate([0, garfo_y0 - 1.0, 0]) rotate([-90,0,0]) cylinder(d=m8_hex_d, h=4.5, $fn=6);

        // Sulco em arco curvo (oblongo) no topo do garfo (y = 39,2..43,0 -> recebe o pino M3 da ponte, trava +-32,5 deg!)
        arco_sulco_giro(giro_sulco_w, garfo_y1 - giro_sulco_prof, giro_sulco_prof + 1.0);

        // Furo passante M3 + rebaixo escareado por BAIXO (y = 36, acesso aberto!) no pino A da biela do giro
        translate([pa[0], garfo_y0 - 1.0, pa[2]]) rotate([-90,0,0]) cylinder(d=m3_d, h=10, $fn=16);
        translate([pa[0], garfo_y0 - 0.5, pa[2]]) rotate([-90,0,0]) cylinder(d=m3_cab, h=3.2, $fn=20);

        // Sedes EXATAS dos 2x 608ZZ da inclinacao (x = +-52,5..+-59,5, h = 7,0 mm) + furo passante Ø 14!
        for (s = [-1, 1]) {
            translate([s*(braco_x0 + 2.5), 0, 0]) rotate([0, s*90, 0])
                cylinder(d=rol_furo, h=rol_b + 0.5, $fn=48);
            translate([s*(braco_x0 - 1.0), 0, 0]) rotate([0, s*90, 0])
                cylinder(d=14.0, h=5.0, $fn=32);
        }

        // 2 furos passantes M3 + rebaixo no braco +x (entram por +x com chave Allen livre!) p/ prender suporte_servo_incl
        for (p = sup_incl_fix_pts) {
            translate([braco_x0 - 1, p[1], p[2]]) rotate([0, 90, 0]) cylinder(d=m3_d, h=12, $fn=16);
            translate([braco_x1 - 2.6, p[1], p[2]]) rotate([0, 90, 0]) cylinder(d=m3_cab, h=4.0, $fn=20);
        }

        // Cortes das 2 calhas meia-cana Ø 11 mm + orificios colineares 5,2 x 2,6 mm (padrao 08 / DEC-040)
        for (yc = [-54, -32]) {
            translate([-braco_x0 + 5.0, yc + 12.0, 0]) rotate([90, 0, 0]) cylinder(d=11.0, h=24.0, $fn=36);
            translate([-braco_x0 + 5.0, yc - 12.0, -5.5]) cube([8.0, 24.0, 11.0]);
            translate([-braco_x0 + 0.5, yc - 2.6, -10.0]) cube([2.6, 5.2, 20.0]);
        }
    }
}

// Modulo auxiliar para gerar cada braco radial do colar (termina em col_ri - col_ref_t - 0,1 = 102,2)
module braco_colar_unico(f) {
    s = f[0]; y = f[1]; z0 = f[2]; z1 = f[3]; zc = (z0 + z1)/2;
    ang = col_ang(s, y);
    r_alvo = col_ri - col_ref_t - 0.1;   // encosta no reforco interno do colar (r = 102,3)
    y_anc = (s > 0 && y < 0) ? y - 6.0 : y - 4.0;   // livra o fundo do servo_incl2 em y = -67 com folga!
    h_anc = (s > 0 && y < 0) ? 7.0 : 8.0;
    difference() {
        hull() {
            x_anc = s > 0 ? (y > 0 ? braco_x1 - 6 : fl_x - 7.0) : -braco_x1;
            translate([x_anc, y_anc, z0]) cube([6, h_anc, z1 - z0]);
            rotate([0, 0, ang]) translate([r_alvo - 8.5, -5, zc - 5]) cube([8.5, 10, 10]);
        }
        rotate([0, 0, ang]) translate([r_alvo - ins_p, 0, zc]) rotate([0, 90, 0])
            cylinder(d=ins_d, h=ins_p + 2, $fn=16);
    }
}

// 3C. Suporte do servo da inclinacao — INVERTIDO p/ x = 43..50 (face traseira 100% plana na mesa da A1!)
// Servo entra por FORA (+x), face inferior lisa das abas encosta em x = 50 (ressaltos apontam p/ +x, livres!)
module suporte_servo_incl() {
    sup_t  = 7.0;              // x = 43,0..50,0 (comporta inserto M3 6,7 mm 100% embutido!)
    sup_x0 = fl_x - sup_t;     // 43,0
    color("MediumOrchid") difference() {
        union() {
            // Chapa principal 100% continua e plana em x = 43..50 (aba superior + quadro servo + aba inferior colar)
            translate([sup_x0, -69.5, ib_z - 18.0]) cube([sup_t, 25.5, sv_orelha_l + 2.0]);
            translate([sup_x0, -84.0, -10.0])       cube([sup_t, 16.0, 34.0]);
            translate([sup_x0, -44.0, -8.0])        cube([sup_t, 22.0, 16.0]);  // encosta na face interna x=50 do braco +x!
            // Braco inferior +x do colar (fix_col[2] em y = -76 -> cresce reto p/ +x na impressao, ZERO suporte!)
            braco_colar_unico(fix_col[2]);
        }
        // Janela do corpo do servo da inclinacao (y = -67,7..-46,3, z = -3,5..+37,5)
        translate([sup_x0 - 1.0, ib_y - sv_w/2 - 0.5, ib_z - sv_eixo - 0.5])
            cube([sup_t + 2.0, sv_w + 1.0, sv_l + 1.0]);
        // 4 furos de insertos M3 do servo (48,8 x 9,6 mm; inserto entra por -x; parafuso M3 entra por +x!)
        for (f = furos_servo, s = [-furos_servo_w, furos_servo_w])
            translate([sup_x0 - 0.5, ib_y + s, ib_z + f]) rotate([0, 90, 0])
                cylinder(d=ins_d, h=sup_t + 1.0, $fn=16);
        // 2 furos de insertos M3 na aba superior (inserto entra por -x; parafuso M3 entra por +x pelo garfo!)
        for (p = sup_incl_fix_pts)
            translate([sup_x0 - 0.5, p[1], p[2]]) rotate([0, 90, 0]) cylinder(d=ins_d, h=sup_t + 1.0, $fn=16);
    }
}

// 3D. Alavanca da inclinacao — TRANSMISSAO POSITIVA POR 2x M3 NA ORELHA +X DO TUBO (ZERO TORQUE NO M8!)
// Furo liso Ø 8,4 no eixo M8 + ponte frontal (z=+27,5..+39,5, livre do garfo em todo -28..+33 deg!).
// Imprime 100% PLANA apoiada na face externa x = 69,0 (ZERO suporte!).
module alavanca_incl() {
    pa = incl_pin_a(0);
    alav_x0 = braco_x1 + 2.5;   // 62,0 (folga 2,5 mm ocupada pela bucha_incl_ext_pos!)
    alav_x1 = 69.0;             // face externa plana (folga 2,0 mm ate haste_incl x=71!)
    color("MediumAquamarine") difference() {
        union() {
            // Corpo principal externo (x = 62,0..69,0) ligando pivô M8 -> pino A -> apoio da ponte frontal
            hull() {
                translate([alav_x0, 0, 0])         rotate([0, 90, 0]) cylinder(r=11.5, h=alav_x1 - alav_x0, $fn=36);
                translate([alav_x0, pa[1], pa[2]]) rotate([0, 90, 0]) cylinder(r=6.0,  h=alav_x1 - alav_x0, $fn=28);
            }
            hull() {
                translate([alav_x0, pa[1], pa[2]]) rotate([0, 90, 0]) cylinder(r=6.0, h=alav_x1 - alav_x0, $fn=28);
                for (fp = alav_fix_pts)
                    translate([alav_x0, fp[0], fp[1]]) rotate([0, 90, 0]) cylinder(r=5.2, h=alav_x1 - alav_x0, $fn=24);
            }
            // Ponte rigida frontal (x = 48,0..69,0, z = +28,3..+38,7, y = -11,2..+11,2) aparafusada na orelha +x!
            hull() for (fp = alav_fix_pts)
                translate([orelha_x1, fp[0], fp[1]]) rotate([0, 90, 0]) cylinder(r=5.2, h=alav_x1 - orelha_x1, $fn=24);
        }
        // Furo LISO Ø 8,4 no eixo M8 + rebaixo Ø 17,5 x 3,5 mm p/ arruela + cabeca M8 (parede 3,5 mm -> M8x30 rosca 100%!)
        translate([alav_x0 - 1.0, 0, 0]) rotate([0, 90, 0]) cylinder(d=m8_d, h=10, $fn=24);
        translate([alav_x1 - 3.5, 0, 0]) rotate([0, 90, 0]) cylinder(d=17.5, h=5.0, $fn=32);
        // Inserto M3 do pino A (entra por +x em x = 69,0; usa bucha_pino_incl_a Ø 4,8 x 3,0 mm -> ZERO atrito!)
        translate([alav_x1 - ins_p, pa[1], pa[2]]) rotate([0, 90, 0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);
        // 2 furos passantes M3 + rebaixo cabeca (entram por +x, roscam em 2 insertos na orelha +x do tubo!)
        for (fp = alav_fix_pts) {
            translate([orelha_x1 - 1.0, fp[0], fp[1]]) rotate([0, 90, 0]) cylinder(d=m3_d, h=24, $fn=16);
            translate([alav_x1 - 4.0,   fp[0], fp[1]]) rotate([0, 90, 0]) cylinder(d=m3_cab, h=5.0, $fn=20);
        }
    }
}

// 3E. Buchas espacadoras de anel interno da inclinacao (2 internas + 2 externas + 2 dos pinos 683ZZ)
module buchas_incl() {
    color("Gold") {
        // 2x Internas (h = 4,5 mm): entre orelha (48,0) e anel interno do 608ZZ (52,5)
        for (s = [-1, 1]) translate([s*orelha_x1, 0, 0]) rotate([0, s*90, 0]) difference() {
            cylinder(d=12.0, h=braco_x0 + 2.5 - orelha_x1, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=10, $fn=24);
        }
        // Externa +x (h = 2,5 mm): entre anel interno do 608ZZ (59,5) e alavanca_incl (62,0)
        translate([braco_x1, 0, 0]) rotate([0, 90, 0]) difference() {
            cylinder(d=12.0, h=2.5, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=6, $fn=24);
        }
        // Externa -x (h = 6,0 mm): entre anel interno do 608ZZ (-59,5) e cabeca M8x30 (-65,5) -> ambos M8x30 iguais!
        translate([-braco_x1, 0, 0]) rotate([0, -90, 0]) difference() {
            cylinder(d=12.0, h=6.0, $fn=32);
            translate([0,0,-0.5]) cylinder(d=m8_d, h=10, $fn=24);
        }
    }
}
// 4 buchas M3 escalonadas de anel interno dos 683ZZ da haste_incl (2 internas + 2 externas sob cabeca M3!)
module buchas_pinos_incl(t=tilt) {
    pa   = incl_pin_a(t);
    pb   = incl_pin_b(t);
    x_r0 = hi_x0 + hi_borda;           // 71,8 mm (face interna do 683ZZ)
    x_r1 = hi_x0 + hi_borda + r683_b;  // 74,8 mm (face externa do 683ZZ)
    color("Gold") {
        // Bucha Pino A interna (alav_x1=69,0 -> 683ZZ 71,8; h real = 2,8 mm; folga 0,05/ponta p/ CGAL)
        translate([69.05, pa[1], pa[2]]) rotate([0, 90, 0])
            bucha_683_esc(x_r0 - 69.0 - 0.1, d_base=5.6, h_base=0.95, h_cone=0.6);
        // Bucha Pino B interna (braco_incl=69,8 -> 683ZZ 71,8; h real = 2,0 mm; folga 0,05/ponta p/ CGAL)
        translate([sv_incl_x + arm_ext + 0.05, pb[1], pb[2]]) rotate([0, 90, 0])
            bucha_683_esc(x_r0 - (sv_incl_x + arm_ext) - 0.1, d_base=5.6, h_base=0.45, h_cone=0.6);
        // 2x Buchas externas sob cabeca M3 (683ZZ 74,8 -> 76,3; h real = 1,5 mm; base larga em 76,25, nariz em 74,85)
        for (p = [pa, pb])
            translate([x_r1 + 1.45, p[1], p[2]]) rotate([0, -90, 0])
                bucha_683_esc(1.40, d_base=5.8, h_base=0.45, h_cone=0.6);
    }
}

module eixos_incl() {
    // 2x parafusos M8 x 30 identicos (eixos puros — ZERO torque torcional!) + 2x porcas M8 + 2x 608ZZ
    for (s = [-1, 1]) {
        translate([s*65.5, 0, 0]) rotate([0, -s*90, 0]) parafuso_m8(30);
        translate([s*orelha_x0, 0, 0]) rotate([0, s*90, 0]) porca_m8();
        translate([s*(braco_x0 + 2.5), 0, 0]) rotate([0, s*90, 0]) rol608();
    }
    buchas_incl();
}

// 3F. Haste da inclinacao (1:1, 2x 683ZZ; borda retentora 0,8 mm furo Ø 5,90 + sede 2,8 mm -> 683ZZ projeta +0,2 mm!)
module haste_incl_corpo(t=tilt) {
    a = incl_pin_a(t);
    b = incl_pin_b(t);
    translate([hi_x0, 0, 0]) color("Tomato") difference() {
        hull() { for (p=[a,b]) translate(p) rotate([0, 90, 0]) cylinder(r=5.8, h=hi_t, $fn=32); }
        for (p=[a,b]) {
            // Sede prensada do 683ZZ (h=2,8 -> rolamento projeta +0,2 mm) + borda retentora interna 0,8 mm (furo Ø 5,90)
            translate(p + [hi_borda, 0, 0]) rotate([0, 90, 0]) cylinder(d=r683_furo, h=hi_t, $fn=28);
            translate(p + [-0.5, 0, 0])     rotate([0, 90, 0]) cylinder(d=r683_borda_d, h=hi_t + 1, $fn=24);
        }
    }
}
module haste_incl(t=tilt) {
    a = incl_pin_a(t);
    b = incl_pin_b(t);
    haste_incl_corpo(t);
    buchas_pinos_incl(t);
    translate([hi_x0 + hi_borda + r683_b/2, 0, 0])
        for (p=[a,b]) translate(p) rotate([0, 90, 0]) rol683();
}

// =====================================================================
// 4. BATENTES INTEGRADOS DA INCLINACAO (no braco -x do garfo, sem suporte)
// =====================================================================
function rx_y(y, z, a) = y*cos(a) - z*sin(a);
function rx_z(y, z, a) = y*sin(a) + z*cos(a);

module batentes_incl_garfo() {
    // 2 batentes integrados direto no braco -x do garfo (largura total 9,5 mm, x=-59,5..-50,0),
    // com face de apoio EXATAMENTE paralela ao dedo_batente_tubo em bat_incl_sup (-26 deg) e bat_incl_inf (+33 deg)!
    // Impressao em b_garfo_imp (+Z_print = -y) 100% SEM SUPORTE (chanfros 45 deg na base de impressao)!
    z_base_b = braco_z - 0.5;   // 11,5 mm (penetra 0,5 mm no braco -x p/ uniao solida limpa)

    // Batente superior (-26 deg): face de apoio voltada p/ -y (+Z_print = topo, 0 deg overhang); rampa 45 deg em +y!
    a_s  = bat_incl_sup;
    zl_s = (z_base_b - 4.0*sin(a_s)) / cos(a_s);
    p0   = [z_base_b,             rx_y(4.0, zl_s, a_s)];
    p2   = [rx_z(4.0, 27.0, a_s), rx_y(4.0, 27.0, a_s)];
    p3   = [p2[0],                p2[1] + 4.5];
    p4   = [z_base_b,             p3[1] + (p3[0] - z_base_b)];

    // Batente inferior (+33 deg): rampa 45 deg de z=11,5 ate q1 (r <= 16,7 < 20 mm do dedo) + 5,5 mm planos em +33 deg!
    a_i  = bat_incl_inf;
    q1   = [rx_z(-4.0, 20.0, a_i), rx_y(-4.0, 20.0, a_i)];
    q2   = [rx_z(-4.0, 26.5, a_i), rx_y(-4.0, 26.5, a_i)];
    q0   = [z_base_b,              q1[1] + (q1[0] - z_base_b)];
    q3   = [q2[0],                 q2[1] - 4.5];
    q4   = [z_base_b,              q3[1] - 4.2];

    translate([-braco_x0, 0, 0]) rotate([0, -90, 0]) linear_extrude(braco_x1 - braco_x0) {
        polygon([p0, p2, p3, p4]);
        polygon([q0, q1, q2, q3, q4]);
    }
}

// =====================================================================
// 5. TUBO MOVEL DEFINITIVO COM ORELHAS REFORCADAS 100% SEM SUPORTE (02_camara_beta + M8)
// =====================================================================
module dedo_batente_tubo() {
    // Dedo batente integrado na orelha -x (x = -57,5..-48,0, z = +20..+26, y = -4..+4)
    // com rampa 46,5 deg (z=+26..+36) p/ imprimir em b_tubo_orelhas_imp 100% SEM SUPORTE!
    hull() {
        translate([-57.5, -4.0, 20.0]) cube([9.6, 8.0, 6.0]);
        translate([-48.2, -4.0, 20.0]) cube([0.3, 8.0, 16.0]);
    }
}
module orelhas_beta() {
    color("MediumAquamarine") difference() {
        union() {
            for (s = [-1, 1]) {
                // Orelha de 12,5 mm (x = +-35,5..+-48,0) ligada a parede do tubo por rampa real de 47 deg (z = +66 -> +41)!
                // Elimina o degrau horizontal no ar da v2 -> b_tubo_orelhas_imp 100% SEM SUPORTE!
                hull() {
                    translate([s*orelha_x0, 0, 0]) rotate([0, s*90, 0]) cylinder(r=12.0, h=orelha_x1 - orelha_x0, $fn=36);
                    translate([s > 0 ? orelha_x0 : -orelha_x1, -11.5, 22.0]) cube([orelha_x1 - orelha_x0, 23.0, 19.0]);
                }
                hull() {
                    translate([s > 0 ? orelha_x0 : -orelha_x1, -11.5, 22.0]) cube([orelha_x1 - orelha_x0, 23.0, 19.0]);
                    translate([s > 0 ? r_ext - 3.5 : -r_ext - 0.5, -11.5, 22.0]) cube([4.0, 23.0, 44.0]);
                }
            }
            dedo_batente_tubo();
        }
        for (s = [-1, 1]) {
            // Furo passante M8
            translate([s*(orelha_x0 - 2.0), 0, 0]) rotate([0, s*90, 0]) cylinder(d=m8_d, h=orelha_x1 - orelha_x0 + 4.0, $fn=24);
            // Sextavado real da porca M8 (x = +-35,5..+-42,3 -> sobram 5,7 mm de PETG solido!) com lados horizontais p/ ponte limpa
            translate([s*(orelha_x0 - 0.5), 0, 0]) rotate([0, s*90, 0]) rotate([0, 0, 30])
                cylinder(d=m8_hex_d, h=m8_porca_h + 0.5, $fn=6);
        }
        // 2 insertos M3 na face externa (+x = 48) da orelha +x p/ fixacao positiva da alavanca_incl!
        for (fp = alav_fix_pts)
            translate([orelha_x1 - ins_p, fp[0], fp[1]]) rotate([0, 90, 0]) cylinder(d=ins_d, h=ins_p + 1, $fn=16);
        // Nao invade o canal da bola nem a parede interna do tubo
        translate([0, 0, -5]) cylinder(r=r_ext - 0.5, h=80, $fn=64);
    }
}
module tubo_com_orelhas_local() {
    tubo_local();
    orelhas_beta();
}
module tubo_com_orelhas() { no_pivo() tubo_com_orelhas_local(); }

// Cabeca movel (sem duplicar eixos_incl, incluindo 3 ESCs de corpo_v4 nos testes!)
module cabeca_movel() {
    tubo_com_orelhas();
    corpo_v3();
    escs_ref();
    em_cada_roda() modulo_roda();
}
// Envelopes fieis (conservadores e leves em CGAL, com os chanfros reais 45 deg de 02_camara_beta!)
module nariz_env_t() {
    u_cone = -c_nariz - (r_nariz - r_furo);   // -8,9 mm
    translate([0, 0, z_placa]) cylinder(r=r_nariz, h=u_cone - z_placa, $fn=36);
    translate([0, 0, z_placa]) cylinder(r=r_nariz + 1.5, h=2.7, $fn=36);
    translate([0, 0, z_placa + 2.7 - 0.01]) cylinder(r1=r_nariz + 1.5, r2=r_nariz, h=1.51, $fn=36);
    translate([0, 0, u_cone])  cylinder(r1=r_nariz, r2=r_furo, h=-c_nariz - u_cone, $fn=36);
    for (a = nariz_fix_angs) rotate([0, 0, a]) translate([nariz_fix_r, 0, z_placa]) cylinder(d=9.2, h=4.2, $fn=16);
}
module tubo_env_t() {
    u_cone = c_tubo + (r_ext - r_furo - c_plano);   // 13,5 mm
    translate([0, 0, c_tubo])  cylinder(r1=r_furo + c_plano, r2=r_ext, h=u_cone - c_tubo, $fn=36);
    translate([0, 0, u_cone])  cylinder(r=r_ext, h=u_flange - u_cone, $fn=36);
    translate([0, 0, u_flange - flange_t - gus]) cylinder(r1=r_ext, r2=flange_r, h=gus, $fn=36);
    translate([0, 0, u_flange - flange_t]) cylinder(r=flange_r, h=flange_t, $fn=36);
    orelhas_beta();
}
module cabeca_envelope_mira() {
    no_pivo() tubo_env_t();
    escs_ref();
    translate([0, 0, z_base - 1]) linear_extrude(capa_z1 - z_base + 2)
        hull() for (a = roda_ang) rotate([0, 0, ang_lobo(a)]) translate([tri_d, 0]) circle(r=tri_rc + capa_folga + capa_parede, $fn=32);
}
module cab_t(t=tilt) { no_pivo() rotate([t, 0, 0]) translate([0, 0, L]) cabeca_envelope_mira(); }

// =====================================================================
// 6. PASSAGEM DOS CABOS (feixe Ø 10 mm — livra u_cesto_def em y = -65!)
// =====================================================================
cabo_d = 10.0;
cabo_F = [[-25, -72, -72], [-14, -70, -40], [-6, -64, -12]];          // fixo: passa ABAIXO de u_cesto_def (y = -65)!
cabo_G = [[-8, -62, 10], [-32, -62, 10], [-45, -54, 4], [-45, -30, 0]]; // no garfo (preso nos passadores do braco -x)
cabo_H = [[-32, -22, 16], [-12, -31, 32], [0, -34, 62], [0, -40, 80]];  // na cabeca ate furo Ø 11 (270 deg)
module trilha(p) {
    for (i = [0:len(p)-2]) hull() {
        translate(p[i]) sphere(d=cabo_d, $fn=16);
        translate(p[i+1]) sphere(d=cabo_d, $fn=16);
    }
}
module cabos(t=tilt, g=giro) {
    no_pivo() color("Gold", 0.8) trilha(cabo_F);
    em_giro(g) no_pivo() color("Gold", 0.8) trilha(cabo_G);
    em_giro(g) no_pivo() rotate([t, 0, 0]) color("Gold", 0.8) trilha(cabo_H);
}

// =====================================================================
// 7. CONJUNTOS, MONTAGENS E ORIENTACOES DE IMPRESSAO (z = 0 na mesa A1)
// =====================================================================
module fixo_pecas()    { placa_fixa(); pino_batente_giro(); }
module fixo_pecas_t()  { placa_cunha(); nariz_env_t(); ponte_giro(); pino_batente_giro(); }
module fixo_b()        { no_pivo() { fixo_pecas(); servo_giro(); xl4015_ref(); eixo_giro(); } }
module fixo_sem_eixo() { no_pivo() { fixo_pecas_t(); servo_giro(); xl4015_ref(); } }

module garfo_pecas() { garfo_corpo(); suporte_servo_incl(); }
module garfo_b()     { no_pivo() { garfo_pecas(); servo_incl2(); } }

// Gancho sobrescrito por 07_mira_b125r.scad para mostrar colar e tampa rente
module colar_cena() {}
module tampa_cena() {}

module cena_b(t=tilt, g=giro, capas=mostrar_capas) {
    no_pivo() suporte_u();
    fixo_b();
    if (capas) no_pivo() tampa_cena();
    no_pivo() { biela(g); braco_giro(g); }
    em_giro(g) {
        garfo_b();
        no_pivo() { haste_incl(t); braco_incl(t); }
        no_pivo() rotate([t, 0, 0]) {
            alavanca_incl(); eixos_incl();
            translate([0, 0, L]) {
                cabeca_movel();
                if (capas) color("SlateGray", 0.92) render() capa_frente_vista();
            }
        }
        if (capas) no_pivo() colar_cena();
    }
}

// Explodido completo de engenharia (TODAS as 10 pecas imprimiveis + ferragens de referencia)
module explodido_mira_b() {
    // 1) Eixo traseiro -> frente (encaixe no cesto -> placa cunha -> nariz beta)
    translate([0,   0, -90]) suporte_u();
    translate([0,   0, -40]) placa_cunha();
    translate([0,   0,  10]) nariz_encaixe();

    // 2) Subconjunto superior do giro (ponte + pino batente M3 + XL4015 + eixo M8/608/buchas + servo + biela 683)
    translate([  0,  58, -20]) ponte_giro();
    translate([  0,  32, -20]) pino_batente_giro();
    translate([-42,  58, -20]) xl4015_ref();
    translate([  0, 120, -20]) servo_giro();
    translate([  0,  90, -20]) braco_giro(0);
    translate([  0, 108, -20]) eixo_giro();
    translate([  0,  34,  18]) biela(0);

    // 3) Subconjunto central do garfo e inclinacao (garfo c/ sulco giro + batentes incl integrados + eixos M8/608 + servo/alavanca/haste)
    translate([  0, -25,  25]) garfo_corpo();
    for (s = [-1, 1]) translate([s*36, -25, 25]) {
        translate([s*65.5, 0, 0]) rotate([0, -s*90, 0]) parafuso_m8(30);
        translate([s*orelha_x0, 0, 0]) rotate([0, s*90, 0]) porca_m8();
        translate([s*(braco_x0 + 2.5), 0, 0]) rotate([0, s*90, 0]) rol608();
        color("Gold") {
            translate([s*(orelha_x1 + 0.3), 0, 0]) rotate([0, s*90, 0])
                difference() { cylinder(d=12, h=4.5, $fn=24); translate([0,0,-1]) cylinder(d=m8_d, h=8, $fn=20); }
            translate([s*braco_x1, 0, 0]) rotate([0, s*90, 0])
                difference() { cylinder(d=12, h=(s > 0 ? 2.5 : 6.0), $fn=24); translate([0,0,-1]) cylinder(d=m8_d, h=8, $fn=20); }
        }
    }
    translate([ 52, -25,  25]) suporte_servo_incl();
    translate([102, -25,  25]) servo_incl2();
    translate([122, -25,  25]) braco_incl(0);
    translate([ 68, -25,  25]) alavanca_incl();
    translate([142, -25,  25]) haste_incl(0);

    // 4) Subconjunto frontal (tubo movel com orelhas M8 reforcadas + dedo batente -x integrado!)
    translate([  0, -25, 115]) tubo_com_orelhas_local();
}

// Jogo das 7 novas buchas M3 dos 683ZZ (todas com base larga plana em Z = 0, 0% overhang, passo 10 mm em X!)
module jogo_buchas_m3_imp() {
    color("Gold") {
        // 1) x=0:  Giro A interna (h = 1,0, Ø 4,40)
        translate([ 0, 0, 0]) bucha_683_esc((bi_y0 + bi_borda) - garfo_y1);
        // 2) x=10: Giro A topo sob porca M3 (h = 0,5, Ø 4,40)
        translate([10, 0, 0]) bucha_683_esc(0.5);
        // 3) x=20: Giro B interna (h = 2,1, Ø 5,6 -> 4,40)
        translate([20, 0, 0]) bucha_683_esc((gb_y - arm_ext) - (bi_y0 + bi_borda + r683_b), d_base=5.6, h_base=0.8, h_cone=0.6);
        // 4) x=30: Incl A interna (h = 2,8, Ø 5,6 -> 4,40)
        translate([30, 0, 0]) bucha_683_esc((hi_x0 + hi_borda) - 69.0, d_base=5.6, h_base=1.0, h_cone=0.6);
        // 5) x=40: Incl B interna (h = 2,0, Ø 5,6 -> 4,40)
        translate([40, 0, 0]) bucha_683_esc((hi_x0 + hi_borda) - (sv_incl_x + arm_ext), d_base=5.6, h_base=0.5, h_cone=0.6);
        // 6) x=50: Incl A externa sob cabeca M3 (h = 1,5, Ø 5,8 -> 4,40)
        translate([50, 0, 0]) bucha_683_esc(1.5, d_base=5.8, h_base=0.5, h_cone=0.6);
        // 7) x=60: Incl B externa sob cabeca M3 (h = 1,5, Ø 5,8 -> 4,40)
        translate([60, 0, 0]) bucha_683_esc(1.5, d_base=5.8, h_base=0.5, h_cone=0.6);
    }
}

// Jogo completo das 15 buchas (7 M8 + 7 M3/683ZZ + 1 bucha travante do pino batente M3 do giro, todas planas em z = 0!)
module jogo_buchas_imp() {
    color("Gold") {
        // Fila 1 (M8 — Ø 12): giro central (12), giro inf (7), giro sup (1,5), 2x incl int (4,5), incl ext +x (2,5), incl ext -x (6,0)
        b_m8 = [ponte_y1 - ponte_y0 - 2*rol_b, ponte_y0 - garfo_y1, 1.5, 4.5, 4.5, 2.5, 6.0];
        for (i = [0:len(b_m8)-1]) translate([i*16, 0, 0]) difference() {
            cylinder(d=12.0, h=b_m8[i], $fn=32);
            translate([0,0,-1]) cylinder(d=m8_d, h=b_m8[i] + 2, $fn=24);
        }
        // Fila 2 (y = 16): 7 buchas M3/683ZZ escalonadas (x = 0..60) + bucha travante pino batente do giro (x = 72)
        translate([0, 16, 0]) jogo_buchas_m3_imp();
        // 15a bucha: travamento do parafuso M3 x 16 pino batente do giro na face y=50 da ponte (Ø 5,5 x 6,8 mm)
        translate([72, 16, 0]) difference() {
            cylinder(d=giro_pino_d, h=ponte_y0 - (garfo_y1 + 0.2), $fn=24);
            translate([0,0,-1]) cylinder(d=b683_id, h=10, $fn=24);
        }
    }
}

// Kit pronto Perfil C (10 solidos em Z = 0, ZERO suporte): b_biela_giro_imp + b_haste_incl_imp
// + fileira de 8 buchas M3 (7 buchas 683ZZ em x = 0..60 + 8a bucha travante do pino batente do giro em x = 72).
module kit_bielas_imp() {
    // Fileira 1 (y = 0): 7 buchas M3 dos 683ZZ (x = 0..60) + 8a bucha travante do pino batente do giro (x = 72)
    jogo_buchas_m3_imp();
    color("Gold") translate([72, 0, 0]) difference() {
        cylinder(d=giro_pino_d, h=ponte_y0 - (garfo_y1 + 0.2), $fn=24);
        translate([0, 0, -1]) cylinder(d=b683_id, h=10, $fn=24);
    }

    // Fileira 2 (y = 22): haste_incl_corpo(0) alinhada horizontal em X (69,0 x 11,6 mm, folga >= 13,3 mm das buchas!)
    ha = incl_pin_a(0);
    hb = incl_pin_b(0);
    hc = [-(ha[2] + hb[2]) / 2, (ha[1] + hb[1]) / 2];
    translate([36, 22, 0])
        rotate([0, 0, -atan2(-ib_y, ib_z)])
            translate([-hc[0], -hc[1], -hi_x0])
                rotate([0, -90, 0]) haste_incl_corpo(0);

    // Fileira 3 (y = 46): biela_giro_corpo(0) alinhada horizontal em X (40,4 x 11,6 mm, folga >= 12,4 mm da haste!)
    ga = giro_pin_a(0);
    gb = giro_pin_b(0);
    gc = [(ga[0] + gb[0]) / 2, -(ga[2] + gb[2]) / 2];
    translate([36, 46, 0])
        rotate([0, 0, atan2(gb_z, gb_x)])
            translate([-gc[0], -gc[1], -bi_y0])
                rotate([90, 0, 0]) biela_giro_corpo(0);
}

// Bandeja plana em z = 0 com TODAS as 10 pecas imprimiveis de 06_mira_b.scad (100% PETG, ZERO suporte, ZERO cola!)
module bandeja_pecas_mira_b() {
    // Fileira 1 (fixo): placa_cunha, nariz_encaixe, ponte_giro
    translate([-130, 115, 0]) translate([0, 0, -(z_placa - pf_t)]) placa_cunha();
    translate([   0, 115, 0]) translate([0, 0, -z_placa])          nariz_encaixe();
    translate([ 130, 115, 0]) translate([0, 0, -ponte_y0]) rotate([90, 0, 0]) ponte_giro();
    // Fileira 2 (estrutura movel): garfo_corpo, suporte_servo_incl, tubo_com_orelhas
    translate([-130, -25, 0]) translate([0, 0, garfo_y1]) rotate([-90, 0, 0]) garfo_corpo();
    translate([   0, -25, 0]) translate([0, 0, -(fl_x - 7.0)]) rotate([0, -90, 0]) suporte_servo_incl();
    translate([ 130, -25, 0]) translate([0, 0, u_flange + espiga_h]) rotate([180, 0, 0]) tubo_com_orelhas_local();
    // Fileira 3 (cinematica + 15 buchas): biela, haste, alavanca, buchas
    translate([-205, -145, 0]) translate([0, 0, -bi_y0]) rotate([90, 0, 0]) biela_giro_corpo(0);
    translate([-130, -145, 0]) translate([0, 0, -hi_x0]) rotate([0, -90, 0]) haste_incl_corpo(0);
    translate([ -55, -145, 0]) translate([0, 0, 69.0])   rotate([0, 90, 0]) alavanca_incl();
    translate([  35, -155, 0]) jogo_buchas_imp();
}

// Vistas
if (peca == "b_montagem")        de_lado2() cena_b();
if (peca == "b_zoom")            de_lado2() intersection() { cena_b(capas=false); no_pivo() translate([-130,-110,-65]) cube([260,230,130]); }
if (peca == "b_cabos")           de_lado2() { cena_b(capas=false); cabos(); }
if (peca == "b_explodido")       de_lado2() no_pivo() explodido_mira_b();
if (peca == "b_explodido_pecas") bandeja_pecas_mira_b();

// Pecas individuais prontas para fatiar no Bambu Studio (100% PLANAS em z = 0, ZERO suporte!)
if (peca == "b_placa_cunha_imp")   translate([0, 0, -(z_placa - pf_t)]) placa_cunha();                       // costas na mesa
if (peca == "b_nariz_imp")         translate([0, 0, -z_placa])          nariz_encaixe();                     // base plana + 3 orelhas M3 na mesa (ZERO suporte!)
if (peca == "b_ponte_imp")         translate([0, 0, -ponte_y0]) rotate([90, 0, 0]) ponte_giro();             // face y=50 100% plana na mesa!
if (peca == "b_garfo_imp")         translate([0, 0, garfo_y1])  rotate([-90, 0, 0]) garfo_corpo();           // face y=43 100% plana na mesa!
if (peca == "b_suporte_incl_imp")  translate([0, 0, -(fl_x - 7.0)]) rotate([0, -90, 0]) suporte_servo_incl();// face x=43 100% plana na mesa!
if (peca == "b_tubo_orelhas_imp")  translate([0, 0, u_flange + espiga_h]) rotate([180, 0, 0]) tubo_com_orelhas_local(); // flange na mesa, rampa 47 deg!
if (peca == "b_biela_giro_imp")    translate([0, 0, -bi_y0]) rotate([90, 0, 0]) biela_giro_corpo(0);         // deitada na mesa
if (peca == "b_haste_incl_imp")    translate([0, 0, -hi_x0]) rotate([0, -90, 0]) haste_incl_corpo(0);        // deitada na mesa
if (peca == "b_alavanca_incl_imp") translate([0, 0, 69.0])   rotate([0, 90, 0]) alavanca_incl();             // face x=69 100% plana, ponte sobe reto!
if (peca == "b_buchas_imp")        jogo_buchas_imp();
if (peca == "b_buchas_m3_imp")     jogo_buchas_m3_imp();
if (peca == "b_kit_bielas_imp")    kit_bielas_imp();

// =====================================================================
// 8. BATERIA DE TESTES DE COLISAO (cada intersecao deve retornar VAZIO)
// =====================================================================
module giro_fixo_tudo() { no_pivo() { servo_giro(); ponte_giro(); xl4015_ref(); braco_giro(giro); pino_batente_giro(); } }
module incl_tudo()      { no_pivo() { servo_incl2(); suporte_servo_incl(); braco_incl(tilt); } }
module alav_incl_t(t)   { no_pivo() rotate([t, 0, 0]) alavanca_incl(); }

// Testes internos do mecanismo (0,05 mm afasta apenas face coplanar de apoio nominal)
if (peca == "b_t_sgiro_ponte")   intersection() { no_pivo() translate([0, 0.05, 0]) servo_giro(); no_pivo() ponte_giro(); }
if (peca == "b_t_xl_ponte")      intersection() { no_pivo() translate([-0.05, 0.05, 0]) xl4015_ref(); no_pivo() ponte_giro(); }
if (peca == "b_t_sincl_suporte") intersection() { no_pivo() translate([0.05, 0, 0]) servo_incl2(); no_pivo() { garfo_corpo(); suporte_servo_incl(); } }
if (peca == "b_t_sgiro_garfo")   intersection() { giro_fixo_tudo(); em_giro(giro) garfo_b(); }
if (peca == "b_t_sgiro_cabeca")  intersection() { giro_fixo_tudo(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_biela")         intersection() { no_pivo() biela(giro); union() { no_pivo() { placa_cunha(); ponte_giro(); pino_batente_giro(); servo_giro(); xl4015_ref(); braco_giro(giro); } em_giro(giro) no_pivo() { garfo_corpo(); suporte_servo_incl(); } } }
if (peca == "b_t_sincl_cabeca")  intersection() { incl_tudo(); cab_t(tilt); }
if (peca == "b_t_alav_garfo")    intersection() { alav_incl_t(tilt); no_pivo() { garfo_corpo(); suporte_servo_incl(); servo_incl2(); } }
if (peca == "b_t_sincl_fixo")    intersection() { em_giro(giro) union() { incl_tudo(); alav_incl_t(tilt); } union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_haste")         intersection() { no_pivo() haste_incl(tilt); union() { no_pivo() { garfo_corpo(); suporte_servo_incl(); servo_incl2(); } cab_t(tilt); } }
if (peca == "b_t_haste_fixo")    intersection() { em_giro(giro) no_pivo() haste_incl(tilt); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } } }
if (peca == "b_t_garfo_cabeca")  intersection() { garfo_b(); cab_t(tilt); }
if (peca == "b_t_fixob_cabeca")  intersection() { fixo_sem_eixo(); em_giro(giro) cab_t(tilt); }
if (peca == "b_t_garfo_fixo")    intersection() { em_giro(giro) garfo_b(); fixo_sem_eixo(); }

// Testes dos batentes (VAZIO dentro do curso normal; trava em +-32,5 / -26 / +33)
if (peca == "bt_giro") intersection() { no_pivo() pino_batente_giro(); em_giro(giro) no_pivo() garfo_corpo(); }
if (peca == "bt_incl") intersection() { no_pivo() batentes_incl_garfo(); no_pivo() rotate([tilt,0,0]) dedo_batente_tubo(); }

// Testes dos cabos (incluindo u_cesto_def e corpo_v4/ESCs!)
if (peca == "b_t_caboF")      intersection() { no_pivo() trilha(cabo_F); union() { no_pivo() suporte_u(); em_giro(giro) { garfo_b(); cab_t(tilt); } } }
if (peca == "b_t_caboG")      intersection() { em_giro(giro) no_pivo() trilha(cabo_G); union() { fixo_sem_eixo(); no_pivo() { suporte_u(); cesto(); } em_giro(giro) cab_t(tilt); } }
if (peca == "b_t_caboH")      intersection() { no_pivo() rotate([tilt,0,0]) trilha(cabo_H); union() { garfo_b(); no_pivo() haste_incl(tilt); } }
if (peca == "b_t_caboH_fixo") intersection() { em_giro(giro) no_pivo() rotate([tilt,0,0]) trilha(cabo_H); union() { fixo_sem_eixo(); no_pivo() suporte_u(); } }
