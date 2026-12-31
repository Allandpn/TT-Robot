// =====================================================================
// Robo de tenis de mesa - DISCO DOSADOR v3.5 (Enxertos PETG anti-cunha 65° + MDF 6,3 mm real) - 31/12/2026
// Dois tabuleiros de MDF 6,3 mm real x 25 cm (Kit c/ 2 — DEC-029 / DEC-044 / DEC-052):
//   - BASE FIXA embaixo em H = 231,3 mm (face inferior em 225 mm, logo acima dos 4 ressaltos
//     internos do cesto real: parede 2,1 mm, conicidade 0,66°, Ø int liso 228,8 mm na saida)
//   - DISCO SUPERIOR giratorio em MDF 6,3 mm recortado (Ø 224 mm <= 225 mm max real, meia
//     altura da bola z = 16,85..23,15 mm) com 2 cavidades em espiral logaritmica (30 graus,
//     tangencia C1 exata com serra copo padrao Ø 44 mm em xc = 91,5 mm, alfa0 = 203,10°) +
//     CUPULA RAIADA impressa em PETG em cima (cupula_imp.stl JA IMPRESSA na Placa 4 —
//     geometria preservada 100% identica! Cubo inferior e suportes ficam em 11_pedestal_v1.scad).
//   - v3.5 — ENXERTOS PETG ANTI-CUNHA (2x identicos, Opcao A p/ disco MDF 30° ja cortado):
//     transformam a rampa 30° (N_rad = 87%, curso 37,8°) numa face lisa de empurrao em 65°
//     (N_tan = 91%, N_rad = 42%, mu_crit = 2,14, curso de expulsao 7,6°), com folga de encaixe
//     0,4 mm no recorte manual do MDF + aba inferior continua de 2,0 mm x 12,0 mm sob o MDF
//     (r >= 72 mm -> +3,5 mm livre do mancal_608 e +8,5 mm do 608ZZ) + 2 furos opcionais Ø 3,2 mm
//     (parede solida >= 4,4 mm). Base 100% plana em Z=0, ZERO overhang, ZERO suporte!
// Unidades: mm. z = 0 e a face de cima da base fixa (h = 231,3 mm do fundo interno do cesto).
// Giro assumido: anti-horario visto de cima (+angulo). Furo de saida em 0 grau.
//
// Seletores completos (peca = ...):
//   Montagens:  "montagem"               (base fixa MDF + disco MDF 30° + cupula PETG + parede + bola)
//               | "montagem_enxerto"     (base fixa MDF + disco MDF 30° + 2 enxertos PETG 65° + cupula + parede + bola)
//               | "disco"                (disco superior montado: chapa MDF 6,3 mm + cupula PETG)
//   Impressao:  "cupula_imp"             (JA IMPRESSA Placa 4 — cupula raiada PETG, base plana z=0, zero suporte)
//               | "enxerto_disco_imp"    (IMPRIMIR 2x em PETG — 1 enxerto anti-cunha 65° c/ aba inf. 2 mm, base z=0, zero suporte)
//               | "par_enxertos_disco_imp" (IMPRIMIR 1x em PETG — par de 2 enxertos anti-cunha 65° lado a lado em z=0, zero suporte)
//               | "gabarito"             (pelicula esqueletica 0,40 mm / 2 camadas p/ riscar disco sup. Ø 224 + 2 centros piloto Ø 2,5)
//               | "dxf2d"                (perfil 2D 1:1 do disco superior MDF 6,3 mm p/ corte / DXF / SVG)
//   Referencia: "cupula"                 (alias de cupula_imp)
//   Testes CGAL:"teste_cupula"           (deve sair VAZIO — checa estrias abaixo de z=0)
//               | "teste_bola_cavidade"  (deve sair VAZIO — checa queda livre Ø 42 mm + bola Ø 40 mm na cavidade 30°)
//               | "teste_enxerto"        (deve sair VAZIO — checa 2 enxertos 65° vs MDF 30°, bola Ø 40, cil. Ø 42, cesto, mancais e piso)
// =====================================================================

/* [Visualizacao / Peca] */
// Selecione a visualizacao, peca imprimivel, 2D ou teste CGAL
peca = "montagem_enxerto"; // [montagem, montagem_enxerto, disco, cupula_imp, enxerto_disco_imp, par_enxertos_disco_imp, gabarito, dxf2d, cupula, teste_cupula, teste_bola_cavidade, teste_enxerto]

/* [Bola e cesto REAL medido em 10/12/2026 — Opcao A: piso em H = 231,3 mm, acima dos 4 ressaltos de 225 mm!] */
bola_d         = 40;
cesto_par      = 2.1;     // espessura real da parede PP do cesto
cesto_cone_deg = 0.66;    // conicidade real (225 mm: Ø ext 232,4 -> 555 mm: Ø ext 240,0 mm)
R_cesto        = 114.4;   // raio interno liso real na altura da saida/disco (h = 251-256 mm -> Ø int 228,8 mm)
R_disco        = 112.0;   // Ø 224,0 mm (<= 225 mm max real nos dentes; folga 2,1 mm em 225 mm e 2,4 mm no disco sup.)

/* [Disco superior — MDF 6,3 mm real (paquimetro 22/12/2026) + Cupula raiada PETG (DEC-029 / DEC-052)] */
t            = 6.3;     // espessura REAL da chapa MDF 25 cm (medida 22/12/2026 -> gap = 16,85 mm, topo = 23,15 mm)
dome_h       = 9;       // altura da cupula acima da chapa MDF
dome_borda   = 1.2;     // degrau minimo na borda externa (evita fio-faca de 0 mm na impressao PETG)
r_dome       = 67.0;    // raio externo da cupula (2,5 mm aquem do fundo da cavidade em r = 69,5 mm)
r_topo       = 26;      // raio do plato plano da cupula (acomoda 100% os 3 escareados M3 em r = 20)
r_pico_base  = 13;      // base do mini-cone central anti-estagnacao (impede bola parada no centro)
r_pico_topo  = 2;       // topo plano pequeno do mini-cone central
r_hub        = 15;      // referencia do cubo central (modelado em detalhe em 11_pedestal_v1.scad)
n_estrias    = 12;      // 12 estrias espirais na cupula (agitam as bolas ao girar); 0 = sem estrias
curva        = 20;      // angulo da estria com o raio (graus): 0 = radial; 20 = varrida para tras
estria_w     = 3;       // largura da estria
estria_h     = 2.5;     // altura da estria acima do cone da cupula
estria_r0    = 26;      // raio onde as estrias comecam (= r_topo: deixa o anel dos 3 M3 100% livre!)
r_fix_sand   = 20;      // raio dos 3 parafusos M3 escareados do sanduiche cupula / MDF 6,3 mm / cubo
ang_fix_sand = [30, 150, 270]; // alinhado com cubo_disco() em 11_pedestal_v1.scad (fora dos pinos em 0/180)
r_centro_ref = 4;       // furo central Ø 8 mm no MDF (referencia de compasso/centro; livra cubo Ø 7)

/* [Cavidade (2x a 180 graus)] */
xc        = 91.5;    // centro do arco do fundo (serra copo Ø 44 mm centrada em r = 91,5 -> tangente interna r = 69,5)
r_arco    = 22;      // fundo R 22 -> serra copo padrao Ø 44 mm
a_face    = 30;      // inclinacao da face de empurrao em relacao ao giro (graus)
ponta_r   = 1.5;     // ponta da cunha ~3 mm de largura (MDF 6,3 mm endurecido com cola branca/CA)
canto_r   = 2;       // raio dos cantos internos

/* [Saida] */
furo_d    = 50;
furo_z    = 25;      // centro do furo acima da base fixa (h = 256,3 mm do fundo interno)

// ---------------- derivados ----------------
gap   = bola_d/2 - t/2;                 // face de baixo do disco superior (16,85 mm p/ t = 6,3)
k     = tan(90 - a_face);               // espiral logaritmica: angulo constante com a tangente
alfa0 = 203.10;                         // tangencia C1 exata entre o arco R 22 e a espiral logaritmica de 30°
P0    = [xc + r_arco*cos(alfa0), r_arco*sin(alfa0)];
r0    = norm(P0);
ph0   = atan2(P0[1], P0[0]);
function ph(r) = ph0 - k*ln(r/r0)*180/PI;   // angulo (graus) da face no raio r
r_fim = 125;
n_f   = 24;
face  = [for (i=[0:n_f]) let(r = r0 + (r_fim-r0)*i/n_f, a = ph(r)) [r*cos(a), r*sin(a)]];
ph_f  = ph(r_fim);
ph_L  = atan2(r_arco, 138);
fora  = [for (a=[ph_f : (ph_L-ph_f)/12 : ph_L+0.001]) [138*cos(a), 138*sin(a)]];
arco  = [for (a=[90 : (alfa0-90)/24 : alfa0+0.001]) [xc + r_arco*cos(a), r_arco*sin(a)]];
cav   = concat(face, fora, [[138, r_arco]], arco);

// angulo da ponta (borda) e fim do curso da bola, no referencial do disco
ph_tip = ph(R_disco);
echo(str("MDF t = ", t, " mm | Ø disco = ", 2*R_disco, " mm | gap = ", gap, " mm | topo disco = ", gap + t, " mm"));
echo(str("ponta da cunha no angulo ", ph_tip, " graus; recuo angular ~", ph0 - ph_tip, " graus"));

module cavidade2d() { polygon(cav); }

// Contorno externo 2D do disco superior (sem furos internos, usado por disco2d() e skeleton_sup_2d())
module disco_contorno_2d() {
    offset(r = -canto_r) offset(delta = canto_r)          // cantos internos (concavos)
    offset(r = ponta_r) offset(delta = -ponta_r)          // ponta da cunha arredondada (~3 mm)
    difference() {
        circle(r = R_disco, $fn = 240);
        for (a = [0, 180]) rotate(a) cavidade2d();
    }
}

// Perfil 2D em escala 1:1 do disco superior em MDF 6,3 mm (Ø 224 mm)
// Os furos (centro Ø 8 e 3x M3 Ø 3,4) sao subtraidos DEPOIS dos offsets de arredondamento
// para evitar que offset(delta = +2) apague os furos de r = 1,7 mm!
module disco2d() {
    difference() {
        disco_contorno_2d();
        circle(r = r_centro_ref, $fn = 32);                   // furo central Ø 8 mm (referencia)
        for (a = ang_fix_sand) rotate(a) translate([r_fix_sand, 0]) circle(d = 3.4, $fn = 24);
    }
}

// Altura da superficie da cupula no raio r (usada tambem por 13_defletor_v1.scad)
function z_dome(r) =
    r <= r_topo
        ? dome_h
        : dome_borda + (dome_h - dome_borda) * (r_dome - r) / (r_dome - r_topo);

// Estrias em espiral (angulo constante "curva" com o raio), varridas PARA TRAS do giro
function th_e(r) = -tan(curva) * ln(r / estria_r0) * 180 / PI;

module estrias_locais() {
    r1 = r_dome - estria_w/2 - 0.5;   // para 0,5 mm antes da borda externa
    n  = 16;
    a0 = 180 / n_estrias;             // +15° p/ 12 estrias: centraliza os 3 furos M3 (30/150/270°) entre pares de estrias
    pts = [for (i = [0:n]) let(r = estria_r0 + (r1 - estria_r0) * i / n) [r, th_e(r), z_dome(r)]];
    for (k = [0 : n_estrias - 1]) rotate(a0 + k * 360 / n_estrias)
        for (i = [0 : n - 1]) hull() for (p = [pts[i], pts[i+1]])
            translate([p[0]*cos(p[1]), p[0]*sin(p[1]), max(0, p[2] - 1.2)])
                cylinder(d = estria_w, h = estria_h + min(1.2, p[2]), $fn = 16);
}

// Alias legado (caso algum arquivo externo chame estrias() no referencial da montagem)
module estrias() {
    translate([0, 0, gap + t]) estrias_locais();
}

// Cupula raiada imprimivel em PETG (base 100% plana em z = 0, ZERO suporte!)
// Fixacao em sanduiche: 3 x M3 x 20-22 mm escareado (cabeça chata DIN 7991) -> MDF 6 mm -> cubo_disco
// Recesso de 0,8 mm acima do cone escareado: protege a cabeca do parafuso e permite M3 x 20 com porca cheia.
module cupula_separada() {
    difference() {
        intersection() {
            union() {
                rotate_extrude($fn = 144) polygon([
                    [0, 0],
                    [r_dome, 0],
                    [r_dome, dome_borda],
                    [r_topo, dome_h],
                    [r_pico_base, dome_h],
                    [r_pico_topo, dome_h + estria_h],
                    [0, dome_h + estria_h]
                ]);
                if (n_estrias > 0) estrias_locais();
            }
            // Garante base 100% plana em z = 0 e contorno contido em r_dome
            cylinder(r = r_dome, h = dome_h + estria_h + 2, $fn = 144);
        }
        // 3 furos escareados M3 em r = 20 mm (30 / 150 / 270 graus), 100% sobre o plato plano
        for (a = ang_fix_sand) rotate(a) translate([r_fix_sand, 0, 0]) {
            translate([0, 0, -1]) cylinder(d = 3.4, h = dome_h + 4, $fn = 24);
            // Cone escareado 90° (M3 cabeça Ø 6,0 -> Ø 6,6 p/ folga) rebaixado 0,8 mm do plato
            translate([0, 0, dome_h - 2.6]) cylinder(d1 = 3.4, d2 = 6.6, h = 1.8, $fn = 24);
            translate([0, 0, dome_h - 0.81]) cylinder(d = 6.6, h = 4.0, $fn = 24);
        }
    }
}

// Mascara esqueletica 2D do gabarito do disco superior (contorno 5 mm + ilhas furacoes + raios estruturais)
module skeleton_sup_2d() {
    union() {
        // Contorno externo + cavidades com faixa de 5,0 mm de largura
        difference() {
            disco_contorno_2d();
            offset(delta = -5.0) disco_contorno_2d();
        }
        // Anel central em torno do furo Ø 8 mm
        circle(d = 17.0, $fn = 48);
        // 3 aneis Ø 11 mm nos 3 furos M3 (r = 20 mm, 30/150/270°) + 3 raios de 4,0 mm ate o centro
        for (a = ang_fix_sand) rotate(a) {
            translate([r_fix_sand, 0]) circle(d = 11.0, $fn = 36);
            translate([0, -2.0]) square([r_fix_sand + 2.0, 4.0]);
        }
        // 4 raios estruturais de 4,5 mm (0/90/180/270°) ligando o centro ate R_disco
        for (a = [0 : 90 : 270]) rotate(a)
            translate([0, -2.25]) square([R_disco, 4.5]);
    }
}

// Gabarito esqueletico ultraleve (0,40 mm = 2 camadas de 0,20 mm) p/ riscar disco sup. Ø 224 mm +
// 2 centros piloto da serra copo Ø 44 mm em (+-91,5; 0) ligados por pontes radiais finas de 3,0 mm.
module gabarito_mdf() {
    linear_extrude(height = 0.40)
        difference() {
            union() {
                intersection() {
                    skeleton_sup_2d();
                    disco2d();
                }
                for (a = [0, 180]) rotate(a) {
                    translate([68.0, -1.5]) square([xc - 68.0, 3.0]);
                    translate([xc, 0]) circle(d = 8.0, $fn = 48);
                }
            }
            for (a = [0, 180]) rotate(a)
                translate([xc, 0]) circle(d = 2.5, $fn = 32);
        }
}

module disco_cima(com_cubo_ref = true) {
    color("Peru") translate([0, 0, gap]) linear_extrude(height = t) disco2d();
    color("SteelBlue") translate([0, 0, gap + t]) cupula_separada();
    if (com_cubo_ref)
        color("SteelBlue", 0.7) translate([0, 0, 3]) cylinder(r = r_hub, h = gap - 3 + 0.01, $fn = 60);
}

module base_fixa() {
    color("BurlyWood") translate([0, 0, -t]) difference() {
        cylinder(r = R_disco, h = t, $fn = 240);
        translate([0, 0, -1]) cylinder(r = 5, h = t + 2, $fn = 32);
    }
}

module parede_cesto() {
    color("Gainsboro", 0.55) rotate([0, 0, -80]) difference() {
        rotate_extrude(angle = 160, $fn = 240) translate([R_cesto, 0]) square([cesto_par, 70]);
        rotate([0, 0, 80]) translate([R_cesto - 5, 0, furo_z]) rotate([0, 90, 0]) cylinder(d = furo_d, h = 12, $fn = 64);
    }
}

// fim do curso da bola, no referencial do disco (calculado a mao: contato na ponta + 20 mm na normal)
tip_pt  = [R_disco*cos(ph_tip), R_disco*sin(ph_tip)];
rh      = [cos(ph_tip), sin(ph_tip)];
th      = [-sin(ph_tip), cos(ph_tip)];
n_ponta = [cos(a_face)*rh[0] + sin(a_face)*th[0], cos(a_face)*rh[1] + sin(a_face)*th[1]];
fim_loc = tip_pt + (bola_d/2) * n_ponta;
ang_fim = atan2(fim_loc[1], fim_loc[0]);
echo(str("bola no fim: r = ", norm(fim_loc), " angulo ", ang_fim));

module montagem() {
    base_fixa();
    rotate([0, 0, -ang_fim]) {          // gira o disco para a bola do fim ficar no eixo do furo (+x)
        disco_cima();
        // bola no inicio (na cavidade, encostada na parede do cesto)
        color("Orange") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 60);
    }
    // bola no fim do curso (fantasma), no furo
    color("Orange", 0.35) translate([norm(fim_loc), 0, bola_d/2]) sphere(d = bola_d, $fn = 60);
    parede_cesto();
}

// Teste de verificacao da cupula: deve resultar VAZIO (nenhuma geometria abaixo de z = 0)
module teste_cupula() {
    intersection() {
        cupula_separada();
        translate([-100, -100, -20.01]) cube([200, 200, 20]);
    }
}

// Teste CGAL de passagem livre da bola na cavidade: deve resultar VAZIO!
// 1) Queda vertical livre de cilindro Ø 42,0 mm (bola Ø 40 + 1,0 mm folga radial/lado) em (91,9, -0,4)
//    e a 180°, z = 0..60 mm, vs [disco MDF (gap..gap+t) + cupula_separada() (em gap+t) + parede_cesto()].
// 2) Esfera Ø 40,0 mm encostada na parede ([R_cesto - bola_d/2 - 0,1, 0, bola_d/2], r = 94,3 mm) vs disco MDF.
module teste_bola_cavidade() {
    union() {
        intersection() {
            for (a = [0, 180])
                rotate([0, 0, a])
                    translate([91.9, -0.4, 0])
                        cylinder(d = 42.0, h = 60, $fn = 64);
            union() {
                translate([0, 0, gap]) linear_extrude(height = t) disco2d();
                translate([0, 0, gap + t]) cupula_separada();
                parede_cesto();
            }
        }
        intersection() {
            translate([R_cesto - bola_d/2 - 0.1, 0, bola_d/2])
                sphere(d = bola_d, $fn = 60);
            translate([0, 0, gap]) linear_extrude(height = t) disco2d();
        }
    }
}

// =====================================================================
// ENXERTO PETG ANTI-CUNHA 65° (v3.5 — Opcao A p/ disco MDF 30° ja cortado)
// =====================================================================
/* [Enxerto PETG anti-cunha 65° (v3.5)] */
a_face_enx  = 65;      // inclinacao da face de empurrao do enxerto (N_tan=91%, N_rad=42%, mu_crit=2,14)
alfa0_enx   = 232.41;  // tangencia C1 exata entre arco R=22 em xc=91,5 e espiral logaritmica de 65°
ponta_r_enx = 2.0;     // ponta arredondada do enxerto (~4 mm de largura)
enx_folga   = 0.4;     // folga de encaixe na face que encosta no recorte manual 30° do MDF
aba_enx_t   = 2.0;     // espessura da aba inferior sob o MDF (z = 14,85..16,85 mm -> 0,67 mm folga extra na bola)
aba_enx_w   = 12.0;    // largura da aba inferior atras da espiral 30° sobre o MDF
aba_r_min   = 72.0;    // raio interno minimo da aba (+3,5 mm livre do mancal_608 em 68,5 e +8,5 mm do 608ZZ em 63,5)
enx_furo_d  = 3.2;     // 2 furos opcionais passantes na aba p/ parafusinhos curtos Ø 3 x 8 mm no MDF

// Derivados da espiral 65° (tangente C1 ao mesmo arco R = 22 em xc = 91,5)
k_enx      = tan(90 - a_face_enx);
P0_enx     = [xc + r_arco*cos(alfa0_enx), r_arco*sin(alfa0_enx)];
r0_enx     = norm(P0_enx);
ph0_enx    = atan2(P0_enx[1], P0_enx[0]);
function ph_enx(r) = ph0_enx - k_enx*ln(r/r0_enx)*180/PI;
face_enx   = [for (i=[0:n_f]) let(r = r0_enx + (r_fim-r0_enx)*i/n_f, a = ph_enx(r)) [r*cos(a), r*sin(a)]];
ph_f_enx   = ph_enx(r_fim);
fora_enx   = [for (a=[ph_f_enx : (ph_L-ph_f_enx)/12 : ph_L+0.001]) [138*cos(a), 138*sin(a)]];
arco_enx   = [for (a=[90 : (alfa0_enx-90)/24 : alfa0_enx+0.001]) [xc + r_arco*cos(a), r_arco*sin(a)]];
cav_enx    = concat(face_enx, fora_enx, [[138, r_arco]], arco_enx);
ph_tip_enx = ph_enx(R_disco);

// Fim do curso da bola na face 65° (no referencial do disco)
tip_pt_enx  = [R_disco*cos(ph_tip_enx), R_disco*sin(ph_tip_enx)];
rh_enx      = [cos(ph_tip_enx), sin(ph_tip_enx)];
th_enx      = [-sin(ph_tip_enx), cos(ph_tip_enx)];
n_ponta_enx = [cos(a_face_enx)*rh_enx[0] + sin(a_face_enx)*th_enx[0],
               cos(a_face_enx)*rh_enx[1] + sin(a_face_enx)*th_enx[1]];
fim_loc_enx = tip_pt_enx + (bola_d/2) * n_ponta_enx;
ang_fim_enx = atan2(fim_loc_enx[1], fim_loc_enx[0]);

echo(str("ENXERTO 65° v3.5 | r0=", round(r0_enx*100)/100, " | ph0=", round(ph0_enx*100)/100,
         "° -> ph_tip=", round(ph_tip_enx*100)/100, "° (span ", round((ph0_enx - ph_tip_enx)*100)/100,
         "°) | bola fim r=", round(norm(fim_loc_enx)*100)/100, " ang=", round(ang_fim_enx*100)/100, "°"));

// Posicao dos 2 furos opcionais Ø 3,2 mm bem no meio da faixa de 12 mm da aba atras da espiral 30°
// (parede solida >= 4,4 mm ate espiral 30°, >= 4,4 mm ate borda traseira da aba, >= 9,2 mm de r_min/R_disco)
function enx_furo_pt(r_s) =
    let(
        a  = ph(r_s),
        er = [cos(a), sin(a)],
        et = [-sin(a), cos(a)],
        n  = [-cos(a_face)*er[0] - sin(a_face)*et[0],
              -cos(a_face)*er[1] - sin(a_face)*et[1]]
    )
    [r_s*er[0] + (aba_enx_w/2)*n[0], r_s*er[1] + (aba_enx_w/2)*n[1]];
enx_furos_rs = [88.0, 104.0];

module cavidade_65_2d() { polygon(cav_enx); }

module disco_contorno_65_2d() {
    offset(r = -canto_r) offset(delta = canto_r)
    offset(r = ponta_r_enx) offset(delta = -ponta_r_enx)
    difference() {
        circle(r = R_disco, $fn = 240);
        for (a = [0, 180]) rotate(a) cavidade_65_2d();
    }
}

// Corpo principal 2D do enxerto (1 cavidade no quadrante IV): diferenca 65° - (30° + folga 0,4 mm),
// com abertura morfologica R 0,8 mm p/ eliminar fio-faca microscopico na tangencia interna (parede >= 1,6 mm!)
module enxerto_corpo_2d() {
    offset(r = 0.8) offset(delta = -0.8)
    intersection() {
        difference() {
            disco_contorno_65_2d();
            offset(delta = enx_folga) disco_contorno_2d();
        }
        translate([0, -130]) square([130, 130]);
    }
}

// Aba inferior 2D estritamente sob o MDF (12 mm atras da espiral 30°, r = 72..111,9 mm),
// com abertura morfologica R 1,5 mm (largura minima >= 3,0 mm -> ZERO espicula/fio-faca!),
// ponte de 0,5 mm dentro do corpo p/ uniao solida sem fresta e recuo de 0,3 mm da face 65°!
module enxerto_aba_2d() {
    offset(r = 1.5) offset(delta = -1.5)
    intersection() {
        offset(r = aba_enx_w + enx_folga) enxerto_corpo_2d();
        offset(delta = enx_folga + 0.5) disco_contorno_2d();
        offset(delta = -0.3) disco_contorno_65_2d();
        difference() {
            circle(r = R_disco - 0.1, $fn = 240);
            circle(r = aba_r_min, $fn = 120);
        }
    }
}

// 1 enxerto montado na cavidade 0° (z = 14,85..23,15 mm; base plana em 14,85, topo rente ao MDF em 23,15)
module enxerto_disco() {
    difference() {
        union() {
            // Corpo 65° monolitico continuo de z = 14,85 ate 23,15 mm (height = 8,3 mm -> ZERO degrau na face 65°!)
            translate([0, 0, gap - aba_enx_t])
                linear_extrude(height = aba_enx_t + t) enxerto_corpo_2d();
            // Aba inferior sob o MDF (z = 14,85..16,85 mm, height = 2,0 mm, sem fio-faca nem coplanaridade na face 65°!)
            translate([0, 0, gap - aba_enx_t])
                linear_extrude(height = aba_enx_t) enxerto_aba_2d();
        }
        // 2 furos opcionais passantes Ø 3,2 mm na aba inferior (parafusinhos curtos Ø 3 x 8 mm no MDF)
        for (rs = enx_furos_rs) {
            pt = enx_furo_pt(rs);
            translate([pt[0], pt[1], gap - aba_enx_t - 1])
                cylinder(d = enx_furo_d, h = aba_enx_t + 2, $fn = 24);
        }
    }
}

// Par de enxertos montados nas 2 cavidades (0° e 180°)
module enxertos_disco() {
    color("MediumSeaGreen")
        for (a = [0, 180]) rotate([0, 0, a]) enxerto_disco();
}

// 1 enxerto orientado p/ impressao em PETG (base 100% plana em Z = 0, ZERO overhang, ZERO suporte!)
module enxerto_disco_imp() {
    translate([-89, 0, -(gap - aba_enx_t)])
        rotate([0, 0, 35])
            enxerto_disco();
}

// Par de 2 enxertos lado a lado compactos em Z = 0 (~102 x 88 x 8,3 mm) p/ impressao em STL unico!
module par_enxertos_disco_imp() {
    translate([-28, 0, 0]) enxerto_disco_imp();
    translate([ 28, 0, 0]) enxerto_disco_imp();
}

// Montagem completa com o disco MDF 30° + 2 enxertos PETG 65° + cupula + parede + bola
module montagem_enxerto() {
    base_fixa();
    rotate([0, 0, -ang_fim_enx]) {
        disco_cima();
        enxertos_disco();
        // bola na cavidade 65°, encostada na parede do cesto
        color("Orange") translate([R_cesto - bola_d/2, 0, bola_d/2]) sphere(d = bola_d, $fn = 60);
    }
    // bola no fim do curso da face 65° (fantasma), no furo
    color("Orange", 0.35) translate([norm(fim_loc_enx), 0, bola_d/2]) sphere(d = bola_d, $fn = 60);
    parede_cesto();
}

// Teste CGAL completo dos 2 enxertos PETG 65°: DEVE SAIR VAZIO!
// 1) 2 enxertos montados vs disco MDF 30° (folga 0,4 mm na espiral + aba abaixo de z=gap -> afasta 0,02 face coplanar z=gap)
// 2) 2 enxertos montados vs bola Ø 40 mm na parede (r = 94,3 mm, 0° e 180°) + cil. queda livre Ø 42,0 mm em (92,1, -0,2)
// 3) 2 enxertos montados vs parede completa 360° do cesto (R_cesto = 114,4)
// 4) 2 enxertos montados vs envelope de seguranca dos mancais/608ZZ (r = 70,0, z = 0..gap-0,05) e piso (z <= 0)
// 5) Autocolisao entre os 2 enxertos na bandeja par_enxertos_disco_imp
module teste_enxerto() {
    union() {
        // 1) Enxertos vs disco MDF 30°
        intersection() {
            enxertos_disco();
            translate([0, 0, gap + 0.02]) linear_extrude(height = t) disco2d();
        }
        // 2) Enxertos vs bola Ø 40 mm na parede (0° e 180°) e cilindro queda livre Ø 42,0 mm na cavidade 65°
        intersection() {
            enxertos_disco();
            union() {
                for (a = [0, 180]) rotate([0, 0, a]) {
                    translate([R_cesto - bola_d/2 - 0.1, 0, bola_d/2])
                        sphere(d = bola_d, $fn = 60);
                    translate([92.1, -0.2, 0])
                        cylinder(d = 42.0, h = 60, $fn = 64);
                }
            }
        }
        // 3) Enxertos vs parede completa 360° do cesto (R_cesto = 114,4)
        intersection() {
            enxertos_disco();
            difference() {
                cylinder(r = R_cesto + cesto_par + 5, h = 70, $fn = 240);
                translate([0, 0, -1]) cylinder(r = R_cesto, h = 72, $fn = 240);
            }
        }
        // 4) Enxertos vs envelope de seguranca mancais/608ZZ (r = 70,0, z = 0..gap-0,05) e piso (z <= 0)
        intersection() {
            enxertos_disco();
            union() {
                cylinder(r = 70.0, h = gap - 0.05, $fn = 120);
                translate([-140, -140, -20]) cube([280, 280, 20]);
            }
        }
        // 5) Par de enxertos lado a lado em par_enxertos_disco_imp (zero sobreposicao)
        intersection() {
            translate([-28, 0, 0]) enxerto_disco_imp();
            translate([ 28, 0, 0]) enxerto_disco_imp();
        }
    }
}

if (peca == "montagem")                    montagem();
else if (peca == "montagem_enxerto")       montagem_enxerto();
else if (peca == "cupula_imp")             cupula_separada();
else if (peca == "cupula")                 cupula_separada();
else if (peca == "enxerto_disco_imp")      enxerto_disco_imp();
else if (peca == "par_enxertos_disco_imp") par_enxertos_disco_imp();
else if (peca == "dxf2d")                  disco2d();
else if (peca == "gabarito")               gabarito_mdf();
else if (peca == "disco")                  disco_cima();
else if (peca == "teste_cupula")           teste_cupula();
else if (peca == "teste_bola_cavidade")    teste_bola_cavidade();
else if (peca == "teste_enxerto")          teste_enxerto();
