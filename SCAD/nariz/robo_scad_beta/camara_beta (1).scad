// =====================================================================
// Robo de tenis de mesa - CAMARA DE TRANSFERENCIA - BETA (revisao 23/11/2026)
// Nariz fixo + tubo movel, com as correcoes da revisao da camara_v1:
//   1. L = 125 (a camara_v1 sozinha abre com L = 100).
//   2. Nariz: o labio era uma faca (cunha de ~26 graus, < 0,8 mm de espessura
//      nos ~1,7 mm da ponta) -> arestas convexas arredondadas R 0,5 (nao
//      imprime lamina, nao trinca, nao arranha a bola).
//   3. Tubo movel, que NAO era imprimivel: o flange (6 mm em balanco) ficava
//      no ar a 1,4 mm da mesa na orientacao antiga. Agora:
//        - frente com faixa plana de 1,5 mm (apoia na mesa);
//        - flange com CHANFRO DE 45 graus por baixo (sem suporte);
//        - pocos dos parafusos M3 abertos ate a face do chanfro;
//        - arestas R 0,5 na frente, R 2 no meio, R 0,4 na espiga.
//   4. Pecas de impressao ja na posicao de imprimir: "nariz_imp", "tubo_imp".
//   5. Chanfro duplo de 45 graus no lugar das calotas esfericas (Rn/Rs): vao no
//      piso do canal 16,5 -> 13,9 mm. Validado: 58 poses ate 35 graus (nariz x tubo,
//      nariz x bola, tubo x bola) sem colisao; nariz x tubo so bate a partir de ~37-40.
// Nada mais foi mudado: as demais medidas sao as da camara_v1.
// peca: "corte" | "nariz_imp" | "tubo_imp" | "perfis" | "teste_*" (da camara_v1)
// =====================================================================
include <camara_v1.scad>

peca = "nariz_imp";
L = 125;

/* [Chanfro duplo 45 graus - revisao 23/11 tarde] */
// O canto interno do nariz fica em u = -c_nariz e o do tubo em u = c_tubo:
// vao no piso do canal = c_nariz + c_tubo (era 16,5 mm com a calota esferica).
c_nariz = 4.9;     // limite da regra dos 35 graus para a bola (chanfro_u(r_furo) = -4,88)
c_tubo  = 9;       // 8 ja bate a 37 graus; 9 da margem ate ~37
c_plano = 1.5;      // faixa plana na frente do tubo (apoio na mesa; 45 graus nao fecha a primeira camada)

/* [Arredondamentos] */
r_labio  = 0.5;     // nariz (todas as arestas convexas)
r_frente = 0.5;     // tubo: ate u = u_meio0
r_meio   = 2.0;     // tubo: miolo
r_espiga = 0.4;     // tubo: espiga de centragem (so 1,4 mm de altura util)
u_meio0  = 13;
u_meio1  = 83;
gus      = flange_r - r_ext;   // chanfro de 45 graus sob o flange (6 mm)

module abertura(r) { offset(r=r) offset(delta=-r) children(); }       // arredonda arestas convexas
module faixa_u(u0, u1) { translate([0, u0]) square([200, u1 - u0]); }  // em x = r, y = u

// ---------------- nariz ----------------
module nariz_orig_2d() {
    polygon(concat(
        [[r_furo, u_funil1], [r_furo, -c_nariz]],
        [[r_nariz, -c_nariz - (r_nariz - r_furo)]],            // cone de 45 graus (substitui a calota Rn)
        [[r_nariz, u_tras], [r_cano, u_tras], [r_cano, u_funil0]]
    ));
}
module nariz_2d() { abertura(r_labio) nariz_orig_2d(); }

// ---------------- tubo movel ----------------
module tubo_bruto_2d() {
    u_frente = c_tubo;                              // canto interno do tubo (face plana de apoio)
    polygon([[r_furo, u_frente], [r_furo + c_plano, u_frente],
             [r_ext, u_frente + (r_ext - r_furo - c_plano)],   // cone de 45 graus
             [r_ext, u_flange - flange_t - gus],               // parede externa
             [flange_r, u_flange - flange_t],                  // chanfro de 45 graus sob o flange
             [flange_r, u_flange],
             [r_ext, u_flange], [r_ext, u_flange + espiga_h], [r_furo, u_flange + espiga_h]]);
}
module tubo_2d() {
    union() {
        intersection() { abertura(r_frente) tubo_bruto_2d(); faixa_u(-50, u_meio0); }
        intersection() { abertura(r_meio)   tubo_bruto_2d(); faixa_u(u_meio0 - 0.001, u_meio1); }
        intersection() { abertura(r_espiga) tubo_bruto_2d(); faixa_u(u_meio1 - 0.001, 300); }
    }
}
com_furos = true;    // false so nos testes de colisao (furos ficam em r > 25,9, fora do nariz e da bola)
module tubo_local() {      // no referencial do pivo (u = z)
    difference() {
        rotate_extrude($fn=120) tubo_2d();
        if (com_furos) for (a=[30,150,270]) rotate([0,0,a]) translate([tubo_de/2 + 5, 0, 0]) {
            cylinder(d=3.4, h=200);                                                  // passagem M3
            translate([0,0,u_flange - flange_t - gus - 1]) cylinder(d=6.2, h=gus + flange_t + 1 - 2);   // poco da cabeca (piso 2 mm antes da face)
        }
    }
}
module tubo() { no_pivo() tubo_local(); }

// ---------------- pecas de impressao ----------------
u_frente_t = c_tubo;
module nariz_imp() { translate([0,0,-u_tras]) rotate_extrude($fn=120) nariz_2d(); }          // boca do funil na mesa, ponta para cima
module tubo_imp()  { translate([0,0,-u_frente_t]) tubo_local(); }                            // face plana da frente na mesa, flange em cima

if (peca == "nariz_imp") nariz_imp();
if (peca == "tubo_imp")  tubo_imp();
if (peca == "perfis") { nariz_2d(); translate([60,0]) tubo_2d(); }
