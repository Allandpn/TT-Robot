#!/usr/bin/env python3
"""Teste de um par IR na protoboard (etapa 2.3, passo 3): confere e desenha."""
import os
from PIL import Image, ImageDraw, ImageFont
# So a metade de baixo (letras a-e), colunas 32 a 44, longe do chip (4 a 25). Trilhas + e - nao sao usadas.
RES = [('150 Ω','d32','d36','#9333ea'), ('10 kΩ','b32','b40','#2563eb')]
FIOS = [('a32','V da linha D34','#d97706'), ('a44','G da linha D34','#111'),
        ('e36','emissor: perna LONGA','#64748b'), ('e44','emissor: perna CURTA','#64748b'),
        ('e40','receptor: perna CURTA','#7c2d12'), ('c44','receptor: perna LONGA','#7c2d12'),
        ('a40','ponta VERMELHA do multímetro','#0f766e'), ('b44','ponta PRETA do multímetro','#0f766e')]
n = lambda f: int(f[1:])
V, A, S, G = 32, 36, 40, 44
fd = dict((t, n(f)) for f, t, _ in FIOS)
assert {n(RES[0][1]), n(RES[0][2])} == {V, A} and {n(RES[1][1]), n(RES[1][2])} == {V, S}
assert [fd[k] for k in ('V da linha D34','emissor: perna LONGA','emissor: perna CURTA','receptor: perna CURTA','receptor: perna LONGA','G da linha D34')] == [V, A, G, S, G, G]
us = [f for f, *_ in FIOS] + [f for r in RES for f in r[1:3]]; assert len(us) == len(set(us)) and len({V, A, S, G}) == 4

P = 84; X0 = 250; Y0 = 470
Y = {c: Y0+i*P for i, c in enumerate('edcba')}; x = lambda c: X0+(c-30)*P
F = lambda s: ImageFont.truetype('/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf', s)
W, H = X0*2+16*P+140, 1560
im = Image.new('RGB', (W, H), 'white'); d = ImageDraw.Draw(im)
d.text((W/2,45), 'Sensor IR na protoboard: um par de teste', font=F(46), fill='#111', anchor='mm')
d.text((W/2,100), 'só a metade de baixo, letras "a" a "e", colunas 30 a 46; não use as trilhas + e −', font=F(30), fill='#555', anchor='mm')
d.rectangle((X0-90,Y0-75,x(46)+90,Y['a']+80), fill='#f6f6f4', outline='#999', width=3)
NOME = {V:('3,3 V','#fde68a'), A:('emissor','#e2e8f0'), S:('SINAL','#99f6e4'), G:('GND','#cbd5e1')}
for c, (t, cor) in NOME.items(): d.rounded_rectangle((x(c)-27,Y['e']-27,x(c)+27,Y['a']+27), 12, fill=cor)
for c in range(30,47):
    for y in Y.values(): d.rectangle((x(c)-9,y-9,x(c)+9,y+9), fill='#aaa')
    for yy in (Y['e']-52, Y['a']+52): d.text((x(c),yy), str(c), font=F(25), fill='#b91c1c' if c in NOME else '#555', anchor='mm')
for c, y in Y.items():
    for xx in (X0-60, x(46)+60): d.text((xx,y), c, font=F(32), fill='#555', anchor='mm')
pos = lambda f: (x(n(f)), Y[f[0]])
def dot(p, c, r=13): d.ellipse((p[0]-r,p[1]-r,p[0]+r,p[1]+r), fill=c)
def caixa(q, t, c, s=27, anc='mm'):
    bb = d.textbbox(q, t, font=F(s), anchor=anc); d.rounded_rectangle((bb[0]-12,bb[1]-9,bb[2]+12,bb[3]+9), 9, fill=c); d.text(q, t, font=F(s), fill='white', anchor=anc)
LUG = {'e36':(x(33),200), 'e40':(x(40),290), 'e44':(x(44),200),
       'a32':(x(31),Y['a']+150), 'a40':(x(37),Y['a']+220), 'a44':(x(43),Y['a']+150)}
for f, t, c in FIOS:
    p = pos(f)
    if f in LUG: q = LUG[f]
    else: q = (x(46)+110, p[1])
    d.line((*p, *q), fill=c, width=8); dot(p, c)
for t, a, b, c in RES:
    p, q = pos(a), pos(b); d.line((*p,*q), fill='#777', width=8); dot(p,c); dot(q,c); caixa(((p[0]+q[0])/2,p[1]), t, c, 30)
for f, t, c in FIOS:
    if f in LUG: caixa(LUG[f], t, c)
    else: caixa((x(46)+85, pos(f)[1]), {'c44':'receptor: LONGA','b44':'multímetro: PRETA'}[f], c, 25, 'lm')
# as duas pecas
y = 1330
d.text((W/2,y-210), 'As duas pontas redondas de frente uma para a outra, a 5 cm', font=F(34), fill='#111', anchor='mm')
def led(cx, lado, cor, nome, longa, curta):
    d.rounded_rectangle((min(cx,cx+lado*100),y-45,max(cx,cx+lado*100),y+45), 8, fill=cor, outline='#111', width=3)
    d.ellipse((cx+lado*100-45,y-45,cx+lado*100+45,y+45), fill=cor, outline='#111', width=3); d.rectangle((min(cx+lado*4,cx+lado*100),y-42,max(cx+lado*4,cx+lado*100),y+42), fill=cor)
    d.line((cx,y-24,cx-lado*260,y-24), fill='#555', width=7); d.line((cx,y+24,cx-lado*180,y+24), fill='#555', width=7)
    d.text((cx,y-90), nome, font=F(30), fill='#111', anchor='mm')
    d.text((cx-lado*130,y-50), longa, font=F(25), fill='#111', anchor='mm'); d.text((cx-lado*100,y+56), curta, font=F(25), fill='#111', anchor='mm')
led(W/2-330, 1, '#f8fafc', 'EMISSOR (transparente)', 'longa: e36', 'curta: e44')
led(W/2+330, -1, '#374151', 'RECEPTOR (escuro)', 'longa: c44', 'curta: e40')
for dy in (-18,0,18):
    for i in range(6): d.line((W/2-165+i*58,y+dy,W/2-135+i*58,y+dy), fill='#dc2626', width=5)
d.text((W/2,y+150), 'cada perna entra na ponta fêmea de um jumper; a ponta macho vai no furo indicado', font=F(28), fill='#555', anchor='mm')
AQUI = os.path.dirname(os.path.abspath(__file__))
im.save(os.path.join(AQUI, 'protoboard-ir.png'))
# ---- passo 7: sinal ao GPIO 34 por 1 kOhm ----
NOVO = ['c40', 'c34', 'e34']
assert not set(NOVO) & set(us) and n('c34') not in (V, A, S, G) and n('c40') == S
d.rectangle((0, 0, W, 130), fill='white')
d.text((W/2,45), 'Sensor IR: ligando o sinal no ESP32', font=F(46), fill='#111', anchor='mm')
d.text((W/2,100), 'novo: resistor de 1 kΩ de c40 a c34 e um jumper de e34 ao pino S da linha D34', font=F(30), fill='#555', anchor='mm')
p, q = pos('c40'), pos('c34'); d.line((*p,*q), fill='#777', width=8); dot(p,'#db2777'); dot(q,'#db2777'); caixa(((p[0]+q[0])/2,p[1]), '1 kΩ', '#db2777', 30)
p = pos('e34'); q = (x(32), 330); d.line((*p,*q), fill='#db2777', width=8); dot(p,'#db2777'); caixa(q, 'S da linha D34', '#db2777')
im.save(os.path.join(AQUI, 'protoboard-ir-sinal.png')); print('circuito conferido: OK')
