// =====================================================================
// Robo de tenis de mesa - PORTA TRASEIRA (180°), IEC C14 E GRADES LATERAIS (90°/270°)
// Versao 1.1 — 24/12/2026 (v1.1: fenda_obl_2d c/ hull 2 circulos -> 100% fendas abertas + parede 2,17 mm nas porcas M3)
//
// Solucao termica passiva (efeito chamine cruzada Δh ~ 9-10 cm, meta ~38-40 cm² livres):
//   - Tomada IEC C14 REAL (paquimetro 24/12/2026):
//       Rasgo real medido: 39,5 x 29,5 mm -> rasgo CAD: 39,8 x 29,8 mm (+0,3 mm folga A1),
//       parede frontal de encaixe 2,2 mm (p/ travas snap-in), prof. interna 23 + 12 = 35 mm.
//   - moldura_traseira_imp (Moldura Externa em 180°, h = 18..170 mm — 19 mm livre de suporte_parede!):
//       Face frontal externa 100% PLANA (apoia em Z = 0 na impressao -> ZERO suporte!).
//       Face traseira concava acompanha o cone real R_ext(h) (0,66° DEC-052).
//       Recorte retangular unico no cesto PP: 96,0 x 128,0 mm (h = 30..158 mm, R 4 mm).
//       Zona inferior (h = 30..66): rasgo exato IEC C14 (39,8 x 29,8 mm em parede 2,2 mm +
//       bolso traseiro aliviado 45 x 35 mm aberto p/ cima na impressao = zero overhang!) +
//       grade de entrada de ar frio (5 fendas verticais 4,5 x 28,0 mm) logo ao lado direito!
//       Zona superior (h = 70..158): janela livre de acesso (~90 x 84 mm) + 4 furos de
//       inserto M3 (Ø 4,0 x 6,7 mm, alivio passante Ø 3,4 mm) nos 4 cantos p/ porta_traseira.
//       Fixacao no cesto PP: 6 furos passantes Ø 3,4 mm c/ escareado 90° em Z = 0 (3 esq. +
//       3 dir., usar 6x M3 x 25 escareados travados na contra_moldura_imp!).
//   - contra_moldura_imp (Anel Interno de Reforco em 180° — 100% Zero-Suporte):
//       Acompanha R_int(h) (cone 0,66°), face interna 100% PLANA apoiada em Z = 0 na impressao!
//       Janela central 96,0 x 128,0 mm + 6 alojamentos de porca sextavada M3 capturada
//       (5,65 mm entre faces p/ porca real 5,3 mm, cone 45° de transicao = zero overhang!).
//       Devolve 100% da rigidez a parede PP de 2,1 mm!
//   - porta_traseira_imp (Tampa Removivel Ventilada — 100% Zero-Suporte):
//       Placa 3,0 mm (96,0 x 88,0 mm) c/ chanfro perimetral, colar traseiro de centragem
//       (2,0 mm, folga 0,3 mm/lado) que encaixa na janela da moldura, 4x furos escareados M3
//       (4x M3 x 10 escareados) e grade ventilada (12 fendas 37,5 x 4,5 mm c/ nervura central).
//   - grade_vent_imp (IMPRIMIR 2x — Grades Laterais em 90° e 270°, h = 108..162 mm):
//       Face externa 100% PLANA em Z = 0 (ZERO suporte!), face traseira concava R_ext(h) +
//       colar guia 2,1 mm entrando no recorte 52,0 x 38,0 mm no cesto PP (folga 0,3 mm/lado),
//       4x M3 escareados nos cantos (4x M3 x 12-14 + porcas/arruelas M3) e 6 fendas verticais
//       4,5 x 31,0 mm! (27 mm abaixo de suporte_parede_imp em h = 189..225 mm!).
//
// Unidades: mm. Coordenadas globais do cesto: Z = 0 = fundo interno (h = 0 mm);
//           0° (+X) = frente (painel frontal); 180° (-X) = traseira (porta/IEC C14);
//           90° (+Y) e 270° (-Y) = laterais (grades de ventilacao cruzada).
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem"               (cesto conico recortado + 4 dentes + 3 suportes parede + porta + IEC C14 + 2 grades)
//               | "explodido"            (vista explodida da porta traseira, contra-moldura, IEC C14 e grades)
//               | "corte"                (corte vertical passando pelo centro da porta traseira e IEC C14)
//   Impressao:  "moldura_traseira_imp"   (IMPRIMIR 1x em PETG — face externa plana em Z = 0, zero suporte)
//               | "contra_moldura_imp"   (IMPRIMIR 1x em PETG — face interna plana em Z = 0, zero suporte)
//               | "porta_traseira_imp"   (IMPRIMIR 1x em PETG — face externa plana em Z = 0, zero suporte)
//               | "grade_vent_imp"       (IMPRIMIR 2x em PETG — face externa plana em Z = 0, zero suporte)
//   Teste CGAL: "t_colisao_porta_cesto"  (bateria CGAL completa: DEVE SAIR VAZIO!)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "montagem"; // [montagem, explodido, corte, moldura_traseira_imp, contra_moldura_imp, porta_traseira_imp, grade_vent_imp, t_colisao_porta_cesto]

/* [Cesto REAL — DEC-052 (medicao 10/12/2026)] */
cesto_par      = 2.1;        // espessura REAL da parede de PP do cesto
cesto_cone_deg = 0.66;       // conicidade REAL medida do cesto
h_saida        = 256.3;      // altura da saida das bolas (R_int = 114,4 mm)
R_cesto_saida  = 114.4;      // raio interno REAL na altura da saida
n_dentes       = 4;          // 4 ressaltos internos em 45/135/225/315°
ang_dente0     = 45;
dente_t        = 1.5;        // espessura tangencial de cada dente
dente_proj     = 3.5;        // projecao radial interna (h = 0..225 mm)
h_mdf_inf      = 225.0;      // face inferior do piso MDF (topo dos dentes e suportes parede)
cesto_vis_h    = 240.0;      // altura do cesto exibido na montagem

function r_cesto_int(h) = R_cesto_saida + (h - h_saida) * tan(cesto_cone_deg);
function r_cesto_ext(h) = r_cesto_int(h) + cesto_par;

/* [Suportes de parede de referencia (11_pedestal_v1.scad — 90/180/270°, h = 189..225)] */
ang_sup        = [90, 180, 270];
sup_h0         = 189.0;
sup_h1         = 225.0;
sup_w          = 34.0;
sup_r_in       = 95.0;

/* [Ferragens M3 REAIS (insertos Ø 4,0 x 6,7; porca real 5,3 -> CAD 5,65 mm)] */
ins_d          = 4.0;        // furo de inserto M3 padrao TT-Robot
ins_p          = 6.7;        // profundidade do inserto M3
m3_pass        = 3.4;        // passagem M3
m3_esc_d       = 6.4;        // escareado 90° DIN 7991 M3
m3_porca_ch    = 5.65;       // sextavado CAD p/ porca real M3 = 5,3 mm (+0,35 folga A1)
m3_porca_d     = m3_porca_ch / cos(30); // Ø circunscrito (~6,52 mm)
m3_porca_h     = 3.6;        // profundidade do nicho sextavado (+ cone 45° de transicao!)

/* [Tomada IEC C14 REAL (paquimetro 24/12/2026)] */
iec_real_w     = 39.5;       // largura real do rasgo
iec_real_h     = 29.5;       // altura real do rasgo
iec_cad_w      = 39.8;       // rasgo CAD (+0,3 mm folga firme p/ Bambu Lab A1)
iec_cad_h      = 29.8;
iec_par_snap   = 2.2;        // espessura exata da parede frontal p/ travas snap-in
iec_bolso_w    = 45.0;       // bolso traseiro aliviado p/ travas snap-in (abre p/ cima na PEI!)
iec_bolso_h    = 35.0;
iec_prof_fant  = 35.0;       // 23,0 mm corpo + 12,0 mm terminais (fantasma CGAL)
iec_y_cen      = -22.0;      // lado esquerdo da zona inferior (visto de tras)
iec_h_cen      = 48.0;       // centro vertical na zona inferior (h = 33,1..62,9 mm)

/* [Moldura Traseira (180°) e Recorte no Cesto PP] */
mold_w         = 116.0;      // largura externa (y = -58..+58 -> +-30°; >26 mm livre dos dentes!)
mold_h0        = 18.0;       // base inferior (18 mm acima do fundo do cesto)
mold_h1        = 170.0;      // topo (19 mm abaixo de suporte_parede_imp em 189 mm!)
mold_h         = mold_h1 - mold_h0; // 152,0 mm
cut_w          = 96.0;       // recorte retangular unico no PP: 96,0 x 128,0 mm
cut_h0         = 30.0;
cut_h1         = 158.0;
cut_h          = cut_h1 - cut_h0;   // 128,0 mm
cut_r          = 4.0;        // raio de canto no recorte PP (evita trinca)

x_mold_ext     = 118.0;      // face frontal externa plana da moldura (x = -118,0 mm)
x_contra_in    = 92.0;       // face interna plana da contra-moldura (x = -92,0 mm)
cesto_folga_r  = 0.08;       // folga radial simbolica de ajuste/CGAL contra superficie PP

// 6 furos sanduiche M3 (3 esq. + 3 dir. na aba externa, fora do recorte 96 x 128 mm)
fix_mold_y     = 53.0;       // y = +-53,0 mm (5 mm do recorte, 5 mm da borda)
fix_mold_hs    = [28.0, 94.0, 160.0];

// Zona superior (acesso + 4 insertos M3 p/ porta_traseira_imp)
porta_w        = 96.0;       // largura da tampa removivel (y = -48..+48)
porta_h0       = 70.0;       // base da tampa (4 mm acima da zona IEC C14)
porta_h1       = 158.0;      // topo da tampa (alinhado ao topo do recorte)
porta_h        = porta_h1 - porta_h0; // 88,0 mm
porta_t        = 3.0;        // espessura da placa da tampa
porta_rim_h    = 2.2;        // altura do colar traseiro de centragem
porta_folga    = 0.3;        // folga perimetral do colar de centragem
ins_porta_y    = 41.5;       // 4 insertos M3 nos cantos superiores/inferiores da janela
ins_porta_h0   = 76.5;
ins_porta_h1   = 151.5;

// Janela de acesso livre na zona superior (entre os 4 cantos de inserto)
jan_w          = 90.0;       // largura da janela (y = -45..+45)
jan_h0         = 72.0;       // base da janela
jan_h1         = 156.0;      // topo da janela (alt. 84 mm)
boss_canto_w   = 11.0;       // bloco de canto p/ inserto M3 (deixa centro 68 x 62 e abas 90 x 84!)

/* [Ventilacao Traseira (Entrada Fria Inferior + Grade da Porta)] */
// Entrada inferior ao lado direito da IEC C14: 5 fendas verticais 4,5 x 28,0 mm
vent_inf_n     = 5;
vent_inf_w     = 4.5;
vent_inf_bar   = 3.0;
vent_inf_h     = 28.0;
vent_inf_y_cen = 24.0;
vent_inf_h_cen = 48.0;

// Grade da porta traseira: 6 linhas x 2 colunas (nervura central 3,0 mm) = 12 fendas 37,5 x 4,5 mm
vent_pt_rows   = 6;
vent_pt_slot_h = 4.5;
vent_pt_bar_h  = 4.2;
vent_pt_slot_w = 37.5;
vent_pt_rib_w  = 3.0;
vent_pt_h_cen  = (porta_h0 + porta_h1) / 2; // 114,0 mm

/* [Grades Laterais de Ventilacao Cruzada (grade_vent_imp — 2x em 90° e 270°)] */
gr_h_cen       = 135.0;      // h = 108..162 mm (27 mm abaixo de suporte_parede; Δh ~ 9 cm!)
gr_w_ext       = 68.0;       // largura externa da grade lateral
gr_h_ext       = 54.0;       // altura externa da grade lateral
gr_cut_w       = 52.0;       // recorte retangular lateral no cesto PP: 52,0 x 38,0 mm
gr_cut_h       = 38.0;
gr_colar_folga = 0.3;        // folga por lado do colar guia no recorte PP
gr_colar_par   = 2.6;        // espessura da parede do colar guia
gr_r_face      = 118.0;      // face externa plana da grade lateral (r = 118,0 mm)
gr_fix_x       = 29.5;       // 4x furos escareados M3 nos cantos (+-29,5 x +-22,5)
gr_fix_z       = 22.5;
gr_vent_n      = 6;          // 6 fendas verticais 4,5 x 31,0 mm (barras 3,0 mm)
gr_vent_w      = 4.5;
gr_vent_bar    = 3.0;
gr_vent_h      = 31.0;

/* [Calculo Automatico da Area Aberta Livre de Ventilacao (cm²)] */
function area_slot_obl(comp, larg) = larg * (comp - larg) + PI * pow(larg/2, 2);

area_vent_inf_cm2   = vent_inf_n * area_slot_obl(vent_inf_h, vent_inf_w) / 100.0;
area_vent_porta_cm2 = (vent_pt_rows * 2) * area_slot_obl(vent_pt_slot_w, vent_pt_slot_h) / 100.0;
area_vent_gr1_cm2   = gr_vent_n * area_slot_obl(gr_vent_h, gr_vent_w) / 100.0;
area_vent_total_cm2 = area_vent_inf_cm2 + area_vent_porta_cm2 + 2 * area_vent_gr1_cm2;

echo(str("15_porta_traseira_cesto v1.1 | RECORTES PP: Traseiro (180°) = ", cut_w, " x ", cut_h,
         " mm (h=", cut_h0, "..", cut_h1, ", R", cut_r, ") | 2x Laterais (90°/270°) = ",
         gr_cut_w, " x ", gr_cut_h, " mm (h=", gr_h_cen - gr_cut_h/2, "..", gr_h_cen + gr_cut_h/2,
         ", R", cut_r, ")"));
echo(str("15_porta_traseira_cesto v1.1 | VENTILACAO LIVRE: Inf. 180° = ",
         round(area_vent_inf_cm2*100)/100, " cm² | Porta 180° = ",
         round(area_vent_porta_cm2*100)/100, " cm² | 2x Grades 90°/270° = ",
         round(2*area_vent_gr1_cm2*100)/100, " cm² (", round(area_vent_gr1_cm2*100)/100,
         " cm²/un) => TOTAL = ", round(area_vent_total_cm2*100)/100, " cm² (meta 38-40 cm²)"));

// =====================================================================
// 1. UTILITARIOS GEOMETRICOS (CESTO CONICO DEC-052 + RETANGULO ARREDONDADO)
// =====================================================================
module cesto_cone_solido(dr = 0, h0 = -10, h1 = cesto_vis_h + 10, fn = 180) {
    translate([0, 0, h0])
        cylinder(r1 = r_cesto_int(h0) + dr, r2 = r_cesto_int(h1) + dr, h = h1 - h0, $fn = fn);
}

module rect_arred_2d(w, h, r = 3.0) {
    offset(r = r, $fn = 24) offset(r = -r, $fn = 24)
        square([w, h], center = true);
}

// Fenda oblonga 2D (hull de 2 circulos — nunca colapsa no Clipper!)
module fenda_obl_2d(w, h) {
    r = min(w, h) / 2;
    if (w >= h) {
        hull() for (sx = [-1, 1]) translate([sx * (w/2 - r), 0]) circle(r = r, $fn = 20);
    } else {
        hull() for (sy = [-1, 1]) translate([0, sy * (h/2 - r)]) circle(r = r, $fn = 20);
    }
}

// Extrusao radial ao longo de -X (p/ moldura/porta em 180°, onde plano YZ e a face frontal)
module extrude_x(x0, dx) {
    translate([x0, 0, 0])
        rotate([0, 90, 0])
            rotate([0, 0, 90])
                linear_extrude(height = dx)
                    children();
}

// Recorte 2D da janela superior da moldura (retangulo 90 x 84 menos os 4 blocos de canto M3)
module janela_superior_2d(shrink = 0) {
    difference() {
        translate([0, (jan_h0 + jan_h1)/2])
            rect_arred_2d(jan_w - 2*shrink, (jan_h1 - jan_h0) - 2*shrink, r = 3.0);
        // 4 blocos de canto p/ alojamento dos insertos M3 (Ø 4,0 x 6,7 mm)
        for (sy = [-1, 1], sh = [-1, 1]) {
            yc = sy * (jan_w/2 - boss_canto_w/2 + 1.0);
            hc = sh < 0 ? (jan_h0 + boss_canto_w/2 - 1.0) : (jan_h1 - boss_canto_w/2 + 1.0);
            translate([yc, hc])
                offset(r = shrink, $fn = 20)
                    rect_arred_2d(boss_canto_w + 2.0, boss_canto_w + 2.0, r = 3.0);
        }
    }
}

// =====================================================================
// 2. MOLDURA TRASEIRA EXTERNA EM 180° (moldura_traseira_imp)
//    Face externa 100% PLANA em x = -x_mold_ext (-118,0 mm).
//    Na impressao: x = -x_mold_ext apoia em Z = 0 (+X global = +Z_print -> ZERO suporte!).
// =====================================================================
module moldura_traseira() {
    difference() {
        union() {
            // 2.1 Corpo principal da moldura: face externa plana em x = -x_mold_ext,
            //     face traseira concava acompanhando R_ext(h) + folga simbolica 0,08 mm!
            difference() {
                extrude_x(-x_mold_ext, 26.0)
                    translate([0, (mold_h0 + mold_h1)/2])
                        rect_arred_2d(mold_w, mold_h, r = 5.0);
                cesto_cone_solido(dr = cesto_par + cesto_folga_r, h0 = mold_h0 - 5, h1 = mold_h1 + 5);
            }

            // 2.2 Colar guia discreto de 1,9 mm entrando no recorte 96 x 128 mm (facilita montagem!)
            //     Fica estritamente dentro do recorte PP (folga 0,3 mm/lado) e para antes de R_int(h)!
            intersection() {
                difference() {
                    cesto_cone_solido(dr = cesto_par + 1.5, h0 = cut_h0 - 2, h1 = cut_h1 + 2);
                    cesto_cone_solido(dr = 0.2, h0 = cut_h0 - 3, h1 = cut_h1 + 3);
                }
                extrude_x(-x_mold_ext, 28.0)
                    difference() {
                        translate([0, (cut_h0 + cut_h1)/2])
                            rect_arred_2d(cut_w - 0.6, cut_h - 0.6, r = cut_r);
                        translate([0, (cut_h0 + cut_h1)/2])
                            rect_arred_2d(cut_w - 6.0, cut_h - 6.0, r = 3.0);
                    }
            }
        }

        // 2.3 Rasgo exato IEC C14 (39,8 x 29,8 mm) atravessando a parede frontal de 2,2 mm
        extrude_x(-x_mold_ext - 1.0, 26.0)
            translate([iec_y_cen, iec_h_cen])
                square([iec_cad_w, iec_cad_h], center = true);

        // 2.4 Bolso traseiro aliviado da IEC C14 (45,0 x 35,0 mm atras dos 2,2 mm frontais!)
        //     Na impressao (+X = +Z_print), o bolso ALARGA subindo -> ZERO overhang!
        extrude_x(-x_mold_ext + iec_par_snap, 26.0)
            translate([iec_y_cen, iec_h_cen])
                rect_arred_2d(iec_bolso_w, iec_bolso_h, r = 2.0);

        // 2.5 Grade inferior de entrada de ar frio (5 fendas verticais 4,5 x 28,0 mm)
        pitch_inf = vent_inf_w + vent_inf_bar;
        extrude_x(-x_mold_ext - 1.0, 26.0)
            for (i = [0 : vent_inf_n - 1]) {
                yi = vent_inf_y_cen + (i - (vent_inf_n - 1)/2) * pitch_inf;
                translate([yi, vent_inf_h_cen])
                    fenda_obl_2d(vent_inf_w, vent_inf_h);
            }

        // 2.6 Janela superior livre de acesso (~90 x 84 mm com 4 cantos p/ insertos M3)
        extrude_x(-x_mold_ext - 1.0, 28.0)
            janela_superior_2d(shrink = 0);

        // 2.7 4 furos de inserto M3 (Ø 4,0 x 6,7 mm abrindo na face plana Z_print = 0!)
        //     + alivio passante Ø 3,4 mm c/ transicao 45° (zero overhang!)
        for (sy = [-1, 1], hp = [ins_porta_h0, ins_porta_h1]) {
            translate([-x_mold_ext - 0.5, sy * ins_porta_y, hp])
                rotate([0, 90, 0]) {
                    cylinder(d = ins_d, h = ins_p + 0.5, $fn = 24);
                    translate([0, 0, ins_p + 0.45])
                        cylinder(d1 = ins_d, d2 = m3_pass, h = 0.35, $fn = 24);
                    cylinder(d = m3_pass, h = 25.0, $fn = 20);
                }
        }

        // 2.8 6 furos passantes M3 + escareado 90° em Z_print = 0 (3 esq. + 3 dir.)
        for (sy = [-1, 1], hf = fix_mold_hs) {
            translate([-x_mold_ext - 0.05, sy * fix_mold_y, hf])
                rotate([0, 90, 0]) {
                    cylinder(d1 = m3_esc_d + 0.1, d2 = m3_pass, h = (m3_esc_d - m3_pass)/2 + 0.05, $fn = 28);
                    cylinder(d = m3_pass, h = 28.0, $fn = 20);
                }
        }
    }
}

// =====================================================================
// 3. CONTRA-MOLDURA INTERNA DE REFORCO EM 180° (contra_moldura_imp)
//    Face interna 100% PLANA em x = -x_contra_in (-92,0 mm -> apoia em Z = 0 na impressao!).
//    Face externa curva acompanha R_int(h) - 0,08 mm (cone 0,66°).
//    6 nichos de porca sextavada M3 capturada (5,65 mm entre faces + cone 45° zero overhang!).
// =====================================================================
module contra_moldura() {
    difference() {
        // 3.1 Anel curvo interno limitado entre R_int(h) e o plano interno x = -x_contra_in
        intersection() {
            cesto_cone_solido(dr = -cesto_folga_r, h0 = mold_h0 - 2, h1 = mold_h1 + 2);
            extrude_x(-x_mold_ext, x_mold_ext - x_contra_in)
                translate([0, (mold_h0 + mold_h1)/2])
                    rect_arred_2d(mold_w, mold_h, r = 5.0);
        }

        // 3.2 Janela central 96,0 x 128,0 mm alinhada ao recorte do cesto PP
        extrude_x(-x_mold_ext - 1.0, x_mold_ext - x_contra_in + 3.0)
            translate([0, (cut_h0 + cut_h1)/2])
                rect_arred_2d(cut_w, cut_h, r = cut_r);

        // 3.3 6 furos M3 + alojamentos de porca sextavada M3 capturada (abertos em Z_print = 0!)
        //     Faces retas da porca (5,65 mm) alinhadas as bordas estreitas y = +-48 / +-58 ->
        //     parede lateral minima 2,175 mm preservada em toda a altura (inclusive na transicao 40°)!
        cone_h = (m3_porca_d - m3_pass) / (2 * tan(40)); // ~1,86 mm a <= 40° da vertical
        for (sy = [-1, 1], hf = fix_mold_hs) {
            translate([-x_contra_in + 0.05, sy * fix_mold_y, hf])
                rotate([0, -90, 0]) {
                    // Nicho sextavado M3 (5,65 mm entre faces em Y -> 2,175 mm parede/lado, prof. 3,4 mm)
                    cylinder(d = m3_porca_d, h = 3.45, $fn = 6);
                    // Transicao 40° sextavado -> circulo Ø 3,4 mm (preserva parede 2,175 mm em Y e ZERO overhang!)
                    hull() {
                        translate([0, 0, 3.4])
                            cylinder(d = m3_porca_d, h = 0.05, $fn = 6);
                        translate([0, 0, 3.4 + cone_h])
                            cylinder(d = m3_pass, h = 0.05, $fn = 24);
                    }
                    // Furo passante M3 ate a face externa curva
                    cylinder(d = m3_pass, h = 25.0, $fn = 20);
                }
        }
    }
}

// =====================================================================
// 4. PORTA TRASEIRA REMOVIVEL VENTILADA (porta_traseira_imp)
//    Placa plana 3,0 mm (96 x 88 mm) apoiada na face externa da moldura +
//    colar traseiro de centragem (2,2 mm, folga 0,3 mm/lado) entrando na janela.
//    Na impressao: face externa plana em Z = 0 (ZERO overhang!).
// =====================================================================
module porta_traseira() {
    x_pt_ext = x_mold_ext + porta_t + 0.05; // -121,05 mm (0,05 mm folga simbolica CGAL)
    pitch_pt = vent_pt_slot_h + vent_pt_bar_h;

    difference() {
        union() {
            // 4.1 Placa principal da porta (esp. 3,0 mm, borda externa com chanfro suave)
            extrude_x(-x_pt_ext, porta_t)
                translate([0, (porta_h0 + porta_h1)/2])
                    rect_arred_2d(porta_w, porta_h, r = 4.0);

            // 4.2 Colar traseiro de centragem (encaixa na janela da moldura c/ folga 0,3 mm/lado!)
            extrude_x(-x_pt_ext + porta_t - 0.1, porta_rim_h + 0.1)
                difference() {
                    janela_superior_2d(shrink = porta_folga);
                    janela_superior_2d(shrink = porta_folga + 2.4);
                }
        }

        // 4.3 4 furos escareados M3 nos cantos (4x M3 x 10 escareados nos insertos da moldura)
        for (sy = [-1, 1], hp = [ins_porta_h0, ins_porta_h1]) {
            translate([-x_pt_ext - 0.05, sy * ins_porta_y, hp])
                rotate([0, 90, 0]) {
                    cylinder(d1 = m3_esc_d + 0.1, d2 = m3_pass, h = (m3_esc_d - m3_pass)/2 + 0.05, $fn = 28);
                    cylinder(d = m3_pass, h = porta_t + 3.0, $fn = 20);
                }
        }

        // 4.4 Grade de ventilacao integrada (6 linhas x 2 colunas = 12 fendas 37,5 x 4,5 mm)
        extrude_x(-x_pt_ext - 1.0, porta_t + porta_rim_h + 2.0)
            for (r = [0 : vent_pt_rows - 1], sc = [-1, 1]) {
                hr = vent_pt_h_cen + (r - (vent_pt_rows - 1)/2) * pitch_pt;
                yc = sc * (vent_pt_rib_w/2 + vent_pt_slot_w/2);
                translate([yc, hr])
                    fenda_obl_2d(vent_pt_slot_w, vent_pt_slot_h);
            }
    }
}

// =====================================================================
// 5. GRADE LATERAL DE VENTILACAO CRUZADA (grade_vent_imp — IMPRIMIR 2x!)
//    Montada em 90° (+Y) e 270° (-Y), h = 108..162 mm.
//    Modelada na orientacao local 180° (-X) e rotacionada p/ 90°/270° na montagem!
//    Face externa 100% PLANA em Z = 0 na impressao (ZERO suporte!).
// =====================================================================
module grade_vent_base() {
    col_w = gr_cut_w - 2 * gr_colar_folga; // 51,4 mm
    col_h = gr_cut_h - 2 * gr_colar_folga; // 37,4 mm
    pitch_g = gr_vent_w + gr_vent_bar;

    difference() {
        union() {
            // 5.1 Corpo externo da grade: face externa plana em x = -gr_r_face,
            //     face traseira concava acompanhando R_ext(h) + 0,08 mm!
            difference() {
                extrude_x(-gr_r_face, 14.0)
                    translate([0, gr_h_cen])
                        rect_arred_2d(gr_w_ext, gr_h_ext, r = 4.0);
                cesto_cone_solido(dr = cesto_par + cesto_folga_r,
                                  h0 = gr_h_cen - gr_h_ext, h1 = gr_h_cen + gr_h_ext);
            }

            // 5.2 Colar guia 2,1 mm entrando no recorte 52 x 38 mm do cesto PP (rente a R_int!)
            intersection() {
                difference() {
                    cesto_cone_solido(dr = cesto_par + 1.5,
                                      h0 = gr_h_cen - gr_cut_h, h1 = gr_h_cen + gr_cut_h);
                    cesto_cone_solido(dr = 0.05,
                                      h0 = gr_h_cen - gr_cut_h - 1, h1 = gr_h_cen + gr_cut_h + 1);
                }
                extrude_x(-gr_r_face, 18.0)
                    difference() {
                        translate([0, gr_h_cen])
                            rect_arred_2d(col_w, col_h, r = cut_r);
                        translate([0, gr_h_cen])
                            rect_arred_2d(col_w - 2*gr_colar_par, col_h - 2*gr_colar_par, r = 2.0);
                    }
            }
        }

        // 5.3 6 fendas verticais paralelas 4,5 x 31,0 mm (atravessam limpas -> ZERO overhang!)
        extrude_x(-gr_r_face - 1.0, 20.0)
            for (i = [0 : gr_vent_n - 1]) {
                yi = (i - (gr_vent_n - 1)/2) * pitch_g;
                translate([yi, gr_h_cen])
                    fenda_obl_2d(gr_vent_w, gr_vent_h);
            }

        // 5.4 4 furos escareados M3 nos cantos (4x M3 x 12-14 + porcas/arruelas M3 por dentro)
        for (sy = [-1, 1], sz = [-1, 1]) {
            translate([-gr_r_face - 0.05, sy * gr_fix_x, gr_h_cen + sz * gr_fix_z])
                rotate([0, 90, 0]) {
                    cylinder(d1 = m3_esc_d + 0.1, d2 = m3_pass, h = (m3_esc_d - m3_pass)/2 + 0.05, $fn = 28);
                    cylinder(d = m3_pass, h = 18.0, $fn = 20);
                }
        }
    }
}

module grade_vent_90()  { rotate([0, 0, -90]) grade_vent_base(); } // 180° -> 90° (+Y)
module grade_vent_270() { rotate([0, 0,  90]) grade_vent_base(); } // 180° -> 270° (-Y)

// =====================================================================
// 6. REFERENCIAS FANTASMA (CESTO RECORTADO, 3x SUPORTE PAREDE, IEC C14)
// =====================================================================
module cesto_recortado() {
    difference() {
        union() {
            // Parede conica PP (h = 0..cesto_vis_h)
            difference() {
                cesto_cone_solido(dr = cesto_par, h0 = 0, h1 = cesto_vis_h);
                cesto_cone_solido(dr = 0, h0 = -1, h1 = cesto_vis_h + 1);
            }
            // Fundo plano PP (h = -cesto_par..0)
            translate([0, 0, -cesto_par])
                cylinder(r = r_cesto_ext(0), h = cesto_par, $fn = 180);
            // 4 dentes internos em 45/135/225/315° (h = 0..225 mm)
            for (i = [0 : n_dentes - 1])
                rotate([0, 0, ang_dente0 + i * 360 / n_dentes])
                    intersection() {
                        cesto_cone_solido(dr = cesto_par, h0 = 0, h1 = h_mdf_inf);
                        translate([r_cesto_int(0) - dente_proj, -dente_t/2, 0])
                            cube([dente_proj + 5.0, dente_t, h_mdf_inf]);
                    }
        }

        // Recorte retangular traseiro em 180° (96,0 x 128,0 mm, h = 30..158, R 4)
        extrude_x(-135.0, 55.0)
            translate([0, (cut_h0 + cut_h1)/2])
                rect_arred_2d(cut_w, cut_h, r = cut_r);

        // 2 recortes retangulares laterais em 90° e 270° (52,0 x 38,0 mm, h = 116..154, R 4)
        for (a = [-90, 90]) rotate([0, 0, a])
            extrude_x(-135.0, 55.0)
                translate([0, gr_h_cen])
                    rect_arred_2d(gr_cut_w, gr_cut_h, r = cut_r);
    }
}

// 3 suportes curvos de parede de referencia (11_pedestal_v1.scad: 90/180/270°, h = 189..225 mm)
module suportes_parede_ref() {
    for (a = ang_sup) rotate([0, 0, a])
        intersection() {
            cesto_cone_solido(dr = -cesto_folga_r, h0 = sup_h0, h1 = sup_h1);
            translate([sup_r_in, -sup_w/2, sup_h0])
                cube([25.0, sup_w, sup_h1 - sup_h0]);
        }
}

// Fantasma da tomada IEC C14 real (39,5 x 29,5 x 35,0 mm + aba frontal 47 x 33 x 2,5 mm)
module iec_c14_fantasma() {
    // Corpo interno + terminais (39,5 x 29,5 x 35 mm entrando atras da face externa)
    color("DimGray")
        extrude_x(-x_mold_ext, iec_prof_fant)
            translate([iec_y_cen, iec_h_cen])
                square([iec_real_w, iec_real_h], center = true);
    // Flange frontal externa da IEC C14 (apoia fora da moldura com 0,05 mm folga CGAL)
    color([0.22, 0.22, 0.24])
        extrude_x(-x_mold_ext - 2.6, 2.5)
            translate([iec_y_cen, iec_h_cen])
                rect_arred_2d(46.0, 33.0, r = 2.0);
}

// =====================================================================
// 7. PECAS IMPRIMIVEIS (100% PLANAS EM Z = 0, ZERO SUPORTE!)
// =====================================================================
module moldura_traseira_imp() {
    // Face externa plana (x = -x_mold_ext) rotacionada p/ Z = 0 (+X -> +Z)!
    rotate([0, -90, 0])
        translate([x_mold_ext, 0, -(mold_h0 + mold_h1)/2])
            moldura_traseira();
}

module contra_moldura_imp() {
    // Face interna plana (x = -x_contra_in) rotacionada p/ Z = 0 (-X -> +Z)!
    rotate([0, 90, 0])
        translate([x_contra_in, 0, -(mold_h0 + mold_h1)/2])
            contra_moldura();
}

module porta_traseira_imp() {
    // Face externa plana (x = -(x_mold_ext + porta_t + 0,05)) rotacionada p/ Z = 0!
    x_pt_ext = x_mold_ext + porta_t + 0.05;
    rotate([0, -90, 0])
        translate([x_pt_ext, 0, -(porta_h0 + porta_h1)/2])
            porta_traseira();
}

module grade_vent_imp() {
    // Face externa plana (x = -gr_r_face) rotacionada p/ Z = 0 (+X -> +Z)!
    rotate([0, -90, 0])
        translate([gr_r_face, 0, -gr_h_cen])
            grade_vent_base();
}

// =====================================================================
// 8. TESTE CGAL DE COLISOES (t_colisao_porta_cesto — DEVE SAIR VAZIO!)
// =====================================================================
module t_colisao_porta_cesto() {
    // 1. Moldura traseira x Contra-moldura
    intersection() { moldura_traseira(); contra_moldura(); }
    // 2. Moldura traseira x Porta traseira
    intersection() { moldura_traseira(); porta_traseira(); }
    // 3. Contra-moldura x Porta traseira
    intersection() { contra_moldura(); porta_traseira(); }
    // 4. IEC C14 fantasma x (Moldura + Contra-moldura + Porta + Cesto)
    intersection() {
        iec_c14_fantasma();
        union() { moldura_traseira(); contra_moldura(); porta_traseira(); cesto_recortado(); }
    }
    // 5. Todas as pecas impressas (moldura + contra + porta + 2x grades) x Cesto recortado c/ 4 dentes
    intersection() {
        union() { moldura_traseira(); contra_moldura(); porta_traseira(); grade_vent_90(); grade_vent_270(); }
        cesto_recortado();
    }
    // 6. Todas as pecas impressas + IEC C14 x 3 suportes de parede (90/180/270°, h = 189..225 mm)
    intersection() {
        union() {
            moldura_traseira(); contra_moldura(); porta_traseira();
            grade_vent_90(); grade_vent_270(); iec_c14_fantasma();
        }
        suportes_parede_ref();
    }
    // 7. 2x Grades laterais x Moldura / Contra-moldura / Porta
    intersection() {
        union() { grade_vent_90(); grade_vent_270(); }
        union() { moldura_traseira(); contra_moldura(); porta_traseira(); }
    }
}

// =====================================================================
// 9. MONTAGENS E SELETOR PRINCIPAL
// =====================================================================
module montagem_completa(exp = 0) {
    color("LightSlateGray", 0.25) cesto_recortado();
    color("Orange", 0.70) suportes_parede_ref();
    color("DarkSlateGray") translate([-exp * 1.0, 0, 0]) moldura_traseira();
    color("SteelBlue")     translate([ exp * 1.0, 0, 0]) contra_moldura();
    color("Crimson")       translate([-exp * 2.2, 0, 0]) porta_traseira();
    translate([-exp * 1.8, 0, 0]) iec_c14_fantasma();
    color("DarkOrange")    translate([0,  exp * 1.2, 0]) grade_vent_90();
    color("DarkOrange")    translate([0, -exp * 1.2, 0]) grade_vent_270();
}

if (peca == "montagem") {
    montagem_completa(exp = 0);
} else if (peca == "explodido") {
    montagem_completa(exp = 24);
} else if (peca == "corte") {
    difference() {
        montagem_completa(exp = 0);
        // Corte vertical em y = iec_y_cen (-22 mm) revelando IEC C14, moldura, PP e contra-moldura
        translate([-180, iec_y_cen, -20]) cube([360, 200, 300]);
    }
} else if (peca == "moldura_traseira_imp") {
    moldura_traseira_imp();
} else if (peca == "contra_moldura_imp") {
    contra_moldura_imp();
} else if (peca == "porta_traseira_imp") {
    porta_traseira_imp();
} else if (peca == "grade_vent_imp") {
    grade_vent_imp();
} else if (peca == "t_colisao_porta_cesto") {
    t_colisao_porta_cesto();
}
