// estetica.scad — visual da cabeca: triangulo com disco (boca + anel de LED) e colar redondo atras
include <07_mira_b125r.scad>
cor_tri = "#5b6470";  cor_disco = "#1c1f24";  cor_led = "#35e0ff";  cor_aro = "#c9ced6";
anel_de = 72; anel_di = 54;   // anel WS2812B 24 LEDs (anuncio): difusor por cima
module frente() {
    color(cor_tri) render() difference() { capa_frente_vista(); translate([0,0,capa_z1 - 10]) cylinder(d=disco_d + 0.6, h=20, $fn=120); }
    translate([0,0,capa_z1 - 3]) {
        color(cor_disco) render() difference() { cylinder(d=disco_d, h=4.5, $fn=120); translate([0,0,-1]) cylinder(d=capa_saida_d + 6, h=10, $fn=120);
                                                  translate([0,0,3.5]) difference() { cylinder(d=anel_de, h=5, $fn=120); cylinder(d=anel_di, h=12, center=true, $fn=120); } }
        color(cor_led) translate([0,0,3.6]) difference() { cylinder(d=anel_de - 0.6, h=1, $fn=120); translate([0,0,-1]) cylinder(d=anel_di + 0.6, h=3, $fn=120); }
        color(cor_aro) difference() { cylinder(d=capa_saida_d + 6, h=7, $fn=120); translate([0,0,-1]) cylinder(d=capa_saida_d, h=10, $fn=120);
                                     translate([0,0,7]) cylinder(d1=capa_saida_d - 0.01, d2=capa_saida_d + 12, h=6, center=true, $fn=120); }
        color("#0a0a0a") translate([0,0,-20]) cylinder(d=capa_saida_d - 0.2, h=20, $fn=60);   // fundo escuro da boca
    }
}
module cena_est(t=tilt, g=giro) {
    no_pivo() color(cor_tri) suporte_u();
    color(cor_tri) no_pivo() placa_fixa();
    no_pivo() color(cor_disco) import(tampa_stl);
    em_giro(g) {
        no_pivo() color(cor_disco) import(colar_stl);
        no_pivo() rotate([t,0,0]) translate([0,0,L]) frente();
    }
}
if (peca == "est") rotate([90,0,0]) cena_est();
