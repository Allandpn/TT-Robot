// =====================================================================
// Robo de tenis de mesa - 4 PES DO CESTO ("PATAS HIBRIDO B") + CALCO INTERNO + MDF NAVAL 15 mm
// Versao 3.4 — 31/12/2026 — EM REVISAO (nao promovida; a v2.1 continua em SCAD/)
//
// Novidades v3.3 -> v3.4 (DEC-054):
//   - Bolso da cabeca BEM JUSTO (pedido do Allan): 10,2 -> 9,9 mm entre faces (folga 0,2, a mesma do nicho
//     M8 que ja entrou justo na impressora dele). Boca com chanfro de 0,4 mm p/ a cabeca entrar.
//   - NOVO cupom_bolso_imp: 3 bolsos p/ escolher o aperto (1 risco = 9,9; 2 = 10,0; 3 = 10,1 mm).
//
// Novidades v3.2 -> v3.3 (DEC-054):
//   - Cabeca real medida: 9,7 mm entre faces. Bolso sextavado ajustado de 10,4 p/ 10,2 mm (folga 0,5).
//
// Novidades v3.1 -> v3.2 (DEC-054):
//   - Cabeca real do sextavado tem ~4,5 mm de altura (medida do Allan; a norma da 4,0). Bolso 5 -> 6 mm e
//     sapata 11 -> 12 mm: a cabeca fica 1,5 mm acima da mesa. O resto da pilha nao muda.
//
// Novidades v3.0 -> v3.1 (DEC-054):
//   - SAPATA 4 mm MAIS BAIXA (pe_h 15 -> 11 mm). O corte saiu todo da parte vazia abaixo da cabeca do
//     parafuso: a cabeca fica 1 mm acima da mesa, e continuam 13 mm de PETG macico acima dela.
//
// Novidades v2.1 -> v3.0:
//   - SAPATA E ENXERTO VIRAM UMA PECA SO. O calco externo solto (calco_ext) deixa de existir.
//   - ANGULO DO APOIO refeito pelo rascunho do Allan (sapata_ccorrigida.scad, 31/12/2026):
//     degrau +5,5 mm plano ate perto do aro, rampa de 6,9° e depois curva ate +9,87 mm em r = 81,65.
//     A v2.1 usava um cone reto de 5,68° e ficava ate 2 mm baixa na borda interna.
//     O perfil do rascunho (bloco reto em Y) foi REVOLUCIONADO no eixo do cesto, pois o fundo e redondo.
//   - O aro do cesto NAO encosta na sapata (folga_aro): quem apoia e o fundo, no angulo certo.
//   - PARAFUSO SEXTAVADO M6 x 40 (rosca de 40 mm medida SEM a cabeca):
//       cabeca presa em bolso sextavado na sola (nao gira, aperta so por cima);
//       arruela + porca M6 em rebaixo Ø 16 x 8 mm no topo do MDF.
//       Pilha = sapata 12 + fundo 3 + (enxerto + calco interno) 15,5 + MDF 15 = 45,5 mm.
//       45,5 - 6 (bolso na sola) - 8 (rebaixo no MDF) = 31,5 mm presos; sobram 8,0 mm p/ arruela + porca (rosca real 39,5 mm).
//   - Furos passam de Ø 5,4 p/ Ø 6,6 mm na sapata, no fundo do cesto, no calco interno e no MDF
//     (mesmas posicoes; o gabarito ja impresso ainda serve para marcar os centros).
//   - NOVO cupom_angulo_imp: fatia fina p/ conferir o angulo no cesto antes de imprimir as 4 sapatas.
//
// Unidades: mm. Z = 0 = nivel interno do aro periferico; z_pp_bot = -2,1 mm (face inferior do aro);
//           0° (+X) = frente; 180° (-X) = traseira (porta/IEC C14); 90°/270° = laterais.
//
// Seletores (peca = ...):
//   Montagens:  "montagem" | "explodido" | "corte" (corte vertical pelo eixo de um parafuso)
//   Impressao:  "sapata_pe_imp"            (4x em PETG, sola em Z = 0, sem suporte)
//               | "bandeja_4_pes_imp"      (1x em PETG, as 4 sapatas)
//               | "calco_int_imp"          (4x em PETG, face do MDF em Z = 0, sem suporte)
//               | "bandeja_4_calcos_int_imp" (1x em PETG, os 4 calcos internos)
//               | "cupom_angulo_imp"       (1x, teste do angulo: IMPRIMIR PRIMEIRO)
//               | "cupom_bolso_imp"        (1x, teste do aperto da cabeca M6)
//               | "gabarito_mdf_fundo_imp" (pelicula 0,40 mm p/ riscar o MDF)
//   Perfil 2D:  "dxf2d_mdf_fundo"
//   Teste CGAL: "t_colisao_pes"            (DEVE SAIR VAZIO!)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel, perfil 2D ou teste CGAL
peca = "montagem"; // [montagem, explodido, corte, sapata_pe_imp, bandeja_4_pes_imp, calco_int_imp, bandeja_4_calcos_int_imp, cupom_angulo_imp, cupom_bolso_imp, gabarito_mdf_fundo_imp, dxf2d_mdf_fundo, t_colisao_pes]

/* [Cesto REAL — DEC-052 + DEC-053 + Fundo Curvo Real (medicoes 10/12 e 30/12/2026)] */
cesto_par      = 2.1;        // espessura REAL da parede PP do cesto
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

// Fundo curvo do cesto (perfil do rascunho do Allan, 31/12/2026)
fundo_par       = 3.0;       // espessura do FUNDO do cesto (~3 mm informado pelo Allan)
fundo_dz_centro = 15.5;      // elevacao externa no centro acima do aro (medida 30/12)
fundo_r_borda   = 111.0;     // onde o degrau desce p/ o aro (fim do enxerto no rascunho)

// [raio, elevacao da face EXTERNA do fundo acima do aro]
fundo_perfil = [
    [  5.00, 15.50],         // plato central
    [ 81.65,  9.87],         // borda interna do rascunho
    [ 84.60,  9.45],
    [ 87.50,  8.89],
    [ 90.42,  8.17],
    [ 93.27,  7.31],         // fim da curva
    [108.24,  5.50],         // fim da rampa de 6,9°
    [111.00,  5.50]          // degrau plano
];
function fundo_dz_ext(r) = lookup(r, fundo_perfil);
// Pontos [r, z] do perfil entre r0 e r1, com a face do aro em z0
function perfil_fundo(r0, r1, z0) = concat(
    [[r0, z0 + fundo_dz_ext(r0)]],
    [for (p = fundo_perfil) if (p[0] > r0 && p[0] < r1) [p[0], z0 + p[1]]],
    [[r1, z0 + fundo_dz_ext(r1)]]);
function inverte(v) = [for (i = [len(v) - 1 : -1 : 0]) v[i]];

/* [Disco Interno de MDF Naval 15 mm (chassi estrutural nivelado ao pico do fundo PP)] */
mdf_naval_d    = 214.0;      // Ø 214,0 mm (R = 107,0 mm -> 100% livre dos 4 dentes Ø 215,9 mm!)
mdf_naval_t    = 15.0;       // espessura MDF naval
mdf_cen_d      = 4.0;        // furo central de referencia no perfil 2D DXF
mdf_reb_d      = 16.0;       // rebaixo no topo do MDF (broca Forstner/chata Ø 16 mm p/ arruela + porca M6)
mdf_reb_h      = 8.0;        // profundidade do rebaixo (sobram 7,0 mm de MDF sob a arruela)
z_mdf_bot      = z_pp_bot + fundo_par + fundo_dz_centro; // +16,40 mm (apoia no pico interno + calcos_int)
z_mdf_top      = z_mdf_bot + mdf_naval_t;                // +31,40 mm

/* [Sapata Robotica "Pata Hibrido B" (4x em 0/90/180/270°)] */
ang_pes        = [0, 90, 180, 270];
pe_h           = 12.0;       // altura de elevacao sob o aro (sola em z = -14,1 mm)
pe_r_in        = 82.0;       // alcance radial interno (apoio sob fundo PP e MDF naval)
pe_r_out       = 136.0;      // alcance radial externo (+22,5 mm anti-tombamento frontal!)
pe_r_mid       = 113.5;      // posicao X do ombro lateral na saia do cesto
h_saia_top     = 14.0;       // topo do abraco na saia (+4,0 mm livre da moldura 180° em h = 18!)

// Secoes esportivas chanfradas (100% Zero-Suporte em pe sobre a sola plana Z = 0)
pe_r_canto     = 5.0;        // raio de arredondamento dos cantos da base e rampa
pe_base_h      = 4.0;        // altura da faixa vertical inferior da sola (z = -14,1..-10,1)
pe_w_in        = 52.0;       // largura na borda interna (x = 82,0)
pe_w_mid       = 56.0;       // largura no ombro lateral (x = 113,5)
pe_w_out_base  = 36.0;       // largura na ponta frontal da sola (x = 136,0)
pe_r_out_ramp  = 126.6;      // recuo da ponta frontal em z = -2,1 (rampa dorsal ~40°, voltada p/ cima)
pe_w_out_ramp  = 46.0;       // largura na ponta recuada em z = -2,1 (100% dentro da base!)

// Colar superior abracando o cone do cesto (z = -2,1..14,0 mm)
pe_saia_par    = 4.5;        // espessura radial externa na borda superior antes do chanfro
pe_chanfro_top = 2.0;        // chanfro superior 2,0 mm x 45° (z = 12,0..14,0 mm)
pe_w_colar_12  = 49.0;       // largura do colar em z = 12,0 mm
pe_w_colar_14  = 48.0;       // largura do colar no topo z = 14,0 mm
pe_folga_r     = 0.25;       // folga radial no alojamento conico do cesto

// Enxerto integrado (apoio no fundo curvo)
folga_aro      = 0.5;        // vao sob o aro do cesto: garante que quem apoia e o fundo curvo
enxerto_chanfro = 0.8;       // quebra da quina junto ao aro (livra o raio interno do plastico)

/* [Parafuso sextavado M6 x 40] */
bolt_x         = 94.0;       // posicao radial local (igual a v2.1)
bolt_y         = 18.0;       // afastamento simetrico em Y (igual a v2.1)
bolt_len       = 39.5;       // rosca REAL, sem a cabeca (medida do Allan, 31/12)
bolt_rosca_d   = 6.0;
bolt_d         = 6.6;        // furo passante M6
cab_ch         = 9.7;        // cabeca sextavada REAL entre faces (medida do Allan, 31/12)
cab_h          = 4.5;        // altura REAL da cabeca (medida do Allan, 31/12)
cab_folga      = 0.2;        // folga total entre faces no bolso (0,2 = bem justo)
bolso_chanfro  = 0.4;        // chanfro na boca do bolso (compensa o alargamento da 1a camada)
bolso_h        = 6.0;        // fundo do bolso acima da mesa (cabeca fica 1,5 mm acima do tampo, sem contar o pad)
porca_ch       = 9.6;        // porca M6 real (medida 10/12)
porca_h        = 5.0;        // altura da porca M6 (norma)
arr_d          = 12.0;       // arruela lisa M6
arr_h          = 1.6;
ponte_camada   = 0.20;       // altura de camada: 2 pontes escalonadas fecham o teto do bolso sem suporte

// Guia gravada na sola plana p/ pad adesivo EVA / feltro / borracha Ø 30 mm
pad_x          = 116.0;      // dist. 28,4 mm dos rebaixos -> +7,8 mm livres de margem!
pad_d_ext      = 30.4;       // diametro externo do anel gravado
pad_d_int      = 28.8;       // diametro interno (largura = 0,8 mm)
pad_prof       = 0.5;        // profundidade do anel em V (paredes a 38,7° -> 0,0% overhang!)

/* [Calco interno nivelador] */
calco_w          = 50.0;     // largura em Y
r_calco_int_out  = 105.05;   // +1,95 mm dentro do MDF (R = 107)
calco_int_cen_x  = (pe_r_in + r_calco_int_out) / 2;

/* [Referencias dos Modulos Vizinhos (14_eletronica_fundo + 15_porta_traseira)] */
// Ref. 15_porta_traseira_cesto_v1.scad deslocada +15,5 mm p/ acomodar MDF sobre o fundo curvo:
// h = 33,5..185,5 mm (+2,1 mm livre acima do MDF 31,4 mm e +3,5 mm abaixo do suporte 180° em 189,0 mm!)
mold_w         = 116.0;
mold_h0        = 33.5;       // +2,1 mm acima do topo do MDF (31,4 mm) e +19,5 mm acima da sapata (14,0 mm)!
mold_h1        = 185.5;      // +3,5 mm livre abaixo do suporte_parede 180° em h = 189,0 mm!
x_mold_ext     = 118.0;      // face externa plana da moldura em x = -118 mm
x_contra_in    = 92.0;       // face interna plana da contra-moldura em x = -92 mm (+2,1 mm acima MDF!)

// Ref. 14_eletronica_fundo_v1.scad sentado sobre o MDF naval (h = 31,4..70,4 mm)
elet_z0        = z_mdf_top;  // assentado em h = 31,4 mm (topo do MDF naval)
elet_box_x     = 105.5;      // envelope maximo em X (berco + orelhas)
elet_box_y     = 139.4;      // envelope maximo em Y (tampa 220V + fonte + berco)
elet_box_h     = 39.0;       // h = 31,4..70,4 mm (berco 3 + fonte 36)

// Bandejas de impressao (Bambu Lab A1 <= 240 mm)
bandeja_gap    = 12.0;       // espacamento entre pecas na mesa PEI

// Folga simbolica de contato em montagem/CGAL (evita coplanaridade numerica sem alterar STLs)
cgal_eps       = 0.05;

/* [Derivados] */
z_sola         = z_pp_bot - pe_h;              // -17,1 mm
z_rampa0       = z_sola + pe_base_h;           // -10,1 mm
z_chanfro      = h_saia_top - pe_chanfro_top;  // +12,0 mm
pe_len_x       = pe_r_out - pe_r_in;           // 54,0 mm
pe_cen_x       = (pe_r_in + pe_r_out) / 2;     // 109,0 mm
r_bolt_calc    = sqrt(bolt_x * bolt_x + bolt_y * bolt_y); // 95,71 mm
z_cab          = z_sola + bolso_h;                        // assento da cabeca M6 (-8,1 mm)
z_ponta        = z_cab + bolt_len;                        // ponta do parafuso (+31,4 mm, rente ao MDF)
pilha_total    = z_mdf_top - z_sola;                      // 45,5 mm
z_porca_top    = z_mdf_top - mdf_reb_h + arr_h + porca_h; // topo da porca
rosca_sobra    = z_ponta - z_porca_top;                   // rosca que passa da porca
petg_aperto_h  = z_pp_bot + fundo_dz_ext(r_bolt_calc) - z_cab; // PETG acima da cabeca

echo(str("17_pes_cesto v3.4 | M6x", bolt_len, ": pilha ", pilha_total, " mm - bolso ", bolso_h,
         " - rebaixo MDF ", mdf_reb_h, " = ", pilha_total - bolso_h - mdf_reb_h, " mm presos | rosca alem da porca ",
         rosca_sobra, " mm | ponta ", z_ponta - z_mdf_top, " mm acima do MDF | PETG acima da cabeca ", petg_aperto_h,
         " mm | enxerto no furo +", fundo_dz_ext(r_bolt_calc), " mm"));
assert(bolso_h - cab_h >= 1.0, "Cabeca do parafuso perto demais da mesa");
assert(rosca_sobra >= 1.0, "Parafuso curto: a porca nao pega toda a rosca");
assert(z_ponta < mold_h0, "Parafuso longo: a ponta bate na contra-moldura traseira");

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
        // Segmento A: Base / sola vertical (z = -14,1..-10,1 mm — 0° vertical, max aderencia PEI)
        translate([0, 0, z_sola])
            linear_extrude(height = pe_base_h + 0.02)
                secao_pe_2d(pe_r_in, pe_w_in, pe_r_mid, pe_w_mid, pe_r_out, pe_w_out_base);

        // Segmento B: Rampa dorsal esportiva (z = -10,1..-2,1 mm — recua p/ dentro, 0% overhang!)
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

// Enxerto integrado: acompanha o fundo curvo do cesto (solido de revolucao, zero suporte)
module enxerto_fundo() {
    r0  = pe_r_in - 2.0;
    z_b = z_pp_bot - 3.0; // entra 3 mm no corpo da sapata (uniao solida)
    p   = perfil_fundo(r0, fundo_r_borda - enxerto_chanfro, z_pp_bot);
    intersection() {
        rotate_extrude($fn = 144)
            polygon(concat(
                [[r0, z_b], [fundo_r_borda, z_b],
                 [fundo_r_borda, z_pp_bot + fundo_dz_ext(fundo_r_borda) - enxerto_chanfro]],
                inverte(p)));
        translate([0, 0, z_b])
            linear_extrude(height = 20.0)
                secao_pe_2d(pe_r_in, pe_w_in, pe_r_mid, pe_w_mid, pe_r_out_ramp, pe_w_out_ramp);
    }
}

// Bolso sextavado da cabeca M6 + 2 pontes escalonadas + furo passante (origem = sola)
module furo_m6_sapata(folga = cab_folga) {
    ch = cab_ch + folga;
    module hex2d() circle(d = ch / cos(30), $fn = 6);
    translate([0, 0, -0.05]) linear_extrude(height = bolso_h + 0.05) hex2d();
    // Chanfro na boca
    translate([0, 0, -0.01])
        cylinder(d1 = (ch + 2 * bolso_chanfro) / cos(30), d2 = ch / cos(30), h = bolso_chanfro, $fn = 6);
    // 1a camada do teto: abre so uma faixa da largura do furo
    linear_extrude(height = bolso_h + ponte_camada)
        intersection() { hex2d(); square([bolt_d, 30], center = true); }
    // 2a camada do teto: fecha a faixa num quadrado
    linear_extrude(height = bolso_h + 2 * ponte_camada)
        square(bolt_d, center = true);
    cylinder(d = bolt_d, h = 40.0, $fn = 48);
}

module sapata_pe() {
    r_cav_bot = r_cesto_ext(z_pp_bot) + pe_folga_r;
    r_cav_top = r_cesto_ext(h_saia_top + 2.0) + pe_folga_r;
    r_pad_med = (pad_d_ext + pad_d_int) / 4; // raio medio da guia gravada (14,8 mm)

    difference() {
        union() {
            difference() {
                sapata_pe_bruto();
                // Alojamento conico do cesto PP (folga radial 0,25 mm)
                translate([0, 0, z_pp_bot])
                    cylinder(r1 = r_cav_bot, r2 = r_cav_top, h = (h_saia_top + 2.0) - z_pp_bot, $fn = 144);
                // Vao sob o aro, p/ o cesto assentar pelo fundo curvo
                translate([0, 0, z_pp_bot - folga_aro])
                    cylinder(r = r_cav_bot, h = folga_aro + 0.05, $fn = 144);
            }
            enxerto_fundo();
        }
        // 2x parafusos sextavados M6
        for (sy = [-1, 1])
            translate([bolt_x, sy * bolt_y, z_sola]) furo_m6_sapata();
        // Guia gravada na sola p/ pad antiderrapante Ø 30 mm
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

// Conjunto das 4 sapatas montadas em 0/90/180/270° (dz = -cgal_eps sob o cesto)
module quatro_sapatas(dz = -cgal_eps) {
    translate([0, 0, dz])
        for (a = ang_pes)
            rotate([0, 0, a])
                sapata_pe();
}

// =====================================================================
// 2B. CALCO INTERNO (entre o fundo do cesto e o MDF)
// =====================================================================
// Calco interno (posicao montada em 0° / +X): entre fundo interno curvo PP e face inferior do MDF naval 15 mm
module calco_int() {
    r0 = pe_r_in - 2.0;
    difference() {
        intersection() {
            rotate_extrude($fn = 144)
                polygon(concat(
                    // Face inferior acompanha a face interna do fundo; face superior plana p/ o MDF
                    perfil_fundo(r0, r_calco_int_out, z_pp_bot + fundo_par),
                    [[r_calco_int_out, z_mdf_bot], [r0, z_mdf_bot]]));
            translate([pe_r_in, -calco_w/2, 0])
                cube([106.0 - pe_r_in, calco_w, z_mdf_bot + 2.0]);
        }
        // 2x furos verticais M6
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
        // 8 furos passantes Ø 6,6 mm de fixacao das 4 sapatas (0/90/180/270°)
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
            // 8 rebaixos no topo p/ embutir arruela + porca M6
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
// 4. REFERENCIAS VISUAIS E CGAL (CESTO PP CURVO REAL, 4 DENTES, MOLDURA 180°, FONTE, PARAFUSOS M6x40)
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
                // Recorta abaixo da face interna do fundo (embute 0,5 mm p/ uniao manifold)
                rotate_extrude($fn = 144)
                    polygon(concat(
                        [[0, z_pp_bot - 2.0], [r_cesto_ext(0), z_pp_bot - 2.0],
                         [r_cesto_ext(0), z_pp_bot + fundo_par + 5.0]],
                        inverte(perfil_fundo(5.0, fundo_r_borda, z_pp_bot + fundo_par - 0.5)),
                        [[0, z_pp_bot + fundo_par + fundo_dz_centro - 0.5]]));
            }
}

// Cesto PP real (fundo curvo abobadado esp. 2,1 mm + aro periferico em z_pp_bot + parede conica 0,66° + 4 dentes)
module cesto_pp_real(h_vis = cesto_vis_h, com_furos_pes = false) {
    difference() {
        union() {
            // Casca monolitica (fundo curvo real + aro periferico + parede conica 0,66°)
            rotate_extrude($fn = 144)
                polygon(concat(
                    [[0, z_pp_bot + fundo_dz_centro]],
                    perfil_fundo(5.0, fundo_r_borda, z_pp_bot),
                    [[r_cesto_int(0), z_pp_bot + 5.5],
                     [r_cesto_int(0), z_pp_bot],
                     [r_cesto_ext(z_pp_bot), z_pp_bot],
                     [r_cesto_ext(h_vis), h_vis],
                     [r_cesto_int(h_vis), h_vis],
                     [r_cesto_int(z_pp_bot + fundo_par + 5.5), z_pp_bot + fundo_par + 5.5]],
                    inverte(perfil_fundo(5.0, fundo_r_borda, z_pp_bot + fundo_par)),
                    [[0, z_pp_bot + fundo_par + fundo_dz_centro]]));
            // 4 dentes internos
            dentes_cesto_ref(h_vis);
        }
        if (com_furos_pes) {
            for (a = ang_pes)
                rotate([0, 0, a])
                    for (sy = [-1, 1])
                        translate([bolt_x, sy * bolt_y, z_pp_bot - 1.0])
                            cylinder(d = bolt_d, h = fundo_dz_centro + fundo_par + 3.0, $fn = 36);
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

// Envelope conservador CGAL da fonte 12V/10A + berco + tampa 220V (h = 31,4..70,4 mm sobre MDF)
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

// 8x parafusos sextavados M6 x 40 (cabeca no bolso da sola; arruela + porca no rebaixo do MDF)
module parafusos_pes(dz_bolt = 0, dz_porca = 0) {
    for (a = ang_pes)
        rotate([0, 0, a])
            for (sy = [-1, 1])
                translate([bolt_x, sy * bolt_y, 0]) {
                    translate([0, 0, dz_bolt + z_cab - 2 * cgal_eps]) {
                        translate([0, 0, -cab_h]) cylinder(d = cab_ch / cos(30), h = cab_h, $fn = 6);
                        cylinder(d = bolt_rosca_d, h = bolt_len, $fn = 30);
                    }
                    translate([0, 0, dz_porca + z_mdf_top - mdf_reb_h + 3 * cgal_eps])
                        difference() {
                            union() {
                                cylinder(d = arr_d, h = arr_h, $fn = 36);
                                translate([0, 0, arr_h]) cylinder(d = porca_ch / cos(30), h = porca_h, $fn = 6);
                            }
                            translate([0, 0, -1]) cylinder(d = bolt_rosca_d, h = 10, $fn = 30);
                        }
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

// Pelicula esqueletica ultraleve (0,40 mm = 2 camadas de 0,20 mm) do MDF naval 15 mm Ø 214 mm + 8 furos Ø 6,6 + centro Ø 4
module gabarito_mdf_fundo_imp() {
    linear_extrude(height = 0.40)
        intersection() {
            skeleton_mdf_fundo_2d();
            dxf2d_mdf_fundo();
        }
}

// IMPRIMIR PRIMEIRO — fatia central de 8 mm da sapata, deitada, p/ conferir o angulo no cesto real
module cupom_angulo_imp() {
    translate([-pe_cen_x, 0, 4.0])
        rotate([-90, 0, 0])
            intersection() {
                sapata_pe();
                translate([80.0, -4.0, -9.0]) cube([60.0, 8.0, 30.0]);
            }
}

// 3 bolsos com folga 0,2 / 0,3 / 0,4 mm, marcados com 1 / 2 / 3 riscos na lateral (mesma posicao da sapata)
module cupom_bolso_imp() {
    difference() {
        translate([-24.0, -8.0, 0]) cube([48.0, 16.0, 9.0]);
        for (i = [0 : 2])
            translate([(i - 1) * 16.0, 0, 0]) {
                furo_m6_sapata(folga = 0.2 + 0.1 * i);
                for (k = [0 : i])
                    translate([(k - i / 2) * 2.5 - 0.5, -8.1, -1]) cube([1.0, 0.7, 12.0]);
            }
    }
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

// =====================================================================
// 6. BATERIA CGAL DE COLISOES (t_colisao_pes — TODOS DEVEM SAIR VAZIO!)
// =====================================================================
module t_colisao_pes() {
    // 1. Sapatas (com enxerto) x cesto
    intersection() { quatro_sapatas(); cesto_pp_real(); }
    // 2. Calcos internos x cesto (inclui dentes)
    intersection() { quatro_calcos_int(); cesto_pp_real(); }
    // 3. Calcos internos x MDF
    intersection() { quatro_calcos_int(); mdf_naval_pos(com_furos = false); }
    // 4. MDF x cesto (inclui dentes)
    intersection() { mdf_naval_pos(com_furos = false); cesto_pp_real(); }
    // 5. Sapatas x moldura traseira
    intersection() { quatro_sapatas(); moldura_traseira_ref(); }
    // 6. MDF x contra-moldura
    intersection() { mdf_naval_pos(com_furos = false); contra_moldura_ref(); }
    // 7. Parafusos M6 x sapatas, cesto furado, calcos internos e MDF furado
    intersection() {
        parafusos_pes();
        union() {
            quatro_sapatas();
            cesto_pp_real(com_furos_pes = true);
            quatro_calcos_int();
            mdf_naval_pos(com_furos = true);
        }
    }
    // 8. Parafusos M6 x eletronica
    intersection() { parafusos_pes(); envelope_eletronica_cgal(); }
    // 9. Parafusos M6 x contra-moldura
    intersection() { parafusos_pes(); contra_moldura_ref(); }
}

// =====================================================================
// 7. MONTAGENS E SELETOR PRINCIPAL
// =====================================================================
// No modo "corte", corta cada peca em separado p/ manter as cores
module vc() {
    if (peca == "corte")
        difference() {
            children();
            translate([-180, -200 - bolt_y, -40]) cube([360, 200, 280]);
        }
    else children();
}

module montagem_completa(com_chao = true) {
    // Tampo da mesa / chao de referencia
    if (com_chao)
        color("SlateGray", 0.16) vc()
            translate([0, 0, z_sola - 2 * cgal_eps - 3.0])
                cylinder(r = 160.0, h = 3.0, $fn = 96);

    // Cesto PP curvo real (translucido) + 4 dentes
    color("LightSlateGray", 0.24) vc() cesto_pp_real(com_furos_pes = true);

    // 4x Sapatas Roboticas Hibrido B (0/90/180/270°)
    color([0.18, 0.20, 0.24]) vc() quatro_sapatas();

    // 4x Calcos Internos Niveladores (entre fundo interno curvo PP e MDF naval 15 mm)
    color("MediumSeaGreen", 0.92) vc() quatro_calcos_int();

    // Disco interno de MDF naval 15 mm (h = 16,4..31,4 mm)
    color("BurlyWood", 0.88) vc() mdf_naval_pos(com_furos = true);

    // Referencia 14_eletronica_fundo sobre o MDF naval (h = 31,4..70,4 mm)
    vc() eletronica_fundo_vis();

    // Referencia 15_porta_traseira em 180° deslocada +15,5 mm (h = 33,5..185,5 mm)
    color("DarkSlateGray", 0.75) vc() moldura_traseira_ref();
    color("SteelBlue", 0.75) vc()     contra_moldura_ref();

    // 8x Parafusos M6 x 40 + arruelas/porcas no rebaixo Ø 16 x 8 mm do MDF
    color("Gold") vc() parafusos_pes();
}

module vista_explodida() {
    color("LightSlateGray", 0.22) cesto_pp_real(h_vis = 160.0, com_furos_pes = true);
    color("DarkSlateGray", 0.55)  moldura_traseira_ref();
    color("SteelBlue", 0.55)      contra_moldura_ref();
    color([0.18, 0.20, 0.24])     quatro_sapatas(dz = -54.0);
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
    // Corte vertical pelo eixo do parafuso (y = -18 mm): sapata -> fundo PP -> calco_int -> MDF + M6 x 40
    montagem_completa(com_chao = true);
} else if (peca == "sapata_pe_imp") {
    sapata_pe_imp();
} else if (peca == "bandeja_4_pes_imp") {
    bandeja_4_pes_imp();
} else if (peca == "calco_int_imp") {
    calco_int_imp();
} else if (peca == "bandeja_4_calcos_int_imp") {
    bandeja_4_calcos_int_imp();
} else if (peca == "cupom_bolso_imp") {
    cupom_bolso_imp();
} else if (peca == "cupom_angulo_imp") {
    cupom_angulo_imp();
} else if (peca == "gabarito_mdf_fundo_imp") {
    gabarito_mdf_fundo_imp();
} else if (peca == "dxf2d_mdf_fundo") {
    dxf2d_mdf_fundo();
} else if (peca == "t_colisao_pes") {
    t_colisao_pes();
}
