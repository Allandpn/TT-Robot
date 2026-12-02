// ============================================================================
// CAIXA SECA DE ACRÍLICO (BAMBU LAB A1) — EIXO CENTRAL M8 (ARQUITETURA TELESCÓPICA)
// ============================================================================
// Autor: Projeto parametrizado para OpenSCAD / FreeCAD
// Conceito:
//   - Eixo central rígido em barra roscada M8 (evita flexão/alavanca na cola)
//   - 2x Cones centralizadores (Ø45 a Ø60 mm) com rolamento 608zz recuado
//   - Encaixe do fundo e copo da tampa entram parcialmente na cavidade do cone
//   - 2x Arruelas espaçadoras impressas (tocam apenas o anel interno do 608zz)
//   - 1x Ponteira arredondada na ponta da barra M8 (guia suave no funil da tampa)
//   - 100% imprimível SEM SUPORTES (todas as transições internas em <= 45°)
// ============================================================================

/* [Modo de Visualização / Exportação] */
// Escolha o que renderizar:
// "corte"         -> Vista em corte longitudinal (validação de folgas e colisões)
// "montado"       -> Conjunto completo montado na caixa
// "placa"         -> Todas as peças organizadas na mesa para impressão
// "encaixe_fundo" -> Somente o encaixe colado no fundo (1x)
// "copo_tampa"    -> Somente o copo com funil colado na tampa (1x)
// "cone"          -> Somente o cone para rolamento 608zz (imprimir 2x)
// "ponteira"      -> Somente a ponteira arredondada da barra M8 (1x)
// "arruela"       -> Somente a arruela do anel interno 608zz (imprimir 2x)
modo = "corte"; // [corte, montado, placa, encaixe_fundo, copo_tampa, cone, ponteira, arruela]

/* [Dimensões da Caixa e do Carretel] */
// Profundidade INTERNA livre da caixa de acrílico (meça antes de imprimir!)
prof_interna      = 85.0;  // mm
// Largura/altura externa da caixa (apenas para visualização)
caixa_largura     = 250.0; // mm
// Espessura da parede de acrílico (apenas para visualização)
acrilico_esp      = 3.0;   // mm
// Largura máxima do carretel de 1 kg
carretel_larg     = 68.0;  // mm
// Diâmetro externo do carretel (apenas para visualização)
carretel_d_ext    = 200.0; // mm
// Diâmetro do furo do carretel para simulação no modo "corte"/"montado" (45 a 60 mm)
carretel_furo_sim = 55.0;  // mm (Bambu = ~55 mm; outras marcas = ~52 mm)

/* [Hardware: Barra M8 e Rolamento 608zz] */
eixo_diam         = 8.0;   // Barra roscada M8
// Folga do furo da barra no encaixe do fundo (justo, sem prender)
folga_eixo_fundo  = 0.30;  // mm
// Folga do furo da barra na ponteira arredondada (encaixe firme)
folga_eixo_ponta  = 0.20;  // mm
// Dimensões do rolamento 608zz (8 x 22 x 7 mm)
rol_d_ext         = 22.0;  // mm
rol_d_int         = 8.0;   // mm
rol_larg          = 7.0;   // mm
// Folga no alojamento do rolamento (ajuste se ficar muito apertado/folgado)
rol_folga_ext     = 0.20;  // mm -> alojamento padrão Ø22,2 mm
// Dimensões da porca M8 padrão (apenas para visualização/verificação)
porca_m8_h        = 6.5;   // mm
porca_m8_chave    = 13.0;  // mm

/* [Parâmetros das Peças Impressas] */
// Base colada com epóxi no fundo e na tampa
base_diam         = 50.0;  // mm
base_esp          = 2.0;   // mm

// Encaixe do fundo
fundo_cubo_d_ext  = 16.0;  // mm (entra com folga na cavidade Ø34 mm do cone)
fundo_cubo_h      = 8.0;   // mm de apoio para a barra M8 (altura total = 10 mm)

// Copo da tampa (funil guia)
tampa_funil_boca  = 20.0;  // mm (abertura do funil)
tampa_encaixe_h   = 4.5;   // mm (profundidade cilíndrica do apoio da ponteira)
tampa_funil_h     = 3.0;   // mm (rampa do funil; altura total = 9,5 mm)
tampa_parede      = 2.2;   // mm (espessura da parede externa do funil)

// Ponteira arredondada (veste a ponta direita da barra M8)
ponteira_d_ext    = 11.4;  // mm (parede de 1,7 mm sobre a rosca M8)
ponteira_folga    = 0.5;   // mm (folga radial dentro do copo da tampa)
ponteira_comprim  = 9.0;   // mm (comprimento total da ponteira)
ponteira_topo_esp = 1.8;   // mm (espessura do topo arredondado)

// Cone centralizador (cobre furos de Ø45 a Ø60 mm)
cone_d_max        = 60.0;  // mm
cone_d_min        = 43.5;  // mm (passa livre em furos de 45 mm)
cone_taper_h      = 5.5;   // mm (rampa externa)
cone_cav_d        = 34.0;  // mm (cavidade interna livre para porca/cubo/funil)
cone_cav_h        = 10.0;  // mm (profundidade da cavidade cilíndrica)
cone_trans_h      = 6.0;   // mm (transição interna em ~45° até o 608zz)
cone_lip_h        = 2.6;   // mm (batente interno em 45° para travar o 608zz)

// Arruela espaçadora (encosta só no anel interno do 608zz, sem tocar a blindagem)
arruela_d_ext     = 11.5;  // mm (anel interno do 608zz tem ~12,1 mm)
arruela_d_int     = 8.4;   // mm
arruela_h         = 1.5;   // mm

// Qualidade da malha (círculos suaves)
$fn = 96;

// ============================================================================
// CÁLCULOS AUTOMÁTICOS (NÃO PRECISA EDITAR)
// ============================================================================
rol_aloj_d       = rol_d_ext + rol_folga_ext;
cone_h_total     = cone_cav_h + cone_trans_h + rol_larg + cone_lip_h;
tampa_furo_d     = ponteira_d_ext + ponteira_folga;
tampa_h_total    = base_esp + tampa_encaixe_h + tampa_funil_h;
fundo_h_total    = base_esp + fundo_cubo_h;

// Comprimento recomendado de corte da barra roscada M8:
// Vai do fundo do encaixe (x = base_esp + 0.5) até dentro da ponteira,
// deixando 0.5 mm de folga axial no fundo do copo da tampa para não forçar o acrílico.
folga_axial_eixo = 0.5;
barra_m8_comp    = prof_interna - (base_esp + folga_axial_eixo) - (base_esp + folga_axial_eixo + ponteira_topo_esp);

// Posição axial do cone para o furo simulado
protrusao_sim    = max(0, cone_taper_h * (cone_d_max - carretel_furo_sim) / (cone_d_max - cone_d_min));

echo("=== RESUMO DIMENSIONAL ===");
echo(str("Profundidade interna da caixa: ", prof_interna, " mm"));
echo(str("Comprimento de corte da barra M8: ", barra_m8_comp, " mm (recomendado: cortar com ~", floor(barra_m8_comp), " mm)"));
echo(str("Altura total do cone: ", cone_h_total, " mm"));
echo(str("Altura do encaixe do fundo: ", fundo_h_total, " mm | Copo da tampa: ", tampa_h_total, " mm"));
echo(str("Folga entre cone e base colada (para furo ", carretel_furo_sim, " mm): ",
         (prof_interna - carretel_larg)/2 - protrusao_sim - base_esp, " mm"));

// ============================================================================
// MÓDULOS DAS PEÇAS IMPRESSAS (CADA PEÇA MODELADA NA POSIÇÃO DE IMPRESSÃO Z=0)
// ============================================================================

// 1. ENCAIXE DO FUNDO (colado com epóxi no centro da parede traseira)
module encaixe_fundo() {
    difference() {
        union() {
            // Disco base de Ø50 mm
            cylinder(d = base_diam, h = base_esp);
            // Raio/chanfro de reforço na junção do cubo com a base
            translate([0, 0, base_esp])
                cylinder(d1 = fundo_cubo_d_ext + 4.0, d2 = fundo_cubo_d_ext, h = 2.0);
            // Cubo central que segura a barra M8
            translate([0, 0, base_esp])
                cylinder(d = fundo_cubo_d_ext, h = fundo_cubo_h);
        }
        // Furo cego para a barra M8
        translate([0, 0, base_esp])
            cylinder(d = eixo_diam + folga_eixo_fundo, h = fundo_cubo_h + 1);
        // Pequeno chanfro de entrada para facilitar encaixar a barra M8
        translate([0, 0, fundo_h_total - 0.8])
            cylinder(d1 = eixo_diam + folga_eixo_fundo, d2 = eixo_diam + folga_eixo_fundo + 1.6, h = 0.9);
        // Canaletas rasas na face de colagem (0,3 mm) para ancoragem mecânica do epóxi
        for (r = [14, 20]) {
            difference() {
                cylinder(r = r + 0.6, h = 0.35);
                translate([0, 0, -0.1]) cylinder(r = r, h = 0.55);
            }
        }
    }
}

// 2. COPO DA TAMPA (colado com epóxi por dentro da tampa)
module copo_tampa() {
    d_ext_cil = tampa_furo_d + 2 * tampa_parede;
    d_ext_boca = tampa_funil_boca + 2 * tampa_parede;

    difference() {
        union() {
            // Disco base de Ø50 mm
            cylinder(d = base_diam, h = base_esp);
            // Corpo externo cilíndrico + funil alargado
            translate([0, 0, base_esp])
                cylinder(d1 = d_ext_cil + 3.0, d2 = d_ext_cil, h = 1.5);
            translate([0, 0, base_esp])
                cylinder(d = d_ext_cil, h = tampa_encaixe_h);
            translate([0, 0, base_esp + tampa_encaixe_h])
                cylinder(d1 = d_ext_cil, d2 = d_ext_boca, h = tampa_funil_h);
        }
        // Alojamento cilíndrico que recebe a ponteira arredondada
        translate([0, 0, base_esp])
            cylinder(d = tampa_furo_d, h = tampa_encaixe_h + 0.1);
        // Rampa interna do funil guia (Ø20 mm na boca)
        translate([0, 0, base_esp + tampa_encaixe_h - 0.05])
            cylinder(d1 = tampa_furo_d, d2 = tampa_funil_boca, h = tampa_funil_h + 0.15);
        // Canaletas rasas na face de colagem (0,3 mm) para ancoragem do epóxi
        for (r = [14, 20]) {
            difference() {
                cylinder(r = r + 0.6, h = 0.35);
                translate([0, 0, -0.1]) cylinder(r = r, h = 0.55);
            }
        }
    }
}

// 3. CONE CENTRALIZADOR COM ROLAMENTO 608ZZ RECUADO (imprimir 2x)
// Posição de impressão: face larga (Ø60 mm) na mesa (Z=0). ZERO suportes!
module cone_rolamento() {
    difference() {
        // Perfil externo
        union() {
            // Rampa cônica externa (Ø60 -> Ø43,5 mm)
            cylinder(d1 = cone_d_max, d2 = cone_d_min, h = cone_taper_h);
            // Corpo cilíndrico que entra no furo do carretel
            translate([0, 0, cone_taper_h])
                cylinder(d = cone_d_min, h = cone_h_total - cone_taper_h);
        }

        // 1) Cavidade ampla na face externa (recebe porca M8 + entrada do cubo/funil)
        translate([0, 0, -0.1])
            cylinder(d = cone_cav_d, h = cone_cav_h + 0.15);

        // 2) Transição interna em ~45° (suporte próprio, sem overhangs)
        translate([0, 0, cone_cav_h])
            cylinder(d1 = cone_cav_d, d2 = rol_aloj_d, h = cone_trans_h + 0.05);

        // 3) Alojamento cilíndrico do rolamento 608zz (Ø22,2 mm x 7 mm)
        translate([0, 0, cone_cav_h + cone_trans_h])
            cylinder(d = rol_aloj_d, h = rol_larg + 0.05);

        // 4) Batente interno em 45° (trava o anel externo do 608zz ao apertar a porca)
        translate([0, 0, cone_cav_h + cone_trans_h + rol_larg])
            cylinder(d1 = rol_aloj_d, d2 = 17.0, h = cone_lip_h + 0.1);

        // Passagem central livre no topo
        translate([0, 0, cone_h_total - 0.5])
            cylinder(d = 17.0, h = 1.0);
    }
}

// 4. PONTEIRA ARREDONDADA PARA A BARRA M8 (imprimir 1x)
// Posição de impressão: boca aberta para baixo (Z=0), domo para cima.
module ponteira_eixo() {
    r_ext = ponteira_d_ext / 2;
    r_domo = r_ext * 0.75; // raio suave no topo
    difference() {
        union() {
            cylinder(d = ponteira_d_ext, h = ponteira_comprim - r_domo);
            // Topo arredondado (sem precisar de suporte)
            translate([0, 0, ponteira_comprim - r_domo])
                scale([1, 1, r_domo / r_ext])
                    sphere(r = r_ext);
        }
        // Corta eventual sobra abaixo de Z=0
        translate([-20, -20, -20]) cube([40, 40, 20]);
        // Furo para encaixar na ponta da barra roscada M8
        translate([0, 0, -0.1])
            cylinder(d = eixo_diam + folga_eixo_ponta, h = ponteira_comprim - ponteira_topo_esp + 0.1);
        // Chanfro de entrada na boca
        translate([0, 0, -0.05])
            cylinder(d1 = eixo_diam + folga_eixo_ponta + 1.0, d2 = eixo_diam + folga_eixo_ponta, h = 0.6);
    }
}

// 5. ARRUELA ESPAÇADORA PARA O ANEL INTERNO DO 608ZZ (imprimir 2x)
module arruela_608() {
    difference() {
        cylinder(d = arruela_d_ext, h = arruela_h);
        translate([0, 0, -0.1])
            cylinder(d = arruela_d_int, h = arruela_h + 0.2);
    }
}

// ============================================================================
// MÓDULOS DE REFERÊNCIA VISUAL (NÃO IMPRESSOS: CAIXA, CARRETEL, M8, 608ZZ, PORCA)
// ============================================================================

module ref_rolamento_608() {
    color("Silver")
    difference() {
        cylinder(d = rol_d_ext, h = rol_larg);
        translate([0, 0, -0.1]) cylinder(d = rol_d_int, h = rol_larg + 0.2);
    }
}

module ref_porca_m8() {
    color("DimGray")
    difference() {
        cylinder(d = porca_m8_chave / cos(30), h = porca_m8_h, $fn = 6);
        translate([0, 0, -0.1]) cylinder(d = eixo_diam, h = porca_m8_h + 0.2);
    }
}

module ref_carretel() {
    color([0.35, 0.35, 0.40, 0.35])
    difference() {
        union() {
            // Flanges laterais
            cylinder(d = carretel_d_ext, h = 3.5);
            translate([0, 0, carretel_larg - 3.5])
                cylinder(d = carretel_d_ext, h = 3.5);
            // Miolo (tubo central)
            cylinder(d = carretel_furo_sim + 8, h = carretel_larg);
        }
        translate([0, 0, -0.5])
            cylinder(d = carretel_furo_sim, h = carretel_larg + 1);
    }
}

module ref_caixa_acrilico() {
    // Parede traseira (x = -acrilico_esp .. 0) e tampa (x = prof_interna .. prof_interna + acrilico_esp)
    color([0.75, 0.88, 0.95, 0.22]) {
        // Fundo
        translate([-acrilico_esp, -caixa_largura/2, -caixa_largura/2])
            cube([acrilico_esp, caixa_largura, caixa_largura]);
        // Tampa
        translate([prof_interna, -caixa_largura/2, -caixa_largura/2])
            cube([acrilico_esp, caixa_largura, caixa_largura]);
        // Chão e teto
        translate([-acrilico_esp, -caixa_largura/2, -caixa_largura/2 - acrilico_esp])
            cube([prof_interna + 2*acrilico_esp, caixa_largura, acrilico_esp]);
        translate([-acrilico_esp, -caixa_largura/2, caixa_largura/2])
            cube([prof_interna + 2*acrilico_esp, caixa_largura, acrilico_esp]);
    }
}

// ============================================================================
// MONTAGEM COMPLETA AO LONGO DO EIXO X (X=0: FUNDO | X=prof_interna: TAMPA)
// ============================================================================

module montagem_completa() {
    x_centro        = prof_interna / 2;
    x_carretel_esq  = x_centro - carretel_larg / 2;
    x_carretel_dir  = x_centro + carretel_larg / 2;

    x_cone_esq      = x_carretel_esq - protrusao_sim;
    x_cone_dir      = x_carretel_dir + protrusao_sim;

    x_rol_esq       = x_cone_esq + cone_cav_h + cone_trans_h;
    x_rol_dir       = x_cone_dir - cone_cav_h - cone_trans_h - rol_larg;

    x_barra_inicio  = base_esp + folga_axial_eixo;
    x_barra_fim     = x_barra_inicio + barra_m8_comp;

    // 1. Encaixe do fundo (azul)
    color("SteelBlue")
    rotate([0, 90, 0])
        encaixe_fundo();

    // 2. Copo da tampa (coral)
    color("Coral")
    translate([prof_interna, 0, 0])
    rotate([0, -90, 0])
        copo_tampa();

    // 3. Barra roscada M8 (cinza metálico)
    color("SlateGray")
    translate([x_barra_inicio, 0, 0])
    rotate([0, 90, 0])
        cylinder(d = eixo_diam, h = barra_m8_comp);

    // 4. Ponteira arredondada (laranja) na ponta direita da barra M8
    color("DarkOrange")
    translate([x_barra_fim - (ponteira_comprim - ponteira_topo_esp), 0, 0])
    rotate([0, 90, 0])
        ponteira_eixo();

    // 5. Cone esquerdo + 608zz + arruela + porca M8
    color("MediumAquamarine")
    translate([x_cone_esq, 0, 0])
    rotate([0, 90, 0])
        cone_rolamento();

    translate([x_rol_esq, 0, 0])
    rotate([0, 90, 0])
        ref_rolamento_608();

    color("Gold")
    translate([x_rol_esq - arruela_h, 0, 0])
    rotate([0, 90, 0])
        arruela_608();

    translate([x_rol_esq - arruela_h - porca_m8_h, 0, 0])
    rotate([0, 90, 0])
        ref_porca_m8();

    // 6. Cone direito + 608zz + arruela + porca M8
    color("MediumAquamarine")
    translate([x_cone_dir, 0, 0])
    rotate([0, -90, 0])
        cone_rolamento();

    translate([x_rol_dir, 0, 0])
    rotate([0, 90, 0])
        ref_rolamento_608();

    color("Gold")
    translate([x_rol_dir + rol_larg, 0, 0])
    rotate([0, 90, 0])
        arruela_608();

    translate([x_rol_dir + rol_larg + arruela_h, 0, 0])
    rotate([0, 90, 0])
        ref_porca_m8();

    // 7. Referências visuais (carretel + caixa)
    translate([x_carretel_esq, 0, 0])
    rotate([0, 90, 0])
        ref_carretel();

    ref_caixa_acrilico();
}

// ============================================================================
// PLACA DE IMPRESSÃO (TODAS AS PEÇAS PRONTAS PARA FATIAR SEM SUPORTE)
// ============================================================================

module placa_impressao() {
    // Encaixe do fundo
    translate([-40, 38, 0])  encaixe_fundo();
    // Copo da tampa
    translate([40, 38, 0])   copo_tampa();
    // 2x Cones
    translate([-38, -32, 0]) cone_rolamento();
    translate([38, -32, 0])  cone_rolamento();
    // Ponteira arredondada
    translate([0, 0, 0])     ponteira_eixo();
    // 2x Arruelas 608zz
    translate([-16, 12, 0])  arruela_608();
    translate([16, 12, 0])   arruela_608();
}

// ============================================================================
// SELETOR PRINCIPAL
// ============================================================================

if (modo == "corte") {
    difference() {
        montagem_completa();
        // Corta a metade frontal (Y < 0) para expor todos os encaixes internos
        translate([-20, -caixa_largura, -caixa_largura])
            cube([prof_interna + 40, caixa_largura, caixa_largura * 2]);
    }
} else if (modo == "montado") {
    montagem_completa();
} else if (modo == "placa") {
    placa_impressao();
} else if (modo == "encaixe_fundo") {
    encaixe_fundo();
} else if (modo == "copo_tampa") {
    copo_tampa();
} else if (modo == "cone") {
    cone_rolamento();
} else if (modo == "ponteira") {
    ponteira_eixo();
} else if (modo == "arruela") {
    arruela_608();
}
