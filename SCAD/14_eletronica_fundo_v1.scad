// =====================================================================
// Robo de tenis de mesa - ELETRONICA NO FUNDO DO CESTO (FONTE 12V / 10A)
// Versao 1.2 — 31/12/2026 (v1.2: 2x orelhas em L colaveis na tampa_220v p/ parafusar no MDF 15 mm)
//
// Conteudo do conjunto sobre o MDF naval 15 mm no fundo do cesto:
//   - Fonte colmeia 12 V / 10 A REAL (medida no paquimetro 24/12/2026):
//       Carcaca metalica: 110,0 (C) x 78,5 (L) x 36,0 (A) mm.
//       Regua de bornes (face frontal 78,5 x 36,0): larg. 48,8 x alt. 17,0 mm,
//       recuo frontal 3,5 mm, recuo esq. 10,8 mm (220 V), recuo dir. 17,5 mm (12 V).
//       Furos laterais M3 (Ø 3,1): a 8,5 mm abaixo do topo (z = 27,5 mm da base),
//       frontal a 4,5 mm da frente; traseiro (rasgado) a 3,5 mm da traseira.
//       Furos de fundo M3 (Ø 3,1) diagonais: [5,0 da frente; 4,5 da lateral esq.]
//       e [105,0 da frente; 76,4 da lateral esq.] (usar parafusos curtos M3 x 6 mm!).
//   - tampa_220v_imp (Capa Isolante de Seguranca 220 V / 12 V — INALTERADA v1.1, Zero-Suporte):
//       Imprime com a face frontal externa plana em Z = 0 (gravacao "220V" espelhada
//       0,4 mm na PEI). Caixa em U fechada na frente, topo, fundo da camara de fios
//       e laterais (folga 0,4 mm/lado -> 79,3 int / 84,1 ext; alt. total 38,8 mm
//       nivelada com o fundo da fonte; camara frontal livre 24,0 mm; abas laterais
//       13,0 mm sobre a carcaca). Parede divisoria interna 2,0 mm separando 220 V
//       (lado esquerdo 100% fechado contra toque acidental) de 12 V (lado direito
//       com 3 fendas estreitas 2,2 mm de ventilacao c/ topo 45°).
//       2 saidas de cabo separadas nas laterais (Ø 8 mm esq. p/ 220 V; Ø 10 mm dir.
//       p/ 12 V) com teto 45° + calha meia-cana DEC-040 apoiada em Z = 0 (bochechas
//       >= 2,4 mm + 2 orificios colineares 5,2 x 2,6 mm c/ topo 45° — ZERO suporte!).
//       Fixacao nos 2 furos laterais frontais da fonte (M3 x 6 mm, mini-rasgo +-1 mm).
//   - berco_fonte_imp (Berco de Fixacao da Fonte — INALTERADO v1.1, Zero-Suporte):
//       Imprime com o fundo plano em Z = 0. Base 3,0 mm c/ rasgos largos de ventilacao
//       no centro e faixas planas nas bordas p/ fita dupla-face VHB 3M + 4 orelhas
//       externas planas (Ø 3,4 mm) p/ fixacao no MDF naval 15 mm. Paredes de
//       contencao (h = 11,0 mm acima da base, esp. 2,6 mm, folga 0,4 mm/lado) na
//       traseira e laterais RECUADAS 16,0 mm antes da frente da fonte (3,0 mm livres
//       das abas de 13,0 mm da tampa_220v_imp!). 2 furos escareados M3 (Ø 3,4 +
//       90° Ø 6,4 faceados em Z = 0, mini-rasgo +-1,5 mm) nos 2 furos diagonais do
//       fundo da fonte (usar 2x M3 x 6 mm escareados!).
//   - orelha_tampa_220v_imp / par_orelhas_tampa_220v_imp (v1.2 — 2x pecas identicas, Zero-Suporte):
//       2 orelhas em L ambidestras coladas nas laterais externas da tampa_220v (ja impressa!)
//       em y = -8,5..+8,5 mm (+2,8 mm atras da calha 12V, +4,1 mm atras da calha 220V e
//       +6,5 mm a frente da bandeja larga do berco!). Degrau inferior 2,90 mm (x = 39,75..42,05)
//       para alinhamento vertical automatico sob a tampa + aba vertical 3,2 x 21,0 mm (~345 mm²
//       de cola/lado) + base 3,5 mm (projecao 13,5 mm, cantos R = 3,0 mm, furo Ø 3,6 mm p/ parafuso
//       madeira Ø 3,0-3,5 x 12-16 mm no MDF naval 15 mm) + 2 maos-francesas laterais 2,4 mm
//       (corredor central 12,2 mm p/ chave Philips, 0,0% overhang!).
//
// Unidades: mm. Na montagem: Z = 0 = plano de apoio (topo do MDF naval 15 mm / fundo cesto);
//           -Y = frente dos bornes da fonte; -X = lado esquerdo (220 V); +X = direito (12 V).
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem"                   (fonte + berco + tampa 220V + 2x orelhas em L no cesto c/ 4 dentes)
//               | "explodido"                (vista explodida: cesto, berco, fonte, tampa 220V e 2x orelhas em L)
//   Impressao:  "tampa_220v_imp"             (IMPRIMIR 1x em PETG — INALTERADA v1.1, face frontal em Z = 0, zero suporte)
//               | "berco_fonte_imp"          (IMPRIMIR 1x em PETG — INALTERADO v1.1, fundo plano em Z = 0, zero suporte)
//               | "orelha_tampa_220v_imp"    (IMPRIMIR 2x em PETG — 1 orelha em L em pe sobre Z = 0, zero suporte)
//               | "par_orelhas_tampa_220v_imp" (IMPRIMIR 1x em PETG — par de orelhas em L lado a lado em Z = 0, zero suporte)
//   Teste CGAL: "t_colisao_eletronica"       (bateria CGAL completa de 8 testes: DEVE SAIR VAZIO!)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "montagem"; // [montagem, explodido, tampa_220v_imp, berco_fonte_imp, orelha_tampa_220v_imp, par_orelhas_tampa_220v_imp, t_colisao_eletronica]

/* [Cesto REAL — DEC-052 (medicao 10/12/2026)] */
cesto_par      = 2.1;        // espessura REAL da parede de PP do cesto
cesto_cone_deg = 0.66;       // conicidade REAL medida do cesto
h_saida        = 256.3;      // altura da saida das bolas (R_int = 114,4 mm)
R_cesto_saida  = 114.4;      // raio interno REAL na altura da saida
n_dentes       = 4;          // 4 ressaltos internos em 45/135/225/315°
ang_dente0     = 45;
dente_t        = 1.5;        // espessura tangencial de cada dente
dente_proj     = 3.5;        // projecao radial interna de cada dente (h = 0..225 mm)
cesto_vis_h    = 90.0;       // altura do trecho inferior do cesto exibido na montagem

function r_cesto_int(h) = R_cesto_saida + (h - h_saida) * tan(cesto_cone_deg);
function r_cesto_ext(h) = r_cesto_int(h) + cesto_par;

/* [Fonte Colmeia 12 V / 10 A — Medidas REAIS (paquimetro 24/12/2026)] */
fonte_c        = 110.0;      // comprimento da carcaca metalica (eixo Y local: 0..110)
fonte_l        = 78.5;       // largura da carcaca metalica (eixo X local: -39,25..+39,25)
fonte_a        = 36.0;       // altura da carcaca metalica (eixo Z local: 0..36)

// Regua de bornes na face frontal (y = 0)
borne_w        = 48.8;       // largura da regua de bornes
borne_h        = 17.0;       // altura da regua de bornes
borne_recuo    = 3.5;        // recuo frontal da regua de bornes
borne_rec_esq  = 10.8;       // recuo lateral esquerdo (lado 220 V)
borne_rec_dir  = 17.5;       // recuo lateral direito (lado 12 V)

// Furos de fixacao M3 na carcaca (todos Ø 3,1 mm -> usar M3 x 6 mm!)
furo_lat_z_top = 8.5;        // 8,5 mm abaixo do topo (z = 27,5 mm acima da base)
furo_lat_y_fr  = 4.5;        // furo lateral frontal: 4,5 mm atras da face dos bornes
furo_lat_y_tr  = 3.5;        // furo lateral traseiro (rasgado): 3,5 mm da face traseira
furo_fun1_y    = 5.0;        // furo fundo 1: 5,0 mm da frente
furo_fun1_x    = 4.5;        // furo fundo 1: 4,5 mm da lateral esquerda
furo_fun2_y    = 105.0;      // furo fundo 2 (rasgado): 110,0 - 5,0 = 105,0 mm da frente
furo_fun2_x    = 76.4;       // furo fundo 2 (rasgado): 78,5 - 2,1 = 76,4 mm da lateral esquerda

/* [Capa Isolante de Seguranca 220 V / 12 V (tampa_220v_imp)] */
tampa_folga    = 0.4;        // folga por lado em X e no topo Z (larg. int 79,3 mm)
tampa_par      = 2.4;        // espessura de parede estrutural (ext 84,1 mm)
tampa_proj     = 24.0;       // espaco interno livre a frente dos bornes (p/ curva de fios)
tampa_aba_l    = 13.0;       // abas laterais abracando a carcaca p/ tras (y = 0..13)
tampa_topo_aba = 8.0;        // aba superior sobre a frente da carcaca (libera colmeia!)
tampa_div_t    = 2.0;        // parede divisoria interna entre 220 V (esq.) e 12 V (dir.)
tampa_div_x    = -1.5;       // posicao X da divisoria (separa zona 220 V de zona 12 V)
tampa_h_tot    = fonte_a + tampa_folga + tampa_par; // 38,8 mm (base nivelada com fundo fonte)

// Saidas de cabo + calha meia-cana DEC-040 (bochechas >= 2,4 mm + 2x 5,2 x 2,6 mm)
cabo_220v_d    = 8.0;        // saida esquerda p/ cabo 220 V (Ø 8 mm)
cabo_12v_d     = 10.0;       // saida direita p/ chicote 12 V (Ø 10 mm)
abr_w          = 5.2;        // largura do orificio de abracadeira DEC-040
abr_h          = 2.6;        // altura do orificio de abracadeira DEC-040
abr_p          = 2.6;        // parede externa nas bochechas (>= 2,4 mm DEC-040)
cana_boch      = 3.2;        // espessura de cada bochecha lateral da meia-cana (>= 2,4 mm)
cana_len       = abr_w + 2 * abr_p; // 10,4 mm de comprimento da calha meia-cana
cana_z_centro  = 16.0;       // altura Z do centro dos cabos (alinhado aos bornes!)

/* [Berco de Fixacao da Fonte (berco_fonte_imp)] */
berco_base_t   = 3.0;        // espessura da bandeja plana em Z = 0
berco_wall_h   = 11.0;       // altura das paredes baixas de contencao acima da base
berco_wall_t   = 2.6;        // espessura das paredes laterais e traseira
berco_folga    = 0.4;        // folga por lado da carcaca na bandeja
berco_recuo_fr = 16.0;       // recuo frontal das paredes (3,0 mm livres das abas 13 mm da tampa!)
berco_base_y0  = -1.0;       // inicio da base plana (margem segura p/ escareado do furo frontal)
orelha_proj    = 10.5;       // projecao externa de cada orelha plana de fixacao no PP
orelha_w       = 12.0;       // largura das orelhas externas (Ø 3,4 mm)
orelha_ys      = [34.0, 88.0]; // posicoes Y das 4 orelhas externas

/* [Orelhas em L Colaveis na Tampa 220V (v1.2 — 2x pecas identicas, Zero-Suporte)] */
ot_w           = 17.0;       // largura em Y (-8,5..+8,5 mm -> +2,8 mm calha 12V, +4,1 mm calha 220V, +6,5 mm berco!)
ot_wall_t      = 3.2;        // espessura da aba vertical de colagem na lateral da tampa
ot_h           = 21.0;       // altura total da aba vertical (+7,8 mm livre abaixo do furo lateral M3 da tampa!)
ot_proj        = 13.5;       // projecao externa da base horizontal a partir de tampa_x_out (x = 42,05..55,55)
ot_base_t      = 3.5;        // espessura da base horizontal de parafusamento no MDF naval 15 mm
ot_r_canto     = 3.0;        // raio de arredondamento dos cantos externos da base
ot_furo_d      = 3.6;        // furo vertical passante (parafuso madeira Ø 3,0-3,5 x 12-16 mm ou M3)
ot_furo_off    = 5.5;        // distancia do centro do furo a face externa da aba vertical (x = 50,75 mm)
ot_rib_t       = 2.4;        // espessura de cada mao-francesa lateral (deixa 12,2 mm livres no miolo p/ chave Philips!)
ot_rib_h       = 9.0;        // altura da mao-francesa acima da base (z = 3,5..12,5 mm)
ot_degrau_h    = berco_base_t - 0.10; // 2,90 mm: alinhamento automatico sob a tampa + 0,10 mm folga pe-de-elefante/CGAL!

/* [Posicionamento da Montagem no Fundo do Cesto] */
// Centraliza o conjunto (y = -26,4..+113,0 -> comp. 139,4 mm) no centro do cesto (0, 0)
cesto_y_off    = -(fonte_c + berco_folga + berco_wall_t - (tampa_proj + tampa_par)) / 2; // -43,3 mm
cgal_eps       = 0.08;       // folga simbolica de contato na montagem (evita coplanaridade CGAL)

/* [Derivados] */
tampa_x_in     = fonte_l / 2 + tampa_folga;         // 39,65 mm
tampa_x_out    = tampa_x_in + tampa_par;            // 42,05 mm (larg. ext 84,1 mm)
tampa_y_in     = -tampa_proj;                       // -24,0 mm
tampa_y_out    = -(tampa_proj + tampa_par);         // -26,4 mm (face frontal externa!)
berco_x_in     = fonte_l / 2 + berco_folga;         // 39,65 mm
berco_x_out    = berco_x_in + berco_wall_t;         // 42,25 mm (larg. ext 84,5 mm)
berco_y_in     = fonte_c + berco_folga;             // 110,4 mm
berco_y_out    = berco_y_in + berco_wall_t;         // 113,0 mm
furo_lat_z     = fonte_a - furo_lat_z_top;          // 27,5 mm acima da base da fonte
f1_x           = -fonte_l / 2 + furo_fun1_x;        // -34,75 mm
f2_x           = -fonte_l / 2 + furo_fun2_x;        // +37,15 mm
z_fonte0       = berco_base_t + cgal_eps;           // cota Z da base da fonte na montagem

// Derivados das orelhas em L
ot_degrau_x0   = tampa_x_in + 0.10;                 // 39,75 mm (+0,50 mm livre da bandeja frontal do berco!)
ot_x_wall_out  = tampa_x_out + ot_wall_t;           // 45,25 mm
ot_x_out       = tampa_x_out + ot_proj;             // 55,55 mm
ot_furo_x      = ot_x_wall_out + ot_furo_off;       // 50,75 mm (5,5 mm da aba, 4,8 mm da ponta!)
ot_rib_x1      = ot_x_out - ot_r_canto;             // 52,55 mm (termina rente a tangencia do raio R=3 -> 0% overhang!)
ot_len_x       = ot_x_out - ot_degrau_x0;           // 15,80 mm
ot_cen_x       = (ot_degrau_x0 + ot_x_out) / 2;     // 47,65 mm

echo(str("14_eletronica_fundo v1.2 | Fonte ", fonte_c, "x", fonte_l, "x", fonte_a,
         " mm | Tampa ext ", 2*tampa_x_out, "x", (tampa_aba_l - tampa_y_out), "x", tampa_h_tot,
         " mm | Berco ext ", 2*(berco_x_out + orelha_proj), "x", (berco_y_out - berco_base_y0),
         "x", (berco_base_t + berco_wall_h), " mm | Orelha L ", ot_len_x, "x", ot_w, "x", ot_h,
         " mm (furo x=", ot_furo_x, ", degrau h=", ot_degrau_h, ") | R_int(0)=",
         round(r_cesto_int(0)*100)/100, " mm (entre dentes ", round((r_cesto_int(0) - dente_proj)*100)/100, " mm)"));

// =====================================================================
// 1. UTILITARIOS GEOMETRICOS (ZERO-SUPORTE 45° E ESCAREADOS)
// =====================================================================
// Prisma extrudado ao longo de X (dir = +-1) com secao poligonal em Y_print (= Z_local) x Z_print (= Y_local):
// Usado para furos/rasgos com teto em 40° (<= 42° da vertical) na orientacao de impressao (+Y_local = +Z_print)!
// y0 = inicio em y_local (Z_print); h_ret = altura reta em +y_local; w_z = largura em z_local (Y_print).
module rasgo_teto45_x(x0, dx, z_cen, w_z, y0, h_ret) {
    // Teto triangular 40° da vertical em +y_local -> zero overhang ao imprimir com face frontal em Z = 0!
    h_pico = (w_z / 2) / tan(40);
    translate([x0, 0, z_cen])
        rotate([0, 90, 0])
            linear_extrude(height = dx)
                polygon([
                    [-w_z/2, y0],
                    [ w_z/2, y0],
                    [ w_z/2, y0 + h_ret],
                    [ 0,     y0 + h_ret + h_pico],
                    [-w_z/2, y0 + h_ret]
                ]);
}

// Rasgo retangular vertical na parede superior (eixo Z_local) com teto 40° em +y_local (+Z_print)
module rasgo_teto45_z(x_cen, w_x, z0, dz, y0, h_ret) {
    h_pico = (w_x / 2) / tan(40);
    translate([x_cen, 0, z0])
        linear_extrude(height = dz)
            polygon([
                [-w_x/2, y0],
                [ w_x/2, y0],
                [ w_x/2, y0 + h_ret],
                [ 0,     y0 + h_ret + h_pico],
                [-w_x/2, y0 + h_ret]
            ]);
}

// Rasgo de abracadeira DEC-040 passando ao longo de Z_local (colinear nas 2 bochechas)
// com teto 40° em +y_local (+Z_print) -> 0% overhang!
module rasgo_abr_teto45_z(x_cen, w_x, z0, dz, y0, h_ret) {
    h_pico = (w_x / 2) / tan(40);
    translate([x_cen, 0, z0])
        linear_extrude(height = dz)
            polygon([
                [-w_x/2, y0],
                [ w_x/2, y0],
                [ w_x/2, y0 + h_ret],
                [ 0,     y0 + h_ret + h_pico],
                [-w_x/2, y0 + h_ret]
            ]);
}

// =====================================================================
// 2. CAPA ISOLANTE DE SEGURANCA 220 V / 12 V (tampa_220v_imp)
//    Coordenadas locais: base inferior em z = 0 (alinhada ao fundo da fonte),
//    face frontal externa plana em y = tampa_y_out (-26,4 mm),
//    abas laterais ate y = +13,0 mm.
//    Na impressao (tampa_220v_imp): rotaciona [90, 0, 0] -> y = tampa_y_out vai p/ Z = 0!
// =====================================================================
module tampa_220v() {
    y_bot_fim = -2.2;      // fundo fechado da camara de fios para 1,2 mm antes da base do berco (-1,0)
    y_div_fim = -2.0;      // divisoria interna para 2,0 mm antes da carcaca metalica (zero colisao!)
    y_cana_base = tampa_y_out; // -26,4 mm -> apoia 100% plana em Z = 0 na impressao!

    // Altura em y_local (+Z_print) da calha meia-cana para cada diametro de cabo:
    // Base 2,4 mm + rasgo 2,6 mm + pico 40° (~3,1 mm) + parede 0,5 mm = 8,6 mm ate fundo da calha!
    y_abr0       = tampa_y_out + tampa_par;                       // -24,0 mm (Z_print = 2,4)
    y_cana_fundo = y_abr0 + abr_h + (abr_w/2)/tan(40) + 0.5;     // -17,8 mm (Z_print = 8,6)

    difference() {
        union() {
            // 2.1 Parede frontal externa plana (y = -26,4..-24,0; Z_print = 0..2,4)
            translate([-tampa_x_out, tampa_y_out, 0])
                cube([2 * tampa_x_out, tampa_par, tampa_h_tot]);

            // 2.2 Parede superior (topo: y = -26,4..+tampa_topo_aba)
            translate([-tampa_x_out, tampa_y_out, fonte_a + tampa_folga])
                cube([2 * tampa_x_out, tampa_topo_aba - tampa_y_out, tampa_par]);

            // 2.3 Fundo fechado da camara de fios (y = -26,4..-2,2 -> 220V 100% fechado!)
            translate([-tampa_x_out, tampa_y_out, 0])
                cube([2 * tampa_x_out, y_bot_fim - tampa_y_out, tampa_par]);

            // 2.4 Duas paredes/abas laterais (abracam a carcaca ate y = +13,0 mm!)
            for (sx = [-1, 1]) {
                x0 = sx < 0 ? -tampa_x_out : tampa_x_in;
                translate([x0, tampa_y_out, 0])
                    cube([tampa_par, tampa_aba_l - tampa_y_out, tampa_h_tot]);
            }

            // 2.5 Parede divisoria interna 220 V (esq.) | 12 V (dir.)
            translate([tampa_div_x - tampa_div_t/2, tampa_y_out, 0])
                cube([tampa_div_t, y_div_fim - tampa_y_out, tampa_h_tot]);

            // 2.6 Calhas meia-cana DEC-040 apoiadas em Z_print = 0 (y = tampa_y_out):
            //     Esquerda (-X): 220 V Ø 8 mm | Direita (+X): 12 V Ø 10 mm
            for (cfg = [[-1, cabo_220v_d], [1, cabo_12v_d]]) {
                sx   = cfg[0];
                d_c  = cfg[1];
                larg = d_c + 2 * cana_boch;
                // Altura da calha em +y_local (+Z_print): abraca ~140° do cabo, aberta p/ +y_local!
                y_topo_cana = y_cana_fundo + d_c * 0.65;
                x0 = sx < 0 ? -(tampa_x_out + cana_len) : tampa_x_out - 0.5;
                translate([x0, y_cana_base, cana_z_centro - larg/2])
                    cube([cana_len + 0.5, y_topo_cana - y_cana_base, larg]);
            }
        }

        // 2.7 Cortes das 2 saidas de cabo + calha meia-cana + 2 orificios colineares DEC-040
        for (cfg = [[-1, cabo_220v_d], [1, cabo_12v_d]]) {
            sx    = cfg[0];
            d_c   = cfg[1];
            larg  = d_c + 2 * cana_boch;
            x_ext = sx < 0 ? -(tampa_x_out + cana_len) : tampa_x_out;
            x_c_slot = sx < 0 ? -(tampa_x_out + cana_len/2) : (tampa_x_out + cana_len/2);

            // Abertura na parede lateral com teto 40° em +y_local (+Z_print) -> ZERO overhang!
            x_wall0 = sx < 0 ? -(tampa_x_out + 0.2) : (tampa_x_in - 0.5);
            rasgo_teto45_x(x_wall0, tampa_par + 0.7, cana_z_centro, d_c,
                           y_cana_fundo, d_c * 0.55);

            // Canal cilindrico meia-cana estritamente fora da parede lateral (|x| >= tampa_x_out)
            // -> preserva parede 2,4 mm integra e elimina 100% do overhang na juncao!
            x_cut0  = sx < 0 ? -(tampa_x_out + cana_len + 1.0) : tampa_x_out;
            cut_len = cana_len + 1.0;
            y_cyl_c = y_cana_fundo + d_c / 2;
            translate([x_cut0, y_cyl_c, cana_z_centro])
                rotate([0, 90, 0])
                    cylinder(d = d_c, h = cut_len, $fn = 36);
            translate([x_cut0, y_cyl_c, cana_z_centro - d_c/2])
                cube([cut_len, d_c + 4.0, d_c]);

            // 2 orificios colineares DEC-040 (5,2 x 2,6 mm c/ teto 40° em +Z_print) nas 2 bochechas!
            rasgo_abr_teto45_z(x_c_slot, abr_w,
                               cana_z_centro - larg/2 - 1.0, larg + 2.0,
                               y_abr0, abr_h);
        }

        // 2.8 Furos laterais frontais M3 nas 2 abas (y = 4,5 mm +-1,0 mm mini-rasgo real, z = 27,5 mm)
        //     Trecho reto ate y = 6,6 mm (h_ret = 4,8) + teto 40° ate 8,6 mm -> 0% overhang!
        for (sx = [-1, 1]) {
            x_wall0 = sx < 0 ? -(tampa_x_out + 1.0) : (tampa_x_in - 1.0);
            rasgo_teto45_x(x_wall0, tampa_par + 2.0, furo_lat_z, 3.4,
                           furo_lat_y_fr - 1.0 - 1.7, 4.8);
        }

        // 2.9 3 fendas estreitas de ventilacao (2,2 mm) SOMENTE no lado 12 V (parede superior)
        //     Lado 220 V permanece 100% fechado contra toque acidental!
        for (xi = [10.0, 20.0, 30.0]) {
            rasgo_teto45_z(xi, 2.2, fonte_a + tampa_folga - 1.0, tampa_par + 2.0,
                           tampa_y_in + 4.0, 14.0);
        }

        // 2.10 Gravacao em baixo-relevo 0,4 mm "220V" na face frontal externa (y = tampa_y_out)
        //      Orientada p/ leitura correta ao olhar de frente (-Y -> +Y) e espelhada na PEI!
        translate([-21.0, tampa_y_out + 0.4, 21.0])
            rotate([90, 0, 0])
                linear_extrude(height = 0.6)
                    text("220V", size = 8.5, font = "Liberation Sans:style=Bold",
                         halign = "center", valign = "center", $fn = 24);
    }
}

// =====================================================================
// 3. BERCO DE FIXACAO DA FONTE NO FUNDO DO CESTO (berco_fonte_imp)
//    Fundo 100% plano em Z = 0, ZERO suporte!
//    Paredes laterais recuadas 16,0 mm antes da frente da fonte (y = 16..113)
//    p/ total folga das abas de 13,0 mm da tampa_220v_imp!
// =====================================================================
module berco_fonte() {
    h_tot = berco_base_t + berco_wall_h; // 14,0 mm
    y_trans = berco_recuo_fr - 1.0;      // 15,0 mm (onde base alarga de 78,5 p/ 84,5 mm)

    difference() {
        union() {
            // 3.1 Bandeja frontal estreita (y = -1,0..15,0; |x| <= 39,25 -> 0,4 mm livre das abas da tampa!)
            translate([-fonte_l/2, berco_base_y0, 0])
                cube([fonte_l, y_trans - berco_base_y0 + 0.5, berco_base_t]);

            // 3.2 Bandeja principal traseira (y = 15,0..113,0; |x| <= 42,25)
            translate([-berco_x_out, y_trans, 0])
                cube([2 * berco_x_out, berco_y_out - y_trans, berco_base_t]);

            // 3.3 Paredes laterais de contencao (y = 16,0..113,0 -> recuadas 16,0 mm da frente!)
            for (sx = [-1, 1]) {
                x0 = sx < 0 ? -berco_x_out : berco_x_in;
                translate([x0, berco_recuo_fr, 0])
                    cube([berco_wall_t, berco_y_out - berco_recuo_fr, h_tot]);
            }

            // 3.4 Parede traseira de contencao (y = 110,4..113,0)
            translate([-berco_x_out, berco_y_in, 0])
                cube([2 * berco_x_out, berco_wall_t, h_tot]);

            // 3.5 4 orelhas externas planas (Z = 0..3,0) p/ fixacao opcional no fundo PP
            for (sx = [-1, 1], yo = orelha_ys) {
                hull() {
                    translate([sx * (berco_x_out - 1.0), yo, 0])
                        cylinder(d = orelha_w, h = berco_base_t, $fn = 28);
                    translate([sx * (berco_x_out + orelha_proj - orelha_w/2), yo, 0])
                        cylinder(d = orelha_w, h = berco_base_t, $fn = 28);
                }
            }
        }

        // 3.6 3 rasgos largos de ventilacao sob o centro da fonte (deixam faixas planas VHB nas bordas!)
        for (yv = [26.0, 52.0, 78.0]) {
            hull() {
                for (sx = [-1, 1])
                    translate([sx * 16.0, yv, -1.0])
                        cylinder(d = 15.0, h = berco_base_t + 2.0, $fn = 28);
            }
        }

        // 3.7 2 furos escareados M3 (Ø 3,4 + escareado 90° Ø 6,4 faceado em Z = 0, mini-rasgo +-1,5 mm)
        //     Exatamente nas posicoes reais dos 2 furos diagonais do fundo da fonte!
        for (fp = [[f1_x, furo_fun1_y], [f2_x, furo_fun2_y]]) {
            // Furo passante oblongo Ø 3,4 mm (+-1,5 mm em Y)
            hull() {
                for (dy = [-1.5, 1.5])
                    translate([fp[0], fp[1] + dy, -0.5])
                        cylinder(d = 3.4, h = berco_base_t + 1.5, $fn = 24);
            }
            // Escareado 90° DIN 7991 M3 (Ø 6,4 em Z = 0 -> Ø 3,4 em Z = 1,5; 45° zero overhang!)
            hull() {
                for (dy = [-1.5, 1.5])
                    translate([fp[0], fp[1] + dy, -0.05])
                        cylinder(d1 = 6.45, d2 = 3.4, h = 1.55, $fn = 28);
            }
        }

        // 3.8 Furos Ø 3,4 mm nas 4 orelhas externas planas
        for (sx = [-1, 1], yo = orelha_ys) {
            translate([sx * (berco_x_out + orelha_proj - orelha_w/2), yo, -0.5])
                cylinder(d = 3.4, h = berco_base_t + 1.5, $fn = 24);
        }
    }
}

// =====================================================================
// 3B. ORELHAS EM L COLAVEIS NA TAMPA 220V (orelha_tampa_220v_imp — v1.2)
//     2x pecas 100% identicas (ambidestras) montadas em +X (12V) e -X (220V, 180°).
//     Base plana em Z = 0, maos-francesas voltadas p/ cima -> 0,0% overhang!
// =====================================================================
module orelha_tampa_220v() {
    difference() {
        union() {
            // 1. Degrau/batente inferior de alinhamento sob a parede lateral da tampa_220v
            //    (x = 39,75..42,05 + 0,5 mm embutido na aba p/ uniao manifold; z = 0..2,90 mm)
            translate([ot_degrau_x0, -ot_w/2, 0])
                cube([(tampa_x_out - ot_degrau_x0) + 0.5, ot_w, ot_degrau_h]);

            // 2. Aba vertical de colagem na lateral externa da tampa_220v (x = 42,05..45,25; z = 0..21,0)
            translate([tampa_x_out, -ot_w/2, 0])
                cube([ot_wall_t, ot_w, ot_h]);

            // 3. Base horizontal de parafusamento no MDF naval 15 mm (x = 42,05..55,55; z = 0..3,5; R = 3,0 mm)
            hull() {
                translate([tampa_x_out, -ot_w/2, 0])
                    cube([1.0, ot_w, ot_base_t]);
                for (sy = [-1, 1])
                    translate([ot_x_out - ot_r_canto, sy * (ot_w/2 - ot_r_canto), 0])
                        cylinder(r = ot_r_canto, h = ot_base_t, $fn = 32);
            }

            // 4. 2x maos-francesas laterais de reforco rente as bordas y = +-(ot_w/2 - ot_rib_t/2)
            //    Deixam corredor central 12,2 mm livre p/ cabeca de parafuso e chave Philips;
            //    terminam em x = ot_rib_x1 (52,55 mm, tangencia R=3 -> rampa 39,0° voltada p/ cima = 0% overhang!)
            for (sy = [-1, 1]) {
                y_cen = sy * (ot_w/2 - ot_rib_t/2);
                translate([0, y_cen, 0])
                    rotate([90, 0, 0])
                        linear_extrude(height = ot_rib_t, center = true)
                            polygon([
                                [ot_x_wall_out - 0.5, ot_base_t - 0.5],
                                [ot_rib_x1,           ot_base_t - 0.5],
                                [ot_rib_x1,           ot_base_t],
                                [ot_x_wall_out,       ot_base_t + ot_rib_h],
                                [ot_x_wall_out - 0.5, ot_base_t + ot_rib_h]
                            ]);
            }
        }

        // 5. Furo passante vertical Ø 3,6 mm em (ot_furo_x = 50,75; y = 0)
        translate([ot_furo_x, 0, -0.5])
            cylinder(d = ot_furo_d, h = ot_base_t + 1.5, $fn = 36);
    }
}

// Posicionamento das 2 orelhas identicas em +X (12V) e -X (220V, rotacionada 180° em Z)
module duas_orelhas_tampa(eps_x = cgal_eps, z_off = cgal_eps) {
    translate([eps_x, 0, z_off]) orelha_tampa_220v();
    rotate([0, 0, 180]) translate([eps_x, 0, z_off]) orelha_tampa_220v();
}

// =====================================================================
// 4. REFERENCIAS FANTASMA (FONTE 12V/10A REAL + FUNDO DO CESTO DEC-052)
// =====================================================================
module fonte_fantasma() {
    // Carcaca metalica 110,0 x 78,5 x 36,0 mm (recorte simbolico nos bornes)
    color("Silver", 0.85)
    difference() {
        translate([-fonte_l/2, 0, 0])
            cube([fonte_l, fonte_c, fonte_a]);
        // Recuo frontal da regua de bornes
        translate([-fonte_l/2 + borne_rec_esq, -0.5, 2.0])
            cube([fonte_l - borne_rec_esq - borne_rec_dir, borne_recuo + 0.5, borne_h]);
        // Furos laterais M3 reais (referencia visual)
        for (sx = [-1, 1], yf = [furo_lat_y_fr, fonte_c - furo_lat_y_tr])
            translate([sx * (fonte_l/2 - 2.0), yf, furo_lat_z])
                rotate([0, 90, 0]) cylinder(d = 3.1, h = 5.0, center = true, $fn = 18);
    }
    // Regua de bornes interna (bloco preto)
    color("DimGray")
        translate([-fonte_l/2 + borne_rec_esq, borne_recuo, 2.0])
            cube([borne_w, 9.0, borne_h]);
}

// Fundo e parede inferior do cesto REAL (DEC-052: cone 0,66°, par 2,1, 4 dentes 45/135/225/315°)
module cesto_fundo_com_dentes(h_vis = cesto_vis_h) {
    union() {
        // Fundo plano PP (z = -cesto_par..0)
        translate([0, 0, -cesto_par])
            cylinder(r = r_cesto_ext(0), h = cesto_par, $fn = 144);
        // Parede conica lateral PP (z = 0..h_vis)
        difference() {
            cylinder(r1 = r_cesto_ext(0), r2 = r_cesto_ext(h_vis), h = h_vis, $fn = 144);
            translate([0, 0, -0.5])
                cylinder(r1 = r_cesto_int(0), r2 = r_cesto_int(h_vis), h = h_vis + 1.0, $fn = 144);
        }
        // 4 ressaltos internos ("dentes") em 45/135/225/315° (1,5 x 3,5 mm)
        for (i = [0 : n_dentes - 1])
            rotate([0, 0, ang_dente0 + i * 360 / n_dentes])
                intersection() {
                    cylinder(r1 = r_cesto_ext(0), r2 = r_cesto_ext(h_vis), h = h_vis, $fn = 144);
                    translate([r_cesto_int(0) - dente_proj, -dente_t/2, 0])
                        cube([dente_proj + 5.0, dente_t, h_vis]);
                }
    }
}

// =====================================================================
// 5. MONTAGEM, EXPLODIDO, PECAS IMPRIMIVEIS E TESTE CGAL
// =====================================================================
module conjunto_no_cesto(z_berco = cgal_eps, z_fonte = z_fonte0, y_tampa = 0, z_tampa = z_fonte0,
                         x_orelha = cgal_eps, z_orelha = cgal_eps) {
    translate([0, cesto_y_off, 0]) {
        color("DarkOrange") translate([0, 0, z_berco]) berco_fonte();
        translate([0, 0, z_fonte]) fonte_fantasma();
        color("Crimson") translate([0, y_tampa, z_tampa]) tampa_220v();
        color("DodgerBlue") translate([0, y_tampa, 0]) duas_orelhas_tampa(eps_x = x_orelha, z_off = z_orelha);
    }
}

// Orientacoes de impressao (100% planas em Z = 0, ZERO suporte!)
module tampa_220v_imp() {
    // Face frontal externa (y = tampa_y_out = -26,4 mm) plana em Z = 0 (+y_local -> +Z_print)!
    translate([0, tampa_h_tot/2, 0])
        rotate([90, 0, 0])
            translate([0, -tampa_y_out, 0])
                tampa_220v();
}

module berco_fonte_imp() {
    // Fundo do berco ja nasce plano em Z = 0; centraliza em X/Y
    translate([0, -(berco_y_out + berco_base_y0)/2, 0])
        berco_fonte();
}

// IMPRIMIR 2x em PETG — 1 orelha em L em pe sobre a base plana Z = 0 (15,8 x 17,0 x 21,0 mm, 0% overhang!)
module orelha_tampa_220v_imp() {
    translate([-ot_cen_x, 0, 0])
        orelha_tampa_220v();
}

// IMPRIMIR 1x em PETG — Par de orelhas em L lado a lado em Z = 0 (41,8 x 17,0 x 21,0 mm, gap 10,2 mm!)
module par_orelhas_tampa_220v_imp() {
    translate([-13.0, 0, 0]) orelha_tampa_220v_imp();
    translate([ 13.0, 0, 0]) orelha_tampa_220v_imp();
}

module t_colisao_eletronica() {
    // 1. Tampa 220V x Berco
    intersection() {
        translate([0, 0, z_fonte0]) tampa_220v();
        translate([0, 0, cgal_eps]) berco_fonte();
    }
    // 2. Tampa 220V x Fonte fantasma (carcaca + bornes)
    intersection() {
        translate([0, 0, z_fonte0]) tampa_220v();
        translate([0, 0, z_fonte0]) fonte_fantasma();
    }
    // 3. Berco x Fonte fantasma
    intersection() {
        translate([0, 0, cgal_eps]) berco_fonte();
        translate([0, 0, z_fonte0]) fonte_fantasma();
    }
    // 4. Todo o conjunto no fundo do cesto (incluindo 2x orelhas em L) x Cesto com 4 dentes (45/135/225/315°)
    intersection() {
        translate([0, cesto_y_off, 0]) union() {
            translate([0, 0, cgal_eps]) berco_fonte();
            translate([0, 0, z_fonte0]) fonte_fantasma();
            translate([0, 0, z_fonte0]) tampa_220v();
            duas_orelhas_tampa(eps_x = cgal_eps, z_off = cgal_eps);
        }
        cesto_fundo_com_dentes();
    }
    // 5. 2x Orelhas em L x Tampa 220V (degrau 2,90 mm + aba externa com folga simbolica cgal_eps)
    intersection() {
        duas_orelhas_tampa(eps_x = cgal_eps, z_off = cgal_eps);
        translate([0, 0, z_fonte0]) tampa_220v();
    }
    // 6. 2x Orelhas em L x Berco (folga +0,50 mm da bandeja frontal e +6,5 mm das paredes do berco!)
    intersection() {
        duas_orelhas_tampa(eps_x = cgal_eps, z_off = cgal_eps);
        translate([0, 0, cgal_eps]) berco_fonte();
    }
    // 7. 2x Orelhas em L x Fonte fantasma
    intersection() {
        duas_orelhas_tampa(eps_x = cgal_eps, z_off = cgal_eps);
        translate([0, 0, z_fonte0]) fonte_fantasma();
    }
    // 8. 2x Orelhas em L x Cesto com 4 dentes (verificacao isolada)
    intersection() {
        translate([0, cesto_y_off, 0]) duas_orelhas_tampa(eps_x = cgal_eps, z_off = cgal_eps);
        cesto_fundo_com_dentes();
    }
}

// =====================================================================
// 6. SELETOR PRINCIPAL
// =====================================================================
if (peca == "montagem") {
    color("LightSlateGray", 0.25) cesto_fundo_com_dentes();
    conjunto_no_cesto();
} else if (peca == "explodido") {
    color("LightSlateGray", 0.22) cesto_fundo_com_dentes();
    conjunto_no_cesto(z_berco = 10, z_fonte = 42, y_tampa = -32, z_tampa = 42, x_orelha = 14, z_orelha = 18);
} else if (peca == "tampa_220v_imp") {
    tampa_220v_imp();
} else if (peca == "berco_fonte_imp") {
    berco_fonte_imp();
} else if (peca == "orelha_tampa_220v_imp") {
    orelha_tampa_220v_imp();
} else if (peca == "par_orelhas_tampa_220v_imp") {
    par_orelhas_tampa_220v_imp();
} else if (peca == "t_colisao_eletronica") {
    t_colisao_eletronica();
}
