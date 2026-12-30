// =====================================================================
// Robo de tenis de mesa - 4 PES DO CESTO ("PATAS HIBRIDO B") + CALCOS FUNDO CURVO + MDF NAVAL 15 mm
// Versao 2.1 — 30/12/2026
//
// Novidades v2.0 -> v2.1 (fundo curvo real PP + fixacao embutida no MDF livre da contra-moldura):
//   - Fundo real do cesto PP NAO e plano: apoia no aro periferico em z_pp_bot = -2,1 mm
//     (r = 111,45..113,55 mm), sobe degrau de +5,5 mm a 8,0 mm da borda (r = 105,55 mm)
//     e sobe em cone suave (5,68°) ate o plato central r = 5,0 mm (+15,5 mm acima do aro;
//     nos 8 furos M5 em r = 95,71 mm o desnivel externo e +6,48 mm — confere c/ 6,5 mm medidos!).
//   - As 4 sapatas (sapata_pe_imp / bandeja_4_pes_imp), os calcos (calco_ext/int_imp + bandejas),
//     o gabarito (gabarito_mdf_fundo_imp) e o DXF do MDF (dxf2d_mdf_fundo) permanecem 100% INALTERADOS!
//   - 4x calco_ext_imp (Calco Externo em Cunha c/ Chaveta 42° — 100% Zero-Suporte):
//       Encaixa entre a sapata ja impressa (por baixo) e o fundo externo curvo PP (por cima),
//       travando no canal de alivio 45° da sapata via chaveta 42° (folga 0,60 mm no fundo e
//       0,30 mm radial no colar). 2 furos Ø 5,4 mm em gota 40° apontando p/ +X (= +Z_imp).
//       Imprime deitado na face plana interna x = 82,0 mm em Z = 0 (0,0% overhang!).
//   - 4x calco_int_imp (Calco Interno Nivelador — 100% Zero-Suporte):
//       Encaixa por dentro do cesto entre o cone interno PP e a base plana do disco MDF naval
//       15 mm (z_mdf_bot = +15,50 mm, nivelado ao pico central do fundo PP).
//       Imprime de ponta-cabeca c/ a face plana do MDF em Z = 0 (0,0% overhang!).
//   - Disco MDF naval 15 mm (Ø 214 mm) sobe p/ h = 15,5..30,5 mm (+0,95 mm livre dos 4 dentes),
//     eletronica sobre o MDF em h = 30,5..69,5 mm e referencia da porta traseira 180°
//     (15_porta_traseira) deslocada +15,5 mm p/ h = 33,5..185,5 mm (+3,0 mm acima do MDF 30,5 mm
//     e +3,5 mm abaixo do suporte de parede 180° em 189,0 mm!).
//   - v2.1 Fixacao embutida nos 8 furos do MDF (+3,0 mm livre sob contra_moldura em 180°):
//       Opcao A: 8x M5 x 40 mm + arruela + porca M5 embutidos em rebaixo superior Ø 16,0 x 6,5 mm
//       no topo do MDF (broca Forstner/chata Ø 16 mm -> sobram 8,5 mm de MDF macico, topo da
//       porca em 29,7 mm <= 30,5 mm, 100% abaixo da contra_moldura em 33,5 mm!).
//       Opcao B (alternativa equivalente sem rebaixo nem porca): 8x parafuso madeira/chipboard
//       Ø 4,5-5,0 x 40 mm (entra ~12 mm no MDF naval 15 mm sem varar o topo!).
//
// Unidades: mm. Coordenadas globais do cesto (DEC-052 + DEC-053):
//           Z = 0 = nivel interno do aro periferico; z_pp_bot = -2,1 mm (face inferior do aro);
//           0° (+X) = frente; 180° (-X) = traseira (porta/IEC C14);
//           90° (+Y) e 270° (-Y) = laterais.
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem"                 (cesto PP curvo + 4 dentes + 4 sapatas + 4 calcos ext + 4 calcos int + MDF 15 mm + eletronica + moldura 180° + 8x M5x40 + chao)
//               | "explodido"              (vista explodida vertical: M5x40, sapatas, calcos ext, cesto PP curvo, calcos int, MDF 15 mm e eletronica)
//               | "corte"                  (corte vertical em y = -18 mm revelando todo o sanduiche 0°/180°, chaveta 42°, fundo curvo PP, rebaixo MDF e moldura 180°)
//   Impressao:  "sapata_pe_imp"            (IMPRIMIR 4x em PETG — INALTERADA v1.x, sola plana em Z = 0, zero suporte)
//               | "bandeja_4_pes_imp"      (IMPRIMIR 1x em PETG — INALTERADA v1.x, 4 sapatas em Z = 0, zero suporte)
//               | "calco_ext_imp"          (IMPRIMIR 4x em PETG — 1 calco externo deitado em x = 82 -> Z = 0, zero suporte)
//               | "bandeja_4_calcos_ext_imp" (IMPRIMIR 1x em PETG — 4 calcos externos 2x2 em Z = 0, zero suporte)
//               | "calco_int_imp"          (IMPRIMIR 4x em PETG — 1 calco interno face MDF em Z = 0, zero suporte)
//               | "bandeja_4_calcos_int_imp" (IMPRIMIR 1x em PETG — 4 calcos internos 2x2 em Z = 0, zero suporte)
//               | "bandeja_8_calcos_imp"   (IMPRIMIR 1x em PETG — 4 calcos ext + 4 calcos int juntos <= 220 mm, Z = 0, zero suporte)
//               | "gabarito_mdf_fundo_imp" (INALTERADO v1.2 — pelicula 0,40 mm p/ riscar MDF naval 15 mm Ø 214 + 8 furos + centro)
//   Perfil 2D:  "dxf2d_mdf_fundo"          (INALTERADO v1.x — perfil 2D 1:1 do disco MDF naval 15 mm Ø 214 mm + 8 furos Ø 5,4 mm + centro Ø 4 mm)
//   Teste CGAL: "t_colisao_pes"            (bateria CGAL completa de 12 testes: DEVE SAIR VAZIO!)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel, perfil 2D ou teste CGAL
peca = "montagem"; // [montagem, explodido, corte, sapata_pe_imp, bandeja_4_pes_imp, calco_ext_imp, bandeja_4_calcos_ext_imp, calco_int_imp, bandeja_4_calcos_int_imp, bandeja_8_calcos_imp, gabarito_mdf_fundo_imp, dxf2d_mdf_fundo, t_colisao_pes]

/* [Cesto REAL — DEC-052 + DEC-053 + Fundo Curvo Real (medicoes 10/12 e 30/12/2026)] */
cesto_par      = 2.1;        // espessura REAL da parede e fundo PP do cesto
cesto_cone_deg = 0.66;       // conicidade REAL medida do cesto
h_saida        = 256.3;      // altura da saida das bolas (R_int = 114,4 mm)
R_cesto_saida  = 114.4;      // raio interno REAL na altura da saida
n_dentes       = 4;          // 4 ressaltos internos em 45/135/225/315°
ang_dente0     = 45;
dente_t        = 1.5;        // espessura tangencial de cada dente
dente_proj     = 3.5;        // projecao radial interna (h = fundo interno..225 mm)
h_dente_top    = 225.0;      // altura maxima dos dentes internos
cesto_vis_h    = 195.0;      // altura do trecho inferior do cesto exibido na montagem

function r_cesto_int(h) = R_cesto_saida + (h - h_saida) * tan(cesto_cone_deg);
function r_cesto_ext(h) = r_cesto_int(h) + cesto_par;

z_pp_bot       = -cesto_par; // face externa inferior do aro periferico PP (-2,1 mm)

// Geometria REAL do fundo curvo abobadado do cesto PP (concavo por fora / convexo por dentro)
fundo_degrau_dist = 8.0;     // distancia do degrau a partir da borda externa (r_A = 105,55 mm)
fundo_dz_degrau   = 5.5;     // elevacao externa do degrau acima do aro periferico
fundo_r_centro    = 5.0;     // raio do plato central do fundo (Ponto C)
fundo_dz_centro   = 15.5;    // elevacao externa maxima no centro acima do aro periferico
fundo_r_degrau    = r_cesto_ext(0) - fundo_degrau_dist; // 105,55 mm

function fundo_dz_ext(r) =
    (r <= fundo_r_centro) ? fundo_dz_centro :
    (r <= fundo_r_degrau) ? fundo_dz_degrau + (fundo_dz_centro - fundo_dz_degrau) * (fundo_r_degrau - r) / (fundo_r_degrau - fundo_r_centro) :
    (r <= r_cesto_int(0)) ? fundo_dz_degrau * (r_cesto_int(0) - r) / (r_cesto_int(0) - fundo_r_degrau) :
    0.0;

/* [Disco Interno de MDF Naval 15 mm (chassi estrutural nivelado ao pico do fundo PP)] */
mdf_naval_d    = 214.0;      // Ø 214,0 mm (R = 107,0 mm -> 100% livre dos 4 dentes Ø 215,9 mm!)
mdf_naval_t    = 15.0;       // espessura MDF naval (h = 15,5..30,5 mm -> +3,0 mm abaixo contra_moldura!)
mdf_cen_d      = 4.0;        // furo central de referencia no perfil 2D DXF
mdf_reb_d      = 16.0;       // rebaixo superior no topo do MDF (broca Forstner/chata Ø 16 mm p/ arruela + porca M5)
mdf_reb_h      = 6.5;        // profundidade do rebaixo no topo do MDF (sobram 8,5 mm de MDF macico estrutural!)
z_mdf_bot      = z_pp_bot + cesto_par + fundo_dz_centro; // +15,50 mm (apoia no pico interno PP + calcos_int)
z_mdf_top      = z_mdf_bot + mdf_naval_t;                // +30,50 mm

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

/* [Calcos do Fundo Curvo PP (v2.0 — 100% Zero-Suporte, encaixe nas sapatas ja impressas)] */
calco_w          = 50.0;     // largura em Y (-25..+25 mm, centrada nos 2 furos +-18 mm, folga na sapata 52..56 mm)
r_cav_bot_nom    = r_cesto_ext(z_pp_bot) + pe_folga_r; // 113,77 mm (mesma referencia do colar da sapata)
r_calco_ext_out  = r_cav_bot_nom - 0.30;               // 113,47 mm (folga radial 0,30 mm contra colar da sapata!)
r_chav_in        = r_cav_bot_nom - alivio_rad + 0.35;  // 109,32 mm (folga >= 0,28 mm contra rampa 45° da sapata!)
chav_deg         = 42.0;     // inclinacao da chaveta (<= 42° na impressao em x=82 -> Z=0 -> 0,0% overhang!)
chav_prof        = 3.60;     // profundidade da chaveta (folga 0,60 mm acima do fundo do alivio em -4,20 mm!)
z_chav_bot       = z_pp_bot - chav_prof;               // -5,70 mm
r_chav_bot       = r_chav_in + chav_prof / tan(chav_deg); // 113,32 mm (<= 113,47 mm!)
r_rampa_calco_in = fundo_r_degrau - 0.30;              // 105,25 mm (alivio 0,24 mm sob o canto do degrau PP!)
r_rampa_calco_out = r_cesto_int(0);                    // 111,45 mm (chega a z_pp_bot antes do aro periferico!)
gota_ang_deg     = 40.0;     // angulo da gota dos 2 furos M5 do calco externo (<= 40° da vertical -> 0% overhang!)

r_calco_int_out  = fundo_r_degrau - 0.50;              // 105,05 mm (antes do degrau, +1,95 mm dentro do MDF R=107!)
calco_int_cen_x  = (pe_r_in + r_calco_int_out) / 2;    // 93,52 mm (centragem XY de calco_int_imp)
calco_ext_z_max  = z_pp_bot + fundo_dz_ext(pe_r_in);   // +5,74 mm (topo em x=82)
calco_ext_z_mid  = (calco_ext_z_max + z_chav_bot) / 2; // +0,02 mm (centragem X_print de calco_ext_imp)

/* [Referencias dos Modulos Vizinhos (14_eletronica_fundo + 15_porta_traseira)] */
// Ref. 15_porta_traseira_cesto_v1.scad deslocada +15,5 mm p/ acomodar MDF sobre o fundo curvo:
// h = 33,5..185,5 mm (+3,0 mm livre acima do MDF 30,5 mm e +3,5 mm abaixo do suporte 180° em 189,0 mm!)
mold_w         = 116.0;
mold_h0        = 33.5;       // +3,0 mm acima do topo do MDF (30,5 mm) e +19,5 mm acima da sapata (14,0 mm)!
mold_h1        = 185.5;      // +3,5 mm livre abaixo do suporte_parede 180° em h = 189,0 mm!
x_mold_ext     = 118.0;      // face externa plana da moldura em x = -118 mm
x_contra_in    = 92.0;       // face interna plana da contra-moldura em x = -92 mm (+3,0 mm acima MDF!)

// Ref. 14_eletronica_fundo_v1.scad sentado sobre o MDF naval (h = 30,5..69,5 mm)
elet_z0        = z_mdf_top;  // assentado em h = 30,5 mm (topo do MDF naval)
elet_box_x     = 105.5;      // envelope maximo em X (berco + orelhas)
elet_box_y     = 139.4;      // envelope maximo em Y (tampa 220V + fonte + berco)
elet_box_h     = 39.0;       // h = 30,5..69,5 mm (berco 3 + fonte 36)

// Bandejas de impressao (Bambu Lab A1 <= 240 mm)
bandeja_gap    = 12.0;       // espacamento entre pecas na mesa PEI

// Folga simbolica de contato em montagem/CGAL (evita coplanaridade numerica sem alterar STLs)
cgal_eps       = 0.05;

/* [Derivados] */
z_sola         = z_pp_bot - pe_h;              // -17,1 mm
z_rampa0       = z_sola + pe_base_h;           // -11,5 mm
z_chanfro      = h_saia_top - pe_chanfro_top;  // +12,0 mm
pe_len_x       = pe_r_out - pe_r_in;           // 54,0 mm
pe_cen_x       = (pe_r_in + pe_r_out) / 2;     // 109,0 mm
r_bolt_calc    = sqrt(bolt_x * bolt_x + bolt_y * bolt_y); // 95,71 mm
petg_aperto_h  = pe_h - (bolt_reb_h + bolt_cone_h);       // 7,70 mm
dz_bolt_real   = fundo_dz_ext(r_bolt_calc);               // 6,48 mm (bate c/ 6,5 mm medidos!)
esp_calco_int_bolt = fundo_dz_centro - dz_bolt_real;      // 9,02 mm

echo(str("17_pes_cesto v2.1 | Fundo curvo PP: degrau r=", round(fundo_r_degrau*100)/100,
         " (+", fundo_dz_degrau, "), centro (+", fundo_dz_centro, "), furos r=", round(r_bolt_calc*100)/100,
         " (+", round(dz_bolt_real*100)/100, " mm) | Calco ext chaveta r=", round(r_chav_in*100)/100,
         "..", round(r_chav_bot*100)/100, " (out=", round(r_calco_ext_out*100)/100,
         ") | Calco int r_out=", round(r_calco_int_out*100)/100, " esp_furo=", round(esp_calco_int_bolt*100)/100,
         " mm | MDF h=", z_mdf_bot, "..", z_mdf_top, " mm (reb Ø", mdf_reb_d, "x", mdf_reb_h,
         " -> M5x40 embutido) | Moldura 180° h=", mold_h0, "..", mold_h1, " mm"));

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

// Conjunto das 4 sapatas montadas em 0/90/180/270° (dz = -2*cgal_eps sob calcos_ext e cesto)
module quatro_sapatas(dz = -2 * cgal_eps) {
    translate([0, 0, dz])
        for (a = ang_pes)
            rotate([0, 0, a])
                sapata_pe();
}

// =====================================================================
// 2B. CALCOS DO FUNDO CURVO PP (calco_ext + calco_int — 100% ZERO-SUPORTE!)
// =====================================================================
// Furo 2D em gota (teardrop) apontando em +X (= +Z_print em calco_ext_imp -> 0,0% overhang!)
module furo_gota_x_2d(d = bolt_d, ang = gota_ang_deg) {
    r   = d / 2;
    x_t = r * sin(ang);
    y_t = r * cos(ang);
    x_ap = r / sin(ang);
    union() {
        circle(r = r, $fn = 48);
        polygon([
            [0,   -y_t],
            [x_t, -y_t],
            [x_ap, 0],
            [x_t,  y_t],
            [0,    y_t]
        ]);
    }
}

// Calco externo (posicao montada em 0° / +X): entre sapata_pe() e fundo externo curvo PP
module calco_ext() {
    r0 = pe_r_in - 2.0; // margem segura dentro do recorte x >= pe_r_in
    difference() {
        intersection() {
            rotate_extrude($fn = 144)
                polygon([
                    // Face inferior: plana na sapata + chaveta 42° no alivio 45° + base plana
                    [r0,                z_pp_bot],
                    [r_chav_in,         z_pp_bot],
                    [r_chav_bot,        z_chav_bot],
                    [r_calco_ext_out,   z_chav_bot],
                    // Face superior: berco plano do aro + rampa suave sob o degrau + cone real PP
                    [r_calco_ext_out,   z_pp_bot],
                    [r_rampa_calco_out, z_pp_bot],
                    [r_rampa_calco_in,  z_pp_bot + fundo_dz_ext(r_rampa_calco_in)],
                    [r0,                z_pp_bot + fundo_dz_ext(r0)]
                ]);
            translate([pe_r_in, -calco_w/2, z_chav_bot - 1.0])
                cube([116.0 - pe_r_in, calco_w, (calco_ext_z_max - z_chav_bot) + 4.0]);
        }
        // 2x furos Ø 5,4 mm em formato gota 40° apontando em +X (= +Z_print -> 0,0% overhang!)
        for (sy = [-1, 1])
            translate([bolt_x, sy * bolt_y, z_chav_bot - 1.0])
                linear_extrude(height = (calco_ext_z_max - z_chav_bot) + 5.0)
                    furo_gota_x_2d(d = bolt_d, ang = gota_ang_deg);
    }
}

module quatro_calcos_ext(dz = -cgal_eps) {
    translate([0, 0, dz])
        for (a = ang_pes)
            rotate([0, 0, a])
                calco_ext();
}

// Calco interno (posicao montada em 0° / +X): entre fundo interno curvo PP e face inferior do MDF naval 15 mm
module calco_int() {
    r0 = pe_r_in - 2.0;
    difference() {
        intersection() {
            rotate_extrude($fn = 144)
                polygon([
                    // Face inferior: acompanha exatamente a face interna conica do fundo PP
                    [r0,              z_pp_bot + cesto_par + fundo_dz_ext(r0)],
                    [r_calco_int_out, z_pp_bot + cesto_par + fundo_dz_ext(r_calco_int_out)],
                    // Face superior: 100% plana em z_mdf_bot (+15,50 mm) p/ assentar o MDF naval 15 mm
                    [r_calco_int_out, z_mdf_bot],
                    [r0,              z_mdf_bot]
                ]);
            translate([pe_r_in, -calco_w/2, 0])
                cube([106.0 - pe_r_in, calco_w, z_mdf_bot + 2.0]);
        }
        // 2x furos verticais cilindricos Ø 5,4 mm em (bolt_x, +-bolt_y)
        for (sy = [-1, 1])
            translate([bolt_x, sy * bolt_y, 0])
                cylinder(d = bolt_d, h = z_mdf_bot + 2.0, $fn = 42);
    }
}

module quatro_calcos_int(dz = cgal_eps) {
    translate([0, 0, dz])
        for (a = ang_pes)
            rotate([0, 0, a])
                calco_int();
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
        difference() {
            linear_extrude(height = mdf_naval_t)
                dxf2d_mdf_fundo();
            // 8 rebaixos superiores Ø 16,0 x 6,5 mm (broca Forstner/chata) p/ embutir arruela + porca M5
            // dentro do topo do MDF (sobram 8,5 mm de MDF macico; topo da porca <= z_mdf_top = 30,5 mm!)
            for (a = ang_pes)
                rotate([0, 0, a])
                    for (sy = [-1, 1])
                        translate([bolt_x, sy * bolt_y, mdf_naval_t - mdf_reb_h])
                            cylinder(d = mdf_reb_d, h = mdf_reb_h + 0.1, $fn = 48);
        }
    } else {
        // Envelope solido conservador para testes booleanos CGAL
        cylinder(d = mdf_naval_d, h = mdf_naval_t, $fn = 180);
    }
}

// =====================================================================
// 4. REFERENCIAS VISUAIS E CGAL (CESTO PP CURVO REAL, 4 DENTES, MOLDURA 180°, FONTE, PARAFUSOS M5x40)
// =====================================================================
// 4 ressaltos internos ("dentes") em 45/135/225/315° (do fundo interno curvo ate h = 225 mm)
module dentes_cesto_ref(h_vis = cesto_vis_h) {
    h_d = min(h_vis, h_dente_top);
    for (i = [0 : n_dentes - 1])
        rotate([0, 0, ang_dente0 + i * 360 / n_dentes])
            difference() {
                intersection() {
                    cylinder(r1 = r_cesto_ext(0), r2 = r_cesto_ext(h_d), h = h_d, $fn = 144);
                    translate([r_cesto_int(0) - dente_proj, -dente_t/2, -1.0])
                        cube([dente_proj + 5.0, dente_t, h_d + 1.0]);
                }
                // Recorta abaixo da face interna curva do fundo PP (embute 0,5 mm p/ uniao manifold sem vazar por baixo)
                rotate_extrude($fn = 144)
                    polygon([
                        [0,              z_pp_bot - 2.0],
                        [r_cesto_ext(0), z_pp_bot - 2.0],
                        [r_cesto_ext(0), z_pp_bot + cesto_par - 0.5],
                        [r_cesto_int(0), z_pp_bot + cesto_par - 0.5],
                        [fundo_r_degrau, z_pp_bot + cesto_par + fundo_dz_degrau - 0.5],
                        [fundo_r_centro, z_pp_bot + cesto_par + fundo_dz_centro - 0.5],
                        [0,              z_pp_bot + cesto_par + fundo_dz_centro - 0.5]
                    ]);
            }
}

// Cesto PP real (fundo curvo abobadado esp. 2,1 mm + aro periferico em z_pp_bot + parede conica 0,66° + 4 dentes)
module cesto_pp_real(h_vis = cesto_vis_h, com_furos_pes = false) {
    difference() {
        union() {
            // Casca monolitica (fundo curvo real + aro periferico + parede conica 0,66°)
            rotate_extrude($fn = 144)
                polygon([
                    [0,                     z_pp_bot + fundo_dz_centro],
                    [fundo_r_centro,        z_pp_bot + fundo_dz_centro],
                    [fundo_r_degrau,        z_pp_bot + fundo_dz_degrau],
                    [r_cesto_int(0),        z_pp_bot],
                    [r_cesto_ext(z_pp_bot), z_pp_bot],
                    [r_cesto_ext(h_vis),    h_vis],
                    [r_cesto_int(h_vis),    h_vis],
                    [r_cesto_int(0),        z_pp_bot + cesto_par],
                    [fundo_r_degrau,        z_pp_bot + cesto_par + fundo_dz_degrau],
                    [fundo_r_centro,        z_pp_bot + cesto_par + fundo_dz_centro],
                    [0,                     z_pp_bot + cesto_par + fundo_dz_centro]
                ]);
            // 4 dentes internos
            dentes_cesto_ref(h_vis);
        }
        if (com_furos_pes) {
            for (a = ang_pes)
                rotate([0, 0, a])
                    for (sy = [-1, 1])
                        translate([bolt_x, sy * bolt_y, z_pp_bot - 1.0])
                            cylinder(d = bolt_d, h = fundo_dz_centro + cesto_par + 3.0, $fn = 36);
        }
    }
}

// Disco MDF naval posicionado em z = z_mdf_bot + dz (+2*cgal_eps acima dos calcos_int/pico PP)
module mdf_naval_pos(com_furos = true, dz = 2 * cgal_eps) {
    translate([0, 0, z_mdf_bot + dz])
        mdf_naval_3d(com_furos = com_furos);
}

// Referencia simplificada da moldura_traseira (180°, h = 33,5..185,5, y = -58..+58, ext x = -118)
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

// Referencia simplificada da contra_moldura (180°, h = 33,5..185,5, y = -58..+58, int x = -92)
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

// Envelope conservador CGAL da fonte 12V/10A + berco + tampa 220V (h = 30,5..69,5 mm sobre MDF)
module envelope_eletronica_cgal() {
    translate([-elet_box_x/2, -elet_box_y/2, elet_z0 + 3 * cgal_eps])
        cube([elet_box_x, elet_box_y, elet_box_h]);
}

// Referencia visual detalhada da eletronica de fundo (14_eletronica_fundo) sobre o MDF naval
module eletronica_fundo_vis() {
    translate([0, -43.3, elet_z0 + 3 * cgal_eps]) {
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

// 8x Parafusos de fixacao das sapatas: M5 x 40 mm + arruela/porca embutidos no rebaixo Ø 16 x 6,5 mm do MDF
// (topo da porca em 29,7 mm <= z_mdf_top = 30,5 mm -> +3,0 mm livre abaixo da contra_moldura em 33,5 mm!
//  Alternativa equivalente sem rebaixo nem porca: 8x parafuso madeira/chipboard Ø 4,5-5,0 x 40 mm entrando 12 mm no MDF!)
module parafusos_pes(dz_bolt = 0, dz_porca = 0) {
    z_porca_base = z_mdf_top + 2 * cgal_eps - mdf_reb_h; // fundo do rebaixo Ø 16 x 6,5 mm no MDF
    for (a = ang_pes)
        rotate([0, 0, a])
            for (sy = [-1, 1])
                translate([bolt_x, sy * bolt_y, 0]) {
                    // Cabeca + haste M5 x 40 entrando no rebaixo da sapata ate z_mdf_top - 0,5 mm (30,0 mm)
                    translate([0, 0, dz_bolt]) union() {
                        // Cabeca cilindrica/pan Ø 9,5 x 3,8 mm embutida acima da sola
                        translate([0, 0, z_sola - 2 * cgal_eps + 0.6])
                            cylinder(d = 9.5, h = 3.8, $fn = 30);
                        // Haste roscada Ø 5,0 mm (atravessa sapata + calco_ext + PP + calco_int + MDF ate z = 30,0 mm)
                        translate([0, 0, z_sola - 2 * cgal_eps + 4.0])
                            cylinder(d = 5.0, h = (z_mdf_top - 0.5) - (z_sola - 2 * cgal_eps + 4.0), $fn = 24);
                    }
                    // Arruela Ø 12 x 1,2 + porca M5 Ø 9,2 x 4,5 sentadas no rebaixo do MDF (topo em 29,7 mm!)
                    translate([0, 0, dz_porca + z_porca_base]) union() {
                        cylinder(d = 12.0, h = 1.2, $fn = 30);
                        translate([0, 0, 1.2])
                            cylinder(d = 9.2, h = 4.5, $fn = 6);
                    }
                }
}

// Envelope CGAL conservador dos 8 parafusos M5 x 40 + arruelas/porcas embutidos (ate z_mdf_top = 30,5 mm)
module parafusos_pes_cgal() {
    for (a = ang_pes)
        rotate([0, 0, a])
            for (sy = [-1, 1])
                translate([bolt_x, sy * bolt_y, 0]) {
                    translate([0, 0, z_sola - 2 * cgal_eps])
                        cylinder(d = 5.4, h = z_mdf_top - (z_sola - 2 * cgal_eps), $fn = 24);
                    translate([0, 0, z_mdf_top - mdf_reb_h])
                        cylinder(d = 12.0, h = mdf_reb_h, $fn = 30);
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

// IMPRIMIR 4x em PETG — 1 calco externo deitado sobre a face interna plana x = 82 mm em Z = 0 (0,0% overhang!)
module calco_ext_imp() {
    translate([calco_ext_z_mid, 0, 0])
        rotate([0, -90, 0])
            translate([-pe_r_in, 0, 0])
                calco_ext();
}

// IMPRIMIR 1x em PETG — Bandeja 2x2 com os 4 calcos externos em Z = 0 (37,5 x 112 x 31,5 mm)
module bandeja_4_calcos_ext_imp() {
    pitch_x = 26.0; // largura X_print = 11,44 mm + 14,56 mm de folga
    pitch_y = calco_w + bandeja_gap; // 62,0 mm
    for (ix = [-0.5, 0.5], iy = [-0.5, 0.5])
        translate([ix * pitch_x, iy * pitch_y, 0])
            calco_ext_imp();
}

// IMPRIMIR 4x em PETG — 1 calco interno virado de ponta-cabeca c/ face plana MDF em Z = 0 (0,0% overhang!)
module calco_int_imp() {
    translate([-calco_int_cen_x, 0, z_mdf_bot])
        rotate([180, 0, 0])
            calco_int();
}

// IMPRIMIR 1x em PETG — Bandeja 2x2 com os 4 calcos internos em Z = 0 (59,1 x 112 x 10,0 mm)
module bandeja_4_calcos_int_imp() {
    pitch_x = 36.0; // largura X_print = 23,05 mm + 12,95 mm de folga
    pitch_y = calco_w + bandeja_gap; // 62,0 mm
    for (ix = [-0.5, 0.5], iy = [-0.5, 0.5])
        translate([ix * pitch_x, iy * pitch_y, 0])
            calco_int_imp();
}

// IMPRIMIR 1x em PETG — Bandeja unica com os 4 calcos externos + 4 calcos internos (110,3 x 112,0 x 31,5 mm <= 220 mm!)
module bandeja_8_calcos_imp() {
    translate([-36.0, 0, 0]) bandeja_4_calcos_ext_imp();
    translate([ 26.0, 0, 0]) bandeja_4_calcos_int_imp();
}

// =====================================================================
// 6. BATERIA CGAL DE COLISOES (t_colisao_pes — 12 TESTES, TODOS DEVEM SAIR VAZIO!)
// =====================================================================
module t_colisao_pes() {
    // 1. 4 sapatas x cesto PP curvo real (parede conica + fundo curvo + 4 dentes)
    intersection() {
        quatro_sapatas();
        cesto_pp_real();
    }
    // 2. 4 sapatas x 4 calcos externos (chaveta 42° no canal 45° + colar)
    intersection() {
        quatro_sapatas();
        quatro_calcos_ext();
    }
    // 3. 4 calcos externos x cesto PP curvo real
    intersection() {
        quatro_calcos_ext();
        cesto_pp_real();
    }
    // 4. 4 calcos internos x cesto PP curvo real (incluindo 4 dentes)
    intersection() {
        quatro_calcos_int();
        cesto_pp_real();
    }
    // 5. 4 calcos internos x disco MDF naval 15 mm
    intersection() {
        quatro_calcos_int();
        mdf_naval_pos(com_furos = false);
    }
    // 6. 4 calcos internos x 4 ressaltos internos ("dentes" 45/135/225/315°)
    intersection() {
        quatro_calcos_int();
        dentes_cesto_ref();
    }
    // 7. Disco MDF naval 15 mm x cesto PP curvo real
    intersection() {
        mdf_naval_pos(com_furos = false);
        cesto_pp_real();
    }
    // 8. Disco MDF naval 15 mm x 4 ressaltos internos ("dentes")
    intersection() {
        mdf_naval_pos(com_furos = false);
        dentes_cesto_ref();
    }
    // 9. 4 sapatas x moldura traseira (180°, h = 33,5..185,5 mm)
    intersection() {
        quatro_sapatas();
        moldura_traseira_ref();
    }
    // 10. Disco MDF naval 15 mm x contra-moldura traseira (180°, h = 33,5..185,5 mm)
    intersection() {
        mdf_naval_pos(com_furos = false);
        contra_moldura_ref();
    }
    // 11. 8 parafusos M5 x 40 embutidos (ate z_mdf_top = 30,5 mm) x envelope fonte + berco + tampa 220V
    intersection() {
        parafusos_pes_cgal();
        envelope_eletronica_cgal();
    }
    // 12. 8 parafusos M5 x 40 embutidos x contra-moldura traseira (180°, h = 33,5..185,5 mm -> +3,0 mm livres!)
    intersection() {
        parafusos_pes_cgal();
        contra_moldura_ref();
    }
}

// =====================================================================
// 7. MONTAGENS E SELETOR PRINCIPAL
// =====================================================================
module montagem_completa(com_chao = true) {
    // Tampo da mesa / chao de referencia
    if (com_chao)
        color("SlateGray", 0.16)
            translate([0, 0, z_sola - 2 * cgal_eps - 3.0])
                cylinder(r = 160.0, h = 3.0, $fn = 96);

    // Cesto PP curvo real (translucido) + 4 dentes
    color("LightSlateGray", 0.24) cesto_pp_real(com_furos_pes = true);

    // 4x Sapatas Roboticas Hibrido B (0/90/180/270° — ja impressas!)
    color([0.18, 0.20, 0.24]) quatro_sapatas();

    // 4x Calcos Externos em Cunha c/ Chaveta 42° (entre sapatas e fundo curvo PP)
    color("DodgerBlue", 0.92) quatro_calcos_ext();

    // 4x Calcos Internos Niveladores (entre fundo interno curvo PP e MDF naval 15 mm)
    color("MediumSeaGreen", 0.92) quatro_calcos_int();

    // Disco interno de MDF naval 15 mm (h = 15,5..30,5 mm)
    color("BurlyWood", 0.88) mdf_naval_pos(com_furos = true);

    // Referencia 14_eletronica_fundo sobre o MDF naval (h = 30,5..69,5 mm)
    eletronica_fundo_vis();

    // Referencia 15_porta_traseira em 180° deslocada +15,5 mm (h = 33,5..185,5 mm)
    color("DarkSlateGray", 0.75) moldura_traseira_ref();
    color("SteelBlue", 0.75)     contra_moldura_ref();

    // 8x Parafusos M5 x 40 + arruelas/porcas embutidos no rebaixo Ø 16 x 6,5 mm do MDF
    color("Gold") parafusos_pes();
}

module vista_explodida() {
    color("LightSlateGray", 0.22) cesto_pp_real(h_vis = 160.0, com_furos_pes = true);
    color("DarkSlateGray", 0.55)  moldura_traseira_ref();
    color("SteelBlue", 0.55)      contra_moldura_ref();
    color([0.18, 0.20, 0.24])     quatro_sapatas(dz = -54.0);
    color("DodgerBlue", 0.92)     quatro_calcos_ext(dz = -26.0);
    color("MediumSeaGreen", 0.92) quatro_calcos_int(dz =  24.0);
    color("BurlyWood", 0.90)      mdf_naval_pos(com_furos = true, dz = 50.0);
    translate([0, 0, 88.0])       eletronica_fundo_vis();
    color("Gold")                 parafusos_pes(dz_bolt = -76.0, dz_porca = 74.0);
}

if (peca == "montagem") {
    montagem_completa(com_chao = true);
} else if (peca == "explodido") {
    vista_explodida();
} else if (peca == "corte") {
    difference() {
        montagem_completa(com_chao = true);
        // Corte vertical em y = -bolt_y (-18,0 mm): revela todo o sanduiche 0°/180°
        // (sapata -> calco_ext + chaveta 42° -> fundo curvo PP -> calco_int -> MDF 15 mm c/ rebaixo M5x40 + moldura 180°)
        translate([-180, -200 - bolt_y, -40])
            cube([360, 200, 280]);
    }
} else if (peca == "sapata_pe_imp") {
    sapata_pe_imp();
} else if (peca == "bandeja_4_pes_imp") {
    bandeja_4_pes_imp();
} else if (peca == "calco_ext_imp") {
    calco_ext_imp();
} else if (peca == "bandeja_4_calcos_ext_imp") {
    bandeja_4_calcos_ext_imp();
} else if (peca == "calco_int_imp") {
    calco_int_imp();
} else if (peca == "bandeja_4_calcos_int_imp") {
    bandeja_4_calcos_int_imp();
} else if (peca == "bandeja_8_calcos_imp") {
    bandeja_8_calcos_imp();
} else if (peca == "gabarito_mdf_fundo_imp") {
    gabarito_mdf_fundo_imp();
} else if (peca == "dxf2d_mdf_fundo") {
    dxf2d_mdf_fundo();
} else if (peca == "t_colisao_pes") {
    t_colisao_pes();
}
