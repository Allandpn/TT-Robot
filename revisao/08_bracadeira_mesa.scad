// =====================================================================
// Robo de tenis de mesa - BRACADEIRA DUPLA DA MESA (Modo Chao)
// Versao 2.0 — 04/12/2026
// Revisao v2 (corpo plano uniforme sem "bico de pato", manipulos em cima):
//   - Corpo PLANO e robusto de altura uniforme (sem degrau nem nervuras
//     externas), imprimivel 100% SEM SUPORTES na Bambu Lab A1:
//       * bracadeira_cima  (h = 24 mm): fixa no cano PVC DN 50 por
//         colar bipartido traseiro com 1x parafuso M6 x 40 + porca M6
//         sextavada embutida; topo 100% plano para apoio dos 2 manipulos.
//       * bracadeira_baixo (h = 20 mm): deslizavel no cano PVC DN 50,
//         com 2 porcas M6 sextavadas capturadas em fendas laterais
//         (10 mm de PETG macico acima da porca -> impossivel arrancar).
//   - 2 manipulos M6 x 110 mm entram POR CIMA (acesso ergonomico; sobra
//     da haste fica oculta sob a mesa), afastados em x = +-46 mm para
//     garantir folga livre de 24,7 mm ate o cano PVC (cabe volante ate
//     Ø 44 mm com espaco p/ dedos).
//   - 2 calhas meia-cana (Ø 14 mm) nas laterais traseiras com orificios
//     colineares padrao DEC-040 (abracadeira nylon 2,5-3,6 mm) alinhadas
//     nas duas pecas para guiar e prender o chicote junto ao cano PVC.
//   - Mesa fixa (Klopf 1084): basta afrouxar 3-4 voltas e deslizar a
//     bracadeira para tras pela borda da mesa.
//   - Curso util: atende espessura total de 15 a 64 mm na haste 110 mm.
// Unidades: mm.
// peca: "montagem" | "explodido" | "corte" | "cima" | "baixo" | "bandeja"
// =====================================================================

peca = "montagem";

/* [Cano PVC DN 50 (NBR 5688: DE 50,7 mm — conferir em medicoes-reais.md)] */
cano_de      = 50.8;    // diametro externo do PVC DN 50 (50,7 + 0,1 folga ajuste c/ fenda traseira)
folga_desl   = 0.6;     // folga extra na peca deslizavel de baixo (Ø 51,4 mm)

/* [Mesa Klopf 1084 (medido 19/11/2026)] */
tampo_esp    = 18;      // tampo MDF 18 mm
saia_h       = 42;      // altura total na borda (conferir se 42 inclui tampo ou soma 18+42=60)
saia_esp     = 30;      // profundidade da saia sob a borda
feltro_t     = 2.0;     // espessura da fita de feltro adesiva
rebaixo_felt = 0.0;     // rebaixo opcional p/ feltro (0 = face 100% plana, zero ponte na impressao)

/* [Manipulos M6 x 110 mm (em cima) e porcas M6 capturadas (embaixo)] */
m6_pass      = 6.6;     // furo passante M6
m6_haste_l   = 110;     // comprimento util da haste roscada do manipulo
manipulo_d   = 38;      // diametro estimado da cabeca/volante do manipulo (conferir no paquimetro)
manipulo_h   = 22;      // altura visual do volante
m6_x_off     = 46;      // meia-distancia lateral entre os 2 manipulos (92 mm entre centros)
m6_y_pos     = -10;     // posicao Y dos manipulos (10 mm atras da borda da mesa y = 0)
porca_m6_ch  = 10.15;   // chave M6 real medida 9,6 mm (fenda/nicho horizontal contrai ~0,4 mm -> imprime ~9,75 mm justo!)
porca_m6_h   = 5.6;     // altura da fenda p/ porca M6 (5,0 mm + 0,6 mm folga)
porca_z_topo = 10.0;    // parede macica acima da porca M6 na peca de baixo (suporta a tracao)

/* [Dimensoes da bracadeira — bloco plano uniforme] */
parede       = 7.5;     // espessura minima do anel em volta do cano PVC
h_cima       = 24;      // altura uniforme da peca de cima (topo 100% plano)
h_baixo      = 20;      // altura uniforme da peca de baixo (base 100% plana)
aba_comp     = 46;      // quanto a aba avanca sobre o tampo/saia (cobre saia 30 mm + 16 mm)
r_ombro      = 13.0;    // raio dos ombros laterais dos manipulos e cantos frontais
chanfro_ext  = 1.2;     // pequeno chanfro estetico 45° na face livre (0 para canto vivo)

/* [Aperto traseiro no cano PVC — 1x parafuso M6 x 40 + porca M6 embutida] */
fenda_w      = 3.0;     // rasgo de aperto traseiro na peca de cima
orelha_w     = 34;      // largura total da orelha traseira (15,5 + 3,0 + 15,5 -> ideal p/ M6 x 40)
orelha_comp  = 15;      // projecao da orelha para tras do colar
porca_tr_p   = 5.5;     // profundidade do nicho sextavado M6 na orelha (+x)

/* [Passagem dos cabos — meia-cana + orificios p/ abracadeira nylon (DEC-040)] */
cabo_canal_d = 14.0;    // diametro interno da meia-cana (comporta 2x RJ45 + 16 AWG juntos)
meia_par     = 3.8;     // espessura das bochechas laterais da meia-cana
meia_proj    = 5.0;     // projecao das bochechas para fora da parede diagonal traseira
meia_s_off   = 16.0;    // posicao ao longo da parede diagonal a partir da tangente do colar
abr_w        = 5.2;     // altura do orificio da abracadeira nylon (2,5-3,6 mm)
abr_h        = 2.6;     // largura radial do orificio da abracadeira (ponte curta, zero suporte)

$fn = 72;

r_ext   = cano_de/2 + parede;
y_cano  = -(cano_de/2 + 4);       // eixo do cano: 4 mm atras da borda da mesa (y = 0)
pos_m6  = [[-m6_x_off, m6_y_pos], [m6_x_off, m6_y_pos]];
porca_m6_d = porca_m6_ch / cos(30); // diametro circunscrito do sextavado M6 (~12,01 mm)

// Geometria exata da parede diagonal traseira (tangente do colar -> ombro do manipulo)
dist_m6_cano  = sqrt(m6_x_off*m6_x_off + (m6_y_pos - y_cano)*(m6_y_pos - y_cano));
ang_ck        = atan2(m6_y_pos - y_cano, m6_x_off);
ang_diag_n    = ang_ck - acos((r_ext - r_ombro) / dist_m6_cano); // normal externa no lado +x (~-44,3°)
diag_tx       = r_ext * cos(ang_diag_n);
diag_ty       = y_cano + r_ext * sin(ang_diag_n);
meia_px       = diag_tx - meia_s_off * sin(ang_diag_n); // centro da meia-cana na face +x
meia_py       = diag_ty + meia_s_off * cos(ang_diag_n);

// Conferencia automatica de folgas e curso no console OpenSCAD
folga_vol_pvc = dist_m6_cano - cano_de/2 - manipulo_d/2;
haste_nec_42  = 1.5 + h_cima + 2*feltro_t + 42 + porca_z_topo + porca_m6_h;
haste_nec_60  = 1.5 + h_cima + 2*feltro_t + 60 + porca_z_topo + porca_m6_h;
cabo_cx       = meia_px + (meia_proj - 0.5) * cos(ang_diag_n);
cabo_cy       = meia_py + (meia_proj - 0.5) * sin(ang_diag_n);
folga_cabo_vol = sqrt((cabo_cx - m6_x_off)*(cabo_cx - m6_x_off) + (cabo_cy - m6_y_pos)*(cabo_cy - m6_y_pos))
                 - manipulo_d/2 - cabo_canal_d/2;
echo(str("BRACADEIRA v2 | dist centro M6->cano=", round(dist_m6_cano*10)/10,
         " mm | raio livre ate PVC=", round((dist_m6_cano - cano_de/2)*10)/10,
         " mm | folga volante Ø", manipulo_d, "->PVC=", round(folga_vol_pvc*10)/10,
         " mm | folga volante->cabo=", round(folga_cabo_vol*10)/10, " mm"));
echo(str("HASTE M6x", m6_haste_l, " | uso mesa 42mm=", haste_nec_42,
         " mm (sobra ", m6_haste_l - haste_nec_42, " mm) | uso mesa 60mm=",
         haste_nec_60, " mm (sobra ", m6_haste_l - haste_nec_60, " mm)"));

// ---------------- Geometrias auxiliares ----------------
// Contorno 2D limpo e plano (colar + ombros laterais dos manipulos + frente reta com cantos arredondados)
module perfil_aba_2d(off=0) {
    r_c = r_ext + off;
    r_o = r_ombro + off;
    hull() {
        translate([0, y_cano]) circle(r=r_c);
        for (s = [-1, 1]) {
            translate([s*m6_x_off, m6_y_pos]) circle(r=r_o);
            translate([s*m6_x_off, aba_comp - r_ombro]) circle(r=r_o);
        }
    }
}

// Bloco extrudado plano com chanfro suave na face externa livre (imprime sem suporte)
// chanfro_topo=true chanfra em z=h (bracadeira_cima); false chanfra em z=0 (bracadeira_baixo)
module corpo_plano(h, chanfro_topo=true) {
    c = chanfro_ext;
    if (c <= 0) {
        linear_extrude(height=h) perfil_aba_2d(0);
    } else if (chanfro_topo) {
        linear_extrude(height=h - c) perfil_aba_2d(0);
        translate([0, 0, h - c])
            hull() {
                linear_extrude(height=0.01) perfil_aba_2d(0);
                translate([0, 0, c - 0.01]) linear_extrude(height=0.01) perfil_aba_2d(-c);
            }
    } else {
        translate([0, 0, c]) linear_extrude(height=h - c) perfil_aba_2d(0);
        hull() {
            linear_extrude(height=0.01) perfil_aba_2d(-c);
            translate([0, 0, c - 0.01]) linear_extrude(height=0.01) perfil_aba_2d(0);
        }
    }
}

// Posiciona no referencial local da meia-cana (s = +1 direita, -1 esquerda; +x local = para fora da parede)
module na_meia_cana(s, z0) {
    mirror([s < 0 ? 1 : 0, 0, 0])
        translate([meia_px, meia_py, z0])
            rotate([0, 0, ang_diag_n])
                children();
}

// Corpo externo da meia-cana (altura cheia, apoia na mesa -> zero suporte)
module meia_cana_boss(s, z0, h_tot) {
    larg = cabo_canal_d + 2*meia_par; // 21,6 mm
    c = chanfro_ext;
    na_meia_cana(s, z0) {
        linear_extrude(height=h_tot)
            offset(r=1.5) offset(r=-1.5)
                translate([-4.5, -larg/2])
                    square([meia_proj + 4.5, larg]);
    }
}

// Corte da calha semicircular (Ø cabo_canal_d) + 2 orificios colineares nas bochechas p/ abracadeira nylon
module meia_cana_corte(s, z0, h_tot) {
    larg = cabo_canal_d + 2*meia_par;
    r_c  = cabo_canal_d/2;
    x_c  = meia_proj - 0.5;          // centro da meia-cana (abracando levemente > 180° p/ reter o feixe)
    x_abr = meia_proj - 2.4 - abr_h; // deixa 2,4 mm de parede externa nas bochechas (>= 2,2 mm DEC-040)
    na_meia_cana(s, z0) {
        // Calha semicircular vertical (meia-cana aberta para +x local)
        translate([x_c, 0, -1]) cylinder(d=cabo_canal_d, h=h_tot + 2, $fn=48);
        translate([x_c, -r_c, -1]) cube([r_c + 4, cabo_canal_d, h_tot + 2]);

        // 2 orificios colineares atravessando as duas bochechas e cruzando o fundo da meia-cana
        // A abracadeira entra reta por um lado, passa atras dos cabos e fecha pela frente!
        translate([x_abr, -larg/2 - 2, (h_tot - abr_w)/2])
            cube([abr_h, larg + 4, abr_w]);
    }
}

// Rebaixo opcional para a fita de feltro na face que encosta na mesa
module rebaixo_feltro(z0) {
    if (rebaixo_felt > 0) {
        larg_f = 2*(m6_x_off - r_ombro) + 12; // fica fora da zona dos furos M6
        comp_f = aba_comp - 6;
        translate([-larg_f/2, 2, z0])
            linear_extrude(height=rebaixo_felt + 0.02)
                offset(r=4) offset(r=-4)
                    square([larg_f, comp_f]);
    }
}

// ---------------- PECA DE CIMA (fixa no cano + topo plano p/ manipulos) ----------------
module bracadeira_cima() {
    y_orelha_furo = y_cano - r_ext - orelha_comp/2;
    c = chanfro_ext;
    difference() {
        union() {
            // Bloco plano uniforme de altura h_cima (24 mm) — sem bico de pato nem nervuras externas
            corpo_plano(h_cima, chanfro_topo=true);

            // Orelha traseira robusta (altura cheia h_cima c/ mesmo chanfro no topo) p/ M6 x 40
            linear_extrude(height=h_cima - c)
                offset(r=3) offset(r=-3)
                    translate([-orelha_w/2, y_cano - r_ext - orelha_comp])
                        square([orelha_w, orelha_comp + 10]);
            translate([0, 0, h_cima - c])
                hull() {
                    linear_extrude(height=0.01)
                        offset(r=3) offset(r=-3)
                            translate([-orelha_w/2, y_cano - r_ext - orelha_comp])
                                square([orelha_w, orelha_comp + 10]);
                    translate([0, 0, c - 0.01])
                        linear_extrude(height=0.01)
                            offset(r=-c) offset(r=3) offset(r=-3)
                                translate([-orelha_w/2, y_cano - r_ext - orelha_comp])
                                    square([orelha_w, orelha_comp + 10]);
                }

            // 2 calhas meia-cana nas paredes diagonais traseiras (esquerda e direita)
            for (s = [-1, 1])
                meia_cana_boss(s, 0, h_cima);
        }

        // Cortes das calhas meia-cana + orificios das abracadeiras DEC-040
        for (s = [-1, 1])
            meia_cana_corte(s, 0, h_cima);

        // Furo do cano PVC DN 50
        translate([0, y_cano, -1]) cylinder(d=cano_de, h=h_cima + 2);

        // Rasgo de aperto traseiro no colar
        translate([-fenda_w/2, y_cano - r_ext - orelha_comp - 2, -1])
            cube([fenda_w, r_ext + orelha_comp + 2, h_cima + 2]);

        // Furo transversal M6 (1x M6 x 40) centrado em z = h_cima/2
        translate([-orelha_w/2 - 2, y_orelha_furo, h_cima/2])
            rotate([0, 90, 0]) cylinder(d=m6_pass, h=orelha_w + 4);

        // Nicho sextavado embutido para porca M6 no lado +x da orelha (vertice em +z -> auto-suportado!)
        translate([orelha_w/2 - porca_tr_p, y_orelha_furo, h_cima/2])
            rotate([0, 90, 0])
                cylinder(d=porca_m6_d, h=porca_tr_p + 1, $fn=6);

        // 2 furos passantes M6 para os manipulos (entram por cima sobre o topo plano!)
        for (p = pos_m6) {
            translate([p[0], p[1], -1]) cylinder(d=m6_pass, h=h_cima + 2);
        }

        // Rebaixo opcional sob a aba na zona da mesa
        rebaixo_feltro(-0.01);
    }
}

// ---------------- PECA DE BAIXO (deslizavel no cano + 2 porcas M6 capturadas) ----------------
module bracadeira_baixo() {
    z_porca_top = -porca_z_topo;                // -10,0 mm (10 mm macicos acima da porca)
    z_porca_bot = z_porca_top - porca_m6_h;     // -15,6 mm (4,4 mm abaixo p/ reter a porca)
    difference() {
        union() {
            // Bloco plano uniforme de altura h_baixo (20 mm) — sem bico de pato nem nervuras externas
            translate([0, 0, -h_baixo])
                corpo_plano(h_baixo, chanfro_topo=false);

            // 2 calhas meia-cana alinhadas verticalmente com a peca de cima
            for (s = [-1, 1])
                meia_cana_boss(s, -h_baixo, h_baixo);
        }

        // Cortes das calhas meia-cana + orificios das abracadeiras DEC-040
        for (s = [-1, 1])
            meia_cana_corte(s, -h_baixo, h_baixo);

        // Furo deslizavel do cano PVC DN 50
        translate([0, y_cano, -h_baixo - 1])
            cylinder(d=cano_de + folga_desl, h=h_baixo + 2);

        // 2 furos passantes M6 + fendas laterais de porca M6 capturada (entra por +-x)
        for (s = [-1, 1]) {
            px = s * m6_x_off;
            py = m6_y_pos;
            // Furo passante M6 (a ponta da haste sobra livre por baixo)
            translate([px, py, -h_baixo - 1]) cylinder(d=m6_pass, h=h_baixo + 2);

            // Alojamento da porca M6 + canal de insercao pela lateral externa (+-x)
            // Faces planas da porca em +-y travam o giro; 4,4 mm abaixo impedem a porca de cair!
            hull() {
                translate([px, py, z_porca_bot])
                    cylinder(d=porca_m6_d, h=porca_m6_h, $fn=6);
                translate([px + s*(r_ombro + 4), py, z_porca_bot])
                    cylinder(d=porca_m6_d, h=porca_m6_h, $fn=6);
            }
        }

        // Rebaixo opcional no topo da aba inferior
        rebaixo_feltro(-rebaixo_felt + 0.01);
    }
}

// ---------------- Referencias visuais (mesa + cano + manipulos em cima + ferragens) ----------------
module ref_mesa() {
    color("#1e5b88", 0.45) translate([-130, 0, -tampo_esp]) cube([260, 120, tampo_esp]);
    color("#222", 0.5)     translate([-130, 0, -saia_h])    cube([260, saia_esp, saia_h - tampo_esp]);
}
module ref_cano() {
    color("WhiteSmoke", 0.7) translate([0, y_cano, -150]) difference() {
        cylinder(d=50.7, h=300);
        translate([0, 0, -1]) cylinder(d=47.5, h=302);
    }
}
module ref_manipulos_cima(z_base_topo, z_porcas) {
    for (p = pos_m6) {
        // Arruela M6 apoiada sobre o topo plano de bracadeira_cima
        color("LightGray") translate([p[0], p[1], z_base_topo]) cylinder(d=14, h=1.5);
        // Cabeca/volante do manipulo em cima (Ø manipulo_d = 38 mm)
        color("#1a1a1a")   translate([p[0], p[1], z_base_topo + 1.5]) cylinder(d=manipulo_d, h=manipulo_h);
        // Haste roscada M6 x 110 mm descendo por dentro da bracadeira
        color("Silver")    translate([p[0], p[1], z_base_topo + 1.5 - m6_haste_l]) cylinder(d=6, h=m6_haste_l);
        // Porca M6 capturada dentro da fenda lateral de bracadeira_baixo
        color("Gold")      translate([p[0], p[1], z_porcas]) cylinder(d=11.5, h=5.0, $fn=6);
    }
}
module ref_parafuso_traseiro(z_centro) {
    y_f = y_cano - r_ext - orelha_comp/2;
    // Parafuso M6 x 40 entrando pela esquerda (-x) + porca M6 embutida a direita (+x)
    color("Silver") translate([-orelha_w/2 - 6, y_f, z_centro]) rotate([0, 90, 0]) {
        cylinder(d=11.5, h=4.5, $fn=6);          // cabeca sextavada M6
        translate([0, 0, 4.5]) cylinder(d=12, h=1.5); // arruela M6
        translate([0, 0, 6.0]) cylinder(d=6, h=40);   // haste M6 x 40
    }
    color("Gold") translate([orelha_w/2 - porca_tr_p + 0.2, y_f, z_centro])
        rotate([0, 90, 0]) cylinder(d=11.5, h=5.0, $fn=6);
}

// ---------------- Seletores de visualizacao e impressao ----------------
if (peca == "montagem") {
    ref_mesa();
    ref_cano();
    color("SlateGray") translate([0, 0, feltro_t]) bracadeira_cima();
    color("DimGray")   translate([0, 0, -saia_h - feltro_t]) bracadeira_baixo();
    ref_manipulos_cima(feltro_t + h_cima, -saia_h - feltro_t - porca_z_topo - 5.3);
    ref_parafuso_traseiro(feltro_t + h_cima/2);
}

if (peca == "explodido") {
    ref_cano();
    color("SlateGray") translate([0, 0, 30]) bracadeira_cima();
    color("DimGray")   translate([0, 0, -45]) bracadeira_baixo();
    ref_manipulos_cima(30 + h_cima + 28, -45 - porca_z_topo - 5.3);
    ref_parafuso_traseiro(30 + h_cima/2);
}

if (peca == "corte") {
    // Corte no plano y = m6_y_pos (-10 mm) para inspecionar passagem M6, porca capturada e folga do volante
    difference() {
        union() {
            ref_mesa();
            ref_cano();
            color("SlateGray") translate([0, 0, feltro_t]) bracadeira_cima();
            color("DimGray")   translate([0, 0, -saia_h - feltro_t]) bracadeira_baixo();
            ref_manipulos_cima(feltro_t + h_cima, -saia_h - feltro_t - porca_z_topo - 5.3);
        }
        translate([-200, m6_y_pos - 200, -200]) cube([400, 200, 400]);
    }
}

// Pecas individuais orientadas prontas para fatiar (z = 0 na mesa, 100% sem suportes)
if (peca == "cima")  bracadeira_cima();
if (peca == "baixo") translate([0, 0, h_baixo]) bracadeira_baixo();

// Bandeja com as 2 pecas juntas para Bambu Lab A1 (~245 x 122 mm -> cabe em 256 x 256 mm)
if (peca == "bandeja") {
    translate([-64, 0, 0]) bracadeira_cima();
    translate([+64, 0, h_baixo]) bracadeira_baixo();
}
