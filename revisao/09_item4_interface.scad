// =====================================================================
// Robo de tenis de mesa - ITEM 4 DEFINITIVO (Interface U em Cunha)
// Versao 1.0 — 02/12/2026
// Implementa as decisoes fechadas:
//   - DEC-023: encaixe nos trilhos em U por CUNHA 1:20 (sem lingueta,
//              sem alavanca de bike, sem ima).
//   - DEC-032: 1 furo passante opcional M4/pino (Ø 4,2) no topo do trilho
//              direito (y = 38, rente a face externa -> zero colisao).
//   - DEC-033: adaptador_u_pvc50() — placa macho em cunha + luva DN 50
//              que desliza no u_cesto no Modo Chao (modelo TT-Robot).
//   - DEC-034: H = 155 mm -> centro do furo de saida a 180 mm do fundo
//              do cesto -> cabeca livre a -30° no Modo Mesa e painel
//              frontal (XT60 + 2x RJ45) entre 34 e 74 mm do fundo.
//   - Contra-chapas internas no cesto divididas (cima y=+32..+46 e
//     baixo y=-65..-34), deixando livre a faixa dos discos (y=-30..+30).
// Unidades: mm. Coordenadas no pivo (y para cima, z para frente).
// peca: "u_cesto" | "u_cano" | "adaptador_pvc" | "placa_cunha" | "painel"
//       | "contra_chapas" | "montagem_mesa" | "montagem_chao"
// =====================================================================

include <07_mira_b125r.scad>

peca = "montagem_mesa";

/* [PVC DN 50 e Cesto (conferir em medicoes-reais.md)] */
de_cano    = 50.0;
di_cano    = 47.5;
luva_folga = 0.5;
luva_prof  = 35.0;
luva_par   = 3.5;

cesto_r_ext = 120.0;        // raio externo do cesto na altura da saida
cesto_par   = 3.0;          // espessura PP do cesto
H_piso      = 155.0;        // DEC-034: altura do anel MDF ate o fundo do cesto
y_fundo     = -(H_piso + 25); // -180 mm (centro do furo fica 25 mm acima do anel)

/* [Trilhos em Cunha 1:20 (DEC-023 / DEC-032)] */
cunha    = 1/40;            // estreita 1 mm a cada 40 mm de cada lado (1:20 na largura)
zrampa   = 0.5;             // rampa frontal nas abas (aperta a placa contra o fundo)
fol_u    = 0.3;             // folga de encaixe (ajustar no cupom_teste)
lip_u    = 7.5;             // largura da aba frontal que segura a placa
y_u0     = placa_y0 - 6;    // -51
y_u1     = 46;              // topo do U
z_u0     = z_placa - pf_t - u_base_t;  // -59 (costas do U)

/* [Furo opcional de pino/parafuso de seguranca no topo do trilho (DEC-032)] */
pino_y   = 38;
pino_z   = z_placa - pf_t/2; // -49 (meio da placa de 8 mm)
pino_d   = 4.2;              // aceita pino 4 mm ou parafuso M4 escareado rente

function meia_w(y) = placa_w/2 - (y_u1 - min(y, y_u1)) * cunha;

// Volume do canal da placa em cunha (e = folga adicional)
module canal_cunha(e=0) {
    hull() {
        translate([-(meia_w(y_u1) + e), y_u1, z_placa - pf_t - e])
            cube([2*(meia_w(y_u1) + e), 0.01, pf_t + 2*e + zrampa]);
        translate([-(meia_w(placa_y0) + e), placa_y0, z_placa - pf_t - e])
            cube([2*(meia_w(placa_y0) + e), 0.01, pf_t + 2*e]);
    }
}

// ---------------- BASE DO SUPORTE EM U (comum a cesto e cano) ----------------
module u_cunha_base() {
    w_ext = placa_w + 2*u_trilho_w;
    color("DimGray") difference() {
        // Corpo do U (costas limitadas a x +-38 fora dos trilhos e trilhos cortados em z_placa fora da aba)
        union() {
            translate([-w_ext/2, y_u0, z_u0]) cube([w_ext, y_u1 - y_u0, u_base_t + pf_t]);
            // Abas frontais (so na faixa interna das guias, z_placa..z_placa + 4,5 -> garfo livre)
            translate([-(placa_w/2), y_u0, z_placa - 0.01]) cube([placa_w, y_u1 - y_u0, 4.2]);
        }
        // Abertura do canal em cunha (aberto para cima)
        hull() {
            canal_cunha(fol_u);
            translate([0, 120, 0]) canal_cunha(fol_u);
        }
        // Boca frontal entre as abas (acompanha a cunha)
        hull() {
            translate([-(meia_w(y_u1) - lip_u), y_u1 + 60, z_placa - 1])
                cube([2*(meia_w(y_u1) - lip_u), 0.01, 10]);
            translate([-(meia_w(placa_y0) - lip_u), placa_y0, z_placa - 1])
                cube([2*(meia_w(placa_y0) - lip_u), 0.01, 10]);
        }
        // Passagem da bola
        translate([0, 0, z_u0 - 20]) cylinder(d=di_cano, h=40, $fn=96);
        // Furo opcional de seguranca no topo do trilho direito (+x), rente por fora (DEC-032)
        translate([meia_w(pino_y) - 1, pino_y, pino_z]) rotate([0, 90, 0]) cylinder(d=pino_d, h=u_trilho_w + 6, $fn=24);
        translate([w_ext/2 - 2.2, pino_y, pino_z]) rotate([0, 90, 0]) cylinder(d1=pino_d, d2=8.0, h=2.3, $fn=24);
    }
}

// ---------------- PLACA MACHO EM CUNHA (base p/ placa_fixa e adaptador_pvc) ----------------
module placa_macho_cunha(y_topo=placa_y1) {
    difference() {
        hull() {
            translate([-meia_w(y_u1), y_u1, z_placa - pf_t])
                cube([2*meia_w(y_u1), max(0.01, y_topo - y_u1), pf_t]);
            translate([-meia_w(placa_y0), placa_y0, z_placa - pf_t])
                cube([2*meia_w(placa_y0), 0.01, pf_t]);
        }
        translate([0, 0, z_placa - pf_t - 1]) cylinder(d=di_cano, h=pf_t + 2, $fn=96);
        // Alojamento cego do pino/parafuso de seguranca (+x)
        translate([meia_w(pino_y) - 9, pino_y, pino_z]) rotate([0, 90, 0]) cylinder(d=pino_d, h=11, $fn=24);
    }
}

// ---------------- 1. SUPORTE U DO CESTO (costas curvas + 4 furos M5) ----------------
furos_u_cesto = [[-31, -58], [31, -58], [-31, 38], [31, 38]];  // fora da faixa dos discos (y=-30..+30)

module u_cesto_def() {
    u_cunha_base();
    color("DimGray") difference() {
        intersection() {
            translate([-38, y_u0 - 14, z_u0 - 30]) cube([76, y_u1 - y_u0 + 14, 30.01]);
            translate([0, 0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0])
                cylinder(r=cesto_r_ext + 8, h=400, center=true, $fn=180);
        }
        translate([0, 0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0])
            cylinder(r=cesto_r_ext, h=400, center=true, $fn=180);
        translate([0, 0, z_u0 - 40]) cylinder(d=di_cano, h=50, $fn=96);
        for (p = furos_u_cesto)
            translate([p[0], p[1], z_u0 - 30]) cylinder(d=5.4, h=35, $fn=20);
    }
}

// Contra-chapas internas divididas (nao invadem a faixa dos discos y = -30..+30)
module contra_chapas_cesto() {
    color("SteelBlue")
    for (faixa = [[-65, -34], [31, 46]]) {
        difference() {
            intersection() {
                translate([-38, faixa[0], z_u0 - 40]) cube([76, faixa[1] - faixa[0], 40]);
                translate([0, 0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0]) difference() {
                    cylinder(r=cesto_r_ext - cesto_par, h=400, center=true, $fn=180);
                    cylinder(r=cesto_r_ext - cesto_par - 4, h=401, center=true, $fn=180);
                }
            }
            for (p = furos_u_cesto)
                translate([p[0], p[1], z_u0 - 40]) cylinder(d=5.4, h=50, $fn=20);
        }
    }
}

// ---------------- 2. SUPORTE U DA PONTA DO CANO (DN 50) ----------------
module u_cano_def() {
    u_cunha_base();
    color("DimGray") difference() {
        union() {
            translate([-38, y_u0 - 14, z_u0 - 6]) cube([76, y_u1 - y_u0 + 14, 6.01]);
            translate([0, 0, z_u0 - luva_prof - 5]) cylinder(d=de_cano + 2*luva_par, h=luva_prof + 5, $fn=96);
        }
        translate([0, 0, z_u0 - luva_prof - 6]) cylinder(d=de_cano + luva_folga, h=luva_prof + 1, $fn=96);
        translate([0, 0, z_u0 - 10]) cylinder(d=di_cano, h=20, $fn=96);
    }
}

// ---------------- 3. ADAPTADOR U -> PVC 50 (Modo Chao, entra no u_cesto - DEC-033) ----------------
module adaptador_u_pvc50() {
    color("Teal") difference() {
        union() {
            placa_macho_cunha(y_topo=y_u1);
            // Luva frontal onde encaixa a curva longa 90° inferior do PVC DN 50
            translate([0, 0, z_placa - 0.01]) cylinder(d=de_cano + 2*luva_par, h=luva_prof + 4, $fn=96);
            // Nervuras discretas ligando a luva a placa (dentro da abertura frontal do U!)
            for (a = [0, 90, 180, 270]) rotate([0, 0, a])
                translate([de_cano/2 + luva_par - 1, -2.5, z_placa]) cube([4, 5, 16]);
        }
        // Encaixe do cano PVC DN 50
        translate([0, 0, z_placa + 4]) cylinder(d=de_cano + luva_folga, h=luva_prof + 2, $fn=96);
        // Passagem lisa da bola (DI 47,5 mm)
        translate([0, 0, z_placa - pf_t - 1]) cylinder(d=di_cano, h=pf_t + 8, $fn=96);
    }
}

// ---------------- 4. PAINEL FRONTAL DO CESTO (XT60 + 2x RJ45, y = -146..-106 -> 34..74 mm da mesa) ----------------
module painel_cesto() {
    y_p0 = -146; y_p1 = -106;   // com y_fundo = -180, fica 34..74 mm acima da mesa (abaixo do colar em -105,8!)
    color("#333") difference() {
        union() {
            intersection() {
                translate([-44, y_p0, z_u0 - 30]) cube([88, y_p1 - y_p0, 32]);
                translate([0, 0, z_u0 - cesto_r_ext]) rotate([-90, 0, 0]) difference() {
                    cylinder(r=cesto_r_ext + 10, h=400, center=true, $fn=180);
                    cylinder(r=cesto_r_ext, h=401, center=true, $fn=180);
                }
            }
            // Frente plana para assentar XT60 e 2x RJ45 keystone
            translate([-38, y_p0 + 4, z_u0 - 2]) cube([76, y_p1 - y_p0 - 8, 8]);
        }
        // Rasgo XT60 painel (16 x 8,5 mm - conferir)
        translate([-30, (y_p0 + y_p1)/2 - 4.25, z_u0 - 25]) cube([16, 8.5, 40]);
        // 2 rasgos RJ45 keystone (16,5 x 14,8 mm - conferir)
        for (x = [-6, 16])
            translate([x, (y_p0 + y_p1)/2 - 7.4, z_u0 - 25]) cube([16.5, 14.8, 40]);
        // 4 furos M3 fixacao na parede do cesto
        for (x = [-39, 39], y = [y_p0 + 6, y_p1 - 6])
            translate([x, y, z_u0 - 25]) cylinder(d=3.4, h=40, $fn=16);
    }
}

// ---------------- Referencias visuais ----------------
module ref_cesto_e_mesa() {
    // Parede do cesto (da cota y_fundo = -180 ate +140)
    color("WhiteSmoke", 0.35) difference() {
        translate([0, y_fundo, z_u0 - cesto_r_ext]) rotate([-90, 0, 0]) difference() {
            cylinder(r=cesto_r_ext, h=320, $fn=180);
            translate([0, 0, -1]) cylinder(r=cesto_r_ext - cesto_par, h=322, $fn=180);
        }
        translate([0, 0, z_u0 - 40]) cylinder(d=50, h=60, $fn=64);
    }
    // Tampo da mesa de tenis de mesa em y = y_fundo (-180 mm)
    color("#1e5b88", 0.35) translate([-180, y_fundo - 18, -260]) cube([360, 18, 520]);
}

if (peca == "u_cesto")       u_cesto_def();
if (peca == "u_cano")        u_cano_def();
if (peca == "adaptador_pvc") adaptador_u_pvc50();
if (peca == "placa_cunha")   placa_macho_cunha();
if (peca == "painel")        painel_cesto();
if (peca == "contra_chapas") contra_chapas_cesto();

if (peca == "montagem_mesa") de_lado2() no_pivo() {
    ref_cesto_e_mesa();
    u_cesto_def();
    contra_chapas_cesto();
    painel_cesto();
    placa_macho_cunha();
}
if (peca == "montagem_chao") de_lado2() no_pivo() {
    ref_cesto_e_mesa();
    u_cesto_def();
    contra_chapas_cesto();
    painel_cesto();
    adaptador_u_pvc50();
}
