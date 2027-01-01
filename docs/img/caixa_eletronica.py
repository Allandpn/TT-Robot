"""Estudo de posicao da caixa (ESP32 + plaquinha) no fundo do cesto. Nao e peca para imprimir.
Cotas do cesto: frente = +x, lado 12 V da fonte = -y (270 graus), h = altura a partir do fundo interno."""
import math, os
from PIL import Image, ImageDraw, ImageFont
F = lambda n: ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', n)
R_MDF, H_MDF, H_PISO, H_SUP = 107.0, 30.5, 225.0, 189.0      # cortes-e-furacoes-cesto.md; suporte de parede comeca em 189
FONTE = dict(x=(-69.7, 69.7), y=(-42.3, 42.3), h=(33.5, 69.5)) # SCAD/14: conjunto 139,4 x 84,5
ORELHA = 55.6                                                 # ponta das orelhas, ate 3,5 mm de altura
CX = dict(x=(-25, 57), y=(-90, -47), h=(40, 185))             # proposta, a confirmar com paquimetro
assert all(math.hypot(x, CX['y'][0]) < 107.5 for x in CX['x']), 'sai do MDF'
assert CX['y'][1] < FONTE['y'][0] - 4 and CX['h'][1] < H_SUP and CX['h'][0] > H_MDF + 3.5 + 4
S = 3.6; W, H = 1900, 1180
im = Image.new('RGB', (W, H), 'white'); d = ImageDraw.Draw(im)
d.text((W/2, 42), 'Onde fica a caixa do ESP32 e da plaquinha (estudo)', font=F(42), fill='#111', anchor='mm')
T = lambda x, y: (480 - y*S, 590 - x*S)       # vista de cima: frente para cima, -y para a direita
def box(p, q, **k): d.rounded_rectangle((min(p[0],q[0]),min(p[1],q[1]),max(p[0],q[0]),max(p[1],q[1])), 8, **k)
d.text((480, 110), 'VISTA DE CIMA', font=F(32), fill='#1d4ed8', anchor='mm'); d.text((480, 158), 'frente (painel)', font=F(26), fill='#555', anchor='mm')
for r, f, o in ((114, '#eef2f7', '#64748b'), (R_MDF, '#ead7b5', '#a16207')):
    c = T(0, 0); d.ellipse((c[0]-r*S, c[1]-r*S, c[0]+r*S, c[1]+r*S), fill=f, outline=o, width=4)
box(T(FONTE['x'][0], FONTE['y'][1]), T(FONTE['x'][1], FONTE['y'][0]), fill='#cbd5e1', outline='#334155', width=4)
box(T(-69.7, 42.3), T(-30.3, -42.3), fill='#dc2626', outline='#7f1d1d', width=4)
d.text(T(20, 0), 'FONTE\n12 V', font=F(34), fill='#111', anchor='mm', align='center'); d.text(T(-50, 0), 'tampa 220 V', font=F(28), fill='white', anchor='mm')
box(T(CX['x'][0], CX['y'][1]), T(CX['x'][1], CX['y'][0]), fill='#86efac', outline='#15803d', width=6)
d.text(T(16, -68.5), 'CAIXA\nESP32\n+\nplaqui-\nnha', font=F(28), fill='#14532d', anchor='mm', align='center')
box(T(-103, 27), T(-114, -27), fill='#fca5a5', outline='#7f1d1d', width=3); d.text((480, 1030), 'traseira: tomada e porta de acesso', font=F(26), fill='#555', anchor='mm')
Z = lambda y, h: (1420 - y*S, 1010 - h*S)     # corte visto de tras: -y para a direita
d.text((1420, 110), 'VISTA DE TRÁS (corte)', font=F(32), fill='#1d4ed8', anchor='mm')
for s in (1, -1): d.line((*Z(s*112, 0), *Z(s*114, 232)), fill='#64748b', width=6)
d.line((*Z(112, 0), *Z(-112, 0)), fill='#64748b', width=6)
box(Z(R_MDF, 15.5), Z(-R_MDF, H_MDF), fill='#ead7b5', outline='#a16207', width=3); d.text(Z(0, 23), 'MDF 15 mm', font=F(24), fill='#713f12', anchor='mm')
box(Z(112, H_PISO), Z(-112, 231), fill='#ead7b5', outline='#a16207', width=3); d.text(Z(0, 241), 'piso das bolas', font=F(26), fill='#713f12', anchor='mm')
box(Z(42.3, 33.5), Z(-42.3, 69.5), fill='#cbd5e1', outline='#334155', width=4); d.text(Z(0, 51), 'FONTE', font=F(32), fill='#111', anchor='mm')
d.rounded_rectangle((*Z(30, 222), *Z(-30, 140)), 8, outline='#64748b', width=3, fill='#f1f5f9'); d.text(Z(0, 181), 'motor\ndo disco\n(espaço)', font=F(24), fill='#475569', anchor='mm', align='center')
box(Z(CX['y'][1], CX['h'][0]), Z(CX['y'][0], CX['h'][1]), fill='#86efac', outline='#15803d', width=6)
d.text(Z(-68.5, 150), 'ESP32', font=F(28), fill='#14532d', anchor='mm'); d.text(Z(-68.5, 78), 'plaqui-\nnha', font=F(28), fill='#14532d', anchor='mm', align='center')
d.line((*Z(-49, 112), *Z(-88, 112)), fill='#15803d', width=3)
for y in (-52, -85): d.line((*Z(y, 40), *Z(y, H_MDF)), fill='#15803d', width=12)
d.text((W/2, 1100), 'Verde = caixa em pé, do lado dos 12 V, fora da zona da tampa de 220 V.', font=F(30), fill='#15803d', anchor='mm')
d.text((W/2, 1145), 'Tamanho provisório: cerca de 82 × 43 × 145 mm. Falta medir as placas.', font=F(28), fill='#555', anchor='mm')
im.save(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'caixa-eletronica.png')); print('cabe: OK')
