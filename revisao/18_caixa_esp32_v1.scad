// =====================================================================
// Robo de tenis de mesa - CAIXA ARTICULADA / BASCULANTE ESP32 + PLACA PERFURADA
// Versao 1.1 — 02/01/2027 (DEC-052 / DEC-053 / DEC-050 / DEC-040)
//
// Arquitetura integrada sob o tabuleiro inferior MDF 6,3 mm (h = 225,0 mm),
// acessivel pela porta traseira 180° do cesto real TT-Robot (h_porta = 33,5..185,5 mm,
// janela livre 90 x 84 mm em h = 87,5..171,5 mm c/ 4 blocos de canto M3 em y = +-40,5):
//
//   1. PLACA DE EXPANSAO ESP32 ESP32S 30P + ESP32 DevKit V1 (paquimetro + homografia):
//      - Envelope PCB: esp_l = 66,0 mm (L = 0 conectores -> L = 66,0 ponta antena Wi-Fi),
//        esp_w = 51,0 mm (W = 0 lado DC Jack -> W = 51,0 lado USB-C), espessura 1,6 mm,
//        altura total 19,2 mm (face inf. PCB -> topo blindagem), soldas inf. ~2,2 mm.
//      - 4 furos Ø 3,0 mm em trapezio assimetrico (conferido no paquimetro):
//          F1 (conectores, DC Jack): L = 14,5, W =  2,3
//          F2 (conectores, USB-C):   L = 14,5, W = 48,7  (entre centros F1-F2 = 46,4 mm)
//          F3 (antena, DC Jack):     L = 64,1, W =  7,5  (dL = 49,6 mm; 7,5 mm da borda DC)
//          F4 (antena, USB-C):       L = 64,1, W = 34,5  (27,0 mm de F3; 16,5 mm da borda USB-C)
//      - Prova anti-espelhamento (regra da mao direita):
//          +z_local = componentes (aponta p/ porta traseira -X_cesto em 0°),
//          u_L = (-1, 0, 0) (L=0 conectores em +x = +32,0 -> janela lateral aberta;
//                            L=66 antena em -x = -34,0),
//          u_W = u_Z x u_L = (0, -1, 0) -> y_local(W) = y_esp_dc - W (W=0 DC Jack em y=54,2;
//                                          W=51 USB-C em y=3,2).
//      - 4 torres escalonadas Ø 9,6 -> 45° -> pescoco Ø 7,2 mm (esp_z0 = 9,4 mm -> 7,0 mm
//        livres sob o PCB p/ soldas + inserto M3 Ø 4,0 x 6,7 mm c/ 2,7 mm de fundo macico).
//      - Janela lateral limpa aberta na parede +X (y = 5,5..54,4 mm, larg. 48,9 mm, z >= 9,0 mm ->
//        0% overhang, chanfro inferior 5,5 mm integro ate z = 20 mm) p/ USB-C, Micro-USB e DC Jack.
//
//   2. PLACA PERFURADA (SN74AHCT125N + resistores + cap 100 nF):
//      - Dimensoes reais: 65,0 (X) x 65,2 (Y) x 1,5 mm (h_tot = 12,0 mm c/ componentes).
//      - Alojamento com folga 0,45 mm/lado (65,9 x 66,1 mm), berco 100% Zero-Suporte:
//        degrau solido desde Z = 2,4 ate perf_z0 = 9,0 mm (6,6 mm livres sob a placa p/ soldas
//        e fios) apoiando 2,75 mm na margem lisa de 3 mm (sem depender dos furinhos dos cantos!).
//      - Retencao superior removivel por 2 presilhas identicas (trava_perf_imp) em 2x insertos M3
//        (divisoria y = 58,2 mm e bloco de topo y = 131,7 mm, topo dos chefes em z = 10,6 mm).
//
//   3. BASCULAMENTO SEM COLISAO 0°..40° (x_pivo = -46,0, h_pivo = 213,5 mm):
//      - Caixa compacta 75,6 x 136,4 x 20,0 mm (cantos inf. chanfrados 5,5 mm em XY + topo
//        chanfrado 40°/45° zero-overhang; paredes 20 mm protegem PCBs/soldas/travas e deixam
//        o topo do ESP32 100% acessivel).
//      - Recolhida (0°): h_fundo = 81,5 mm (+12,0 mm acima da fonte 12 V + tampa_220v em 69,5 mm);
//        livre do motor JGB37-520, suporte_motor, 3 suportes de parede, trava_iec e contra_moldura.
//      - Aberta (40°): base/ESP32 projeta-se ate x = -143,9 mm (+25,9 mm FORA da face externa
//        da porta traseira x = -118 mm!), passando 100% limpa pelos 4 blocos de canto da moldura!
//      - base_pivo_imp (U sob MDF 6,3 mm, h = 220,4..225,0 mm): janela central 48 x 25 mm livra 100%
//        o furo Ø 24 mm do rolamento 608ZZ em (-60, 0) e as 2 porcas M3 em (-60, +-18); 4 furos
//        M3 no MDF em (-60 +- 8,5, +-32,0) c/ rebaixo cilindrico plano Ø 7,5 x 2,0 mm (2,6 mm macicos
//        junto ao MDF, 0% overhang!); abas 4,6 mm c/ maos-francesas 45° e furos de pivo Ø 3,5 mm
//        em gota 40° (100% Zero-Suporte!).
//      - 2x passadores DEC-040 externos na lateral -X em y = 32,0 e 95,0 mm (x = -44,2..-37,8 mm,
//        parede lateral -X da caixa 100% integra e fechada >= 2,6 mm!): tunel vertical passante
//        5,2 x 2,6 mm (Z = 0..16,0 mm -> 0% overhang, 100% acessivel c/ placas montadas!),
//        bochechas 2,6 mm >= 2,4 mm e rebaixo guia externo 0,8 mm (teto 38,7°, parede liquida 2,5 mm!).
//      - Pivo com 2x DIN 912 M3 x 16 (padrao TT-Robot): 1 direto na aba esquerda (+Y_cesto, alivio
//        interno Ø 3,4 mm ate 10 mm atras do inserto M3) + 1 prensado no manipulo_m3 na aba direita
//        (-Y_cesto) p/ aperto manual! Kit pivo: 2x arruelas PETG (Ø 13,0 x 2,0 mm) + 1x manipulo_m3
//        (Ø 16 x 9 mm, 8 lobulos, assento plano 5,8 mm na base + alojamento press-fit DIN 912 aberto
//        no topo Z = 5,8..9,0 mm com 6 micro-nervuras de travamento e acesso livre p/ Allen 2,5 mm!).
//
// Unidades: mm. Coordenadas globais do cesto (DEC-052 + DEC-053):
//           Z = h = 0 = aro periferico interno do fundo; h = 225,0 = face inf. MDF 6,3 mm;
//           0° (+X) = frente; 180° (-X) = porta traseira; 90° (+Y) / 270° (-Y) = laterais.
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem"           (caixa recolhida 0° no cesto real c/ MDF, motor, fonte, porta traseira)
//               | "montagem_aberta"  (caixa basculada em +40° saindo limpa pela porta traseira aberta)
//               | "corte"            (corte vertical em y = 0 mostrando pivo, MDF, 608ZZ, motor, placas e porta)
//               | "explodido"        (vista explodida: base_pivo, arruelas, manipulo, caixa, ESP32, perfurada, travas)
//   Impressao:  "caixa_esp32_imp"    (IMPRIMIR 1x em PETG — fundo plano em Z = 0, 100% zero suporte)
//               | "base_pivo_imp"    (IMPRIMIR 1x em PETG — face MDF em Z = 0, 100% zero suporte)
//               | "trava_perf_imp"   (IMPRIMIR 1x em PETG — par de 2 presilhas identicas em Z = 0, zero suporte)
//               | "kit_pivo_imp"     (IMPRIMIR 1x em PETG — 2x arruela_pivo + 1x manipulo_m3 em Z = 0, zero suporte)
//               | "bandeja_esp32_imp"(IMPRIMIR 1x em PETG — bandeja unica A1 c/ todas as 7 pecas em Z = 0, <= 240 mm)
//   Testes CGAL:"t_colisao_interno"  (bateria CGAL interna: placas, soldas, travas, base_pivo, arruelas, manipulo = VAZIO!)
//               | "t_colisao_cesto"  (bateria CGAL no cesto em 0/15/25/35/40° contra todos os obstaculos = VAZIO!)
//               | "t_alinhamento_furos" (prova CGAL de concentricidade dos 12 parafusos M3 = VAZIO!)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "montagem"; // [montagem, montagem_aberta, corte, explodido, caixa_esp32_imp, base_pivo_imp, trava_perf_imp, kit_pivo_imp, bandeja_esp32_imp, t_colisao_interno, t_colisao_cesto, t_alinhamento_furos]

/* [Angulo de Basculamento na Visualizacao] */
ang_aberto     = 40.0;       // angulo maximo de abertura limpa pela porta traseira (0°..40°)

/* [Cesto REAL — DEC-052 + DEC-053 + MDF 6,3 mm + Porta Traseira (+15,5 mm v2.1)] */
cesto_par      = 2.1;        // espessura REAL da parede PP do cesto
cesto_cone_deg = 0.66;       // conicidade REAL do cesto
h_saida        = 256.3;      // altura da saida das bolas (R_int = 114,4 mm)
R_cesto_saida  = 114.4;      // raio interno REAL na altura da saida
n_dentes       = 4;          // 4 ressaltos internos em 45/135/225/315°
ang_dente0     = 45;
dente_t        = 1.5;        // espessura tangencial de cada dente
dente_proj     = 3.5;        // projecao radial interna (h = 0..225 mm)
h_mdf_inf      = 225.0;      // face inferior do tabuleiro inferior MDF 6,3 mm
mdf_t          = 6.3;        // espessura REAL do tabuleiro MDF 25 cm
R_disco        = 112.0;      // raio do tabuleiro inferior MDF (Ø 224 mm)

// Referencia da porta traseira 180° (15_porta_traseira v1.3 deslocada +15,5 mm conforme 17_pes_cesto v2.1)
h_shift_porta  = 15.5;
mold_w         = 116.0;
mold_h0        = 18.0 + h_shift_porta;   // 33,5 mm
mold_h1        = 170.0 + h_shift_porta;  // 185,5 mm
cut_w          = 96.0;
cut_h0         = 30.0 + h_shift_porta;   // 45,5 mm
cut_h1         = 158.0 + h_shift_porta;  // 173,5 mm
cut_r          = 4.0;
jan_w          = 90.0;                   // y = -45..+45 mm
jan_h0         = 72.0 + h_shift_porta;   // 87,5 mm
jan_h1         = 156.0 + h_shift_porta;  // 171,5 mm
boss_canto_w   = 11.0;                   // 4 blocos de canto M3 em y = +-40,5, h = 92,0 / 167,0
x_mold_ext     = 118.0;
x_contra_in    = 92.0;

// Referencia trava_iec (15_porta_traseira v1.3 +15,5 mm)
iec_y_cen      = -10.0;
iec_h_cen      = 49.5 + h_shift_porta;   // 65,0 mm
tr_frame_w     = 71.6;
tr_frame_h     = 33.0;
x_tr_front     = -99.40;
x_tr_back      = -90.60;

// Referencia fonte 12V/10A + berco + tampa_220v sobre MDF naval 15 mm (14_eletronica + 17_pes_cesto v2.1)
h_mdf_naval_bot = 15.5;
h_mdf_naval_top = 30.5;
h_fonte_top     = 69.5;      // topo da fonte + tampa_220v (30,5 + 39,0 mm)

// Referencia suporte_motor + motor JGB37-520 + 608ZZ + suportes parede (11_pedestal_v1 v4.5)
ecc_mot        = 7.0;
mot_d          = 36.4;
mot_l          = 62.7;
mot_placa_r    = 36.0;       // mot_fix_r (31) + 5 mm -> h = 217..225 mm
mot_placa_t    = 8.0;
mot_saia_h     = 10.0;
r_rol          = 60.0;       // 608ZZ em 180° = (-60, 0)
furo_608_d     = 24.0;
manc_y_fix     = 18.0;       // 2x porcas/arruelas M3 do mancal em (-60, +-18)
ang_sup        = [90, 180, 270];
sup_h0         = 189.0;
sup_w          = 34.0;
sup_r_in       = 95.0;

function r_cesto_int(h) = R_cesto_saida + (h - h_saida) * tan(cesto_cone_deg);
function r_cesto_ext(h) = r_cesto_int(h) + cesto_par;

/* [Ferragens M3 REAIS (padrao TT-Robot — DEC-040 / medicoes-reais.md)] */
ins_d          = 4.0;        // furo de inserto termico M3 (inserto fisico 4,6 x 5,7 mm)
ins_p          = 6.7;        // profundidade do inserto M3
m3_pass        = 3.4;        // passagem livre M3
m3_pivo_d      = 3.5;        // passagem articulada do eixo M3 (arruelas + abas)
m3_porca_ch    = 5.65;       // sextavado CAD p/ porca real M3 = 5,3 mm (+0,35 folga A1)
m3_porca_d     = m3_porca_ch / cos(30); // Ø circunscrito ~6,52 mm
cgal_eps       = 0.08;       // folga simbolica de contato na montagem (evita coplanaridade CGAL)

/* [Placa de Expansao ESP32 ESP32S 30P + DevKit V1 (Medidas REAIS Paquimetro)] */
esp_l          = 66.0;       // comprimento: L=0 conectores ate L=66 ponta antena Wi-Fi
esp_w          = 51.0;       // largura: W=0 lado DC Jack ate W=51 lado USB-C
esp_pcb_t      = 1.6;        // espessura do PCB
esp_h_tot      = 19.2;       // altura total (face inf. PCB ate topo blindagem ESP32)
esp_solda_h    = 2.2;        // projecao maxima das pontas de solda sob o PCB
esp_ant_step_l = 11.0;       // recorte/degrau de 11 mm no canto antena lado USB-C (W=40..51)
esp_ant_step_w = 11.0;

// 4 furos Ø 3,0 mm em trapezio assimetrico [L, W] (conferido paquimetro + homografia)
esp_furos_lw   = [
    [14.5,  2.3],            // F1: conectores, lado DC Jack
    [14.5, 48.7],            // F2: conectores, lado USB-C (F1-F2 = 46,4 mm)
    [64.1,  7.5],            // F3: antena, lado DC Jack (dL = 49,6 mm; 7,5 mm borda DC)
    [64.1, 34.5]             // F4: antena, lado USB-C (27,0 mm de F3; 16,5 mm borda USB-C)
];

/* [Placa Perfurada (SN74AHCT125N + resistores + cap 100 nF — Medidas REAIS)] */
perf_w         = 65.0;       // largura em X_local
perf_l         = 65.2;       // comprimento em Y_local
perf_t         = 1.5;        // espessura fenolite
perf_h_tot     = 12.0;       // altura total (face inf. PCB ate topo capacitor ceramico)
perf_solda_h   = 4.5;        // envelope conservador de soldas + fios sob a placa perfurada
perf_folga     = 0.45;       // folga por lado no berco (alojamento 65,9 x 66,1 mm)

/* [Caixa Basculante ESP32 + Perfurada (caixa_esp32_imp — Coordenadas Locais)] */
box_w          = 75.6;       // largura externa (x = -37,8..+37,8 -> interior 70,4 mm)
box_par        = 2.6;        // espessura das paredes laterais estruturais
box_par_bot    = 2.4;        // espessura da parede inferior (y = 0..2,4 mm)
box_base_t     = 2.4;        // espessura do fundo plano em Z = 0
box_h          = 20.0;       // altura das paredes laterais (protege PCBs/soldas/travas + 40° limpo!)
box_bot_chamf  = 5.5;        // chanfro 45° em XY nos 2 cantos inf. (0% overhang; livra blocos da moldura!)
box_top_cb_dy  = 3.4;        // chanfro traseiro-topo 40° (z = 0..4,0 -> atan(3,4/4,0)=40,4° zero overhang!)
box_top_cb_dz  = 4.0;
box_top_cf     = 6.5;        // chanfro frontal-topo 45° (z = 13,5..20,0 -> 0% overhang, livra base_pivo!)

// Mapeamento local das 2 zonas ao longo de Y_local (0..box_l):
//   Zona 1 (ESP32):       y = 2,4..54,6 mm (PCB em y = 3,2..54,2; x = -34,0..+32,0!)
//   Divisoria interna:    y = 54,6..61,8 mm (7,2 mm; chefe M3 central em y = 58,2 mm)
//   Zona 2 (Perfurada):   y = 61,8..127,9 mm (66,1 mm; PCB em y = 62,25..127,45!)
//   Bloco superior pivo:  y = 127,9..136,4 mm (8,5 mm; chefe M3 em 131,7; pivo em 132,0!)
x_esp_conn     = 32.0;       // borda L=0 (conectores) em +32,0; antena L=66 em -34,0 (livra 100% chanfro 5,5!)
y_esp_dc       = 54.2;       // borda W=0 (DC Jack) em 54,2; W=51 (USB-C) em 3,2 (+0,8 mm da parede inf.!)
esp_z0         = 9.4;        // topo das 4 torres (7,0 mm livres p/ soldas; 2,7 mm fundo sob inserto 6,7 mm!)
esp_torre_d0   = 9.6;        // base da torre (z = 2,4..5,8 mm)
esp_torre_d1   = 7.2;        // pescoco superior (z = 7,0..9,4 mm -> 100% livre das soldas e terminal DC Jack!)
esp_torre_z1   = 5.8;        // inicio da transicao 45° (abaixo da zona de soldas z >= 7,2 mm!)
esp_torre_z2   = 7.0;        // fim da transicao 45° (dr=1,2, dz=1,2 -> 45° exato; pescoco Ø 7,2 em 7,0..9,4!)

y_div0         = 54.6;
y_div1         = 61.8;
y_boss_div     = (y_div0 + y_div1) / 2;   // 58,2 mm (3,6 mm ate borda alojamento perfurada!)

perf_cav_w     = perf_w + 2 * perf_folga; // 65,9 mm (x = -32,95..+32,95)
perf_cav_l     = perf_l + 2 * perf_folga; // 66,1 mm (y = 61,8..127,9)
y_perf0        = y_div1;                  // 61,8 mm
y_perf1        = y_perf0 + perf_cav_l;    // 127,9 mm
perf_z0        = 9.0;                     // face inf. placa perfurada (6,6 mm livres acima de z = 2,4!)
perf_apoio_x   = 2.75;                    // degrau horizontal sob a margem lisa de 3 mm (x = +-30,2..+-32,95)
perf_apoio_y   = 2.5;                     // apoio frontal/traseiro sob a margem lisa de 3 mm
chefe_perf_z   = perf_z0 + perf_t + 0.1;  // 10,6 mm (+0,1 mm acima da face sup. da perfurada em 10,5!)

box_l          = 136.4;                   // comprimento externo total da caixa (bloco topo 8,5 mm!)
y_boss_top     = y_perf1 + 3.8;           // 131,7 mm (1,8 mm parede ao alojamento, 2,7 mm ao topo!)
y_pivo_loc     = 132.0;                   // eixo Y_local dos 2 insertos M3 horizontais do pivo
z_pivo_loc     = 11.5;                    // eixo Z_local dos 2 insertos M3 horizontais do pivo
pivo_blk_x     = 26.8;                    // blocos macicos laterais do pivo (|x| = 26,8..37,8 -> prof. 11 mm!)

// Presilhas removiveis da placa perfurada (trava_perf_imp — par de 2 pecas identicas!)
trava_w        = 26.0;                    // largura em X
trava_back     = 3.5;                     // extensao atras do furo M3 (afasta da borda ESP32!)
trava_front    = 6.3;                     // extensao sobre a margem lisa da perfurada (sobrepoe 2,5-2,7 mm!)
trava_l        = trava_back + trava_front;// 9,8 mm total em Y
trava_t        = 3.2;                     // espessura em Z

// Passadores externos DEC-040 na lateral -X (y = 32,0 e 95,0; parede lateral -X 100% integra!)
cana_ys        = [32.0, 95.0];            // posicoes Y_local dos 2 passadores DEC-040
cana_proj      = 6.4;                     // projecao externa em -X (x_min = -44,2 mm -> Y_cesto = +44,2 < 45!)
cana_len       = 10.4;                    // largura em Y_local (5,2 tunel + 2 x 2,6 mm bochechas >= 2,4 mm!)
abr_w          = 5.2;                     // largura tunel abracadeira DEC-040 (em Y_local)
abr_t          = 2.6;                     // espessura tunel abracadeira DEC-040 (em X_local: x = -40,9..-38,3)
cana_tunel_x1  = -38.3;                   // face interna do tunel (0,5 + 2,6 = 3,1 mm parede ate cavidade ESP32!)
cana_cradle_d  = 0.8;                     // rebaixo guia meia-cana na face -44,2 (deixa 2,5 mm parede liquida >= 2,4!)
cana_h_tot     = 16.0;                    // altura dos passadores em Z_local (0..16,0 mm; 0% overhang!)

/* [Suporte em U sob o MDF 6,3 mm (base_pivo_imp) + Kit Pivo (kit_pivo_imp)] */
x_pivo         = -46.0;                   // eixo X_cesto do pivo (garante 0..40° 100% livre da porta/motor!)
h_pivo         = 213.5;                   // eixo H_cesto do pivo (11,5 mm abaixo do MDF 225,0; 6,9 mm abaixo placa!)

arr_d          = 13.0;                    // diametro externo das 2 arruelas PETG de friccao
arr_t          = 2.0;                     // espessura de cada arruela PETG
arr_folga      = 0.10;                    // folga de montagem entre abas e arruelas
bp_vao_y       = box_w + 2 * arr_t + 2 * arr_folga; // 79,8 mm (y_cesto = -39,9..+39,9)
bp_arm_t       = 4.6;                     // espessura de cada aba vertical (largura total 89,0 mm!)
bp_w_tot       = bp_vao_y + 2 * bp_arm_t; // 89,0 mm (y_cesto = -44,5..+44,5)
bp_plate_t     = 4.6;                     // espessura da placa sob MDF (h = 220,4..225,0 -> +0,4 mm livre acima arruelas Ø 13!)
bp_x_min       = -76.0;                   // borda traseira (+19,0 mm livre de suporte_parede em -95!)
bp_x_max_mid   = -41.0;                   // borda frontal central (+5,0 mm livre de suporte_motor em -36!)
bp_x_max_arm   = x_pivo + 7.5;            // -38,5 mm somente nas 2 abas laterais |y|>=39,9 (r=55,4 >> 36!)
bp_arm_r       = 7.5;                     // raio da ponta arredondada da aba em torno do pivo (h_min = 206,0)
bp_win_x0      = -72.5;                   // janela central de alivio p/ 608ZZ (-60,0) e porcas (-60, +-18)
bp_win_x1      = -47.5;                   // 25,0 mm em X
bp_win_y       = 24.0;                    // 48,0 mm em Y (-24..+24)
bp_fix_xs      = [-68.5, -51.5];          // 4 furos M3 no MDF: -60 +- 8,5 mm
bp_fix_y       = 32.0;                    // +-32,0 mm (+8 mm da janela, +7,9 mm da aba!)
bp_cbore_d     = 7.5;                     // rebaixo cilindrico plano inferior p/ porca/arruela/cabeca M3
bp_cbore_h     = 2.0;                     // prof. rebaixo em h = 220,4..222,4 (deixa 2,6 mm macicos planos no MDF!)

// Manipulo recartilhado M3 p/ parafuso macho DIN 912 M3 x 16 (kit_pivo_imp)
man_d          = 16.0;                    // diametro externo maximo (8 lobulos)
man_h          = 9.0;                     // altura total (base plana 5,8 mm + alojamento topo 3,2 mm)
man_lobes      = 8;
man_din_d      = 5.55;                    // alojamento press-fit 12 lados p/ cabeca DIN 912 Ø 5,5 mm
man_din_h      = 3.2;                     // prof. aberta no topo Z = 5,8..9,0 mm (+ 6 micro-nervuras de trava!)
man_rib_n      = 6;                       // 6 micro-nervuras internas 0,22 mm p/ travamento anti-giro no DIN 912

// Derivados uteis p/ conferencia no console
box_in_w       = box_w - 2 * box_par;     // 70,4 mm
h_fundo_0      = h_pivo - y_pivo_loc;     // 81,5 mm (+12,0 mm acima da fonte em 69,5 mm!)

function esp_x(L) = x_esp_conn - L;
function esp_y(W) = y_esp_dc - W;

echo(str("18_caixa_esp32 v1.1 | Caixa ", box_w, " x ", box_l, " x ", box_h,
         " mm (c/ passadores DEC-040: ", box_w + cana_proj, " mm) | Pivo (", x_pivo, ", h=", h_pivo,
         ") | h_fundo(0°)=", h_fundo_0, " mm (+", h_fundo_0 - h_fonte_top,
         " mm livre acima fonte) | Abertura limpa 0°..", ang_aberto, "°"));

// =====================================================================
// 1. UTILITARIOS GEOMETRICOS (ZERO-SUPORTE 40°-45° + RETANGULO ARREDONDADO)
// =====================================================================
module rect_arred_2d(w, h, r = 3.0) {
    offset(r = r, $fn = 24) offset(r = -r, $fn = 24)
        square([w, h], center = true);
}

module fenda_obl_2d(w, h) {
    r = min(w, h) / 2;
    if (w >= h) {
        hull() for (sx = [-1, 1]) translate([sx * (w/2 - r), 0]) circle(r = r, $fn = 20);
    } else {
        hull() for (sy = [-1, 1]) translate([0, sy * (h/2 - r)]) circle(r = r, $fn = 20);
    }
}

// Furo horizontal com teto triangular em gota (40° da vertical) -> 0,0% overhang!
// Eixo ao longo de +Z do sistema local do modulo; ponta em gota aponta p/ +Y do plano 2D!
module cilindro_gota_2d(d, ang = 40) {
    r = d / 2;
    // Tangente a `ang` da vertical (eixo +Y): ponto de tangencia em (r*cos(ang), r*sin(ang)),
    // apice em (0, r / sin(ang))!
    hull() {
        circle(r = r, $fn = 32);
        polygon([
            [-r * cos(ang), r * sin(ang)],
            [ 0,            r / sin(ang)],
            [ r * cos(ang), r * sin(ang)]
        ]);
    }
}

// Furo horizontal de inserto termico com teto plano compacto (+0,25 mm acima do raio ->
// ponte estreita < 1,5 mm, 0% suporte na A1 e maximo material fundivel no topo do inserto!)
module cilindro_inserto_horiz_2d(d, top_ext = 0.25) {
    r = d / 2;
    ang = 40;
    y_top = r + top_ext;
    // Intersecao da tangente 40° com y = y_top
    x_top = max(0.05, (r / sin(ang) - y_top) * tan(ang));
    hull() {
        circle(r = r, $fn = 32);
        polygon([
            [-r * cos(ang), r * sin(ang)],
            [-x_top,        y_top],
            [ x_top,        y_top],
            [ r * cos(ang), r * sin(ang)]
        ]);
    }
}

// =====================================================================
// 2. CAIXA BASCULANTE ESP32 + PLACA PERFURADA (caixa_esp32_imp)
//    Sistema local: Z = 0 = fundo externo plano na PEI; +Z = sobe paredes/componentes;
//    Y = 0..box_l (ESP32 embaixo, perfurada e pivo em cima);
//    +X = janela lateral aberta conectores ESP32; -X = antena + 2x calhas DEC-040.
// =====================================================================
module caixa_esp32_perfil_xy() {
    // Contorno externo em XY com chanfro 45° nos 2 cantos inferiores (y = 0, x = +-box_w/2)
    // -> 100% vertical em Z_print (0% overhang) e passa livre nos blocos inf. da moldura!
    hw = box_w / 2;
    c  = box_bot_chamf;
    polygon([
        [-hw + c, 0],
        [ hw - c, 0],
        [ hw,     c],
        [ hw,     box_l],
        [-hw,     box_l],
        [-hw,     c]
    ]);
}

module caixa_esp32_envelope_yz() {
    // Envoltorio em YZ (x extrudado) com chanfro traseiro-topo 40° (z=0..4) e frontal-topo 45° (z=13,5..20)
    // -> 0,0% overhang na impressao em Z = 0 e livra 100% a placa de base_pivo em 0°..40°!
    polygon([
        [0,                    0],
        [box_l - box_top_cb_dy, 0],
        [box_l,                box_top_cb_dz],
        [box_l,                box_h - box_top_cf],
        [box_l - box_top_cf,   box_h],
        [0,                    box_h]
    ]);
}

module caixa_esp32() {
    hw       = box_w / 2;                // 37,8 mm
    hw_in    = hw - box_par;             // 35,2 mm
    perf_xin = perf_cav_w / 2;           // 32,95 mm
    perf_xst = perf_xin - perf_apoio_x;  // 30,20 mm

    // Passadores externos DEC-040 na lateral -X: bloco x = -44,2..-37,8 mm (parede -X 100% integra!)
    // Tunel vertical passante x = -40,9..-38,3 (2,6 mm) x y = yc+-2,6 (5,2 mm), Z = 0..16,0 mm (0% overhang!)
    x_cana_min = -hw - cana_proj;        // -44,2 mm
    x_tun_0    = cana_tunel_x1 - abr_t;  // -40,9 mm (ponte externa 3,3 mm bruta -> 2,5 mm liquida apos rebaixo 0,8!)

    difference() {
        union() {
            // 2.1 Corpo principal da caixa (recortado pelo envoltorio chanfrado em YZ)
            intersection() {
                // Perfil XY extrudado + subtracao das cavidades internas principais
                difference() {
                    linear_extrude(height = box_h)
                        caixa_esp32_perfil_xy();

                    // Cavidade Zona 1 (ESP32): x = -35,2..+35,2, y = 2,4..54,6, z >= 2,4
                    // (paredes laterais 2,6 mm; chanfro inf. 5,5 mm com parede perp. 2,4 mm >= 2,4 mm!)
                    translate([0, 0, box_base_t])
                        linear_extrude(height = box_h + 1)
                            intersection() {
                                offset(delta = -box_par_bot) caixa_esp32_perfil_xy();
                                translate([-hw_in, box_par_bot])
                                    square([2 * hw_in, y_div0 - box_par_bot]);
                            }

                    // Cavidade Zona 2 (Placa Perfurada): x = -32,95..+32,95, y = 61,8..127,9, z >= perf_z0
                    translate([-perf_xin, y_perf0, perf_z0])
                        cube([perf_cav_w, perf_cav_l, box_h + 1]);

                    // Poco inferior de soldas/fios sob a placa perfurada (z = 2,4..perf_z0)
                    // Mantem degrau solido 2,75 mm nas laterais e 2,5 mm na frente/topo -> 0% overhang!
                    translate([-perf_xst, y_perf0 + perf_apoio_y, box_base_t])
                        cube([2 * perf_xst, perf_cav_l - 2 * perf_apoio_y, perf_z0 - box_base_t + 0.2]);

                    // Rebaixo central na divisoria e no bloco de topo p/ altura exata dos chefes M3 (z = 10,6)
                    // Divisoria inteira baixa em z = chefe_perf_z (10,6 mm) p/ passar fios e travas livres!
                    translate([-hw_in, y_div0 - 0.1, chefe_perf_z])
                        cube([2 * hw_in, y_div1 - y_div0 + 0.2, box_h + 1]);

                    // 2 canais amplos de passagem de fios entre ESP32 e placa perfurada (x = +-17 mm, larg. 14 mm)
                    // Abertos ate o topo (+Z) -> 0,0% overhang!
                    for (sx = [-1, 1])
                        translate([sx * 17.5 - 7.0, y_div0 - 0.5, box_base_t])
                            cube([14.0, (y_div1 - y_div0) + perf_apoio_y + 1.0, box_h + 1]);

                    // Rebaixo central do bloco de topo (|x| <= 18 mm) ate z = chefe_perf_z (10,6 mm)
                    // Acomoda a trava superior (26 x 9,8 x 3,2 mm) com acesso livre a chave Philips!
                    translate([-18.0, y_perf1 - 0.1, chefe_perf_z])
                        cube([36.0, box_l - y_perf1 + 1.0, box_h + 1]);

                    // Alivio intermediario entre trava superior (|x|=18) e blocos de pivo (|x|=26,8)
                    // (mantem blocos de pivo 100% macicos em |x| = 26,8..37,8 -> 11 mm de profundidade!)
                    for (sx = [-1, 1])
                        translate([sx > 0 ? 18.0 : -pivo_blk_x, y_perf1 - 0.1, chefe_perf_z])
                            cube([pivo_blk_x - 18.0, box_l - y_perf1 + 1.0, box_h + 1]);

                    // Janela lateral limpa na parede +X (conectores USB-C, Micro-USB e DC Jack P4)
                    // y = 5,5..54,4 mm (larg. 48,9 mm, +6,2 mm antes do USB-C; chanfro 5,5 mm sobe integro!)
                    translate([hw_in - 0.5, 5.5, 9.0])
                        cube([box_par + 2.5, 48.9, box_h + 1.0]);
                }

                // Envoltorio YZ chanfrado no topo (aplica chanfro 40° traseiro e 45° frontal de uma vez)
                translate([-hw - 1, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = box_w + 2)
                            caixa_esp32_envelope_yz();
            }

            // 2.2 4 Torres de fixacao do ESP32 (trapezio assimetrico real F1..F4, zero colisao c/ soldas!)
            //     Base Ø 9,6 (z = 2,4..5,8) -> cone 45° (5,8..7,0) -> pescoco Ø 7,2 (7,0..9,4)
            intersection() {
                linear_extrude(height = box_h) caixa_esp32_perfil_xy();
                for (f = esp_furos_lw) {
                    fx = esp_x(f[0]);
                    fy = esp_y(f[1]);
                    translate([fx, fy, box_base_t - 0.1]) {
                        cylinder(d = esp_torre_d0, h = (esp_torre_z1 - box_base_t) + 0.1, $fn = 36);
                        translate([0, 0, esp_torre_z1 - box_base_t - 0.01])
                            cylinder(d1 = esp_torre_d0, d2 = esp_torre_d1,
                                     h = (esp_torre_z2 - esp_torre_z1) + 0.02, $fn = 36);
                        translate([0, 0, esp_torre_z2 - box_base_t])
                            cylinder(d = esp_torre_d1, h = (esp_z0 - esp_torre_z2), $fn = 36);
                    }
                }
            }

            // 2.3 2x Passadores externos DEC-040 apoiados em Z = 0 na lateral -X (y = 32,0 e 95,0 mm)
            //     Encostam externamente na parede -X (x = -44,2..-37,8) SEM invadir a parede >= 2,6 mm!
            for (yc = cana_ys) {
                translate([x_cana_min, yc - cana_len/2, 0])
                    cube([cana_proj + 0.5, cana_len, cana_h_tot]);
            }
        }

        // 2.4 4 Furos de inserto termico M3 nas torres ESP32 (Ø 4,0 x 6,7 mm + chanfro entrada 0,4 mm)
        //     Fundo do furo em z = 9,4 - 6,7 = 2,7 mm -> 2,7 mm de fundo macico (nao vara Z = 0!)
        for (f = esp_furos_lw) {
            fx = esp_x(f[0]);
            fy = esp_y(f[1]);
            translate([fx, fy, esp_z0 - ins_p])
                cylinder(d = ins_d, h = ins_p + 0.2, $fn = 28);
            translate([fx, fy, esp_z0 - 0.4])
                cylinder(d1 = ins_d, d2 = ins_d + 0.8, h = 0.45, $fn = 28);
        }

        // 2.5 2 Furos de inserto termico M3 p/ retencao da placa perfurada (divisoria e bloco topo)
        //     Topo dos chefes em z = 10,6 mm -> fundo do furo em z = 3,9 mm (3,9 mm macicos!)
        for (yb = [y_boss_div, y_boss_top]) {
            translate([0, yb, chefe_perf_z - ins_p])
                cylinder(d = ins_d, h = ins_p + 0.2, $fn = 28);
            translate([0, yb, chefe_perf_z - 0.4])
                cylinder(d1 = ins_d, d2 = ins_d + 0.8, h = 0.45, $fn = 28);
        }

        // 2.6 2 Furos horizontais de inserto M3 do pivo (x = +-37,8, prof. 6,7 mm, teto plano compacto
        //     +0,25 mm -> maximo material fundivel no topo!) + alivio Ø 3,4 mm ate prof. 10,0 mm
        //     para aceitar DIN 912 M3 x 16 direto no lado esquerdo sem bater no fundo!
        for (sx = [-1, 1]) {
            x_in0 = sx > 0 ? (hw - ins_p) : (-hw - 0.5);
            translate([x_in0, y_pivo_loc, z_pivo_loc])
                rotate([90, 0, 90])
                    linear_extrude(height = ins_p + 0.5)
                        cilindro_inserto_horiz_2d(ins_d, top_ext = 0.25);
            // Alivio interno Ø 3,4 mm (prof. 6,7..10,0 mm -> 100% dentro do bloco macico 11 mm!)
            x_al0 = sx > 0 ? (hw - 10.0) : (-hw + ins_p - 0.2);
            translate([x_al0, y_pivo_loc, z_pivo_loc])
                rotate([90, 0, 90])
                    linear_extrude(height = (10.0 - ins_p) + 0.3)
                        cilindro_inserto_horiz_2d(m3_pass, top_ext = 0.20);
            // Chanfro suave de entrada 0,4 mm na face externa
            translate([sx > 0 ? hw - 0.4 : -hw - 0.05, y_pivo_loc, z_pivo_loc])
                rotate([0, 90, 0])
                    cylinder(d1 = sx > 0 ? ins_d : ins_d + 0.8,
                             d2 = sx > 0 ? ins_d + 0.8 : ins_d, h = 0.45, $fn = 28);
        }

        // 2.7 Cortes dos 2 passadores externos DEC-040 (ZERO invasao na parede -X da caixa!):
        //     - Tunel vertical passante 5,2 (Y) x 2,6 (X) mm de Z = -1..17 (0,0% overhang!)
        //     - Rebaixo guia externo 0,8 mm na face x = -44,2 com rampa 38,7° (0,0% overhang;
        //       deixa 2,50 mm >= 2,4 mm de parede externa liquida de tracao!)
        for (yc = cana_ys) {
            // Tunel vertical passante p/ abracadeira de nylon (acessivel com as placas montadas!)
            translate([x_tun_0, yc - abr_w/2, -1.0])
                cube([abr_t, abr_w, cana_h_tot + 2.0]);

            // Rebaixo guia externo suave (prof. 0,8 mm em z = 5..11; rampas 0,8 x 1,0 = 38,7° em z = 4..5 e 11..12!)
            translate([0, yc + cana_len/2 + 0.5, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = cana_len + 1.0)
                        polygon([
                            [x_cana_min - 0.5,             4.0],
                            [x_cana_min,                   4.0],
                            [x_cana_min + cana_cradle_d,   5.0],
                            [x_cana_min + cana_cradle_d,  11.0],
                            [x_cana_min,                  12.0],
                            [x_cana_min - 0.5,            12.0]
                        ]);
        }

        // 2.8 Fendas de ventilacao no fundo Z = 0..2,4 mm (sob ESP32 e sob placa perfurada)
        //     Mantem margem ampla ao redor das 4 torres ESP32!
        for (yv = [16.0, 26.0, 36.0]) {
            translate([0, yv, -0.5])
                linear_extrude(height = box_base_t + 1.0)
                    fenda_obl_2d(24.0, 4.2);
        }
        for (yv = [74.0, 84.5, 95.0, 105.5, 116.0]) {
            translate([0, yv, -0.5])
                linear_extrude(height = box_base_t + 1.0)
                    fenda_obl_2d(44.0, 4.5);
        }
    }
}

// =====================================================================
// 3. SUPORTE EM U SOB O TABULEIRO MDF 6,3 mm (base_pivo_imp)
//    Coordenadas globais do cesto: placa em h = 220,4..225,0 mm, abas em |y| = 39,9..44,5 mm.
//    Na impressao (base_pivo_imp): face MDF (h = 225,0) apoia plana em Z = 0 (-h -> +Z_print)!
// =====================================================================
module base_pivo() {
    h_top   = h_mdf_inf;                     // 225,0 mm (Z_print = 0!)
    h_bot_p = h_top - bp_plate_t;            // 220,4 mm (Z_print = 4,6 mm)
    y_arm0  = bp_vao_y / 2;                  // 39,9 mm
    y_arm1  = bp_w_tot / 2;                  // 44,5 mm
    gus_len = 11.5;                          // mao-francesa 45° (dx = 11,5, dh = 11,5 -> 0% overhang!)

    difference() {
        union() {
            // 3.1 Placa principal sob o MDF 6,3 mm (h = 220,4..225,0 mm)
            //     Recuada em x = -41,0 no miolo (livra suporte_motor r=36 em +5 mm) e
            //     estendida ate x = -38,5 nas 2 faixas das abas (|y| >= 38,5 -> r >= 54 mm >> 36!)
            translate([0, 0, h_bot_p])
                linear_extrude(height = bp_plate_t)
                    union() {
                        translate([(bp_x_min + bp_x_max_mid)/2, 0])
                            rect_arred_2d(bp_x_max_mid - bp_x_min, bp_w_tot, r = 3.0);
                        for (sy = [-1, 1])
                            translate([(bp_x_min + bp_x_max_arm)/2, sy * (y_arm0 + bp_arm_t/2 - 1.0)])
                                rect_arred_2d(bp_x_max_arm - bp_x_min, bp_arm_t + 2.0, r = 2.0);
                    }

            // 3.2 2 Abas verticais do pivo (|y| = 39,9..44,5) descendo ate h = 206,0 mm + mao-francesa 45°
            for (sy = [-1, 1]) {
                y0 = sy > 0 ? y_arm0 : -y_arm1;
                // Aba principal com ponta arredondada em torno de (x_pivo, h_pivo)
                hull() {
                    translate([x_pivo - bp_arm_r, y0, h_bot_p])
                        cube([2 * bp_arm_r, bp_arm_t, bp_plate_t]);
                    translate([x_pivo, y0, h_pivo])
                        rotate([-90, 0, 0])
                            cylinder(r = bp_arm_r, h = bp_arm_t, $fn = 40);
                }
                // Mao-francesa 45° p/ tras (-X): na impressao (h_top em Z=0), estreita subindo -> 0% overhang!
                hull() {
                    translate([x_pivo - bp_arm_r - gus_len, y0, h_bot_p])
                        cube([gus_len + 1.0, bp_arm_t, bp_plate_t]);
                    translate([x_pivo - bp_arm_r, y0, h_pivo])
                        cube([2.0, bp_arm_t, h_top - h_pivo]);
                }
            }
        }

        // 3.3 Janela central de alivio 48,0 x 25,0 mm (livra 100% furo Ø 24 mm 608ZZ + 2x porcas M3 +-18!)
        translate([(bp_win_x0 + bp_win_x1)/2, 0, h_bot_p - 1.0])
            linear_extrude(height = bp_plate_t + 2.0)
                rect_arred_2d(bp_win_x1 - bp_win_x0, 2 * bp_win_y, r = 3.0);

        // 3.4 4 Furos de fixacao no MDF 6,3 mm (-60 +- 8,5, +-32,0): Ø 3,5 + rebaixo cilindrico
        //     de fundo 100% plano Ø 7,5 x 2,0 mm (h = 220,4..222,4 -> abre p/ +Z_print na impressao,
        //     0,0% overhang e 2,6 mm macicos de assento plano junto ao MDF!)
        for (fx = bp_fix_xs, sy = [-1, 1]) {
            translate([fx, sy * bp_fix_y, h_bot_p - 0.1]) {
                cylinder(d = bp_cbore_d, h = bp_cbore_h + 0.1, $fn = 32);
                cylinder(d = m3_pivo_d, h = bp_plate_t + 2.0, $fn = 24);
            }
        }

        // 3.5 Furos horizontais do pivo nas 2 abas (Ø 3,5 mm c/ teto gota 40° apontando em -h = +Z_print!)
        //     rotate([-90,0,0]) mapeia +Z_extrude -> +Y_cesto (-y_arm1..+y_arm1) e +Y_2d -> -h_cesto (= +Z_print)!
        translate([x_pivo, -y_arm1 - 1.0, h_pivo])
            rotate([-90, 0, 0])
                linear_extrude(height = 2 * y_arm1 + 2.0)
                    cilindro_gota_2d(m3_pivo_d, ang = 40);
    }
}

// =====================================================================
// 4. PRESILHAS REMOVIVEIS DA PLACA PERFURADA (trava_perf_imp — 2x identicas)
//    Furo M3 na origem (0, 0); extensao traseira -Y = 3,5 mm; aba de aperto +Y = 6,3 mm.
//    Base plana em Z = 0 -> 0,0% overhang!
// =====================================================================
module trava_perf() {
    y_cen = (trava_front - trava_back) / 2;
    difference() {
        linear_extrude(height = trava_t)
            translate([0, y_cen])
                rect_arred_2d(trava_w, trava_l, r = 2.0);
        // Furo central M3 passante Ø 3,4 mm + chanfro suave 0,3 mm no topo
        translate([0, 0, -0.5])
            cylinder(d = m3_pass, h = trava_t + 1.0, $fn = 24);
        translate([0, 0, trava_t - 0.3])
            cylinder(d1 = m3_pass, d2 = m3_pass + 0.6, h = 0.35, $fn = 24);
    }
}

// =====================================================================
// 5. KIT PIVO: 2x ARRUELAS PETG DE FRICCAO + 1x MANIPULO RECARTILHADO M3 (DIN 912 M3 x 16)
//    Todas com base plana em Z = 0; alojamento DIN 912 aberto no topo (+Z_print) -> 0,0% overhang!
// =====================================================================
module arruela_pivo() {
    difference() {
        cylinder(d = arr_d, h = arr_t, $fn = 40);
        translate([0, 0, -0.5])
            cylinder(d = m3_pivo_d, h = arr_t + 1.0, $fn = 24);
    }
}

module manipulo_m3() {
    // Base plana macica de 5,8 mm (Z = 0..5,8) apoiada contra a aba de base_pivo;
    // Alojamento press-fit p/ cabeca DIN 912 M3 x 16 (Ø 5,5 x 3,0 mm) aberto no topo (Z = 5,8..9,0 mm,
    // voltado p/ fora em -Y_cesto na montagem!) com 6 micro-nervuras anti-giro e acesso Allen 2,5 mm!
    r_core     = man_d / 2 - 1.5;    // 6,5 mm
    r_lobe     = 2.3;                // centro em 5,7 -> r_max = 8,0 mm (Ø 16,0 mm!)
    r_lobe_pos = man_d / 2 - r_lobe; // 5,7 mm
    z_din0     = man_h - man_din_h;  // 5,8 mm (fundo plano 100% solido!)

    union() {
        difference() {
            intersection() {
                // Corpo lobulado (8 lobulos ergonomicos p/ aperto manual)
                linear_extrude(height = man_h) {
                    union() {
                        circle(r = r_core, $fn = 48);
                        for (i = [0 : man_lobes - 1])
                            rotate(i * 360 / man_lobes)
                                translate([r_lobe_pos, 0])
                                    circle(r = r_lobe, $fn = 24);
                    }
                }
                // Chanfro superior externo 0,8 mm x 45° p/ conforto (zero overhang!)
                union() {
                    cylinder(d = man_d + 2, h = man_h - 0.8, $fn = 64);
                    translate([0, 0, man_h - 0.81])
                        cylinder(d1 = man_d + 0.2, d2 = man_d - 1.4, h = 0.82, $fn = 64);
                }
            }
            // Alojamento poligonal 12 lados Ø 5,55 mm aberto no topo (Z = 5,8..9,0 -> 0,0% overhang!)
            translate([0, 0, z_din0])
                cylinder(d = man_din_d, h = man_din_h + 0.5, $fn = 12);
            // Chanfro de entrada 0,4 mm no topo do alojamento p/ guiar a prensagem da cabeca DIN 912
            translate([0, 0, man_h - 0.4])
                cylinder(d1 = man_din_d, d2 = man_din_d + 0.8, h = 0.45, $fn = 24);
            // Furo passante M3 Ø 3,4 mm atravessando a base macica de 5,8 mm
            translate([0, 0, -0.5])
                cylinder(d = m3_pass, h = man_h + 1.0, $fn = 24);
        }

        // 6 micro-nervuras verticais internas (0,22 mm de interferencia p/ travar cabeca recartilhada DIN 912!)
        // Recuadas 0,4 mm abaixo do topo (abaixo do chanfro de entrada) -> 0,0% overhang!
        for (i = [0 : man_rib_n - 1])
            rotate([0, 0, i * 360 / man_rib_n])
                translate([man_din_d/2 - 0.22, -0.28, z_din0 - 0.05])
                    cube([0.42, 0.56, man_din_h - 0.45]);
    }
}

// =====================================================================
// 6. MODELOS FANTASMA REAIS DAS PLACAS (PARA VISUALIZACAO E CGAL!)
// =====================================================================
module esp32_placa_real(com_soldas = true) {
    // Coordenadas locais da caixa: face inf. PCB em z = esp_z0 + cgal_eps
    z_pcb = esp_z0 + cgal_eps;
    // PCB com recorte real da antena no canto USB-C (W = 40..51, L = 55..66) e 4 furos Ø 3,0
    color("ForestGreen")
    translate([0, 0, z_pcb])
        linear_extrude(height = esp_pcb_t)
            difference() {
                polygon([
                    [esp_x(0),                      esp_y(0)],
                    [esp_x(0),                      esp_y(esp_w)],
                    [esp_x(esp_l - esp_ant_step_l), esp_y(esp_w)],
                    [esp_x(esp_l - esp_ant_step_l), esp_y(esp_w - esp_ant_step_w)],
                    [esp_x(esp_l),                  esp_y(esp_w - esp_ant_step_w)],
                    [esp_x(esp_l),                  esp_y(6.5)],
                    [esp_x(esp_l - 3.5),            esp_y(0)]
                ]);
                for (f = esp_furos_lw)
                    translate([esp_x(f[0]), esp_y(f[1])])
                        circle(d = 3.0, $fn = 24);
            }

    // Conectores na borda L = 0 (voltados p/ janela lateral +X!)
    // DC Jack P4 (W = 1,7..10,7, eixo W = 8,3; projeta ~2,0 mm alem de L = 0)
    color("DimGray")
        translate([esp_x(12.0), esp_y(12.8), z_pcb + esp_pcb_t])
            cube([14.0, 9.0, 11.0]);
    // Micro-USB (W = 14,5..22,0)
    color("Silver")
        translate([esp_x(6.0), esp_y(22.0), z_pcb + esp_pcb_t])
            cube([7.0, 7.5, 3.2]);
    // USB-C (W = 33,5..42,5; comeca a 8,5 mm de W = 51)
    color("Silver")
        translate([esp_x(7.5), esp_y(42.5), z_pcb + esp_pcb_t])
            cube([9.0, 9.0, 3.4]);

    // Modulo ESP32 DevKit V1 encaixado sobre a placa de expansao (topo em z_pcb + 19,2 mm!)
    color("DarkSlateGray")
        translate([esp_x(62.0), esp_y(39.5), z_pcb + esp_pcb_t + 8.5])
            cube([51.5, 28.0, 1.6]);
    // Blindagem metalica Wi-Fi (topo exato em z_pcb + esp_h_tot = 28,6 mm!)
    color("LightGray")
        translate([esp_x(56.0), esp_y(34.5), z_pcb + esp_pcb_t + 10.1])
            cube([18.0, 16.0, esp_h_tot - esp_pcb_t - 10.1]);

    // Envelope conservador de pontas de solda sob o PCB (z = z_pcb - 2,2 .. z_pcb)
    // Afastado >= 4,0 mm dos centros F1..F4 (conferido nas fotos reais!)
    if (com_soldas) {
        color("Gold", 0.55)
        translate([0, 0, z_pcb - esp_solda_h])
            linear_extrude(height = esp_solda_h - 0.05)
                difference() {
                    offset(delta = -1.8)
                        polygon([
                            [esp_x(0),                      esp_y(0)],
                            [esp_x(0),                      esp_y(esp_w)],
                            [esp_x(esp_l - esp_ant_step_l), esp_y(esp_w)],
                            [esp_x(esp_l - esp_ant_step_l), esp_y(esp_w - esp_ant_step_w)],
                            [esp_x(esp_l),                  esp_y(esp_w - esp_ant_step_w)],
                            [esp_x(esp_l),                  esp_y(6.5)],
                            [esp_x(esp_l - 3.5),            esp_y(0)]
                        ]);
                    for (f = esp_furos_lw)
                        translate([esp_x(f[0]), esp_y(f[1])])
                            circle(r = 3.85, $fn = 24);
                }
    }
}

module placa_perfurada_real(com_soldas = true) {
    // Coordenadas locais da caixa: centrada em X=0, Y=(y_perf0+y_perf1)/2, face inf. em perf_z0 + cgal_eps
    z_p   = perf_z0 + cgal_eps;
    y_cen = (y_perf0 + y_perf1) / 2;

    // Placa fenolite 65,0 x 65,2 x 1,5 mm
    color("Sienna")
        translate([-perf_w/2, y_cen - perf_l/2, z_p])
            cube([perf_w, perf_l, perf_t]);

    // Componentes (SN74AHCT125N DIP-14 + resistores + cap ceramico 100 nF; margem 3 mm lisa nas bordas!)
    color("DimGray")
        translate([-9.5, y_cen - 4.0, z_p + perf_t])
            cube([19.0, 8.0, 7.2]); // DIP-14 + soquete
    color("Gold")
        translate([12.0, y_cen + 10.0, z_p + perf_t])
            cylinder(d = 5.6, h = perf_h_tot - perf_t, $fn = 20); // cap 100 nF (topo em +12,0 mm!)
    color("Tan")
        for (i = [-2 : 2])
            translate([-22.0, y_cen + i * 7.5 - 1.5, z_p + perf_t])
                cube([9.0, 3.0, 3.2]);

    // Envelope conservador de soldas + fios sob a area util (margem 3,5 mm livre dos apoios!)
    if (com_soldas) {
        color("Goldenrod", 0.50)
            translate([-(perf_w/2 - 3.5), y_cen - (perf_l/2 - 3.5), z_p - perf_solda_h])
                cube([perf_w - 7.0, perf_l - 7.0, perf_solda_h - 0.05]);
    }
}

// =====================================================================
// 7. POSICIONAMENTO GLOBAL NO CESTO (EM QUALQUER ANGULO 0°..40°)
//    Transformacao de mao direita:
//      +x_local -> -Y_cesto | +y_local -> +H_cesto | +z_local -> -X_cesto
//    Rotacao de +ang em torno de +Y_cesto passando por (x_pivo, 0, h_pivo):
//      fundo da caixa (y_loc = 0, ESP32) gira para -X_cesto (FORA da porta) e +H_cesto!
// =====================================================================
module pos_caixa_cesto(ang = 0) {
    translate([x_pivo, 0, h_pivo])
        rotate([0, ang, 0])
            rotate([0, 0, -90])
                rotate([90, 0, 0])
                    translate([0, -y_pivo_loc, -z_pivo_loc])
                        children();
}

module conjunto_movel_local(com_placas = true, com_soldas = true) {
    color("SteelBlue") caixa_esp32();
    // 2x presilhas removiveis da placa perfurada (identicas, rotacionadas 180° entre si!)
    color("DarkOrange") {
        translate([0, y_boss_div, chefe_perf_z + cgal_eps])
            trava_perf();
        translate([0, y_boss_top, chefe_perf_z + cgal_eps])
            rotate([0, 0, 180])
                trava_perf();
    }
    if (com_placas) {
        esp32_placa_real(com_soldas = com_soldas);
        placa_perfurada_real(com_soldas = com_soldas);
    }
}

module conjunto_pivo_global() {
    color("DarkOrange") base_pivo();
    // 2x arruelas PETG entre caixa (|y|=37,8) e abas de base_pivo (|y|=39,9)
    color("Gold")
        for (sy = [-1, 1])
            translate([x_pivo, sy * (box_w/2 + arr_folga/2 + (sy > 0 ? arr_t : 0)), h_pivo])
                rotate([90, 0, 0])
                    arruela_pivo();
    // 1x manipulo recartilhado M3 do lado direito (-Y_cesto, fora da aba |y| = 44,5 mm)
    color("Crimson")
        translate([x_pivo, -(bp_w_tot/2 + cgal_eps), h_pivo])
            rotate([90, 0, 0])
                manipulo_m3();
}

// =====================================================================
// 8. CONTEXTO REAL DO CESTO TT-ROBOT (PARA MONTAGENS E TESTES CGAL!)
// =====================================================================
module extrude_x(x0, dx) {
    translate([x0, 0, 0])
        rotate([0, 90, 0])
            rotate([0, 0, 90])
                linear_extrude(height = dx)
                    children();
}

module cesto_cone_solido(dr = 0, h0 = -5, h1 = 235, fn = 144) {
    translate([0, 0, h0])
        cylinder(r1 = r_cesto_int(h0) + dr, r2 = r_cesto_int(h1) + dr, h = h1 - h0, $fn = fn);
}

module janela_superior_moldura_2d() {
    difference() {
        translate([0, (jan_h0 + jan_h1)/2])
            rect_arred_2d(jan_w, jan_h1 - jan_h0, r = 3.0);
        for (sy = [-1, 1], sh = [-1, 1]) {
            yc = sy * (jan_w/2 - boss_canto_w/2 + 1.0);
            hc = sh < 0 ? (jan_h0 + boss_canto_w/2 - 1.0) : (jan_h1 - boss_canto_w/2 + 1.0);
            translate([yc, hc])
                rect_arred_2d(boss_canto_w + 2.0, boss_canto_w + 2.0, r = 3.0);
        }
    }
}

module ref_cesto_e_dentes() {
    difference() {
        union() {
            // Parede conica PP 2,1 mm (h = 0..235)
            difference() {
                cesto_cone_solido(dr = cesto_par, h0 = 0, h1 = 235);
                cesto_cone_solido(dr = 0, h0 = -1, h1 = 236);
            }
            // 4 ressaltos internos ("dentes") em 45/135/225/315° (h = 0..225 mm)
            for (i = [0 : n_dentes - 1])
                rotate([0, 0, ang_dente0 + i * 360 / n_dentes])
                    intersection() {
                        cesto_cone_solido(dr = 0.2, h0 = 0, h1 = h_mdf_inf);
                        translate([r_cesto_int(0) - dente_proj, -dente_t/2, 0])
                            cube([dente_proj + 6.0, dente_t, h_mdf_inf]);
                    }
        }
        // Recorte traseiro real 180° (96 x 128 mm, h = 45,5..173,5 mm, R 4)
        extrude_x(-x_mold_ext - 5.0, 40.0)
            translate([0, (cut_h0 + cut_h1)/2])
                rect_arred_2d(cut_w, cut_h1 - cut_h0, r = cut_r);
    }
}

module ref_mdf_inferior() {
    translate([0, 0, h_mdf_inf])
        linear_extrude(height = mdf_t)
            difference() {
                circle(r = R_disco, $fn = 144);
                circle(d = 28.0, $fn = 48);
                for (i = [0 : 2])
                    rotate(60 + i * 120)
                        translate([r_rol, 0])
                            circle(d = furo_608_d, $fn = 48);
            }
}

module ref_608zz_e_porcas_180() {
    // Envelope real do furo Ø 24 mm (em z = 219,8..225) + 2x porcas/arruelas M3 do mancal em (-60, +-18)
    translate([-r_rol, 0, h_mdf_inf - 5.5])
        cylinder(d = furo_608_d, h = 5.5 + mdf_t, $fn = 48);
    for (sy = [-1, 1])
        translate([-r_rol, sy * manc_y_fix, h_mdf_inf - 4.5])
            cylinder(d = 10.0, h = 4.5, $fn = 24);
}

module ref_suporte_motor_e_motor() {
    // Placa adaptadora Ø 72 (h = 217..225)
    translate([0, 0, h_mdf_inf - mot_placa_t])
        cylinder(r = mot_placa_r, h = mot_placa_t, $fn = 72);
    // Colar excentrico Ø 42,8 (h = 207..217)
    translate([-ecc_mot, 0, h_mdf_inf - mot_placa_t - mot_saia_h])
        cylinder(d = mot_d + 6.4, h = mot_saia_h, $fn = 64);
    // Corpo do motorredutor JGB37-520 (Ø 36,4 x 62,7 mm) + conector encoder
    z_mot = h_mdf_inf - mot_placa_t;
    translate([-ecc_mot, 0, z_mot - mot_l])
        cylinder(d = mot_d, h = mot_l, $fn = 64);
    translate([-ecc_mot - mot_d/2 - 2.0, -6.0, z_mot - mot_l + 3.0])
        cube([3.0, 12.0, 12.0]);
}

module ref_suportes_parede() {
    for (a = ang_sup)
        rotate([0, 0, a])
            intersection() {
                cesto_cone_solido(dr = 0, h0 = sup_h0, h1 = h_mdf_inf);
                translate([sup_r_in, -sup_w/2, sup_h0])
                    cube([25.0, sup_w, h_mdf_inf - sup_h0]);
            }
}

module ref_fonte_e_tampa() {
    // MDF naval 15 mm (h = 15,5..30,5) + envelope completo fonte 12V + berco + tampa_220v (h = 30,5..69,5)
    translate([0, 0, h_mdf_naval_bot])
        cylinder(d = 214.0, h = h_mdf_naval_top - h_mdf_naval_bot, $fn = 120);
    translate([-53.0, -70.0, h_mdf_naval_top])
        cube([106.0, 140.0, h_fonte_top - h_mdf_naval_top]);
}

module ref_moldura_traseira_aberta() {
    // Moldura externa 180° (h = 33,5..185,5) c/ janela superior + 4 blocos de canto M3 (sem tampa!)
    difference() {
        extrude_x(-x_mold_ext, 26.0)
            translate([0, (mold_h0 + mold_h1)/2])
                rect_arred_2d(mold_w, mold_h1 - mold_h0, r = 5.0);
        cesto_cone_solido(dr = cesto_par + 0.08, h0 = mold_h0 - 5, h1 = mold_h1 + 5);
        extrude_x(-x_mold_ext - 1.0, 30.0)
            janela_superior_moldura_2d();
    }
}

module ref_contra_moldura() {
    difference() {
        intersection() {
            cesto_cone_solido(dr = -0.08, h0 = mold_h0 - 2, h1 = mold_h1 + 2);
            extrude_x(-x_mold_ext, x_mold_ext - x_contra_in)
                translate([0, (mold_h0 + mold_h1)/2])
                    rect_arred_2d(mold_w, mold_h1 - mold_h0, r = 5.0);
        }
        extrude_x(-x_mold_ext - 1.0, x_mold_ext - x_contra_in + 3.0)
            translate([0, (cut_h0 + cut_h1)/2])
                rect_arred_2d(cut_w, cut_h1 - cut_h0, r = cut_r);
    }
}

module ref_trava_iec() {
    extrude_x(x_tr_front, x_tr_back - x_tr_front)
        translate([iec_y_cen, iec_h_cen])
            rect_arred_2d(tr_frame_w, tr_frame_h, r = 5.0);
}

// =====================================================================
// 9. PECAS IMPRIMIVEIS (100% BASE PLANA EM Z = 0, ZERO-SUPORTE, <= 240 mm)
// =====================================================================
module caixa_esp32_imp() {
    // Fundo externo ja esta plano em Z = 0! Centra em XY p/ fatiador
    translate([cana_proj / 2, -box_l / 2, 0])
        caixa_esp32();
}

module base_pivo_imp() {
    // Face de contato MDF (h = 225,0) gira p/ Z = 0 (-h -> +Z_print); centra em XY!
    x_mid = (bp_x_min + bp_x_max_arm) / 2;
    translate([-x_mid, 0, h_mdf_inf])
        rotate([180, 0, 0])
            base_pivo();
}

module trava_perf_imp() {
    // Par de 2 presilhas identicas lado a lado planas em Z = 0 (gap 10 mm)
    for (sy = [-1, 1])
        translate([0, sy * (trava_l/2 + 5.0) - (trava_front - trava_back)/2, 0])
            trava_perf();
}

module kit_pivo_imp() {
    // 2x arruela_pivo + 1x manipulo_m3 planos em Z = 0 (gap >= 10 mm)
    translate([-24.0, 0, 0]) arruela_pivo();
    translate([  0.0, 0, 0]) arruela_pivo();
    translate([ 26.0, 0, 0]) manipulo_m3();
}

module bandeja_esp32_imp() {
    // Bandeja unica Bambu Lab A1 (~161 x 137 x 20 mm << 240 mm; gap >= 12,2 mm reais entre todas as 7 pecas!)
    translate([-34.0,   0.0, 0]) caixa_esp32_imp();
    translate([ 38.0, -23.7, 0]) base_pivo_imp();
    translate([ 38.0,  48.0, 0]) trava_perf_imp();
    translate([ 78.0, -48.0, 0]) arruela_pivo();
    translate([ 78.0, -22.0, 0]) arruela_pivo();
    translate([ 78.0,   8.0, 0]) manipulo_m3();
}

// =====================================================================
// 10. VISUALIZACOES DE MONTAGEM, CORTE E EXPLODIDO
// =====================================================================
module cena_montagem(ang = 0) {
    conjunto_pivo_global();
    pos_caixa_cesto(ang = ang)
        conjunto_movel_local(com_placas = true, com_soldas = true);

    color("BurlyWood", 0.55) ref_mdf_inferior();
    color("Silver", 0.85)    ref_608zz_e_porcas_180();
    color("DimGray", 0.85)   ref_suporte_motor_e_motor();
    color("Orange", 0.75)    ref_suportes_parede();
    color("SlateGray", 0.55) ref_fonte_e_tampa();
    color("LightSteelBlue", 0.80) ref_moldura_traseira_aberta();
    color("CadetBlue", 0.65) ref_contra_moldura();
    color("FireBrick", 0.80) ref_trava_iec();
    color("WhiteSmoke", 0.18) ref_cesto_e_dentes();
}

module cena_corte() {
    // Corte vertical em y = 0 revelando o sanduiche completo (recolhida 0° + fantasma 40°)
    difference() {
        union() {
            cena_montagem(ang = 0);
            color("LimeGreen", 0.25)
                pos_caixa_cesto(ang = ang_aberto)
                    caixa_esp32();
        }
        translate([-200, -200, -10])
            cube([400, 200, 280]);
    }
}

module cena_explodido() {
    // Explodido limpo em coordenadas locais (eixo +Z = direcao de montagem das placas/travas)
    color("SteelBlue") caixa_esp32();
    translate([0, 0, 26]) esp32_placa_real(com_soldas = true);
    translate([0, 0, 26]) placa_perfurada_real(com_soldas = true);
    color("DarkOrange") {
        translate([0, y_boss_div, chefe_perf_z + 44]) trava_perf();
        translate([0, y_boss_top, chefe_perf_z + 44]) rotate([0, 0, 180]) trava_perf();
    }
    // Arruelas e manipulo explodidos lateralmente em +-X no eixo do pivo
    color("Gold")
        for (sx = [-1, 1])
            translate([sx * (box_w/2 + 12.0), y_pivo_loc, z_pivo_loc])
                rotate([0, sx > 0 ? 90 : -90, 0])
                    arruela_pivo();
    color("Crimson")
        translate([box_w/2 + 34.0, y_pivo_loc, z_pivo_loc])
            rotate([0, 90, 0])
                manipulo_m3();
    // base_pivo explodida acima do topo (+Y_local)
    color("DarkOrange")
        translate([0, y_pivo_loc + 22.0, z_pivo_loc])
            rotate([-90, 0, 0])
                rotate([0, 0, 90])
                    translate([-x_pivo, 0, -h_pivo])
                        base_pivo();
}

// =====================================================================
// 11. TESTES BOOLEANOS CGAL (TODOS DEVEM RESULTAR EM GEOMETRIA VAZIA!)
// =====================================================================
module t_colisao_interno() {
    // 1) Caixa vs ESP32 (PCB + conectores + blindagem + soldas 2,2 mm!)
    intersection() { caixa_esp32(); esp32_placa_real(com_soldas = true); }
    // 2) Caixa vs Placa Perfurada (PCB + componentes + soldas 4,5 mm!)
    intersection() { caixa_esp32(); placa_perfurada_real(com_soldas = true); }
    // 3) 2x trava_perf vs caixa, ESP32 e placa perfurada
    for (cfg = [[y_boss_div, 0], [y_boss_top, 180]]) {
        intersection() {
            translate([0, cfg[0], chefe_perf_z + cgal_eps]) rotate([0, 0, cfg[1]]) trava_perf();
            union() {
                caixa_esp32();
                esp32_placa_real(com_soldas = true);
                placa_perfurada_real(com_soldas = true);
            }
        }
    }
    // 4) Caixa + placas + travas vs base_pivo em TODOS os angulos [0, 15, 25, 35, 40]
    for (a = [0, 15, 25, 35, ang_aberto]) {
        intersection() {
            pos_caixa_cesto(ang = a) conjunto_movel_local(com_placas = true, com_soldas = true);
            base_pivo();
        }
    }
    // 5) 2x arruela_pivo vs caixa (em 0° e 40°) e base_pivo
    for (sy = [-1, 1]) {
        intersection() {
            translate([x_pivo, sy * (box_w/2 + arr_folga/2 + (sy > 0 ? arr_t : 0)), h_pivo])
                rotate([90, 0, 0]) arruela_pivo();
            union() {
                base_pivo();
                pos_caixa_cesto(ang = 0) caixa_esp32();
                pos_caixa_cesto(ang = ang_aberto) caixa_esp32();
            }
        }
    }
    // 6) Manipulo M3 vs base_pivo e MDF 6,3 mm
    intersection() {
        translate([x_pivo, -(bp_w_tot/2 + cgal_eps), h_pivo]) rotate([90, 0, 0]) manipulo_m3();
        union() { base_pivo(); ref_mdf_inferior(); }
    }
}

module t_colisao_cesto() {
    // A) Conjunto movel (caixa + ESP32 + perfurada + travas) em 0/15/25/35/40° vs TODOS os obstaculos!
    for (a = [0, 15, 25, 35, ang_aberto]) {
        intersection() {
            pos_caixa_cesto(ang = a) conjunto_movel_local(com_placas = true, com_soldas = true);
            union() {
                ref_mdf_inferior();
                ref_suporte_motor_e_motor();
                ref_suportes_parede();
                ref_cesto_e_dentes();
                ref_fonte_e_tampa();
                ref_contra_moldura();
                ref_trava_iec();
                ref_moldura_traseira_aberta();
            }
        }
    }
    // B) base_pivo + manipulo_m3 vs 608ZZ/porcas, motor, suportes parede e cesto+dentes!
    intersection() {
        union() {
            base_pivo();
            translate([x_pivo, -(bp_w_tot/2 + cgal_eps), h_pivo]) rotate([90, 0, 0]) manipulo_m3();
        }
        union() {
            ref_608zz_e_porcas_180();
            ref_suporte_motor_e_motor();
            ref_suportes_parede();
            ref_cesto_e_dentes();
        }
    }
}

module t_alinhamento_furos() {
    // Prova CGAL de concentricidade de TODOS os 12 parafusos M3 (pinos virtuais Ø 2,9 mm = VAZIO!)
    d_pino = 2.9;

    // 1) 4x parafusos M3 do ESP32 (F1..F4) passando pelo PCB e entrando nos 4 insertos da caixa
    for (f = esp_furos_lw) {
        intersection() {
            translate([esp_x(f[0]), esp_y(f[1]), esp_z0 - ins_p + 0.3])
                cylinder(d = d_pino, h = ins_p + esp_pcb_t + 3.0, $fn = 20);
            union() {
                caixa_esp32();
                esp32_placa_real(com_soldas = false);
            }
        }
    }

    // 2) 2x parafusos M3 das presilhas da placa perfurada (passam por trava_perf + entram nos insertos)
    for (cfg = [[y_boss_div, 0], [y_boss_top, 180]]) {
        intersection() {
            translate([0, cfg[0], chefe_perf_z - ins_p + 0.3])
                cylinder(d = d_pino, h = ins_p + trava_t + 2.0, $fn = 20);
            union() {
                caixa_esp32();
                translate([0, cfg[0], chefe_perf_z + cgal_eps]) rotate([0, 0, cfg[1]]) trava_perf();
            }
        }
    }

    // 3) 2x parafusos M3 do eixo do pivo passando por manipulo + base_pivo + arruelas + insertos da caixa
    for (sy = [-1, 1]) {
        y0 = sy > 0 ? (box_w/2 - ins_p + 0.4) : -(bp_w_tot/2 + man_h + 1.0);
        len_p = sy > 0 ? (bp_w_tot/2 - (box_w/2 - ins_p + 0.4) + 2.0)
                       : ((bp_w_tot/2 + man_h + 1.0) - (box_w/2 - ins_p + 0.4));
        intersection() {
            translate([x_pivo, y0, h_pivo])
                rotate([-90, 0, 0])
                    cylinder(d = d_pino, h = len_p, $fn = 20);
            union() {
                conjunto_pivo_global();
                pos_caixa_cesto(ang = 0) caixa_esp32();
                pos_caixa_cesto(ang = ang_aberto) caixa_esp32();
            }
        }
    }

    // 4) 4x parafusos M3 de fixacao de base_pivo no tabuleiro MDF 6,3 mm
    for (fx = bp_fix_xs, sy = [-1, 1]) {
        intersection() {
            translate([fx, sy * bp_fix_y, h_mdf_inf - bp_plate_t - 1.0])
                cylinder(d = d_pino, h = bp_plate_t + 2.0, $fn = 20);
            base_pivo();
        }
    }
}

// =====================================================================
// 12. SELETOR PRINCIPAL
// =====================================================================
if      (peca == "montagem")            cena_montagem(ang = 0);
else if (peca == "montagem_aberta")     cena_montagem(ang = ang_aberto);
else if (peca == "corte")               cena_corte();
else if (peca == "explodido")           cena_explodido();
else if (peca == "caixa_esp32_imp")     caixa_esp32_imp();
else if (peca == "base_pivo_imp")       base_pivo_imp();
else if (peca == "trava_perf_imp")      trava_perf_imp();
else if (peca == "kit_pivo_imp")        kit_pivo_imp();
else if (peca == "bandeja_esp32_imp")   bandeja_esp32_imp();
else if (peca == "t_colisao_interno")   t_colisao_interno();
else if (peca == "t_colisao_cesto")     t_colisao_cesto();
else if (peca == "t_alinhamento_furos") t_alinhamento_furos();
else echo(str("ERRO: seletor desconhecido peca = ", peca));
