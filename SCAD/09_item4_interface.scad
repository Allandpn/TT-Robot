// =====================================================================
// Robo de tenis de mesa - ITEM 4 DEFINITIVO (Interface U em Cunha v3)
// Versao 3.6 — 29/12/2026 (Painel v3.6 definitivo: poco XT60H-M + RJ45 retidos por trava_rj45 M3x20)
//
// Implementa as decisoes fechadas:
//   - DEC-023: encaixe nos trilhos em U por CUNHA 1:20 (sem lingueta,
//              sem alavanca de bike, sem ima), com folga calibrada
//              e rebaixo de fundo (-2,5 mm) para travamento real nas
//              laterais + rampa frontal Z apertando no fim do curso.
//   - DEC-032 + DEC-019: trava opcional M3 no topo do trilho direito
//              (inserto M3 no trilho + parafuso M3 x 12 escareado rente
//              cuja ponta entra no furo Ø 4,2 da placa_cunha — sem M4!).
//   - DEC-033 (revisao v3.4 — LUVA CONICA LISA PRESS-FIT p/ cola rapida CA):
//              adaptador_u_pvc50() e u_cano_luva() abracam POR FORA a ponta
//              lisa real da curva 90° PVC esgoto DN 50 (medida no paquimetro:
//              DE 50,6 / DI 46,45 mm) com parede externa cilindrica lisa
//              DE 58,0 mm (parede 3,65 mm na boca -> 3,95 mm no fundo, prof.
//              22 mm + chanfro interno largo 2,0 mm na boca) e furo interno
//              conico com interferencia progressiva intencional (DI 50,70 mm
//              na boca -> 50,10 mm no batente) p/ aperto firme c/ cola CA
//              (sem ressaltos nem parafusos radiais na luva!).
//              Mantem 100% de compatibilidade com u_cesto_imp (d_cesto_pass = 47,5)
//              e u_cano_trilho_imp (d_trilho_pass = 43,0) JA IMPRESSOS.
//   - DEC-034: H = 155 mm -> centro do furo de saida a 180 mm do fundo
//              do cesto -> cabeca livre a tilt = +32° (para baixo) no
//              Modo Mesa; painel frontal (XT60H-F + 2x RJ45 keystone reais) em
//              y = -186..-146 (abaixo do colar Hibrido B, dentro da janela 79x28).
//   - DEC-040 (padrao 08): calhas meia-cana com orificios colineares
//              (5,2 x 2,6 mm, parede >= 2,4 mm, zero suporte) em
//              u_cano_luva (Ø 14 mm p/ chicote externo) e painel_cesto
//              (Ø 11 mm p/ subida do feixe), + passadores integrados
//              sem saliencia no trilho -x de u_cesto e contra_chapa_painel.
//   - Melhorias estruturais e de impressao (100% SEM SUPORTES na A1):
//       1. u_cesto_def: 4x M5 escareados rentes (topo em x = +-20,
//          y = +38 -> 100% livre das abas frontais e da aba da lamina
//          12_lamina_v1.scad; base em x = +-31, y = -58 sobre aba
//          inferior solida 2,0..6,1 mm livre do colar em giro=+-30 e de
//          cabo_F), funil conico Ø 50->47,5 sem degrau no piso da bola;
//          imprime de ponta-cabeca (camadas em C continuo, zero suporte).
//       2. contra_chapas_cesto: topo estreito (x = +-26 -> livre da
//          lamina em >= 13°), base y = -65..-31 (sob o MDF 6 mm),
//          4x nichos sextavados M5 planos perpendiculares a Z.
//       3. u_cano modular em 2 pecas (u_cano_trilho + u_cano_luva) com
//          4x M3 + insertos + espiga conica 45° de centragem + luva
//          externa conica lisa 22 mm (DE 58,0, DI 50,70->50,10, colar 45°)
//          e perfil conico continuo <= 44,9° no flange (Ø 46,45->43,0 mm)
//          casando com u_cano_trilho_imp ja impresso -> 0 mm² overhang!
//       4. adaptador_u_pvc50: luva externa conica lisa 22 mm (DE 58,0,
//          DI 50,70->50,10, batente em z_placa+4,0, colar 45°, 2 nervuras
//          verticais compactas) + funil conico suave na placa + batente
//          (Ø 47,5->46,45 mm) casando com u_cesto_imp ja impresso!
//       5. painel_cesto + trava_xt60 + trava_rj45 (v3.6 — medicoes reais 29/12/2026):
//          - XT60H-F + XT60H-M: poco frontal alargado 16,3 x 8,8 x 5,8 mm
//            (folga +0,4 mm/lado p/ saia XT60H-M 15,5 x 8,0 mm!) + transicao
//            conica 42,5° (zero overhang!) + parede retentora 1,2 mm (14,1 x 6,6);
//            100% compativel com trava_xt60_imp ja impressa!
//          - 2x RJ45 Keystone (passo 23,0 mm compativel c/ bloco_rj45_imp):
//            moldura frontal 12,4 x 13,6 mm (-0,8 mm em Y) impede saida pela
//            frente; keystones entram retos por tras nos bolsos dedicados e sao
//            travados sem cola pela nova trava_rj45 (2x M3 x 20 mm DIN 912 em
//            2x insertos M3 centrais x=+15,0, y=y_pm+-10,2; 0% overhang!).
//       6. Parametro cesto_cone_deg = 0,66° (DEC-052) e referencia visual
//          real da curva 90° PVC DN 50 (DE 50,6 / DI 46,45, ponta x bolsa).
//
// Unidades: mm. Coordenadas no pivo (y para cima, z para frente).
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem_mesa" | "montagem_chao" | "montagem_cano"
//               | "montagem_painel_conectores" | "explodido_item4"
//               | "corte_mesa" | "corte_chao" | "corte_cano" | "corte_painel"
//   Impressao:  "u_cesto_imp" | "contra_chapas_imp" | "u_cano_trilho_imp"
//               | "u_cano_luva_imp" | "adaptador_pvc_imp" | "painel_imp"
//               | "trava_xt60_imp" | "trava_rj45_imp" | "contra_chapa_painel_imp"
//               | "bandeja_cesto" | "bandeja_chao"
//   Pecas ref:  "u_cesto" | "contra_chapas" | "u_cano" | "u_cano_trilho"
//               | "u_cano_luva" | "adaptador_pvc" | "painel"
//               | "trava_xt60" | "trava_rj45" | "contra_chapa_painel"
//   Testes:     "t_placa_u" | "t_adaptador_u" | "t_curva_u_cesto"
//               | "t_curva_adaptador" | "t_curva_u_cano"
//               | "t_colar_u_cesto" | "t_colar_u_cano" | "t_colar_painel"
//               | "t_cabeca_mesa" | "t_caboF_u_cesto" | "t_lamina_contra"
//               | "t_u_cano_pecas" | "t_trava_painel" | "t_trava_rj45_painel"
//               | "t_rj45_conectores" | "t_xt60_macho_painel"
//               | "t_dentes_contra" | "t_contra_painel_cesto"
// =====================================================================

include <07_mira_b125r.scad>

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel ou teste CGAL
peca = "montagem_mesa"; // [montagem_mesa, montagem_chao, montagem_cano, montagem_painel_conectores, explodido_item4, corte_mesa, corte_chao, corte_cano, corte_painel, u_cesto_imp, contra_chapas_imp, u_cano_trilho_imp, u_cano_luva_imp, adaptador_pvc_imp, painel_imp, trava_xt60_imp, trava_rj45_imp, contra_chapa_painel_imp, bandeja_cesto, bandeja_chao, u_cesto, contra_chapas, u_cano, u_cano_trilho, u_cano_luva, adaptador_pvc, painel, trava_xt60, trava_rj45, contra_chapa_painel, t_placa_u, t_adaptador_u, t_curva_u_cesto, t_curva_adaptador, t_curva_u_cano, t_colar_u_cesto, t_colar_u_cano, t_colar_painel, t_cabeca_mesa, t_caboF_u_cesto, t_lamina_contra, t_u_cano_pecas, t_trava_painel, t_trava_rj45_painel, t_rj45_conectores, t_xt60_macho_painel, t_dentes_contra, t_contra_painel_cesto]

/* [Curva 90° PVC Esgoto DN 50 (medicao real 22/12/2026) e Luva Externa Conica] */
de_cano          = 50.6;      // Ø externo REAL da ponta lisa / cano PVC DN 50 (paquimetro 22/12/2026)
di_cano          = 46.45;     // Ø interno REAL medio (46,4-46,5 mm) da ponta lisa PVC DN 50 (paquimetro 22/12/2026)
d_cesto_pass     = 47.5;      // Ø da passagem de saida JA impressa em u_cesto_imp.stl (NAO alterar!)
d_trilho_pass    = 43.0;      // Ø da passagem JA impressa em u_cano_trilho_imp.stl (NAO alterar!)
luva_folga_boca  = 0.10;      // folga diametral justa na boca da luva (DI 50,70 p/ ponta lisa 50,6 mm)
luva_folga_fundo = -0.50;     // interferencia intencional no fundo (DI 50,10 -> press-fit progressivo p/ cola CA!)
luva_de          = 58.0;      // Ø externo cilindrico liso da luva (parede 3,65 mm boca -> 3,95 mm fundo; r=29,0!)
curva_ponta_prof = 22.0;      // profundidade util da luva externa (+ chanfro interno 2,0 mm na boca)
luva_flange_t    = 8.0;       // espessura do flange da u_cano_luva (comporta inserto M3 6,7 mm + cone 45° zero suporte)
curva_r_centro   = 70.0;      // raio medio visual da curva 90° PVC DN 50 (~60 curta / ~90 longa)
curva_bolsa_de   = 56.5;      // Ø externo visual da bolsa (onde entra o cano vertical DN 50)
curva_bolsa_h    = 38.0;      // profundidade visual da bolsa da curva 90°

luva_di_boca     = de_cano + luva_folga_boca;  // 50,70 mm (entrada justa na boca)
luva_di_fundo    = de_cano + luva_folga_fundo; // 50,10 mm (aperto progressivo por interferencia p/ cola CA)

cesto_r_ext    = 116.5;       // raio externo REAL do cesto na altura da saida (h = 256 mm -> Ø ext 233,0 mm — DEC-052)
cesto_par      = 2.1;         // espessura REAL da parede de PP do cesto
cesto_cone_deg = 0.66;        // conicidade REAL medida (225 mm: Ø 232,4 -> 555 mm: Ø 240,0 mm)
furo_cesto_d   = 50.0;        // furo de saida cortado no PP (serra copo 50 mm)
H_piso         = 231.0;       // DEC-052 (Opcao A): MDF 6 mm apoiado logo acima dos 4 ressaltos de 225 mm!
y_fundo        = -(H_piso + 25); // -256 mm (centro do furo 25 mm acima do piso MDF -> h = 256 mm do fundo)

/* [Trilhos em Cunha 1:20 (DEC-023 / DEC-032 / DEC-045)] */
cunha       = 1/40;           // estreita 1 mm a cada 40 mm por lado (1:20 na largura total; = cunha_m)
fol_x       = 0.05;           // folga lateral nominal por lado em y=0 (calibra trava no cupom_teste)
fol_z_tras  = 0.05;           // folga nominal atras da placa (z = -53,05)
fol_z_frent = 0.15;           // folga nominal na frente da placa no fundo do canal (snug, zero jogo!)
zrampa      = 0.60;           // rampa frontal nas abas (abre +0,60 mm no topo p/ entrada facil)
lip_u       = 7.5;            // largura da aba frontal que segura a placa
aba_t       = 4.2;            // projecao frontal das abas alem de z_placa (z_placa..z_placa+4,2)
y_canal_min = placa_y0 - 2.5; // -47,5 mm (rebaixo de 2,5 mm p/ a cunha travar nas laterais antes do piso!)
y_u0        = placa_y0 - 7.5; // -52,5 mm (5,0 mm de piso solido sob o canal; dentro de fixo_partes2 = -53!)
y_u1        = 46.0;           // topo do U (= y_u1_m em 06_mira_b.scad)
z_u0        = z_placa - pf_t - u_base_t; // -59,0 mm (costas do U)

/* [Trava opcional M3 no topo do trilho direito (DEC-032 + DEC-019)] */
// Inserto M3 instalado no trilho direito (+x); parafuso M3 x 12 escareado rente
// entra no furo cego Ø 4,2 mm da placa_cunha (06_mira_b.scad) e do adaptador_pvc!
pino_y      = 38.0;           // = pino_y_m
pino_z      = z_placa - pf_t/2; // -49,0 mm (= pino_z_m)
pino_d_cego = 4.2;            // = pino_d_m (alojamento cego no adaptador -> +-0,6 mm tolerancia p/ cunha!)

/* [Ferragens M5 (u_cesto) e M3 (painel / u_cano / travas) — medidas reais 23/12/2026] */
m5_d        = 5.4;            // passagem M5
m5_cab_d    = 10.4;           // escareado DIN 7991 M5 (cabeca Ø 10,0 + folga)
m5_cab_h    = 2.8;            // profundidade do escareado M5
m5_porca_ch = 7.95;           // chave REAL M5 = 7,7 mm + 0,25 folga (paquimetro 23/12/2026)
m5_porca_d  = m5_porca_ch / cos(30); // ~9,18 mm
m5_porca_h  = 4.4;            // altura do nicho da porca M5

m3_cab_esc  = 6.4;            // escareado DIN 7991 M3
m3_porca_ch = 5.55;           // chave REAL M3 = 5,3 mm + 0,25 folga (paquimetro 23/12/2026)
m3_porca_d  = m3_porca_ch / cos(30); // ~6,41 mm
m3_porca_h  = 2.8;

/* [Fixacao u_cesto (4x M5) e u_cano (4x M3)] */
// Superiores em x = +-20: 7,3 mm livres das abas frontais e 100% livres da lamina 12_lamina_v1 (angle >= 13°)!
furos_u_cesto = [[-31, -58], [31, -58], [-20, 38], [20, 38]];
furos_u_cano  = [[-20, -36], [20, -36], [-20, 36], [20, 36]];

/* [Painel frontal: XT60H-F + 2x RJ45 Keystone REAIS (paquimetro 23/12/2026 — DEC-034/040/052)] */
y_p0       = -186.0;          // 70 mm acima do fundo interno do cesto (folga +40 mm sob o colar Hibrido B!)
y_p1       = -146.0;          // 110 mm acima do fundo (cabos livres da mesa, 100% entre os ressaltos +-45°!)
y_pm       = (y_p0 + y_p1) / 2; // -166,0 mm
painel_w   = 100.0;           // x = -50..+50 (+-26° -> 19° livres dos ressaltos em +-45°!)
z_p_frente = z_u0 + 5.0;      // -54,0 mm (face frontal plana do painel acompanhando conicidade 0,66° em y=-166!)

// XT60H-F + XT60H-M reais (29/12/2026: bico F 13,8x6,3x8,3; saia M 15,5x8,0x12,0; anel F 15,4x7,7x3,8; comp. 23,7 mm)
xt60_x       = -23.5;
xt60_w       = 14.1;          // largura do rasgo retentor p/ bico XT60H-F (13,8 + 0,3 folga)
xt60_h       = 6.6;           // altura do rasgo retentor p/ bico XT60H-F (6,3 + 0,3 folga)
xt60_ch      = 2.0;           // chanfro do lado positivo (+) do bico XT60H-F
xt60_poco_w  = 16.3;          // v3.6: poco frontal alargado p/ saia XT60H-M (15,5 + 0,4/lado!)
xt60_poco_h  = 8.8;           // v3.6: poco frontal alargado p/ saia XT60H-M (8,0 + 0,4/lado!)
xt60_poco_ch = 2.4;           // v3.6: chanfro (+) do poco frontal XT60H-M
xt60_poco_p  = 5.8;           // v3.6: profundidade reta do poco frontal (seguida de cone 42,5° de 1,2 mm -> 0% overhang!)
xt60_cone_h  = 1.2;           // v3.6: transicao conica 42,5° de 16,3x8,8 -> 14,1x6,6 (sobra 1,2 mm parede retentora!)
xt60_anel_w  = 15.8;          // largura da cavidade na trava p/ anel central (15,4 + 0,4 folga)
xt60_anel_h  = 8.1;           // altura da cavidade na trava p/ anel central (7,7 + 0,4 folga)
xt60_anel_ch = 2.2;           // chanfro (+) do anel central na cavidade da trava
xt60_ins_y   = [y_pm - 9.8, y_pm + 9.8]; // 2x insertos M3 em +-Y (parede 3,4 mm ate o poco frontal!)
z_xt_back    = z_p_frente - 8.2;  // -62,2 mm (100% compativel c/ trava_xt60_imp ja impressa!)
z_tr_fundo   = z_xt_back - 18.7;  // -80,9 mm (cavidade 15,7 mm p/ 15,5 mm anel+capinha + fundo 3,0 mm)

// 2x RJ45 Keystone Cat6 reais (29/12/2026: corpo 14,2x16,2x32,2; haste 19,7; dente 22,1; batentes +-X 16,2 em 11,4)
ks_xs        = [3.5, 26.5];   // centro SINAL (+3,5) e LED (+26,5) -> passo 23,0 mm (compativel c/ bloco_rj45_imp!)
ks_par       = 1.2;           // moldura frontal retentora (impede saida do keystone pela frente!)
ks_fr_w      = 12.4;          // abertura frontal p/ plugue azul 11,4 mm (sobrepoe 0,9 mm/lado no keystone 14,2!)
ks_fr_h      = 13.6;          // abertura frontal p/ plugue+trava (deslocada -0,8 mm em Y -> 2,1 mm no topo CAT.6!)
ks_fr_yoff   = -0.8;          // deslocamento em Y da abertura frontal
ks_cav_w     = 14.6;          // alojamento traseiro p/ corpo do keystone (14,2 + 0,4 folga)
ks_cav_h     = 16.6;          // alojamento traseiro p/ corpo do keystone (16,2 + 0,4 folga)
ks_len_real  = 32.2;          // comprimento real do keystone Cat6
ks_w         = 14.5;          // mantido p/ retrocompatibilidade de parametros
ks_h         = 16.5;          // mantido p/ retrocompatibilidade de parametros
ks_bolso_w   = 18.0;          // mantido p/ retrocompatibilidade de parametros
ks_bolso_h   = 24.5;          // mantido p/ retrocompatibilidade de parametros

// Trava traseira parafusada dos 2x RJ45 (v3.6 — 2x M3 x 20 mm DIN 912 em 2x insertos M3 centrais, ZERO cola!)
rj_xc        = (ks_xs[0] + ks_xs[1]) / 2; // +15,0 mm (centro exato entre SINAL e LED)
rj_ins_y     = [y_pm - 10.2, y_pm + 10.2]; // 2x insertos M3 fora dos corpos (+-8,1) -> parede >= 1,6 mm!
z_rj_back    = z_xt_back;                  // -62,2 mm (assento plano central, 8,2 mm prof. p/ inserto 6,7 mm!)
z_ks_fr      = z_p_frente - ks_par;        // -55,2 mm (encosto frontal CAT.6 atras da moldura 1,2 mm)
z_ks_tras    = z_ks_fr - ks_len_real;      // -87,4 mm (costas dos 2 keystones montados)
rj_tr_placa_t = 3.2;                       // espessura da placa traseira da trava_rj45 (Z = 0 na PEI!)
z_rj_tr_back = z_ks_tras - rj_tr_placa_t;  // -90,6 mm (face traseira plana apoiada em Z = 0!)

painel_furos = [[-44.5, y_p0 + 7], [44.5, y_p0 + 7], [-44.5, y_p1 - 7], [44.5, y_p1 - 7]];

/* [Padrao global de passagem de cabos — meia-cana + orificios colineares (DEC-040 / padrao 08)] */
abr_w = 5.2;                  // largura do rasgo (>= 5,0 mm)
abr_h = 2.6;                  // altura do rasgo (>= 2,4 mm)
abr_p = 2.4;                  // parede minima nas bochechas (>= 2,4 mm DEC-040)

function meia_w(y) = placa_w/2 - (y_u1 - min(y, y_u1)) * cunha;
function r_ext_y(y) = cesto_r_ext + y * tan(cesto_cone_deg);
function z_in_parede(x, y) = (z_u0 - cesto_r_ext) + sqrt(pow(r_ext_y(y) - cesto_par, 2) - x*x);

// Conferencia automatica no console OpenSCAD
echo(str("ITEM 4 v3.6 (Painel XT60H-M poco + RJ45 trava_rj45 M3x20) | boca U em y=0: +-", meia_w(0) - lip_u,
         " mm | luva DE=", luva_de, " (r=", luva_de/2,
         " -> folga ", (meia_w(0) - lip_u) - luva_de/2,
         " mm/lado) | DI ", luva_di_boca, "->", luva_di_fundo, " | PVC DE=", de_cano, " / DI=", di_cano));
echo(str("ITEM 4 v3.6 (DEC-052) | cesto real R_ext=", cesto_r_ext, " / par=", cesto_par,
         " / cone=", cesto_cone_deg, "° / H_piso=", H_piso, " (saida ", H_piso+25, " mm)"));
echo(str("ITEM 4 v3.6 (DEC-052) | furos sup u_cesto x=+-20 -> angulo ",
         round(asin(20/(cesto_r_ext - cesto_par))*10)/10,
         " deg (contra-chapa +-25 mm = ",
         round(asin(25/(cesto_r_ext - cesto_par))*10)/10,
         " deg < 13,0 deg da lamina!)"));

// =====================================================================
// 1. UTILITARIOS GEOMETRICOS (CESTO CONICO/CILINDRICO + MEIA-CANA DEC-040)
// =====================================================================
// Solido do cesto centrado em (0, 0, z_u0 - cesto_r_ext) com suporte a conicidade (PEND-01)
module cesto_solido(dr=0, y0=-280, y1=180, fn=180) {
    r0 = (cesto_r_ext + dr) + y0 * tan(cesto_cone_deg);
    r1 = (cesto_r_ext + dr) + y1 * tan(cesto_cone_deg);
    translate([0, y0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0])
        cylinder(r1=r0, r2=r1, h=y1 - y0, $fn=fn);
}

// Alca fechada padrao DEC-040 (interna p/ contra-chapa onde nao ha espaco p/ meia-cana)
module alca_dec040_bloco(h_z=6.0) {
    cube([abr_h + abr_p, abr_w + 2*abr_p, h_z]);
}
module alca_dec040_corte(h_z=6.0, side=1) {
    x0 = side > 0 ? -0.1 : abr_p;
    translate([x0, abr_p, -1]) cube([abr_h + 0.1, abr_w, h_z + 2]);
}

// Calha meia-cana padrao 08 / DEC-040 (eixo do cabo em Z ou Y, aberta para +x local; espelhar p/ -x):
// proj = projecao das bochechas em +x; d_cabo = Ø interno (14 mm cano, 11 mm feixe); h_c = comprimento da calha
module meia_cana_z_bloco(d_cabo=14.0, h_c=7.5, proj=6.5, bochecha=3.5) {
    larg = d_cabo + 2*bochecha;
    translate([-2.0, -larg/2, 0])
        linear_extrude(h_c) offset(r=1.5) offset(r=-1.5) square([proj + 2.0, larg]);
}
module meia_cana_z_corte(d_cabo=14.0, h_c=7.5, proj=6.5, bochecha=3.5) {
    larg  = d_cabo + 2*bochecha;
    x_c   = proj + 1.0;                  // centro da meia-cana (abraca ~150° sem travar cabo!)
    x_abr = proj - abr_p - abr_h;        // deixa parede externa >= 2,4 mm nas duas bochechas!
    translate([x_c, 0, -1]) cylinder(d=d_cabo, h=h_c + 2, $fn=40);
    translate([x_c, -d_cabo/2, -1]) cube([d_cabo, d_cabo, h_c + 2]);
    // 2 orificios colineares atravessando as 2 bochechas e o fundo da calha (abracadeira entra reta!)
    translate([x_abr, -larg/2 - 2, (h_c - abr_w)/2])
        cube([abr_h, larg + 4, abr_w]);
}

// Calha meia-cana com eixo do cabo em Y (p/ painel_cesto: feixe sobe em +Y, aberta para -x local, imprime de frente!)
module meia_cana_y_bloco(d_cabo=11.0, h_y=18.0, proj=6.5, bochecha=3.2) {
    larg = d_cabo + 2*bochecha;
    translate([-(proj), -h_y/2, -larg/2])
        cube([proj + 2.0, h_y, larg]);
}
module meia_cana_y_corte(d_cabo=11.0, h_y=18.0, proj=6.5, bochecha=3.2) {
    larg  = d_cabo + 2*bochecha;
    x_c   = -(proj + 0.5);               // centro da meia-cana aberta para -x
    x_abr = -(proj - abr_p - abr_h);     // deixa >= 2,4 mm de parede externa nas bochechas!
    translate([x_c, h_y/2 + 1, 0]) rotate([90, 0, 0]) cylinder(d=d_cabo, h=h_y + 2, $fn=40);
    translate([x_c - d_cabo, -h_y/2 - 1, -d_cabo/2]) cube([d_cabo, h_y + 2, d_cabo]);
    // 2 orificios colineares em Z atravessando as 2 bochechas (ponte curta de 5,2 mm -> ZERO suporte!)
    translate([x_abr - abr_h, -abr_w/2, -larg/2 - 2])
        cube([abr_h, abr_w, larg + 4]);
}

// 2 marcas gravadas em y = +-y_off (fora do colar 45° da luva) p/ alinhar vertical da curva 90°!
module marcas_alinhamento_pvc(z_face, dir=1, y_off=36.0) {
    z0 = dir > 0 ? z_face - 0.5 : z_face - 0.1;
    for (s = [-1, 1])
        translate([-0.7, s*y_off - 2.0, z0]) cube([1.4, 4.0, 0.6]);
}

// Perfil 2D do XT60H com chanfros do lado positivo (+x)
module xt60_2d(w=xt60_w, h=xt60_h, c=xt60_ch) {
    polygon([
        [-w/2,     -h/2],
        [ w/2 - c, -h/2],
        [ w/2,     -h/2 + c],
        [ w/2,      h/2 - c],
        [ w/2 - c,  h/2],
        [-w/2,      h/2]
    ]);
}
// Perfil 2D do poco frontal alargado p/ saia externa do XT60H-M (16,3 x 8,8 mm, c = 2,4)
module xt60_poco_2d() {
    xt60_2d(w=xt60_poco_w, h=xt60_poco_h, c=xt60_poco_ch);
}

// =====================================================================
// 2. CANAL EM CUNHA 1:20 E BASE DO SUPORTE EM U (COMUM A CESTO E CANO)
// =====================================================================
// Volume exato do canal da placa em cunha (travamento lateral + rampa frontal Z)
module canal_cunha_v2(ex=fol_x, ez_t=fol_z_tras, ez_f=fol_z_frent, com_rampa=true) {
    rz = com_rampa ? zrampa : 0;
    z0 = z_placa - pf_t - ez_t;
    z1_bot = z_placa + ez_f;
    z1_top = z_placa + ez_f + rz;
    hull() {
        translate([-(meia_w(y_u1) + ex), y_u1, z0])
            cube([2*(meia_w(y_u1) + ex), 0.01, z1_top - z0]);
        translate([-(meia_w(y_canal_min) + ex), y_canal_min, z0])
            cube([2*(meia_w(y_canal_min) + ex), 0.01, z1_bot - z0]);
    }
    // Saida aberta para cima (reta acima de y_u1)
    translate([-(meia_w(y_u1) + ex), y_u1, z0])
        cube([2*(meia_w(y_u1) + ex), 40, z1_top - z0]);
    // Chanfro de entrada 1,5 mm no topo do canal (facilita encaixar a cabeca com uma mao)
    hull() {
        translate([-(meia_w(y_u1) + ex), y_u1 - 1.5, z0])
            cube([2*(meia_w(y_u1) + ex), 0.01, z1_top - z0]);
        translate([-(meia_w(y_u1) + ex + 1.5), y_u1 + 0.01, z0 - 0.6])
            cube([2*(meia_w(y_u1) + ex + 1.5), 0.01, z1_top - z0 + 1.6]);
    }
}

// Boca frontal exata acompanhando a cunha (corrige bug y_u1 + 60 da v1!)
module boca_frontal_u() {
    hull() {
        translate([-(meia_w(y_u1) - lip_u), y_u1, z_placa - 1])
            cube([2*(meia_w(y_u1) - lip_u), 0.01, aba_t + 4]);
        translate([-(meia_w(y_canal_min) - lip_u), y_canal_min, z_placa - 1])
            cube([2*(meia_w(y_canal_min) - lip_u), 0.01, aba_t + 4]);
    }
    translate([-(meia_w(y_u1) - lip_u), y_u1, z_placa - 1])
        cube([2*(meia_w(y_u1) - lip_u), 40, aba_t + 4]);
}

// Solido externo do U (sem cortes -> permite cortar furos passantes de u_cesto / u_cano dentro do mesmo difference!)
module u_cunha_corpo() {
    w_ext = placa_w + 2*u_trilho_w;
    union() {
        translate([-w_ext/2, y_u0, z_u0]) cube([w_ext, y_u1 - y_u0, u_base_t + pf_t]);
        // Abas frontais (z_placa..z_placa + 4,2 -> garfo e colar livres)
        translate([-placa_w/2, y_u0, z_placa - 0.01]) cube([placa_w, y_u1 - y_u0, aba_t]);
    }
}

// Cortes internos comuns a todo suporte U (canal, boca, passagem da bola, trava M3 DEC-032)
module u_cunha_cortes(d_pass=d_cesto_pass) {
    w_ext = placa_w + 2*u_trilho_w;
    canal_cunha_v2();
    boca_frontal_u();
    // Passagem lisa da bola (47,5 mm em u_cesto ja impresso; 43,0 mm em u_cano_trilho ja impresso)
    translate([0, 0, z_u0 - 2]) cylinder(d=d_pass, h=u_base_t + pf_t + 10, $fn=96);
    // Trava opcional M3 no topo do trilho direito (+x, DEC-032 + DEC-019):
    // Inserto M3 (Ø 4,0) instalado por fora atras do escareado M3 (parafuso M3 x 12 fica 100% rente em x=+48!)
    translate([meia_w(pino_y) - 1, pino_y, pino_z]) rotate([0, 90, 0])
        cylinder(d=ins_d, h=w_ext/2 - meia_w(pino_y) + 2, $fn=24);
    translate([w_ext/2 - 1.8, pino_y, pino_z]) rotate([0, 90, 0])
        cylinder(d1=m3_d, d2=m3_cab_esc, h=1.9, $fn=24);
}

module u_cunha_base() {
    color("DimGray") difference() {
        u_cunha_corpo();
        u_cunha_cortes();
    }
}

// =====================================================================
// 3. SUPORTE U DO CESTO + CONTRA-CHAPAS INTERNAS (MODO MESA E MODO CHAO)
// =====================================================================
y_cesto_bot = -65.0;          // fim da aba inferior do u_cesto (igual a 06_mira_b -> livre de cabo_F!)
aba_inf_t   = 2.0;            // espessura plana frontal da aba inferior (z = -59..-57 -> 100% dentro de fixo_partes2 do colar!)

module u_cesto_def() {
    color("DimGray") difference() {
        union() {
            u_cunha_corpo();
            // Aba inferior solida (2 mm no centro a 6,1 mm nos parafusos M5 em x=+-31; 100% livre do colar em giro=+-30!)
            translate([-38, y_cesto_bot, z_u0])
                cube([76, y_u0 - y_cesto_bot + 0.5, aba_inf_t]);
            // Costas curvas encostadas na parede externa do cesto (suporta conicidade!)
            intersection() {
                translate([-38, y_cesto_bot, z_u0 - 30])
                    cube([76, y_u1 - y_cesto_bot, 30.05]);
                cesto_solido(dr=14);
            }
        }
        // Cortes internos do U (canal cunha, boca, furo bola, trava M3)
        u_cunha_cortes();
        // Subtrai parede externa do cesto
        cesto_solido(dr=0);
        // Alca integrada DEC-040 no flanco esquerdo (-x) do trilho (x=-45,6..-43,0, y=-51..-45,8):
        // parede externa 2,4 mm, folga 8,5 mm atras ate o cesto curvo -> ZERO saliencia, ZERO colisao com o colar!
        translate([-placa_w/2 - u_trilho_w + abr_p + 0.2, y_u0 + 1.5, z_u0 - 1])
            cube([abr_h, abr_w, u_base_t + 2]);
        // Passagem da bola com funil conico suave Ø 50 (furo do cesto) -> Ø 47,5 (u_cesto_imp ja impresso!)
        translate([0, 0, z_u0 - 25]) cylinder(d=furo_cesto_d, h=20.01, $fn=96);
        translate([0, 0, z_u0 - 5.0]) cylinder(d1=furo_cesto_d, d2=d_cesto_pass, h=5.5, $fn=96);
        // 4 furos M5 atravessando TUDO + escareado DIN 7991 M5 rente (topo em z=-53,0; base em z=-57,0)!
        for (p = furos_u_cesto) {
            z_face_esc = p[1] > 0 ? (z_placa - pf_t) : (z_u0 + aba_inf_t);
            translate([p[0], p[1], z_u0 - 30]) cylinder(d=m5_d, h=42, $fn=24);
            translate([p[0], p[1], z_face_esc - m5_cab_h])
                cylinder(d1=m5_d, d2=m5_cab_d, h=m5_cab_h + 0.15, $fn=28);
        }
    }
}

// Contra-chapas internas divididas (livres dos discos y = -31..+30 E livres da lamina 12_lamina_v1 em >= 13°!)
// Com 4 nichos sextavados M5 planos perpendiculares a Z -> aperto com uma mao por fora do cesto!
// DEC-052: contra_chapa_inf estendida ate y = -31 mm c/ prateleira integrada + 2x insertos M3
// em (x = +-22, r = 102) travando o tabuleiro inferior MDF 6 mm -> enrijece a parede 2,1 mm sob u_cesto!
module contra_chapa_faixa(w_x, y0, y1, furos_lista, rampa_boss_dir=0) {
    cc_t = 4.5;
    color("SteelBlue") difference() {
        union() {
            // Casca curva apoiada na parede interna conica do cesto
            intersection() {
                translate([-w_x/2, y0, z_u0 - 40]) cube([w_x, y1 - y0, 40]);
                difference() {
                    cesto_solido(dr=-cesto_par);
                    cesto_solido(dr=-cesto_par - cc_t);
                }
            }
            // Ressaltos planos perpendiculares a Z nos furos M5 (assento reto da porca sextavada!)
            intersection() {
                cesto_solido(dr=-cesto_par);
                for (p = furos_lista) {
                    z_face_in = z_in_parede(p[0], p[1]) - cc_t - 2.2;
                    if (rampa_boss_dir == 0) {
                        translate([p[0], p[1], z_face_in])
                            cylinder(d=14.0, h=14.0, $fn=32);
                    } else {
                        // Rampa 45° no lado que aponta p/ a mesa PEI na impressao (ZERO suporte!)
                        hull() {
                            translate([p[0], p[1], z_face_in]) cylinder(d=14.0, h=14.0, $fn=32);
                            translate([p[0], p[1] + rampa_boss_dir*6.5, z_in_parede(p[0], p[1]) - cc_t + 0.5])
                                cylinder(d=10.0, h=6.0, $fn=24);
                        }
                    }
                }
            }
        }
        // Furos passantes M5 + nichos sextavados M5 capturados (faceados por dentro)
        for (p = furos_lista) {
            z_face_in = z_in_parede(p[0], p[1]) - cc_t - 2.2;
            translate([p[0], p[1], z_face_in - 2]) cylinder(d=m5_d, h=30, $fn=24);
            translate([p[0], p[1], z_face_in - 0.1]) cylinder(d=m5_porca_d, h=m5_porca_h + 0.1, $fn=6);
        }
    }
}

module contra_chapa_sup() {
    // x = +-25 mm (angulo +-12,6° em R=114,4 -> 100% livre da aba da lamina em >= 13°!)
    contra_chapa_faixa(50, 31, 46, [[-20, 38], [20, 38]]);
}

y_mdf_inf    = -31.0;          // face inferior do tabuleiro MDF 6 mm (h = 225 mm — DEC-052)
z_cesto_eixo = z_u0 - cesto_r_ext; // eixo central do cesto em Z

module contra_chapa_inf() {
    // y = -65..-31 (encosta rente sob o tabuleiro MDF 6 mm em y = -31 mm!)
    // Prateleira superior integrada (y = -39,5..-31, r_in = 95 mm) c/ 2x insertos M3 em x=+-22, r=102 mm
    // (100% sincronizado com os 2 furos frontais de base_inferior_2d() em 11_pedestal_v1.scad!)
    sh_h   = 8.5;              // espessura da prateleira (comporta inserto M3 6,7 mm + alivio passante)
    z_sh0  = z_cesto_eixo + 95.0;  // borda interna em r = 95 mm (igual aos 3 suportes de parede!)
    z_ins  = z_cesto_eixo + 102.0; // centro dos 2 insertos M3 (x = +-22 -> r = 104,35 mm!)
    color("SteelBlue") difference() {
        union() {
            // Corpo curvo c/ 2 nichos M5 (rampa +y p/ imprimir de ponta-cabeca sobre y = -31 ZERO suporte!)
            contra_chapa_faixa(76, y_cesto_bot, y_mdf_inf, [[-31, -58], [31, -58]], rampa_boss_dir=1);
            // Prateleira horizontal sob o MDF + mao-francesa central 45° (livre dos nichos M5 em x=+-31!)
            intersection() {
                cesto_solido(dr=-cesto_par);
                union() {
                    translate([-34, y_mdf_inf - sh_h, z_sh0])
                        cube([68, sh_h, 30]);
                    // Mao-francesa 45° central (x = -15..+15 -> 100% livre dos parafusos M5 em x=+-31!)
                    hull() {
                        translate([-15, y_mdf_inf - sh_h, z_sh0]) cube([30, 0.4, 24]);
                        translate([-15, y_mdf_inf - sh_h - 13.0, z_in_parede(0, y_mdf_inf - sh_h - 13.0) - 4.5])
                            cube([30, 0.4, 8]);
                    }
                }
            }
        }
        // 2x insertos M3 verticais entrando pela face plana superior y = y_mdf_inf (-31 mm) + alivio passante!
        for (sx = [-1, 1]) {
            translate([sx * 22.0, y_mdf_inf - ins_p, z_ins]) rotate([-90, 0, 0])
                cylinder(d=ins_d, h=ins_p + 1, $fn=24);
            translate([sx * 22.0, y_mdf_inf - sh_h - 1, z_ins]) rotate([-90, 0, 0])
                cylinder(d=m3_d, h=sh_h + 2, $fn=20);
        }
        // Garante que os 2 furos passantes M5 + nichos fiquem 100% desobstruidos
        for (p = [[-31, -58], [31, -58]]) {
            z_face_in = z_in_parede(p[0], p[1]) - 4.5 - 2.2;
            translate([p[0], p[1], z_face_in - 2]) cylinder(d=m5_d, h=30, $fn=24);
            translate([p[0], p[1], z_face_in - 0.1]) cylinder(d=m5_porca_d, h=m5_porca_h + 0.1, $fn=6);
        }
    }
}
module contra_chapas_cesto() {
    contra_chapa_sup();
    contra_chapa_inf();
}

// =====================================================================
// 4. SUPORTE U DA PONTA DO CANO (MODULAR 2 PECAS — LUVA EXTERNA GROSSA PVC 50)
// =====================================================================
// 4A. Trilho U do cano (JA IMPRESSO: u_cano_trilho_imp.stl — NAO alterar geometria!)
module u_cano_trilho() {
    color("DimGray") difference() {
        union() {
            u_cunha_corpo();
            // Espiga conica 45° de centragem nas costas (parede 4,5 mm em volta de Ø 43,0 -> super rigida!)
            translate([0, 0, z_u0 - 1.5]) cylinder(r1=26.0, r2=27.5, h=1.55, $fn=96);
        }
        u_cunha_cortes(d_pass=d_trilho_pass);
        // Passagem continua nivelada (Ø 43,0 mm -> entrega direto p/ funil 47,5->42,0 do nariz_encaixe!)
        translate([0, 0, z_u0 - 3]) cylinder(d=d_trilho_pass, h=10, $fn=96);
        // 4 furos M3 escareados rentes no fundo do canal (prendem u_cano_luva nos 4 insertos M3!)
        for (p = furos_u_cano) {
            translate([p[0], p[1], z_u0 - 3]) cylinder(d=m3_d, h=u_base_t + 6, $fn=20);
            translate([p[0], p[1], z_placa - pf_t - 1.8])
                cylinder(d1=m3_d, d2=m3_cab_esc, h=1.9, $fn=24);
        }
    }
}

// 4B. Flange + LUVA EXTERNA CONICA LISA (DE 58,0 / DI 50,70->50,10 / prof. 22 mm) p/ cola rapida CA na curva 90° PVC DN 50
// Imprime apoiado no flange (z = z_u0 em Z = 0) -> luva redonda lisa, cone interno <= 44,9° e calhas 100% ZERO suporte!
module u_cano_luva() {
    z_fl0 = z_u0 - luva_flange_t;            // -67,0 mm (face traseira plana = batente da ponta do PVC!)
    z_lv0 = z_fl0 - curva_ponta_prof;        // -89,0 mm (boca da luva 22 mm p/ ponta lisa da curva 90°!)
    dd_ext = (luva_di_boca - luva_di_fundo) / curva_ponta_prof; // inclinacao conica (mm de Ø por mm axial)
    color("SlateGray") difference() {
        union() {
            // Flange plano arredondado (76 x 94 x 8,0 mm -> comporta insertos M3 6,7 mm + cone 45° sem suporte!)
            translate([0, -2.5, z_fl0]) linear_extrude(luva_flange_t)
                offset(r=6) offset(r=-6) square([76, 94], center=true);
            // Colar de reforco 45° na raiz da luva (rigidez p/ 1,3 kg da cabeca, zero suporte!)
            translate([0, 0, z_fl0 - 3.5]) cylinder(d1=luva_de, d2=luva_de + 7.0, h=3.55, $fn=96);
            // Luva externa cilindrica lisa (DE 58,0 mm / parede 3,65 mm boca -> 3,95 mm fundo / prof. 22 mm)
            translate([0, 0, z_lv0]) cylinder(d=luva_de, h=curva_ponta_prof + 0.5, $fn=96);
            // 2 calhas meia-cana Ø 14 mm (padrao 08 / DEC-040) nas laterais do flange (-x e +x) p/ chicote Modo Chao!
            // Face frontal em z_u0 -> apoia 100% plana na PEI em u_cano_luva_imp (ZERO suporte, parede 2,4 mm)!
            for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0])
                translate([38, -32, z_u0 - 10.0])
                    meia_cana_z_bloco(d_cabo=14.0, h_c=10.0, proj=6.5, bochecha=3.5);
        }
        // 4 insertos M3 entrando pela face frontal (z = z_u0)
        for (p = furos_u_cano)
            translate([p[0], p[1], z_u0 - ins_p]) cylinder(d=ins_d, h=ins_p + 1, $fn=20);
        // Alojamento conico press-fit da ponta lisa PVC DN 50 (DI 50,70 boca -> 50,10 batente em z_fl0) + chanfro 2,0 mm!
        // Em u_cano_luva_imp: fundo Z=8 (50,10) -> boca Z=30 (50,70), abre levemente p/ cima -> ZERO overhang!
        translate([0, 0, z_lv0 - 1.0])
            cylinder(d1=luva_di_boca + dd_ext * 1.0, d2=luva_di_fundo, h=curva_ponta_prof + 1.0, $fn=96);
        translate([0, 0, z_lv0 - 0.1])
            cylinder(d1=luva_di_boca + 4.2, d2=luva_di_boca, h=2.1, $fn=96);
        // Perfil conico continuo interno do flange (ZERO teto plano / ZERO overhang > 45° em u_cano_luva_imp!):
        //   z_u0 (Z=0): r=27,7 -> z_u0-1,65: r=26,1 (44,1°, encaixa espiga conica r2=27,5/r1=26,0 de u_cano_trilho_imp!)
        //   -> z_u0-6,27: r=21,5 (Ø 43,0 = d_trilho_pass, cone 44,9° zero suporte!)
        //   -> z_fl0 (z_u0-8,0): r=23,225 (Ø 46,45 = di_cano, funil suave 44,9° abrindo p/ o PVC real!)
        //   Extremidades estendidas continuamente +-0,05 mm p/ evitar vertices coplanares no CGAL.
        rotate_extrude($fn=96) polygon([
            [0,                                                                              z_fl0 - 0.05],
            [di_cano/2 + 0.05*(di_cano/2 - d_trilho_pass/2)/(luva_flange_t - 6.27),          z_fl0 - 0.05],
            [d_trilho_pass/2,                                                                z_u0 - 6.27],
            [26.1,                                                                           z_u0 - 1.65],
            [27.7 + 0.05*(27.7 - 26.1)/1.65,                                                 z_u0 + 0.05],
            [0,                                                                              z_u0 + 0.05]
        ]);
        // 2 marcas gravadas na face traseira do flange (y = +-36, fora do colar 45° r=32,5) p/ alinhar curva 90°!
        marcas_alinhamento_pvc(z_fl0, dir=-1, y_off=36.0);
        // Cortes das 2 calhas meia-cana Ø 14 mm + orificios colineares 5,2 x 2,6 mm (DEC-040)
        for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0])
            translate([38, -32, z_u0 - 10.0])
                meia_cana_z_corte(d_cabo=14.0, h_c=10.0, proj=6.5, bochecha=3.5);
    }
}

module u_cano_def() {
    u_cano_trilho();
    u_cano_luva();
}

// =====================================================================
// 5. ADAPTADOR U -> CURVA 90° PVC 50 (MODO CHAO, LUVA CONICA PRESS-FIT CA — DEC-033)
// =====================================================================
// Desliza no u_cesto_imp ja impresso com luva externa lisa DE 58,0 (r=29,0 -> +2,35 mm/lado livre na boca +-31,35)!
module adaptador_u_pvc50() {
    z_pvc_stop = z_placa + 4.0;              // -41,0 mm (batente interno da ponta lisa da curva 90° PVC)
    r_ext      = luva_de / 2;                // 29,0 mm
    dd_ext     = (luva_di_boca - luva_di_fundo) / curva_ponta_prof; // inclinacao conica (mm de Ø por mm axial)
    color("Teal") difference() {
        union() {
            // Placa macho em cunha 1:20 (mesmo perfil exato de placa_cunha em 06_mira_b.scad)
            hull() {
                translate([-meia_w(y_u1), y_u1, z_placa - pf_t])
                    cube([2*meia_w(y_u1), 0.01, pf_t]);
                translate([-meia_w(placa_y0), placa_y0, z_placa - pf_t])
                    cube([2*meia_w(placa_y0), 0.01, pf_t]);
            }
            // Aba pegador ergonomica no topo (y = 46..58) p/ facilitar sacar da cunha na troca Modo Chao->Mesa!
            translate([0, y_u1 - 2, z_placa - pf_t]) linear_extrude(pf_t)
                hull() {
                    translate([-24, 0]) square([48, 2]);
                    for (s = [-1, 1]) translate([s*20, 10]) circle(r=4, $fn=24);
                }
            // Colar de reforco 45° na raiz da luva (d1=61,0 -> r=30,5 < 31,35 -> livre das abas frontais do u_cesto!)
            translate([0, 0, z_placa - 0.01]) cylinder(d1=luva_de + 3.0, d2=luva_de, h=1.81, $fn=96);
            // Luva externa cilindrica lisa projetada em +z (z_placa ate z_placa + 26,0 = batente 4,0 + prof. util 22,0)
            translate([0, 0, z_placa - 0.01]) cylinder(d=luva_de, h=curva_ponta_prof + 4.01, $fn=96);
            // 2 nervuras verticais compactas (90° e 270°, x = +-2,5 -> 100% livres das abas laterais e guia vertical!)
            for (s = [0, 1]) mirror([0, s, 0]) hull() {
                translate([-2.5, r_ext - 1.0, z_placa]) cube([5.0, 5.0, 0.01]);
                translate([-2.5, r_ext - 1.0, z_placa + 12.0]) cube([5.0, 1.5, 0.01]);
            }
        }
        // Alojamento conico press-fit da ponta lisa PVC DN 50 (DI 50,10 no batente -> 50,70 na boca) + chanfro 2,0 mm!
        // Em adaptador_pvc_imp: fundo Z=12 (50,10) -> boca Z=34 (50,70), abre levemente p/ cima -> ZERO overhang!
        translate([0, 0, z_pvc_stop])
            cylinder(d1=luva_di_fundo, d2=luva_di_boca + dd_ext * 1.0, h=curva_ponta_prof + 1.0, $fn=96);
        translate([0, 0, z_pvc_stop + curva_ponta_prof - 2.0])
            cylinder(d1=luva_di_boca, d2=luva_di_boca + 4.2, h=2.1, $fn=96);
        // Passagem da bola sem degrau (placa + batente = 12,0 mm): funil suave Ø 47,5 (u_cesto_imp) -> Ø 46,45 (PVC real)!
        translate([0, 0, z_placa - pf_t - 0.1])
            cylinder(d1=d_cesto_pass, d2=di_cano, h=pf_t + 4.2, $fn=96);
        // Alojamento cego da trava M3 de seguranca (+x, DEC-032)
        translate([meia_w(pino_y) - 9, pino_y, pino_z]) rotate([0, 90, 0])
            cylinder(d=pino_d_cego, h=11, $fn=24);
        // Rasgo de pegada no topo (ajuda a puxar c/ os dedos ou passar um cordao)
        translate([0, y_u1 + 6.5, z_placa - pf_t - 1])
            hull() for (s = [-1, 1]) translate([s*9, 0, 0]) cylinder(d=4.5, h=pf_t + 2, $fn=20);
    }
}

// =====================================================================
// 6. PAINEL FRONTAL DO CESTO (XT60H + 2x RJ45 KEYSTONE + TRAVA + CONTRA-CHAPA)
// =====================================================================
module painel_rotulo(txt, x, y, tam=3.6) {
    translate([x, y, z_p_frente - 0.6]) linear_extrude(0.8)
        text(txt, size=tam, font="Liberation Sans:style=Bold", halign="center", valign="center", $fn=8);
}

// 6A. Corpo do painel v3.6 (imprime DE FRENTE na mesa PEI -> 0% overhang: poco XT60H-M + bolsos RJ45 + 2x M3 centrais!)
module painel_cesto() {
    alca_len_y = abr_w + 2*abr_p; // 9,6 mm
    z_poco_fim = z_p_frente - xt60_poco_p;              // -59,8 mm (5,8 mm retos p/ saia XT60H-M)
    z_cone_fim = z_poco_fim - xt60_cone_h;              // -61,0 mm (transicao 42,5° -> sobra 1,2 mm retentor!)
    color("#333") difference() {
        union() {
            // Corpo macico com frente 100% plana (altura inteira y_p0..y_p1) e costas curvas no cesto!
            difference() {
                intersection() {
                    translate([-painel_w/2, y_p0, z_u0 - 30])
                        cube([painel_w, y_p1 - y_p0, (z_p_frente - (z_u0 - 30))]);
                    cesto_solido(dr=20);
                }
                cesto_solido(dr=0);
            }
            // Assento traseiro plano XT60H-F (24,0 x 27,6 mm, 8,2 mm da frente) p/ anel + 2x insertos M3 + trava_xt60!
            // 100% dentro da janela PP / contra_chapa_painel (79 x 28 mm: x=-35,5..-11,5; y=y_pm+-13,8 < +-14,0)!
            translate([xt60_x - 12.0, y_pm - 13.8, z_xt_back])
                cube([24.0, 27.6, z_p_frente - z_xt_back]);
            // v3.6: Bloco de assento traseiro plano central RJ45 (x=+11,0..+19,0, y=y_pm+-13,8, z=-62,2..-54,0)
            // Comporta os 2x insertos M3 (y=y_pm+-10,2) c/ parede >= 1,6 mm em todas as direcoes e dentro da janela +-14!
            translate([rj_xc - 4.0, y_pm - 13.8, z_rj_back])
                cube([8.0, 27.6, z_p_frente - z_rj_back]);
            // Calha meia-cana Ø 11 mm (padrao 08 / DEC-040) no flanco esquerdo (-x) p/ subida do feixe ate a cabeca!
            // Face frontal exatamente em z_p_frente -> imprime 100% plana na PEI em painel_imp (ZERO suporte!)
            translate([-painel_w/2, y_pm, z_p_frente - 8.7])
                meia_cana_y_bloco(d_cabo=11.0, h_y=18.0, proj=6.5, bochecha=3.2);
        }

        // Recorta excesso traseiro atras de z_xt_back / z_rj_back p/ assentos 100% planos
        translate([xt60_x - 12.05, y_pm - 13.85, z_u0 - 30])
            cube([24.1, 27.7, z_xt_back - (z_u0 - 30)]);
        translate([rj_xc - 4.05, y_pm - 13.85, z_u0 - 30])
            cube([8.1, 27.7, z_rj_back - (z_u0 - 30)]);

        // Corte da calha meia-cana Ø 11 mm + orificios colineares 5,2 x 2,6 mm (DEC-040)
        translate([-painel_w/2, y_pm, z_p_frente - 8.7])
            meia_cana_y_corte(d_cabo=11.0, h_y=18.0, proj=6.5, bochecha=3.2);

        // --- Porta 1: XT60H-F + XT60H-M (v3.6: poco frontal 16,3x8,8 + cone 42,5° + parede retentora 1,2 mm!) ---
        // 1) Poco frontal alargado p/ saia externa do XT60H-M (15,5x8,0 -> folga +0,4/lado; prof. 5,8 mm retos)
        translate([xt60_x, y_pm, z_poco_fim])
            linear_extrude(xt60_poco_p + 0.6) xt60_poco_2d();
        // 2) Transicao conica via hull() (42,5° -> ZERO overhang na impressao de frente em Z = 0!)
        hull() {
            translate([xt60_x, y_pm, z_poco_fim - 0.02])
                linear_extrude(0.06) xt60_poco_2d();
            translate([xt60_x, y_pm, z_cone_fim - 0.02])
                linear_extrude(0.06) xt60_2d();
        }
        // 3) Parede retentora justa (14,1 x 6,6 mm, 1,2 mm de espessura ate z_xt_back) onde encosta o anel XT60H-F!
        translate([xt60_x, y_pm, z_u0 - 25])
            linear_extrude(z_cone_fim - (z_u0 - 25) + 0.04) xt60_2d();
        // 2 insertos M3 entrando por tras (-z) a partir do plano z_xt_back (-62,2; parede 3,4 mm ate o poco!)
        for (yi = xt60_ins_y)
            translate([xt60_x, yi, z_xt_back - 0.5]) cylinder(d=ins_d, h=ins_p + 0.5, $fn=20);

        // --- Portas 2 e 3: 2x RJ45 Keystone v3.6 (entrada RETA por tras + retencao frontal + trava_rj45!) ---
        for (xk = ks_xs) {
            // 1) Moldura frontal retentora (12,4 x 13,6 mm, -0,8 mm em Y): plugue entra livre, keystone NAO sai!
            translate([xk - ks_fr_w/2, y_pm + ks_fr_yoff - ks_fr_h/2, z_ks_fr - 1.0])
                cube([ks_fr_w, ks_fr_h, ks_par + 2.0]);
            // 2) Alojamento traseiro (atras de z_ks_fr = z_p_frente - 1,2 -> alarga em +Z_imp = 0% overhang!):
            //    a) Corpo principal do keystone (14,6 x 16,6 mm centrado em y_pm)
            translate([xk - ks_cav_w/2, y_pm - ks_cav_h/2, z_u0 - 30])
                cube([ks_cav_w, ks_cav_h, z_ks_fr - (z_u0 - 30)]);
            //    b) Canal estreito do gancho +Y (9,2 mm larg., ate y_pm + 12,8 mm -> comporta haste 19,7 / dente 22,1!)
            translate([xk - 4.6, y_pm + 8.0, z_u0 - 30])
                cube([9.2, 4.8, z_ks_fr - (z_u0 - 30)]);
            //    c) Alivio do batente fixo -Y (9,2 mm larg., ate y_pm - 10,4 mm)
            translate([xk - 4.6, y_pm - 10.4, z_u0 - 30])
                cube([9.2, 2.4, z_ks_fr - (z_u0 - 30)]);
            //    d) Alivio local dos batentes laterais +-X (16,8 x 10,0 mm — 100% fora dos insertos M3 em +-10,2!)
            translate([xk - 8.4, y_pm - 5.0, z_u0 - 30])
                cube([16.8, 10.0, z_ks_fr - (z_u0 - 30)]);
        }
        // 2x insertos M3 centrais p/ trava_rj45 (x = +15,0, y = y_pm +- 10,2, prof. 6,7 mm a partir de z_rj_back!)
        for (yi = rj_ins_y)
            translate([rj_xc, yi, z_rj_back - 0.5]) cylinder(d=ins_d, h=ins_p + 0.5, $fn=20);

        // --- Gravacoes permanentes em baixo-relevo (evita trocar cabo LED 5V com SINAL ESP32!) ---
        painel_rotulo("12V",   xt60_x,   y_p1 - 5.2, 3.8);
        painel_rotulo("SINAL", ks_xs[0], y_p1 - 5.2, 3.4);
        painel_rotulo("LED",   ks_xs[1], y_p1 - 5.2, 3.8);
        painel_rotulo("-", xt60_x - xt60_poco_w/2 - 2.4, y_pm, 3.6);
        painel_rotulo("+", xt60_x + xt60_poco_w/2 + 2.4, y_pm, 3.6);

        // --- 4 furos M3 escareados rentes na face frontal ---
        for (p = painel_furos) {
            translate([p[0], p[1], z_u0 - 25]) cylinder(d=m3_d, h=40, $fn=16);
            translate([p[0], p[1], z_p_frente - 1.8])
                cylinder(d1=m3_d, d2=m3_cab_esc, h=1.9, $fn=20);
        }
    }
}

// 6B. Trava traseira do XT60H-F (2x M3 em +-Y nos insertos do painel — acesso livre p/ cabeca M3 e chave!)
// Apoia 100% rente em z_xt_back (-62,2 mm) prendendo anel central + capinha (15,5 mm) dentro da janela 79 x 28 mm.
// Em trava_xt60_imp(): imprime com z_xt_back em Z = 0 -> abas M3 planas na PEI + rampa interna 44° ZERO suporte!
module trava_xt60() {
    z_tr_frente = z_xt_back;          // -62,2 mm (coplanar com o assento traseiro do painel!)
    aba_d       = 7.6;                // raio 3,8 -> chega a y_pm +-13,6 mm (< 14,0 mm da janela contra_chapa_painel!)
    aba_t       = 4.5;                // espessura das 2 abas M3 apoiadas na PEI em trava_xt60_imp
    ponte_w     = 20.8;               // parede lateral 2,5 mm em cada lado (15,8 + 2*2,5)
    ponte_h     = 12.5;               // parede sup/inf 2,2 mm (8,1 + 2*2,2 -> 3,55 mm livres ate centro M3 em +-9,8!)
    color("DarkOrange") difference() {
        union() {
            // 2 abas M3 em +-Y (y_pm +- 9,8 mm, acesso 100% livre p/ cabeca M3 Ø 6,0 mm!)
            for (yi = xt60_ins_y)
                translate([xt60_x, yi, z_tr_frente - aba_t]) cylinder(d=aba_d, h=aba_t, $fn=28);
            // Faixa de ligacao das 2 abas ao corpo da ponte em U
            translate([xt60_x - aba_d/2, xt60_ins_y[0], z_tr_frente - aba_t])
                cube([aba_d, xt60_ins_y[1] - xt60_ins_y[0], aba_t]);
            // Ponte em U abracando o anel central + capinha do XT60H-F (20,8 x 12,5 x 18,7 mm)
            translate([xt60_x - ponte_w/2, y_pm - ponte_h/2, z_tr_fundo])
                cube([ponte_w, ponte_h, z_tr_frente - z_tr_fundo]);
        }
        // Cavidade interna p/ anel central + capinha (15,8 x 8,1 mm, prof. util 15,6 mm de z_tr_frente ate z_tr_fundo + 3,1)
        translate([xt60_x, y_pm, z_tr_fundo + 3.05])
            linear_extrude(z_tr_frente - (z_tr_fundo + 3.05) + 0.5)
                xt60_2d(w=xt60_anel_w, h=xt60_anel_h, c=xt60_anel_ch);
        // Transicao interna 44° (<= 45° em X e 23° em Y) da cavidade 15,8x8,1 ate o rasgo 10x5,5 -> ZERO overhang no topo!
        hull() {
            translate([xt60_x, y_pm, z_tr_fundo + 3.05])
                linear_extrude(0.1) xt60_2d(w=xt60_anel_w, h=xt60_anel_h, c=xt60_anel_ch);
            translate([xt60_x - 5.0, y_pm - 2.75, z_tr_fundo + 0.05])
                cube([10.0, 5.5, 0.1]);
        }
        // Saida dos 2 fios 16 AWG no fundo da trava (10,0 x 5,5 mm)
        translate([xt60_x - 5.0, y_pm - 2.75, z_tr_fundo - 1.0]) cube([10.0, 5.5, 1.5]);
        // Rasgo lateral DEC-040 (5,2 x 2,6 mm nas paredes +-x p/ amarrar fios 16 AWG c/ abracadeira)
        translate([xt60_x - ponte_w/2 - 1.0, y_pm - abr_w/2, z_tr_fundo + 4.0])
            cube([ponte_w + 2.0, abr_w, abr_h]);
        // 2 furos passantes M3 nas abas +-Y
        for (yi = xt60_ins_y)
            translate([xt60_x, yi, z_tr_frente - aba_t - 1.0]) cylinder(d=m3_d, h=aba_t + 2.0, $fn=20);
    }
}

// 6B-2. Trava traseira parafusada dos 2x RJ45 Keystone (v3.6 — 2x M3 x 20 mm DIN 912, ZERO cola, ZERO suporte!)
// Imprime com a placa traseira plana (z_rj_tr_back = -90,6 mm) apoiada em Z = 0 -> coluna central sobe em +Z!
//   - Placa traseira (39,0 x 19,6 x 3,2 mm): segura costas dos 2 keystones em z = -87,4 mm;
//     2 recortes 12,4 x 14,4 mm centrados em y_pm sobrepoem 0,9 mm nas 4 bordas da carcaca 14,2x16,2!
//   - Coluna central em "I/osso":
//       * Alma central 6,0 mm (x = +12,0..+18,0) -> 100% livre dos corpos (+10,6/+19,4) e dos batentes +-X (+11,6/+18,4)!
//       * Chefes traseiros Ø 9,4 mm (z = -90,6..-73,2, 5 mm atras da contra-chapa!) p/ poco M3 Ø 6,2 mm (parede 1,60 mm!)
//       * Chefes frontais 7,6 x 27,0 mm (z = -73,2..-62,2, dentro da janela +-14,0!) p/ furo passante Ø 3,4 mm (parede >= 1,6 mm!)
//       * Estreita ao subir em +Z_imp + cone interno 41,2° (Ø 6,2 -> Ø 3,4) -> 0,00% OVERHANG!
//       * Poco termina em z = -76,2 mm -> parafuso M3 x 20 mm DIN 912 engata 6,3 mm no inserto M3 (6,7 mm)!
module trava_rj45() {
    z_poco_end = z_rj_tr_back + 14.4;   // -76,2 mm (14,4 mm poco reto -> M3x20 entra 6,3 mm no inserto!)
    z_cone_end = z_poco_end + 1.6;      // -74,6 mm (cone 41,2° de Ø 6,2 -> Ø 3,4 mm -> 0% overhang!)
    z_step_col = z_rj_tr_back + 17.4;   // -73,2 mm (5,3 mm atras da contra-chapa em x=15 -> transicao suave!)
    poco_d     = 6.2;                   // folga +0,7 mm p/ cabeca cilindrica DIN 912 M3 (Ø 5,5 mm)
    chefe_tr_d = 9.4;                   // parede (9,4 - 6,2)/2 = 1,60 mm; dist. quina keystone = 4,88 > 4,70!
    rec_w      = 12.4;                  // recorte traseiro passante (sobrepoe 0,9 mm/lado na carcaca 14,2)
    rec_h      = 14.4;                  // recorte traseiro passante (sobrepoe 0,9 mm/lado na carcaca 16,2)
    color("MediumSeaGreen") difference() {
        union() {
            // 1) Placa traseira plana (z = -90,6..-87,4, 3,2 mm -> base Z = 0 na PEI!)
            translate([0, 0, z_rj_tr_back])
                linear_extrude(rj_tr_placa_t + 0.02)
                    union() {
                        // Corpo principal cobrindo ambos os keystones (x = -4,5..+34,5; y = y_pm +- 9,8)
                        translate([-4.5, y_pm - 9.8])
                            offset(r=1.5) offset(r=-1.5)
                                square([39.0, 19.6]);
                        // Extensao central abracando os 2 chefes M3 traseiros (Ø 9,4 em y_pm +- 10,2)
                        hull() {
                            for (yi = rj_ins_y)
                                translate([rj_xc, yi]) circle(d=chefe_tr_d, $fn=32);
                        }
                    }

            // 2) Secao traseira da coluna central (z = -87,4..-73,2, atras da contra-chapa!):
            //    2 chefes Ø 9,4 mm (parede 1,60 mm ao redor do poco Ø 6,2) + alma central 6,0 mm!
            translate([0, 0, z_ks_tras - 0.02])
                linear_extrude((z_step_col - z_ks_tras) + 0.04)
                    union() {
                        // Alma central 6,0 mm (x = +12,0..+18,0) 100% livre dos corpos e batentes +-X!
                        translate([rj_xc - 3.0, rj_ins_y[0]])
                            square([6.0, rj_ins_y[1] - rj_ins_y[0]]);
                        // 2 chefes traseiros Ø 9,4 mm centrados nos M3 (folga 0,18 mm dos keystones!)
                        for (yi = rj_ins_y)
                            translate([rj_xc, yi]) circle(d=chefe_tr_d, $fn=32);
                    }

            // 3) Secao frontal da coluna central (z = -73,2..-62,2, encosta no assento plano z_rj_back!):
            //    Estreita p/ dentro (0% overhang!) cabendo 100% dentro da janela PP +-14,0 (y = y_pm +- 13,5)
            //    e com cintura 6,0 mm (x = +12,0..+18,0) 100% livre dos batentes laterais +-X (-66,6..-65,2)!
            translate([0, 0, z_step_col - 0.02])
                linear_extrude((z_rj_back - z_step_col) + 0.02)
                    union() {
                        // Alma/cintura 6,0 mm (0,40 mm livre dos batentes laterais +-X em +11,6 e +18,4!)
                        translate([rj_xc - 3.0, rj_ins_y[0]])
                            square([6.0, rj_ins_y[1] - rj_ins_y[0]]);
                        // 2 chefes frontais (7,6 x 6,6 mm, y = y_pm +- 13,5 < +-14,0 janela PP; parede >= 1,6 mm!)
                        for (sy = [-1, 1]) {
                            yc = y_pm + sy * 10.2;
                            translate([rj_xc - 3.8, yc - 3.3])
                                offset(r=1.0) offset(r=-1.0)
                                    square([7.6, 6.6]);
                        }
                    }
        }

        // 2 recortes passantes na placa traseira (12,4 x 14,4 mm centrados em y_pm -> plugue entra em qq lado!)
        for (xk = ks_xs)
            translate([xk - rec_w/2, y_pm - rec_h/2, z_rj_tr_back - 1.0])
                cube([rec_w, rec_h, rj_tr_placa_t + 2.0]);

        // 2x furos M3 passantes (Ø 3,4) + pocos rebaixados DIN 912 (Ø 6,2) + cone 41,2° (ZERO overhang!)
        for (yi = rj_ins_y) {
            // Furo passante Ø 3,4 mm (mesmo $fn=28 do cone p/ transicao limpa sem residuo!)
            translate([rj_xc, yi, z_rj_tr_back - 1.0])
                cylinder(d=m3_d, h=(z_rj_back - z_rj_tr_back) + 2.0, $fn=28);
            // Poco rebaixado Ø 6,2 mm vindo da face traseira Z = 0 ate z = -76,2 mm
            translate([rj_xc, yi, z_rj_tr_back - 0.2])
                cylinder(d=poco_d, h=(z_poco_end - z_rj_tr_back) + 0.22, $fn=28);
            // Cone interno 41,2° (Ø 6,2 -> Ø 3,4 em 1,6 mm -> 0,00% overhang na A1!)
            translate([rj_xc, yi, z_poco_end - 0.02])
                cylinder(d1=poco_d, d2=m3_d, h=(z_cone_end - z_poco_end) + 0.04, $fn=28);
        }
    }
}

// 6C. Contra-chapa interna do painel (porcas M3 capturadas planas, 100% rente a parede interna conica do cesto!)
module contra_chapa_painel() {
    cc_t = 3.8;
    color("SteelBlue") difference() {
        union() {
            intersection() {
                translate([-painel_w/2, y_p0, z_u0 - 45]) cube([painel_w, y_p1 - y_p0, 45]);
                difference() {
                    cesto_solido(dr=-cesto_par);
                    cesto_solido(dr=-cesto_par - cc_t);
                }
            }
            // 4 ressaltos planos perpendiculares a Z p/ porcas M3 capturadas
            intersection() {
                cesto_solido(dr=-cesto_par);
                for (p = painel_furos) {
                    z_in = z_in_parede(p[0], p[1]) - cc_t - 1.5;
                    translate([p[0], p[1], z_in]) cylinder(d=10.0, h=14.0, $fn=24);
                }
            }
        }
        // Janela central (79 x 28 mm) — mesmo recorte a fazer na parede PP do cesto!
        translate([-39.5, y_pm - 14.0, z_u0 - 45]) cube([79.0, 28.0, 50.0]);
        // 4 furos M3 + nichos sextavados M3 capturados
        for (p = painel_furos) {
            z_in = z_in_parede(p[0], p[1]) - cc_t - 1.5;
            translate([p[0], p[1], z_in - 2]) cylinder(d=m3_d, h=25, $fn=16);
            translate([p[0], p[1], z_in - 0.1]) cylinder(d=m3_porca_d, h=m3_porca_h + 0.1, $fn=6);
        }
    }
}

// =====================================================================
// 7. REFERENCIAS VISUAIS (CESTO REAL + 4 RESSALTOS, MESA, CURVA PVC, LAMINA)
// =====================================================================
// 4 ressaltos internos reais (1,5 x 3,5 mm de y_fundo ate y_mdf_inf = -31 mm em 45/135/225/315°)
module ref_ressaltos_cesto() {
    color("Silver", 0.70)
    translate([0, 0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0])
        for (ang = [45, 135, 225, 315]) rotate([0, 0, ang])
            intersection() {
                translate([0, 0, y_fundo])
                    cylinder(r1 = r_ext_y(y_fundo) - cesto_par + 0.2,
                             r2 = r_ext_y(y_mdf_inf) - cesto_par + 0.2,
                             h = y_mdf_inf - y_fundo, $fn = 120);
                difference() {
                    translate([r_ext_y(y_fundo) - cesto_par - 8, -0.75, y_fundo])
                        cube([20, 1.5, y_mdf_inf - y_fundo]);
                    translate([0, 0, y_fundo - 1])
                        cylinder(r1 = r_ext_y(y_fundo) - cesto_par - 3.5,
                                 r2 = r_ext_y(y_mdf_inf) - cesto_par - 3.5,
                                 h = y_mdf_inf - y_fundo + 2, $fn = 120);
                }
            }
}

module ref_cesto_e_mesa(opaco=false) {
    // Parede do cesto real (de y_fundo = -256 ate +140, cone 0,66°, parede 2,1 mm)
    color("WhiteSmoke", opaco ? 1.0 : 0.30) difference() {
        cesto_solido(dr=0, y0=y_fundo, y1=140, fn=120);
        cesto_solido(dr=-cesto_par, y0=y_fundo - 1, y1=141, fn=120);
        // Furo de saida Ø 50
        translate([0, 0, z_u0 - 40]) cylinder(d=furo_cesto_d, h=60, $fn=64);
        // Janela do painel frontal (79 x 28 mm)
        translate([-39.5, y_pm - 14.0, z_u0 - 40]) cube([79.0, 28.0, 60]);
    }
    ref_ressaltos_cesto();
    // Tampo da mesa de tenis de mesa em y = y_fundo (-256 mm)
    color("#1e5b88", 0.35) translate([-180, y_fundo - 18, -240]) cube([360, 18, 520]);
}

// Referencia visual fiel da curva 90° PVC esgoto DN 50 (Ponta x Bolsa — medicao real 22/12/2026: DE 50,6 / DI 46,45):
// Local: ponta lisa (DE 50,6 / DI 46,45) encosta no batente da luva em z = 0, entra em z = 0..curva_ponta_prof (+z),
// curva 90° vira para +y e termina na BOLSA femea que recebe o cano vertical DN 50!
// Para a curva superior em u_cano (ponta em -z, vira p/ -y), basta aplicar rotate([180, 0, 0]).
// d_ponta permite isolar a interferencia intencional (press-fit 50,7->50,1 mm) apenas no trecho reto dentro da luva
// nos testes CGAL, mantendo o trecho curvo 90° e a bolsa no DE real (de_cano = 50,6 mm)!
module ref_curva_pvc90(cano_vert_h=110, d_ponta=de_cano) {
    R = curva_r_centro;
    p = curva_ponta_prof;
    // 1) Ponta reta (d_ponta / DI 46,45) + trecho curvo 90° (DE real 50,6 / DI 46,45)
    color("WhiteSmoke", 0.80) {
        difference() {
            cylinder(d=d_ponta, h=p + 0.2, $fn=64);
            translate([0, 0, -1]) cylinder(d=di_cano, h=p + 2.2, $fn=64);
        }
        translate([0, R, p]) rotate([0, -90, 0]) rotate([0, 0, -90])
            rotate_extrude(angle=90, $fn=48)
                translate([R, 0]) difference() {
                    circle(d=de_cano, $fn=48);
                    circle(d=di_cano, $fn=48);
                }
        // 2) Bolsa femea (DE ~56,5) na extremidade vertical onde entra o cano DN 50
        translate([0, R - 0.2, p + R]) rotate([-90, 0, 0]) difference() {
            union() {
                cylinder(d=curva_bolsa_de, h=curva_bolsa_h, $fn=64);
                translate([0, 0, curva_bolsa_h - 6]) cylinder(d=curva_bolsa_de + 3.0, h=6, $fn=64);
            }
            translate([0, 0, -1]) cylinder(d=de_cano + 0.4, h=curva_bolsa_h + 2, $fn=64);
        }
    }
    // 3) Trecho do cano vertical PVC DN 50 encaixado dentro da bolsa
    if (cano_vert_h > 0)
        color("Gainsboro", 0.60)
            translate([0, R + 2, p + R]) rotate([-90, 0, 0]) difference() {
                cylinder(d=de_cano, h=cano_vert_h, $fn=64);
                translate([0, 0, -1]) cylinder(d=di_cano, h=cano_vert_h + 2, $fn=64);
            }
}

// Envelope fiel da aba da lamina de saida (12_lamina_v1.scad: angle 13..38 deg, z_disco = 24,5..78 -> y = -0,5..+53)
module ref_aba_lamina_env() {
    r0 = r_ext_y(-0.5) - cesto_par;
    r1 = r_ext_y(53.0) - cesto_par;
    color("MediumSeaGreen", 0.7)
    translate([0, 0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0])
        rotate([0, 0, 90 - 38]) // angle 13..38 a partir de +Z (+90° no plano XY apos rotX(-90))
            rotate_extrude(angle=38 - 13, $fn=120)
                polygon([[r0 - 4.0, -0.5], [r0, -0.5], [r1, 53.0], [r1 - 4.0, 53.0]]);
}

// Referencias visuais/CGAL fieis dos conectores reais do painel v3.6 (medicoes paquimetro 29/12/2026)
// 1) XT60H-F (femea de painel): bico 13,8x6,3x8,3, anel central 15,4x7,7x3,8, capinha traseira (comp. total 23,7 mm)
module ref_xt60h_f() {
    translate([xt60_x, y_pm, z_xt_back]) {
        color("Gold") union() {
            // Bico frontal saindo da parede retentora ate rente a face frontal (z_xt_back..z_xt_back+8,3)
            linear_extrude(8.3) xt60_2d(w=13.8, h=6.3, c=2.0);
            // Anel central travado atras da parede retentora (z_xt_back-3,8..z_xt_back)
            translate([0, 0, -3.8]) linear_extrude(3.8) xt60_2d(w=15.4, h=7.7, c=2.2);
        }
        // Capinha traseira cinza (z_xt_back-15,4..z_xt_back-3,8 -> total 23,7 mm)
        color("SlateGray")
            translate([0, 0, -15.4]) linear_extrude(11.6) xt60_2d(w=14.6, h=7.4, c=2.0);
    }
}

// 2) XT60H-M (macho plugado no poco frontal!): saia externa real 15,5 x 8,0 x 12,0 mm + capinha traseira
// insercao = quanto a saia entra atras de z_p_frente (padrao 6,0 mm dentro do poco frontal v3.6!)
module ref_xt60h_m(insercao=6.0) {
    z_ponta = z_p_frente - insercao;
    translate([xt60_x, y_pm, z_ponta]) {
        // Saia externa amarela real (15,5 x 8,0 x 12,0 mm) que abraca o bico do XT60H-F por fora!
        color("Gold") difference() {
            linear_extrude(12.0) xt60_2d(w=15.5, h=8.0, c=2.2);
            translate([0, 0, -0.5]) linear_extrude(8.5) xt60_2d(w=13.9, h=6.4, c=2.0);
        }
        // Capinha cinza do cabo de entrada 12V
        color("DimGray")
            translate([0, 0, 12.0]) linear_extrude(11.5) xt60_2d(w=14.6, h=7.4, c=2.0);
    }
}

// 3) Acoplador RJ45 Keystone Cat6 real v3.6 (corpo 14,2x16,2x32,2; haste 19,7; dente 22,1; batentes +-X 16,2 em 11,4)
// Posicionado em (xk, y_pm, z_ks_fr). folga_cgal recua 0,05 mm apenas nas 2 faces de encosto (frente/costas).
module ref_keystone_v36(xk, folga_cgal=0.0) {
    bw = 14.2; bh = 16.2;
    z0 = -ks_len_real + folga_cgal;
    z1 = -folga_cgal;
    translate([xk, y_pm, z_ks_fr]) color("Ivory") {
        // Corpo 14,2 x 16,2 x 32,2 mm com cavidades das 2 portas RJ45
        difference() {
            translate([-bw/2, -bh/2, z0]) cube([bw, bh, z1 - z0]);
            for (zf = [-11.5, -ks_len_real - 0.5]) {
                translate([-5.9, -4.6, zf]) cube([11.8, 8.2, 12.0]);
                translate([-3.1,  3.2, zf]) cube([6.2,  2.8, 12.0]);
            }
        }
        // Batente fixo inferior (-Y): proj. 1,2 mm (y = -8,1..-9,3), z = -8,2..-7,0
        translate([-3.0, -bh/2 - 1.2, -8.2]) cube([6.0, 1.4, 1.2]);
        // Gancho elastico superior (+Y): haste 19,7 mm (y = +11,6) + dente 22,1 mm (y = +12,0)
        hull() {
            translate([-3.0, bh/2 - 0.4, -12.8]) cube([6.0, 3.8, 1.4]);
            translate([-3.0, bh/2 - 0.2, -8.2])  cube([6.0, 4.0, 0.8]);
            translate([-3.0, bh/2 - 0.2, -3.4])  cube([6.0, 1.4, 0.4]);
        }
        // 2 batentes laterais perpendiculares (+-X): larg. total 16,2 mm, alt. 8,0 mm, z = -11,4..-10,0
        for (sx = [-1, 1]) {
            x0 = sx > 0 ? (bw/2 - 0.2) : (-bw/2 - 1.0);
            translate([x0, -4.0, -11.4]) cube([1.2, 8.0, 1.4]);
        }
    }
}

// Sobrescreve suporte_u() generico de 06_mira_b.scad para evitar duplicacao em cena_b()!
module suporte_u() { u_cesto_def(); }

// =====================================================================
// 8. ORIENTACOES DE IMPRESSAO (CENTRALIZADAS EM (0,0,0), ZERO SUPORTE)
// =====================================================================
// u_cesto imprime EM PE (y = y_cesto_bot em Z = 0): canal em cunha 100% aberto/limpo sem suporte interno; apenas suporte externo 12,5 mm na placa!
module u_cesto_imp()             { translate([0, -53, -y_cesto_bot]) rotate([90, 0, 0]) u_cesto_def(); }
module contra_chapas_imp() {
    translate([-38, -68, -31])          rotate([90, 0, 0]) contra_chapa_sup();
    // contra_chapa_inf imprime DE PONTA-CABECA sobre a prateleira plana y = y_mdf_inf (-31 mm) -> ZERO suporte!
    translate([ 38,  72, y_mdf_inf])    rotate([-90, 0, 0]) contra_chapa_inf();
}
module u_cano_trilho_imp()       { translate([0, -51, -y_u0]) rotate([90, 0, 0]) u_cano_trilho(); }
module u_cano_luva_imp()         { translate([0, -2.5, z_u0]) rotate([180, 0, 0]) u_cano_luva(); }
module adaptador_pvc_imp()       { translate([0, -6.5, -(z_placa - pf_t)]) adaptador_u_pvc50(); }
module painel_imp()              { translate([0, y_pm, z_p_frente]) rotate([180, 0, 0]) painel_cesto(); }
// trava_xt60_imp apoia z_xt_back plano em Z = 0 -> 2 abas M3 planas na PEI + rampa interna 44° ZERO suporte!
module trava_xt60_imp()          { translate([-xt60_x, y_pm, z_xt_back]) rotate([180, 0, 0]) trava_xt60(); }
// trava_rj45_imp apoia a placa traseira plana (z_rj_tr_back = -90,6) em Z = 0 -> coluna sobe em +Z, ZERO suporte!
module trava_rj45_imp()          { translate([-rj_xc, -y_pm, -z_rj_tr_back]) trava_rj45(); }
module contra_chapa_painel_imp() { translate([0, -70, -y_p0]) rotate([90, 0, 0]) contra_chapa_painel(); }

// =====================================================================
// 9. SELETORES DE VISUALIZACAO, IMPRESSAO E TESTES DE COLISAO
// =====================================================================
// --- Pecas individuais no referencial do pivo ---
if (peca == "u_cesto")             u_cesto_def();
if (peca == "contra_chapas")       contra_chapas_cesto();
if (peca == "u_cano")              u_cano_def();
if (peca == "u_cano_trilho")       u_cano_trilho();
if (peca == "u_cano_luva")         u_cano_luva();
if (peca == "adaptador_pvc")       adaptador_u_pvc50();
if (peca == "painel")              painel_cesto();
if (peca == "trava_xt60")          trava_xt60();
if (peca == "trava_rj45")          trava_rj45();
if (peca == "contra_chapa_painel") contra_chapa_painel();

// --- Montagens completas ---
if (peca == "montagem_mesa") de_lado2() {
    no_pivo() {
        ref_cesto_e_mesa();
        contra_chapas_cesto();
        painel_cesto();
        trava_xt60();
        trava_rj45();
        contra_chapa_painel();
    }
    // Cabeca + Mira B + Colar Hibrido B reais de 07_mira_b125r.scad (ja inclui u_cesto_def via suporte_u!)
    cena_b();
}

if (peca == "montagem_chao") de_lado2() no_pivo() {
    ref_cesto_e_mesa();
    u_cesto_def();
    contra_chapas_cesto();
    painel_cesto();
    trava_xt60();
    trava_rj45();
    contra_chapa_painel();
    adaptador_u_pvc50();
    // Curva 90° inferior encaixada dentro da luva externa do adaptador, encostando no batente em z_placa + 4,0!
    translate([0, 0, z_placa + 4.0]) ref_curva_pvc90(cano_vert_h=120);
}

if (peca == "montagem_cano") de_lado2() no_pivo() {
    u_cano_def();
    // Curva 90° superior encaixada dentro da luva externa de u_cano_luva, encostando no batente em z_u0 - luva_flange_t!
    translate([0, 0, z_u0 - luva_flange_t]) rotate([180, 0, 0]) ref_curva_pvc90(cano_vert_h=120);
    placa_cunha();
}

// Vista dedicada do painel v3.6 com TODOS os conectores reais plugados (XT60H-F + XT60H-M + 2x RJ45 + travas!)
if (peca == "montagem_painel_conectores") rotate([90, 0, 0]) translate([0, -y_pm, -z_p_frente]) {
    painel_cesto();
    trava_xt60();
    trava_rj45();
    contra_chapa_painel();
    ref_xt60h_f();
    ref_xt60h_m(insercao=6.0);
    for (xk = ks_xs) ref_keystone_v36(xk);
}

if (peca == "explodido_item4") de_lado2() no_pivo() {
    translate([0, 0, -65]) { contra_chapas_cesto(); contra_chapa_painel(); }
    translate([0, 0, -28]) { trava_xt60(); trava_rj45(); }
    u_cesto_def();
    painel_cesto();
    translate([0, 0,  60]) adaptador_u_pvc50();
    translate([0, 0, 170]) u_cano_luva();
    translate([0, 0, 215]) u_cano_trilho();
}

if (peca == "corte_mesa") de_lado2() no_pivo() difference() {
    union() {
        ref_cesto_e_mesa(opaco=true);
        u_cesto_def();
        contra_chapas_cesto();
        placa_cunha();
        painel_cesto();
        trava_xt60();
        trava_rj45();
        contra_chapa_painel();
    }
    translate([0, -250, -300]) cube([250, 500, 500]);
}

if (peca == "corte_chao") de_lado2() no_pivo() difference() {
    union() {
        ref_cesto_e_mesa(opaco=true);
        u_cesto_def();
        contra_chapas_cesto();
        adaptador_u_pvc50();
        translate([0, 0, z_placa + 4.0]) ref_curva_pvc90(cano_vert_h=90);
    }
    translate([0, -250, -300]) cube([250, 500, 500]);
}

if (peca == "corte_cano") de_lado2() no_pivo() difference() {
    union() {
        u_cano_def();
        translate([0, 0, z_u0 - luva_flange_t]) rotate([180, 0, 0]) ref_curva_pvc90(cano_vert_h=90);
        placa_cunha();
    }
    translate([0, -250, -300]) cube([250, 500, 500]);
}

if (peca == "corte_painel") rotate([90, 0, 0]) translate([0, -y_pm, -z_p_frente]) difference() {
    union() {
        painel_cesto();
        trava_xt60();
        trava_rj45();
        contra_chapa_painel();
        ref_xt60h_f();
        ref_xt60h_m(insercao=6.0);
        for (xk = ks_xs) ref_keystone_v36(xk);
    }
    translate([-100, y_pm, -200]) cube([200, 100, 200]);
}

// --- Pecas individuais orientadas p/ fatiar no Bambu Studio (z = 0, ZERO suporte) ---
if (peca == "u_cesto_imp")             u_cesto_imp();
if (peca == "contra_chapas_imp")       contra_chapas_imp();
if (peca == "u_cano_trilho_imp")       u_cano_trilho_imp();
if (peca == "u_cano_luva_imp")         u_cano_luva_imp();
if (peca == "adaptador_pvc_imp")       adaptador_pvc_imp();
if (peca == "painel_imp")              painel_imp();
if (peca == "trava_xt60_imp")          trava_xt60_imp();
if (peca == "trava_rj45_imp")          trava_rj45_imp();
if (peca == "contra_chapa_painel_imp") contra_chapa_painel_imp();

// --- Bandejas prontas para Bambu Lab A1 (todas cabem folgadas em 240 x 240 mm) ---
if (peca == "bandeja_cesto") {
    translate([-58,  55, 0]) u_cesto_imp();
    translate([ 56,  52, 0]) painel_imp();
    translate([-62,   6, 0]) trava_xt60_imp();
    translate([ 14,   2, 0]) contra_chapas_imp();
    translate([  0, -52, 0]) contra_chapa_painel_imp();
}
if (peca == "bandeja_chao") {
    translate([-55,  50, 0]) u_cano_trilho_imp();
    translate([ 55,  50, 0]) u_cano_luva_imp();
    translate([  0, -52, 0]) adaptador_pvc_imp();
}

// =====================================================================
// 10. BATERIA DE TESTES DE COLISAO (CADA INTERSECAO DEVE RETORNAR VAZIO)
// =====================================================================
// 1) placa_cunha real (06_mira_b) dentro de u_cesto_def (posicao nominal y = 0)
if (peca == "t_placa_u")        intersection() { u_cesto_def(); placa_cunha(); }
// 2) adaptador_u_pvc50 dentro de u_cesto_def (posicao nominal e deslizando em +y)
if (peca == "t_adaptador_u")    intersection() { u_cesto_def(); union() { adaptador_u_pvc50(); translate([0, 25, 0]) adaptador_u_pvc50(); translate([0, 50, 0]) adaptador_u_pvc50(); } }
// 3) Curva 90° PVC DN 50 (DE 50,6) encaixada no adaptador contra u_cesto_def (nominal e deslizando em +y)
if (peca == "t_curva_u_cesto")  intersection() { u_cesto_def(); union() { translate([0, 0, z_placa + 4.0]) ref_curva_pvc90(cano_vert_h=80); translate([0, 25, z_placa + 4.0]) ref_curva_pvc90(cano_vert_h=80); translate([0, 50, z_placa + 4.0]) ref_curva_pvc90(cano_vert_h=80); } }
// 4) Encaixe da curva 90° PVC na luva de adaptador_u_pvc50 (afasta 0,05 mm batente z_placa+4,0):
//    aperto 50,7->50,1 mm nos 22 mm da luva e interferencia intencional (press-fit p/ cola CA), por isso
//    d_ponta = luva_di_fundo - 0,05 (50,05 mm) testa o cilindro inserido enquanto trecho curvo/bolsa seguem em DE 50,6 real!
if (peca == "t_curva_adaptador") intersection() { adaptador_u_pvc50(); translate([0, 0, z_placa + 4.0 + 0.05]) ref_curva_pvc90(cano_vert_h=0, d_ponta=luva_di_fundo - 0.05); }
// 5) Encaixe da curva 90° PVC na luva de u_cano_luva (afasta 0,05 mm batente z_fl0):
//    mesma regra: interferencia intencional (press-fit 50,7->50,1 mm) isolada em d_ponta; curva/bolsa em DE 50,6 real!
if (peca == "t_curva_u_cano")    intersection() { u_cano_def(); translate([0, 0, z_u0 - luva_flange_t - 0.05]) rotate([180, 0, 0]) ref_curva_pvc90(cano_vert_h=0, d_ponta=luva_di_fundo - 0.05); }
// 6) Colar Hibrido B (giro +-30) contra u_cesto_def (incluindo aba inferior + alca DEC-040)
if (peca == "t_colar_u_cesto")  intersection() { em_giro(giro) no_pivo() colar_c(); no_pivo() u_cesto_def(); }
// 7) Colar Hibrido B (giro +-30) contra u_cano_def (trilho + luva + alcas DEC-040)
if (peca == "t_colar_u_cano")   intersection() { em_giro(giro) no_pivo() colar_c(); no_pivo() u_cano_def(); }
// 8) Colar Hibrido B + cabeca inclinada contra painel_cesto
if (peca == "t_colar_painel")   intersection() { union() { em_giro(giro) no_pivo() colar_c(); em_giro(giro) cab_t_hb(tilt); } no_pivo() painel_cesto(); }
// 9) Cabeca inclinada (tilt = +32° p/ baixo) contra o tampo da mesa em y = -180 (DEC-034)
if (peca == "t_cabeca_mesa")    intersection() { em_giro(giro) cab_t_hb(tilt); no_pivo() translate([-200, y_fundo - 18, -260]) cube([400, 18, 520]); }
// 10) Cabo F (06_mira_b) contra u_cesto_def
if (peca == "t_caboF_u_cesto")  intersection() { no_pivo() trilha(cabo_F); no_pivo() u_cesto_def(); }
// 11) Contra-chapa superior contra a aba da lamina de saida (12_lamina_v1.scad, angle >= 13°)
if (peca == "t_lamina_contra")  intersection() { contra_chapa_sup(); ref_aba_lamina_env(); }
// 12) Encaixe entre as 2 pecas de u_cano (afasta 0,05 mm apenas face coplanar nominal em z_u0)
if (peca == "t_u_cano_pecas")   intersection() { translate([0, 0, 0.05]) u_cano_trilho(); u_cano_luva(); }
// 13) Encaixe trava_xt60 atras de painel_cesto (afasta 0,05 mm em z_xt_back) + livre dentro da janela 79x28 de contra_chapa_painel!
if (peca == "t_trava_painel")   intersection() { union() { painel_cesto(); contra_chapa_painel(); } translate([0, 0, -0.05]) trava_xt60(); }
// 13B) v3.6: Encaixe trava_rj45 atras de painel_cesto (afasta 0,05 mm em -z) vs painel + contra_chapa + trava_xt60 + parede PP real!
if (peca == "t_trava_rj45_painel") intersection() {
    translate([0, 0, -0.05]) trava_rj45();
    union() {
        painel_cesto();
        contra_chapa_painel();
        trava_xt60();
        difference() {
            cesto_solido(dr=0, y0=y_fundo, y1=140, fn=120);
            cesto_solido(dr=-cesto_par, y0=y_fundo - 1, y1=141, fn=120);
            translate([-39.5, y_pm - 14.0, z_u0 - 40]) cube([79.0, 28.0, 60]);
        }
    }
}
// 13C) v3.6: 2x ref_keystone_v36 (recuo 0,05 mm apenas faces frente/costas) vs painel_cesto + trava_rj45!
if (peca == "t_rj45_conectores") intersection() {
    union() { for (xk = ks_xs) ref_keystone_v36(xk, folga_cgal=0.05); }
    union() { painel_cesto(); trava_rj45(); }
}
// 13D) v3.6: XT60H-M (saia real 15,5 x 8,0 mm plugada 6,0 mm no poco frontal!) vs painel_cesto!
if (peca == "t_xt60_macho_painel") intersection() {
    ref_xt60h_m(insercao=6.0);
    painel_cesto();
}
// 14) Contra-chapa inferior + contra-chapa painel contra os 4 ressaltos internos em 45/135/225/315° (DEC-052)
if (peca == "t_dentes_contra")  intersection() { union() { contra_chapa_inf(); contra_chapa_painel(); } ref_ressaltos_cesto(); }
// 15) Todas as contra-chapas internas contra a parede do cesto (garante ZERO ressalto/orelha invadindo o PP!)
if (peca == "t_contra_painel_cesto") intersection() {
    union() { contra_chapa_sup(); contra_chapa_inf(); contra_chapa_painel(); }
    difference() { cesto_solido(dr=5); cesto_solido(dr=-cesto_par + 0.02); }
}
