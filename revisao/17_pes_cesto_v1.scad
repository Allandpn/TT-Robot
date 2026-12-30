// =====================================================================
// Robo de tenis de mesa - 4 PES DO CESTO ("PATAS HIBRIDO B") + MDF NAVAL 15 mm
// Versao 1.2 — 29/12/2026
//
// Conjunto de apoio inferior do cesto (Modo Mesa + Modo Pedestal):
//   - 4x sapata_pe_imp ("Pata Robotica Hibrido B" — 0° / 90° / 180° / 270°):
//       Eleva o fundo PP do cesto em pe_h = 15,0 mm (sola plana em z = -17,1 mm;
//       fundo externo PP em z_pp_bot = -2,1 mm; fundo interno em Z = 0).
//       Alcance radial de pe_r_in = 82,0 mm ate pe_r_out = 136,0 mm (+22,5 mm de
//       avanco estabilizador anti-tombamento frontal no Modo Mesa!).
//       Abraco externo na saia conica do cesto (0,66° DEC-052) de z = -2,1 mm ate
//       h_saia_top = 14,0 mm (+4,0 mm livre da moldura_traseira em h = 18,0 mm!),
//       espessura radial externa 4,5 mm + chanfro superior 2,0 mm x 45°.
//       Silhueta esportiva chanfrada 100% Zero-Suporte imprimindo EM PE sobre a
//       sola plana em Z = 0 (todas as rampas externas recuam <= 45° subindo em +Z).
//       Alojamento conico interno com folga radial pe_folga_r = 0,25 mm + alivio
//       obrigatorio de canto 45° (4,8 mm x 45° no fundo PP, 0,0% overhang!) para a
//       sapata nunca balancar no raio inferior de injecao do cesto plastico.
//       2x furos verticais por sapata (8x total) em local (x = 94,0; y = +-18,0 mm;
//       r = 95,7 mm -> +14,2 mm livre da fonte e +11,3 mm dentro da borda do MDF):
//         - Passante Ø 5,4 mm (M5 x 30 + arruela/porca acima do MDF 15 mm OU
//           parafuso madeira/chipboard Ø 4,5-5,0 x 25 mm cravado no MDF 15 mm);
//         - Rebaixo inferior Ø 10,8 x 4,5 mm + cone de transicao 44° (h = 2,80 mm)
//           -> sobram 7,7 mm de PETG macico de aperto e 0,0% overhang!
//       Guia gravada na sola plana em (x = 116,0; y = 0) p/ pad antiderrapante de
//       EVA/feltro/borracha Ø 30 mm (anel em V 0,5 mm prof. x 0,8 mm larg.,
//       d_ext = 30,4 / d_int = 28,8 mm, paredes a 38,7° -> 0,0% overhang!).
//   - Disco interno de MDF naval 15 mm (dxf2d_mdf_fundo):
//       Ø 214,0 mm (R = 107,0 mm), h = 0..15,0 mm — entra 100% liso por dentro dos
//       4 dentes do cesto (Ø 215,9 mm) e fica +3,0 mm abaixo da contra_moldura_imp
//       (h = 18,0 mm). Serve de chassi estrutural de aperto dos 4 pes e base plana
//       para a fonte 12 V / 10 A + berco_fonte_imp + tampa_220v_imp (h = 15..54 mm).
//
// Unidades: mm. Coordenadas globais do cesto (DEC-052 + DEC-053):
//           Z = 0 = fundo interno do cesto (h = 0 mm); z_pp_bot = -2,1 mm;
//           0° (+X) = frente; 180° (-X) = traseira (porta/IEC C14);
//           90° (+Y) e 270° (-Y) = laterais.
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem"          (cesto + 4 dentes + MDF naval 15 mm + ref. 14 eletronica + ref. 15 moldura 180° + 4 sapatas + 8 parafusos + chao)
//               | "explodido"       (vista explodida vertical: 4 sapatas, parafusos, fundo PP, MDF naval 15 mm e eletronica)
//               | "corte"           (corte vertical em y = -18 mm passando pelos parafusos 0°/180°, alivio 45°, moldura e contra-moldura)
//   Impressao:  "sapata_pe_imp"     (IMPRIMIR 4x em PETG — 1 sapata centrada c/ sola plana em Z = 0, 100% Zero-Suporte)
//               | "bandeja_4_pes_imp" (IMPRIMIR 1x em PETG — bandeja 2x2 c/ as 4 sapatas <= 200 mm, sola plana em Z = 0, 100% Zero-Suporte)
//               | "gabarito_mdf_fundo_imp" (pelicula esqueletica 0,40 mm / 2 camadas p/ riscar MDF naval 15 mm Ø 214 + centro Ø 4 + 8 furos Ø 5,4)
//   Perfil 2D:  "dxf2d_mdf_fundo"   (perfil 2D 1:1 do disco MDF naval 15 mm Ø 214 mm + 8 furos Ø 5,4 mm + centro Ø 4 mm)
//   Teste CGAL: "t_colisao_pes"     (bateria CGAL completa de 6 testes: DEVE SAIR VAZIO!)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel, perfil 2D ou teste CGAL
peca = "montagem"; // [montagem, explodido, corte, sapata_pe_imp, bandeja_4_pes_imp, gabarito_mdf_fundo_imp, dxf2d_mdf_fundo, t_colisao_pes]

/* [Cesto REAL — DEC-052 + DEC-053 (medicao 10/12/2026)] */
cesto_par      = 2.1;        // espessura REAL da parede e fundo PP do cesto
cesto_cone_deg = 0.66;       // conicidade REAL medida do cesto
h_saida        = 256.3;      // altura da saida das bolas (R_int = 114,4 mm)
R_cesto_saida  = 114.4;      // raio interno REAL na altura da saida
n_dentes       = 4;          // 4 ressaltos internos em 45/135/225/315°
ang_dente0     = 45;
dente_t        = 1.5;        // espessura tangencial de cada dente
dente_proj     = 3.5;        // projecao radial interna (h = 0..225 mm)
h_dente_top    = 225.0;      // altura maxima dos dentes internos
cesto_vis_h    = 180.0;      // altura do trecho inferior do cesto exibido na montagem

function r_cesto_int(h) = R_cesto_saida + (h - h_saida) * tan(cesto_cone_deg);
function r_cesto_ext(h) = r_cesto_int(h) + cesto_par;

z_pp_bot       = -cesto_par; // face externa inferior do fundo PP (-2,1 mm)

/* [Disco Interno de MDF Naval 15 mm (chassi estrutural de fundo)] */
mdf_naval_d    = 214.0;      // Ø 214,0 mm (R = 107,0 mm -> 100% livre dos 4 dentes Ø 215,9 mm!)
mdf_naval_t    = 15.0;       // espessura MDF naval (h = 0..15,0 mm -> +3,0 mm abaixo contra_moldura!)
mdf_cen_d      = 4.0;        // furo central de referencia no perfil 2D DXF

/* [Sapata Robotica "Pata Hibrido B" (4x em 0/90/180/270°)] */
ang_pes        = [0, 90, 180, 270];
pe_h           = 15.0;       // altura de elevacao sob o fundo PP (sola em z = -17,1 mm)
pe_r_in        = 82.0;       // alcance radial interno (apoio sob fundo PP e MDF naval)
pe_r_out       = 136.0;      // alcance radial externo (+22,5 mm anti-tombamento frontal!)
pe_r_mid       = 113.5;      // posicao X do ombro lateral na saia do cesto
h_saia_top     = 14.0;       // topo do abraco na saia (+4,0 mm livre da moldura 180° em h = 18!)

// Secoes esportivas chanfradas (100% Zero-Suporte em pe sobre a sola plana Z = 0)
pe_r_canto     = 5.0;        // raio de arredondamento dos cantos da base e rampa
pe_base_h      = 5.6;        // altura da faixa vertical inferior da sola (z = -17,1..-11,5)
pe_w_in        = 52.0;       // largura na borda interna (x = 82,0)
pe_w_mid       = 56.0;       // largura no ombro lateral (x = 113,5)
pe_w_out_base  = 36.0;       // largura na ponta frontal da sola (x = 136,0)
pe_r_out_ramp  = 126.6;      // recuo da ponta frontal em z = -2,1 (rampa dorsal exata 45°!)
pe_w_out_ramp  = 46.0;       // largura na ponta recuada em z = -2,1 (100% dentro da base!)

// Colar superior abracando o cone do cesto (z = -2,1..14,0 mm)
pe_saia_par    = 4.5;        // espessura radial externa na borda superior antes do chanfro
pe_chanfro_top = 2.0;        // chanfro superior 2,0 mm x 45° (z = 12,0..14,0 mm)
pe_w_colar_12  = 49.0;       // largura do colar em z = 12,0 mm
pe_w_colar_14  = 48.0;       // largura do colar no topo z = 14,0 mm
pe_folga_r     = 0.25;       // folga radial no alojamento conico do cesto

// Alivio de canto inferior PP (4,8 mm radial x 45° -> 0,0% overhang e 0% balanco no raio PP!)
alivio_rad     = 4.8;        // largura radial do alivio sob o canto externo do fundo PP
alivio_base_w  = 0.6;        // fundo plano estreito do canal de alivio (evita quina degenerada)
alivio_prof    = alivio_rad - alivio_base_w; // 4,2 mm de profundidade -> rampa interna exata 45,0°!

/* [Fixacao Vertical (2x por sapata = 8x total) e Guia de Pad Antiderrapante] */
bolt_x         = 94.0;       // coordenada radial local (r_bolt = 95,7 mm -> +14,2 mm livre da fonte!)
bolt_y         = 18.0;       // afastamento simetrico em Y (+-18,0 mm)
bolt_d         = 5.4;        // furo passante (M5 x 30 + porca OU chipboard Ø 4,5-5,0 x 25 mm)
bolt_reb_d     = 10.8;       // rebaixo inferior na sola p/ esconder cabeca do parafuso
bolt_reb_h     = 4.5;        // altura cilindrica do rebaixo na sola (z = -17,1..-12,6)
bolt_cone_deg  = 44.0;       // angulo da vertical do cone de transicao (0,0% overhang!)
bolt_cone_h    = ((bolt_reb_d - bolt_d) / 2) / tan(bolt_cone_deg); // 2,80 mm -> sobram 7,7 mm PETG!

// Guia gravada na sola plana p/ pad adesivo EVA / feltro / borracha Ø 30 mm
pad_x          = 116.0;      // dist. 28,4 mm dos rebaixos -> +7,8 mm livres de margem!
pad_d_ext      = 30.4;       // diametro externo do anel gravado
pad_d_int      = 28.8;       // diametro interno (largura = 0,8 mm)
pad_prof       = 0.5;        // profundidade do anel em V (paredes a 38,7° -> 0,0% overhang!)

/* [Referencias dos Modulos Vizinhos (14_eletronica_fundo + 15_porta_traseira)] */
// Ref. 15_porta_traseira_cesto_v1.scad (180°, h = 18..170 mm, y = -58..+58)
mold_w         = 116.0;
mold_h0        = 18.0;       // +4,0 mm acima do topo da sapata (h = 14,0 mm)!
mold_h1        = 170.0;
x_mold_ext     = 118.0;      // face externa plana da moldura em x = -118 mm
x_contra_in    = 92.0;       // face interna plana da contra-moldura em x = -92 mm (+3 mm acima MDF!)

// Ref. 14_eletronica_fundo_v1.scad sentado sobre o MDF naval (h = 15..54 mm)
elet_z0        = mdf_naval_t; // assentado em h = 15,0 mm (topo do MDF naval)
elet_box_x     = 105.5;      // envelope maximo em X (berco + orelhas)
elet_box_y     = 139.4;      // envelope maximo em Y (tampa 220V + fonte + berco)
elet_box_h     = 39.0;       // h = 15..54 mm (berco 3 + fonte 36)

// Bandeja 2x2 de impressao (4 sapatas juntas <= 200 mm na Bambu Lab A1)
bandeja_gap    = 12.0;       // espacamento entre pecas na mesa PEI

// Folga simbolica de contato em montagem/CGAL (evita coplanaridade numerica)
cgal_eps       = 0.05;

/* [Derivados] */
z_sola         = z_pp_bot - pe_h;              // -17,1 mm
z_rampa0       = z_sola + pe_base_h;           // -11,5 mm
z_chanfro      = h_saia_top - pe_chanfro_top;  // +12,0 mm
pe_len_x       = pe_r_out - pe_r_in;           // 54,0 mm
pe_cen_x       = (pe_r_in + pe_r_out) / 2;     // 109,0 mm
r_bolt_calc    = sqrt(bolt_x * bolt_x + bolt_y * bolt_y); // 95,71 mm
petg_aperto_h  = pe_h - (bolt_reb_h + bolt_cone_h);       // 7,70 mm

echo(str("17_pes_cesto v1.0 | Sapata ", pe_len_x, "x", pe_w_mid, "x", (h_saia_top - z_sola),
         " mm | Sola z=", z_sola, " mm | Saia h=", h_saia_top, " mm (+", (mold_h0 - h_saia_top),
         " mm livre moldura 180°) | MDF Ø", mdf_naval_d, "x", mdf_naval_t,
         " mm (dentes R=", round((r_cesto_int(0) - dente_proj)*100)/100,
         " mm) | Parafuso r=", round(r_bolt_calc*100)/100, " mm | PETG aperto=",
         round(petg_aperto_h*100)/100, " mm"));

// =====================================================================
// 1. UTILITARIOS GEOMETRICOS (SECOES 2D CONVEXAS ZERO-SUPORTE)
// =====================================================================
// Secao hexagonal/trapezoidal esportiva com cantos arredondados R = r_c
module secao_pe_2d(x_in, w_in, x_mid, w_mid, x_out, w_out, r_c = pe_r_canto) {
    hull() {
        for (sy = [-1, 1]) {
            translate([x_in + r_c,  sy * (w_in/2 - r_c)])  circle(r = r_c, $fn = 36);
            translate([x_mid,       sy * (w_mid/2 - r_c)]) circle(r = r_c, $fn = 36);
            translate([x_out - r_c, sy * (w_out/2 - r_c)]) circle(r = r_c, $fn = 36);
        }
    }
}

// Secao do colar superior acompanhando o arco externo do cesto (r = r_arc)
module secao_colar_2d(r_arc, w_y, r_f = 2.0) {
    offset(r = r_f, $fn = 24)
        offset(r = -r_f, $fn = 24)
            intersection() {
                circle(r = r_arc, $fn = 144);
                translate([98.0, -w_y/2])
                    square([r_arc - 96.0, w_y]);
            }
}

// =====================================================================
// 2. SAPATA ROBOTICA "PATA HIBRIDO B" (POSICAO MONTADA EM 0° / +X)
// =====================================================================
module sapata_pe_bruto() {
    r_col_12 = r_cesto_ext(z_chanfro) + pe_saia_par;
    r_col_14 = r_cesto_ext(h_saia_top) + pe_saia_par - pe_chanfro_top;

    union() {
        // Segmento A: Base / sola vertical (z = -17,1..-11,5 mm — 0° vertical, max aderencia PEI)
        translate([0, 0, z_sola])
            linear_extrude(height = pe_base_h + 0.02)
                secao_pe_2d(pe_r_in, pe_w_in, pe_r_mid, pe_w_mid, pe_r_out, pe_w_out_base);

        // Segmento B: Rampa dorsal esportiva 45° (z = -11,5..-2,1 mm — recua p/ dentro, 0% overhang!)
        hull() {
            translate([0, 0, z_rampa0])
                linear_extrude(height = 0.04)
                    secao_pe_2d(pe_r_in, pe_w_in, pe_r_mid, pe_w_mid, pe_r_out, pe_w_out_base);
            translate([0, 0, z_pp_bot - 0.04])
                linear_extrude(height = 0.04)
                    secao_pe_2d(pe_r_in, pe_w_in, pe_r_mid, pe_w_mid, pe_r_out_ramp, pe_w_out_ramp);
        }

        // Segmento C: Colar abracando a saia conica (z = -2,1..12,0 mm — <= 35° p/ dentro, 0% overhang!)
        hull() {
            translate([0, 0, z_pp_bot - 0.04])
                linear_extrude(height = 0.04)
                    secao_pe_2d(pe_r_in, pe_w_in, pe_r_mid, pe_w_mid, pe_r_out_ramp, pe_w_out_ramp);
            translate([0, 0, z_chanfro - 0.04])
                linear_extrude(height = 0.04)
                    secao_colar_2d(r_col_12, pe_w_colar_12, r_f = 2.0);
        }

        // Segmento D: Chanfro superior 2,0 mm x 45° do colar (z = 12,0..14,0 mm — 44,7°, 0% overhang!)
        hull() {
            translate([0, 0, z_chanfro - 0.04])
                linear_extrude(height = 0.04)
                    secao_colar_2d(r_col_12, pe_w_colar_12, r_f = 2.0);
            translate([0, 0, h_saia_top - 0.04])
                linear_extrude(height = 0.04)
                    secao_colar_2d(r_col_14, pe_w_colar_14, r_f = 1.5);
        }
    }
}

module sapata_pe() {
    r_cav_bot = r_cesto_ext(z_pp_bot) + pe_folga_r;
    r_cav_top = r_cesto_ext(h_saia_top + 2.0) + pe_folga_r;
    r_pad_med = (pad_d_ext + pad_d_int) / 4; // raio medio da guia gravada (14,8 mm)

    difference() {
        sapata_pe_bruto();

        // 1. Alojamento conico do cesto PP (z >= z_pp_bot com folga radial 0,25 mm)
        translate([0, 0, z_pp_bot])
            cylinder(r1 = r_cav_bot, r2 = r_cav_top, h = (h_saia_top + 2.0) - z_pp_bot, $fn = 144);

        // 2. Alivio obrigatorio de canto do fundo PP (4,8 mm radial x 45°):
        //    Parede interna sobe a 45° (voltada p/ cima -> 0,0% overhang!) e parede externa
        //    acompanha r_cav_bot; evita balanco no raio/rebarba inferior de injecao do PP!
        difference() {
            translate([0, 0, z_pp_bot - alivio_prof])
                cylinder(r = r_cav_bot, h = alivio_prof + 0.06, $fn = 144);
            translate([0, 0, z_pp_bot - alivio_prof - 0.05])
                cylinder(
                    r1 = r_cav_bot - alivio_base_w,
                    r2 = r_cav_bot - alivio_rad,
                    h  = alivio_prof + 0.12,
                    $fn = 144
                );
        }

        // 3. 2x Furos verticais de fixacao (passante Ø 5,4 + rebaixo Ø 10,8 x 4,5 + cone 44° -> 0% overhang!)
        for (sy = [-1, 1]) {
            translate([bolt_x, sy * bolt_y, 0]) {
                // Furo passante Ø 5,4 mm
                translate([0, 0, z_sola - 0.5])
                    cylinder(d = bolt_d, h = pe_h + 2.0, $fn = 42);
                // Rebaixo cilindrico inferior Ø 10,8 x 4,5 mm (esconde cabeca acima da mesa)
                translate([0, 0, z_sola - 0.05])
                    cylinder(d = bolt_reb_d, h = bolt_reb_h + 0.05, $fn = 48);
                // Cone de transicao 44° (Ø 10,8 -> Ø 5,4 em 2,80 mm -> 0,0% overhang!)
                translate([0, 0, z_sola + bolt_reb_h - 0.02])
                    cylinder(d1 = bolt_reb_d, d2 = bolt_d, h = bolt_cone_h + 0.04, $fn = 48);
            }
        }

        // 4. Guia gravada na sola plana p/ pad antiderrapante Ø 30 mm (anel em V 0,5 x 0,8 mm -> 38,7°, 0% overhang!)
        translate([pad_x, 0, z_sola])
            rotate_extrude($fn = 96)
                polygon([
                    [pad_d_int/2, -0.05],
                    [pad_d_ext/2, -0.05],
                    [pad_d_ext/2,  0.0],
                    [r_pad_med,    pad_prof],
                    [pad_d_int/2,  0.0]
                ]);
    }
}

// Conjunto das 4 sapatas montadas em 0/90/180/270° (com cgal_eps sob z_pp_bot)
module quatro_sapatas(dz = -cgal_eps) {
    translate([0, 0, dz])
        for (a = ang_pes)
            rotate([0, 0, a])
                sapata_pe();
}

// =====================================================================
// 3. DISCO INTERNO DE MDF NAVAL 15 mm (PERFIL 2D DXF + SOLIDO 3D)
// =====================================================================
module dxf2d_mdf_fundo() {
    difference() {
        circle(d = mdf_naval_d, $fn = 180);
        // 8 furos passantes Ø 5,4 mm de fixacao das 4 sapatas (0/90/180/270°)
        for (a = ang_pes)
            rotate([0, 0, a])
                for (sy = [-1, 1])
                    translate([bolt_x, sy * bolt_y])
                        circle(d = bolt_d, $fn = 42);
        // Furo central de referencia Ø 4,0 mm
        circle(d = mdf_cen_d, $fn = 36);
    }
}

module mdf_naval_3d(com_furos = true) {
    if (com_furos) {
        linear_extrude(height = mdf_naval_t)
            dxf2d_mdf_fundo();
    } else {
        // Envelope solido conservador para testes booleanos CGAL
        cylinder(d = mdf_naval_d, h = mdf_naval_t, $fn = 180);
    }
}

// =====================================================================
// 4. REFERENCIAS VISUAIS E CGAL (CESTO PP, 4 DENTES, MOLDURA 180°, FONTE, PARAFUSOS)
// =====================================================================
// 4 ressaltos internos ("dentes") em 45/135/225/315° (h = 0..225 mm)
module dentes_cesto_ref(h_vis = cesto_vis_h) {
    h_d = min(h_vis, h_dente_top);
    for (i = [0 : n_dentes - 1])
        rotate([0, 0, ang_dente0 + i * 360 / n_dentes])
            intersection() {
                cylinder(r1 = r_cesto_ext(0), r2 = r_cesto_ext(h_d), h = h_d, $fn = 144);
                translate([r_cesto_int(0) - dente_proj, -dente_t/2, 0])
                    cube([dente_proj + 5.0, dente_t, h_d]);
            }
}

// Cesto PP real (fundo plano z = -2,1..0 + parede conica 0,66° + 4 dentes)
module cesto_pp_real(h_vis = cesto_vis_h, com_furos_pes = false) {
    difference() {
        union() {
            // Fundo plano PP (z = -cesto_par..0)
            translate([0, 0, z_pp_bot])
                cylinder(r = r_cesto_ext(0), h = cesto_par, $fn = 144);
            // Parede conica lateral PP (z = 0..h_vis)
            difference() {
                cylinder(r1 = r_cesto_ext(0), r2 = r_cesto_ext(h_vis), h = h_vis, $fn = 144);
                translate([0, 0, -0.5])
                    cylinder(r1 = r_cesto_int(0), r2 = r_cesto_int(h_vis), h = h_vis + 1.0, $fn = 144);
            }
            // 4 dentes internos
            dentes_cesto_ref(h_vis);
        }
        if (com_furos_pes) {
            for (a = ang_pes)
                rotate([0, 0, a])
                    for (sy = [-1, 1])
                        translate([bolt_x, sy * bolt_y, z_pp_bot - 0.5])
                            cylinder(d = bolt_d, h = cesto_par + 1.0, $fn = 36);
        }
    }
}

// Referencia simplificada da moldura_traseira (180°, h = 18..170, y = -58..+58, ext x = -118)
module moldura_traseira_ref() {
    difference() {
        translate([-x_mold_ext, -mold_w/2, mold_h0])
            cube([x_mold_ext - 98.0, mold_w, mold_h1 - mold_h0]);
        translate([0, 0, mold_h0 - 1.0])
            cylinder(r1 = r_cesto_ext(mold_h0 - 1.0) + 0.08,
                     r2 = r_cesto_ext(mold_h1 + 1.0) + 0.08,
                     h  = (mold_h1 - mold_h0) + 2.0, $fn = 144);
    }
}

// Referencia simplificada da contra_moldura (180°, h = 18..170, y = -58..+58, int x = -92)
module contra_moldura_ref() {
    intersection() {
        translate([-118.0, -mold_w/2, mold_h0])
            cube([118.0 - x_contra_in, mold_w, mold_h1 - mold_h0]);
        translate([0, 0, mold_h0])
            cylinder(r1 = r_cesto_int(mold_h0) - 0.08,
                     r2 = r_cesto_int(mold_h1) - 0.08,
                     h  = mold_h1 - mold_h0, $fn = 144);
    }
}

// Envelope conservador CGAL da fonte 12V/10A + berco + tampa 220V (h = 15..54 mm)
module envelope_eletronica_cgal() {
    translate([-elet_box_x/2, -elet_box_y/2, elet_z0])
        cube([elet_box_x, elet_box_y, elet_box_h]);
}

// Referencia visual detalhada da eletronica de fundo (14_eletronica_fundo) sobre o MDF naval
module eletronica_fundo_vis() {
    translate([0, -43.3, elet_z0]) {
        // Berco de fixacao + 4 orelhas (h = 0..14 mm acima do MDF)
        color("DarkOrange", 0.85) union() {
            translate([-42.25, -1.0, 0]) cube([84.5, 114.0, 3.0]);
            translate([-42.25, 16.0, 0]) cube([84.5, 97.0, 14.0]);
            for (sy_o = [34.0, 88.0])
                translate([-52.75, sy_o - 6.0, 0]) cube([105.5, 12.0, 3.0]);
        }
        // Fonte colmeia 12V / 10A (110,0 x 78,5 x 36,0 mm)
        color("Silver", 0.85)
            translate([-39.25, 0, 3.05]) cube([78.5, 110.0, 36.0]);
        // Capa isolante 220V / 12V (84,1 x 39,4 x 38,8 mm)
        color("Crimson", 0.85)
            translate([-42.05, -26.4, 3.05]) cube([84.1, 39.4, 38.8]);
    }
}

// 8x Parafusos de fixacao das sapatas (M5 x 30 + arruela/porca acima do MDF h = 15..21 mm)
module parafusos_pes(dz_bolt = 0, dz_porca = 0) {
    for (a = ang_pes)
        rotate([0, 0, a])
            for (sy = [-1, 1])
                translate([bolt_x, sy * bolt_y, 0]) {
                    // Cabeca + haste M5 x 30 entrando no rebaixo da sapata ate h = 21 mm
                    translate([0, 0, dz_bolt]) union() {
                        // Cabeca cilindrica/pan Ø 9,5 x 3,8 mm embutida acima da sola
                        translate([0, 0, z_sola + 0.6])
                            cylinder(d = 9.5, h = 3.8, $fn = 30);
                        // Haste roscada Ø 5,0 mm (atravessa sapata + PP + MDF + 6 mm p/ porca)
                        translate([0, 0, z_sola + 4.0])
                            cylinder(d = 5.0, h = (mdf_naval_t + 6.0) - (z_sola + 4.0), $fn = 24);
                    }
                    // Arruela + porca M5 sobre o MDF naval (h = 15..21 mm)
                    translate([0, 0, dz_porca + mdf_naval_t]) union() {
                        cylinder(d = 12.0, h = 1.2, $fn = 30);
                        translate([0, 0, 1.2])
                            cylinder(d = 9.2, h = 4.5, $fn = 6);
                    }
                }
}

// Envelope CGAL conservador dos 8 parafusos + porcas (ate h = 15 + 6 = 21 mm)
module parafusos_pes_cgal() {
    for (a = ang_pes)
        rotate([0, 0, a])
            for (sy = [-1, 1])
                translate([bolt_x, sy * bolt_y, 0]) {
                    translate([0, 0, z_sola])
                        cylinder(d = 5.4, h = (mdf_naval_t + 6.0) - z_sola, $fn = 24);
                    translate([0, 0, mdf_naval_t])
                        cylinder(d = 12.0, h = 6.0, $fn = 30);
                }
}

// =====================================================================
// 5. PECAS IMPRIMIVEIS (100% PLANAS EM Z = 0, ZERO-SUPORTE!)
// =====================================================================
// IMPRIMIR 4x em PETG — 1 sapata centrada com a sola plana em Z = 0
module sapata_pe_imp() {
    translate([-pe_cen_x, 0, -z_sola])
        sapata_pe();
}

// IMPRIMIR 1x em PETG — Bandeja compacta 2x2 com as 4 sapatas (120 x 124 x 31,1 mm <= 200 mm!)
module bandeja_4_pes_imp() {
    pitch_x = pe_len_x + bandeja_gap; // 66,0 mm
    pitch_y = pe_w_mid + bandeja_gap; // 68,0 mm
    for (ix = [-0.5, 0.5], iy = [-0.5, 0.5])
        translate([ix * pitch_x, iy * pitch_y, 0])
            sapata_pe_imp();
}

// Mascara esqueletica 2D do gabarito do MDF naval 15 mm (anel 5 mm + centro Ø 16 + 4 raios + 4 ilhas sapatas)
module skeleton_mdf_fundo_2d() {
    r_mdf = mdf_naval_d / 2;
    union() {
        // Anel externo Ø 214 mm de 5,0 mm de largura
        difference() {
            circle(r = r_mdf, $fn = 180);
            circle(r = r_mdf - 5.0, $fn = 180);
        }
        // Anel central Ø 16,0 mm em torno do furo Ø 4 mm
        circle(d = 16.0, $fn = 48);
        // 4 raios estruturais de 5,0 mm (0/90/180/270°) de r = 0 ate r_mdf
        for (a = ang_pes) rotate(a)
            translate([0, -2.5]) square([r_mdf, 5.0]);
        // 4 ilhas nos pares de furos das sapatas (hull 2x Ø 13 em (94, +-18) + 2 tiras 6 mm ate o anel externo)
        for (a = ang_pes) rotate(a) {
            hull()
                for (sy = [-1, 1])
                    translate([bolt_x, sy * bolt_y]) circle(d = 13.0, $fn = 42);
            for (sy = [-1, 1])
                translate([bolt_x, sy * bolt_y - 3.0]) square([r_mdf - bolt_x, 6.0]);
        }
    }
}

// Pelicula esqueletica ultraleve (0,40 mm = 2 camadas de 0,20 mm) do MDF naval 15 mm Ø 214 mm + 8 furos Ø 5,4 + centro Ø 4
module gabarito_mdf_fundo_imp() {
    linear_extrude(height = 0.40)
        intersection() {
            skeleton_mdf_fundo_2d();
            dxf2d_mdf_fundo();
        }
}

// =====================================================================
// 6. BATERIA CGAL DE COLISOES (t_colisao_pes — DEVE RETORNAR VAZIO!)
// =====================================================================
module t_colisao_pes() {
    // 1. 4 sapatas x cesto PP real (parede conica + fundo + 4 dentes)
    intersection() {
        quatro_sapatas();
        cesto_pp_real();
    }
    // 2. 4 sapatas x disco MDF naval 15 mm
    intersection() {
        quatro_sapatas();
        mdf_naval_3d(com_furos = false);
    }
    // 3. 4 sapatas x moldura traseira (180°, h = 18..170 mm)
    intersection() {
        quatro_sapatas();
        moldura_traseira_ref();
    }
    // 4. Disco MDF naval 15 mm x 4 ressaltos internos ("dentes" 45/135/225/315°)
    intersection() {
        mdf_naval_3d(com_furos = false);
        dentes_cesto_ref();
    }
    // 5. Disco MDF naval 15 mm x contra-moldura traseira (h = 18..170 mm)
    intersection() {
        mdf_naval_3d(com_furos = false);
        contra_moldura_ref();
    }
    // 6. 8 parafusos de fixacao (ate h = 15 + 6 mm p/ porca) x envelope fonte + berco + tampa 220V
    intersection() {
        parafusos_pes_cgal();
        envelope_eletronica_cgal();
    }
}

// =====================================================================
// 7. MONTAGENS E SELETOR PRINCIPAL
// =====================================================================
module montagem_completa(com_chao = true) {
    // Tampo da mesa / chao de referencia
    if (com_chao)
        color("SlateGray", 0.16)
            translate([0, 0, z_sola - cgal_eps - 3.0])
                cylinder(r = 160.0, h = 3.0, $fn = 96);

    // Cesto PP real (translucido) + 4 dentes
    color("LightSlateGray", 0.24) cesto_pp_real(com_furos_pes = true);

    // Disco interno de MDF naval 15 mm (h = 0..15 mm)
    color("BurlyWood", 0.88) mdf_naval_3d(com_furos = true);

    // Referencia 14_eletronica_fundo sobre o MDF naval (h = 15..54 mm)
    eletronica_fundo_vis();

    // Referencia 15_porta_traseira em 180° (h = 18..170 mm)
    color("DarkSlateGray", 0.75) moldura_traseira_ref();
    color("SteelBlue", 0.75)     contra_moldura_ref();

    // 4x Sapatas Roboticas Hibrido B (0/90/180/270°)
    color([0.18, 0.20, 0.24]) quatro_sapatas();

    // 8x Parafusos M5 x 30 + arruelas/porcas acima do MDF
    color("Gold") parafusos_pes();
}

module vista_explodida() {
    color("LightSlateGray", 0.22) cesto_pp_real(h_vis = 140.0, com_furos_pes = true);
    color("DarkSlateGray", 0.55)  moldura_traseira_ref();
    color("SteelBlue", 0.55)      contra_moldura_ref();
    color([0.18, 0.20, 0.24])     quatro_sapatas(dz = -38.0);
    color("BurlyWood", 0.90)      translate([0, 0, 32.0]) mdf_naval_3d(com_furos = true);
    translate([0, 0, 72.0])       eletronica_fundo_vis();
    color("Gold")                 parafusos_pes(dz_bolt = -58.0, dz_porca = 56.0);
}

if (peca == "montagem") {
    montagem_completa(com_chao = true);
} else if (peca == "explodido") {
    vista_explodida();
} else if (peca == "corte") {
    difference() {
        montagem_completa(com_chao = true);
        // Corte vertical em y = -bolt_y (-18,0 mm): revela parafusos 0°/180° entrando no MDF 15 mm,
        // alivio 45° no canto do PP, sapata traseira +4 mm abaixo da moldura e +3 mm sob contra-moldura
        translate([-180, -200 - bolt_y, -40])
            cube([360, 200, 260]);
    }
} else if (peca == "sapata_pe_imp") {
    sapata_pe_imp();
} else if (peca == "bandeja_4_pes_imp") {
    bandeja_4_pes_imp();
} else if (peca == "gabarito_mdf_fundo_imp") {
    gabarito_mdf_fundo_imp();
} else if (peca == "dxf2d_mdf_fundo") {
    dxf2d_mdf_fundo();
} else if (peca == "t_colisao_pes") {
    t_colisao_pes();
}
