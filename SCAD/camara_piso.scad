// =====================================================================
// Robo de tenis de mesa - CAMARA DE TRANSFERENCIA - RASCUNHO "PIVO NO PISO"
// (23/11/2026). Alternativa a camara_beta (chanfro duplo).
//
// Ideia: o eixo da INCLINACAO passa pela linha do piso do canal (21 mm abaixo
// do eixo da bola), nao pelo centro da bola. O eixo do GIRO continua vertical
// e passa pelo mesmo ponto H. Assim o piso do nariz e o piso do tubo sempre se
// encontram em H: tubo para cima = vale (a bola sobe so a inclinacao do tubo),
// tubo para baixo = lombada (a bola desce). Sem vao no piso.
// Custo: o vao vai para o teto (tubo para baixo) e para as laterais (giro).
//
// RESULTADO DO RASCUNHO (23/11): 47 poses (inclinacao -25..30 x giro -25..25) sem
// colisao nariz x tubo, nariz x bola e tubo x bola. Piso: rampa maxima = inclinacao
// do tubo (25 graus), sem buraco. Vaos medidos com o tubo reto: teto ~31 mm,
// laterais ~25 mm (a chanfro duplo tem ~14 mm em volta). Com 30 graus para baixo o
// vao do teto passa de 40 mm -> precisa de cobertura (capuz) antes de virar beta.
// Pendencias: capuz do teto / laterais; mira com o eixo da inclinacao 21 mm mais
// baixo; orientacao de impressao do tubo (frente em V: imprimir em pe sobre a
// espiga, ou passar a espiga para o corpo).
//
// Faixas de projeto (geometria-cabeca.md): inclinacao 30 para baixo / 25 para
// cima (tilt + = para baixo), giro +-25.
//
// Coordenadas: as da camara_v1 (x lateral, y para cima, z = eixo da bola,
// u = z + L a partir do plano do pivo antigo). H = (0, -21, u = 0).
// peca: "pp_corte" | "nariz_imp" | "tubo_imp" | "pp_nariz_tubo" |
//       "pp_nariz_bola" | "pp_tubo_bola"
// =====================================================================
include <camara_v1.scad>

peca = "pp_corte";
L = 125;
tilt = 0;
giro = 0;

/* [Pivo no piso] */
y_h     = -r_furo;     // altura do eixo da inclinacao: no piso do canal (-21)
incl_dn = 30;          // inclinacao maxima para baixo
incl_up = 25;          // inclinacao maxima para cima
giro_mx = 25;
marg_a  = 3;           // margem angular dos cortes (graus)
pp_folga   = 0.6;         // pp_folga entre nariz e tubo nos cortes
rt_ext  = 27;       // externo do tubo movel (O 54)
rn_ext  = 25;       // externo do nariz (O 50)

// ---------------- mira com o pivo da inclinacao no piso ----------------
// (redefine a da camara_v1; o giro continua em volta do eixo vertical x = 0, u = 0)
module mira(t=tilt, g=giro) {
    no_pivo() rotate([0,g,0]) translate([0, y_h, 0]) rotate([t,0,0]) translate([0, -y_h, 0])
        translate([0,0,L]) children();
}
module pose_local(t=tilt, g=giro) {          // o mesmo, no referencial do pivo (u = z)
    rotate([0,g,0]) translate([0, y_h, 0]) rotate([t,0,0]) translate([0, -y_h, 0]) children();
}

// ---------------- nariz fixo ----------------
// Funil + furo da camara_v1, cortado no plano u = -pp_folga/2 (frente reta).
module nariz_2d() {
    polygon([[r_furo, -pp_folga/2], [rn_ext, -pp_folga/2], [rn_ext, u_tras],
             [r_cano, u_tras], [r_cano, u_funil0], [r_furo, u_funil1]]);
}
nariz_pronto = "";     // "nariz_piso.stl" = usa o nariz ja recortado (o recorte leva ~15 min no CGAL)
module nariz_local() {
  if (nariz_pronto != "") translate([0,0,-pp_folga/2]) rotate([180,0,0]) import(nariz_pronto);
  else
    // boca recortada pela propria bola: piso fica em u = 0 (encosta em H), laterais e teto recuam
    // o necessario para a bola virar no giro e subir na inclinacao.
    difference() { rotate_extrude($fn=120) nariz_2d(); varredura_bola(); }
}
module nariz() { no_pivo() nariz_local(); }

// ---------------- tubo movel ----------------
// Tubo reto (furo 42, externo 54, flange e espiga da beta) com a frente cortada
// por tres planos que passam por H (ou pelo eixo vertical do giro):
//   acima do piso:  u >= (y - y_h) * tan(incl_up)   -> nao bate no nariz com o tubo para cima
//   abaixo do piso: u >= (y_h - y) * tan(incl_dn)   -> "V" por baixo, nao bate com o tubo para baixo
//   laterais:       u >= |x| * tan(giro_mx)          -> nao bate no giro
gus = flange_r - r_ext;
module tubo_bruto_2d() {
    polygon([[r_furo, 0], [rt_ext, 0],
             [rt_ext, u_flange - flange_t - gus], [flange_r, u_flange - flange_t],
             [flange_r, u_flange], [rt_ext, u_flange], [rt_ext, u_flange + espiga_h],
             [r_furo, u_flange + espiga_h]]);
}
module semi_espaco(n, d) {   // pontos p com p.n >= d (n unitario), caixa grande
    // orienta um cubo grande com a face em p.n = d
    a = atan2(n[1], n[2]); b = -asin(n[0]);
    multmatrix(rot_para(n)) translate([-200,-200,d]) cube([400,400,400]);
}
function rot_para(n) =      // matriz que leva z -> n (n unitario)
    let(z=[0,0,1], v=cross(z,n), s=norm(v), c=n*z)
    s < 1e-9 ? [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]] :
    let(k=v/s, K=[[0,-k[2],k[1]],[k[2],0,-k[0]],[-k[1],k[0],0]],
        R=[[1,0,0],[0,1,0],[0,0,1]] + s*K + (1-c)*K*K)
    [[R[0][0],R[0][1],R[0][2],0],[R[1][0],R[1][1],R[1][2],0],[R[2][0],R[2][1],R[2][2],0],[0,0,0,1]];
module corte_frente() {      // regiao permitida para o tubo
    // Para qualquer pose (giro g, inclinacao t) o tubo tem que ficar na frente do plano u = 0
    // do nariz. Com dy = y - y_h (altura acima do pivo H), a condicao exata e:
    //   u*cos(t) + dy*sin(t) >= |x|*tan(g) + folga, para t em [-up, +dn] e |g| <= giro.
    // O pior caso e sempre um extremo -> 4 planos (lado esq./dir. x acima/abaixo do pivo):
    //   acima do piso:  u >= |x|*tan(g)/cos(up) + dy*tan(up)  + folga/cos(up)
    //   abaixo do piso: u >= |x|*tan(g)/cos(dn) + |dy|*tan(dn) + folga/cos(dn)
    au = incl_up + marg_a; ad = incl_dn + marg_a; ag = giro_mx + marg_a;
    na = [tan(ag), sin(au), cos(au)]; nd = [tan(ag), sin(ad), cos(ad)];
    // (intersection_for: um "for" dentro de intersection() viraria uniao)
    intersection_for (k=[[-1,-1],[1,-1],[-1,1],[1,1]]) {   // [lado x, acima(-1)/abaixo(+1)]
        sx = k[0]; sy = k[1];
        nn = sy < 0 ? [-sx*na[0], -na[1], na[2]] : [-sx*nd[0], nd[1], nd[2]];
        // acima:  u*cos(au) - dy*sin(au) - sx*x*tan(ag) >= folga
        // abaixo: u*cos(ad) + dy*sin(ad) - sx*x*tan(ag) >= folga
        translate([0, y_h, 0]) semi_espaco(unit(nn), pp_folga/norm(nn));
    }
}
function unit(v) = v/norm(v);
com_furos = true;
module tubo_local() {
    difference() {
        intersection() { rotate_extrude($fn=120) tubo_bruto_2d(); corte_frente(); }
        if (com_furos) for (a=[30,150,270]) rotate([0,0,a]) translate([tubo_de/2 + 5, 0, 0]) {
            cylinder(d=3.4, h=200);
            translate([0,0,u_flange - flange_t - gus - 1]) cylinder(d=6.2, h=gus + flange_t + 1 - 2);
        }
    }
}
module tubo() { no_pivo() tubo_local(); }

// ---------------- caminho da bola ----------------
// nariz: no eixo ate u = 0; depois a bola rola por cima de H e segue o eixo do tubo.
module caminho_fixo_l() { hull() { sphere(r=r_bola_t); translate([0,0,u_tras]) sphere(r=r_bola_t); } }
module caminho_movel_l() { hull() { sphere(r=r_bola_t); translate([0,0,L]) sphere(r=r_bola_t); } }
module transicao_l(t, g, rb=r_bola_t) {
    // tubo para baixo (t > 0): a bola passa por cima da lombada em H -> centro num arco de raio 21
    //   em volta do eixo da inclinacao (o centro comeca no eixo do giro, entao o giro nao muda nada).
    // tubo para cima (t < 0): a bola vira no vale -> centro passa pelo cruzamento dos dois eixos,
    //   que fica ux = 21*tan(|t|/2) ANTES de H (nariz) e ux depois de H (tubo).
    if (t >= 0) {
        n = 6;
        for (i=[0:n-1]) hull() {
            pose_local(t*i/n,     g) sphere(r=rb);
            pose_local(t*(i+1)/n, g) sphere(r=rb);
        }
    } else {
        ux = r_furo*tan(-t/2);
        hull() { translate([0,0,-ux]) sphere(r=rb); pose_local(t, g) translate([0,0,ux]) sphere(r=rb); }
    }
}
module caminho_movel_pose(t, g, rb=r_bola_t) {   // trecho no tubo: do ponto de entrada ate a frente
    u0 = t < 0 ? r_furo*tan(-t/2) : 0;
    pose_local(t, g) hull() { translate([0,0,u0]) sphere(r=rb); translate([0,0,L]) sphere(r=rb); }
}
module caminho_fixo_pose(t, rb=r_bola_t) {       // trecho no nariz: de tras ate o ponto de saida
    u1 = t < 0 ? -r_furo*tan(-t/2) : 0;
    hull() { translate([0,0,u1]) sphere(r=rb); translate([0,0,u_tras]) sphere(r=rb); }
}
// Varredura da bola nas poses extremas (raio com folga): usada para recortar a boca do nariz.
r_bola_corte = 20.4;
poses_corte = [for (t=[-incl_up, -incl_up/2, 0, incl_dn/2, incl_dn]) for (g=[-giro_mx, -giro_mx/2, 0, giro_mx/2, giro_mx]) [t, g]];
module varredura_bola() {
    for (p = poses_corte) intersection() {
        union() { transicao_l(p[0], p[1], r_bola_corte); caminho_movel_pose(p[0], p[1], r_bola_corte); }
        translate([-60,-60,-30]) cube([120,120,31]);          // so interessa a regiao do nariz (u < 1)
    }
}

// ---------------- pecas e testes ----------------
module nariz_imp() { rotate([180,0,0]) translate([0,0,pp_folga/2]) nariz_local(); }   // frente reta na mesa
module tubo_imp()  { translate([0,0,u_flange + espiga_h]) rotate([180,0,0]) tubo_local(); } // ver nota da espiga

if (peca == "pp_corte") de_lado() {
    no_pivo() {
        color("Gray") difference() { nariz_local(); translate([0,-100,-100]) cube([200,200,300]); }
        color("LimeGreen") pose_local() difference() { tubo_local(); translate([0,-100,-100]) cube([200,200,300]); }
        color("Orange", 0.4) translate([0, -1, 0]) sphere(r=20);
    }
}
if (peca == "nariz_imp") nariz_imp();
if (peca == "tubo_imp")  tubo_imp();
if (peca == "pp_nariz_tubo") intersection() { nariz_local(); pose_local() tubo_local(); }
if (peca == "pp_nariz_bola") intersection() { nariz_local(); union() { caminho_movel_pose(tilt, giro); transicao_l(tilt, giro); } }
if (peca == "pp_tubo_bola")  intersection() { pose_local() tubo_local(); union() { caminho_fixo_pose(tilt); transicao_l(tilt, giro); } }
if (peca == "pp_tubo_local") tubo_local();   // depuracao
