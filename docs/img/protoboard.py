#!/usr/bin/env python3
"""Montagem de teste do SN74AHCT125N na protoboard MB-102: confere e desenha."""
import os
from PIL import Image, ImageDraw, ImageFont
# trilhas: T+ T- (cima), B+ B- (baixo). Furo = letra + coluna.
FIOS = [('a10','B-'),('a13','B-'),('a16','B-'),('a5','B-'),('a19','B-'),('j11','T-'),('j12','T-'),('j14','T-'),('j20','T-'),('j10','T+'),('T-','B-')]
PECAS = [('10 kΩ','b5','b11'),('10 kΩ','b14','b19'),('330 Ω','d15','d21'),('10 kΩ','i15','i20'),('330 Ω','g16','g22'),('104','h10','h11')]
CI = {**{i+1: 'e%d' % (10+i) for i in range(7)}, **{14-i: 'f%d' % (10+i) for i in range(7)}}
def no(f): return f if f[0] in 'TB' else ('b' if f[0] in 'abcde' else 't') + f[1:]
pai = {}
def r(x):
    pai.setdefault(x, x)
    while pai[x] != x: x = pai[x]
    return x
for a, b in FIOS: pai[r(no(a))] = r(no(b))
G, V = r('B-'), r('T+')
assert G != V and all(r(no(CI[p])) == G for p in (1,4,7,10,12,13)) and r(no(CI[14])) == V
def par(i): return {r(no(PECAS[i][1])), r(no(PECAS[i][2]))}
s = [r(no(CI[p])) for p in (2,3,5,6,8,9,11)]; assert len(set(s)) == 7 and not {G, V} & set(s)
assert par(0) == {r(no(CI[2])), G} and par(1) == {r(no(CI[5])), G} and par(3) == {r(no(CI[9])), G} and par(5) == {V, G}
assert par(2) == {r(no(CI[6])), 'b21'} and par(4) == {r(no(CI[8])), 't22'}
us = [f for x in FIOS for f in x if f[0] not in 'TB'] + [f for p in PECAS for f in p[1:]] + list(CI.values()); assert len(us) == len(set(us))

P, X0 = 66, 150
# como na placa do Allan: + de cima junto da letra j
Y = {'T-':250,'T+':316}; Y.update({c: 430+i*P for i, c in enumerate('jihgf')}); Y.update({c: 430+6*P+i*P for i, c in enumerate('edcba')})
Y['B-'] = Y['a']+114; Y['B+'] = Y['a']+180
F = lambda n: ImageFont.truetype('/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf', n)
x = lambda c: X0+(c-3)*P
im = Image.new('RGB', (X0*2+22*P, Y['B+']+110), 'white'); d = ImageDraw.Draw(im); W = im.width
d.text((W/2,45), 'Protoboard: teste do chip, sem energia', font=F(46), fill='#111', anchor='mm')
d.text((W/2,105), 'coluna 1 para a esquerda, letra "a" embaixo (o desenho mostra só as colunas 3 a 25)', font=F(30), fill='#555', anchor='mm')
d.rectangle((60,205,W-60,Y['B+']+45), fill='#f6f6f4', outline='#999', width=3)
d.rectangle((60,Y['f']+38,W-60,Y['e']-38), fill='#ddd')
for t in ('T+','T-','B-','B+'):
    c = '#d11' if '+' in t else '#1d4ed8'; yy = Y[t]+(-33 if t in ('T-','B-') else 33); d.line((100,yy,W-100,yy), fill=c, width=4)
    for xx in (85,W-85): d.text((xx,Y[t]), t[1].replace('-','−'), font=F(44), fill=c, anchor='mm')
for c in range(3,26):
    for k, y in Y.items():
        if len(k) == 2 and c % 6 == 2: continue
        d.rectangle((x(c)-9,y-9,x(c)+9,y+9), fill='#bbb')
    for y in (Y['j']-42, Y['a']+42): d.text((x(c),y), str(c), font=F(23), fill='#555', anchor='mm')
for c in 'abcdefghij':
    for xx in (100,W-100): d.text((xx,Y[c]), c, font=F(30), fill='#555', anchor='mm')
pos = lambda f: (x(int(f[1:])), Y[f[0]])
def dot(p, c): d.ellipse((p[0]-11,p[1]-11,p[0]+11,p[1]+11), fill=c)
d.rounded_rectangle((x(10)-28,Y['f']-4,x(16)+28,Y['e']+4), 8, fill='#222')
d.pieslice((x(10)-46,(Y['e']+Y['f'])/2-18,x(10)-10,(Y['e']+Y['f'])/2+18), -90, 90, fill='#f6f6f4')
d.text((x(13),(Y['e']+Y['f'])/2), 'SN74AHCT125N', font=F(30), fill='white', anchor='mm')
for p, f in CI.items():
    q = pos(f); d.ellipse((q[0]-19,q[1]-19,q[0]+19,q[1]+19), fill='white', outline='#111', width=3); d.text(q, str(p), font=F(23), fill='#111', anchor='mm')
for a, b in FIOS:
    if a == 'T-': p, q = (x(24),Y['T-']), (x(24),Y['B-'])
    else:
        p = pos(a); c = int(a[1:]); q = (x(c+1 if c % 6 == 2 else c), Y[b])
    c = '#d11' if b == 'T+' else '#111'; d.line((*p,*q), fill=c, width=9); dot(p,c); dot(q,c)
COR = {'10 kΩ':'#2563eb','330 Ω':'#f97316','104':'#a16207'}
for v, a, b in PECAS:
    p, q = pos(a), pos(b); d.line((*p,*q), fill='#888', width=7); dot(p,COR[v]); dot(q,COR[v]); m = (p[0]+q[0])/2; h = 62 if v != '104' else 24
    d.rounded_rectangle((m-h,p[1]-22,m+h,p[1]+22), 14, fill=COR[v]); d.text((m,p[1]), v, font=F(27 if h > 30 else 22), fill='white', anchor='mm')
AQUI = os.path.dirname(os.path.abspath(__file__))
im.save(os.path.join(AQUI, 'protoboard.png'))

# ---- Teste com energia (etapa 2.2): ESP32 no USB, 1 kOhm em serie no 3V3 ----
EXTRA = ['j4', 'i4', 'i8', 'h8', 'a11', 'a14', 'j15', 'c12', 'c18']
assert len(set(EXTRA + us)) == len(EXTRA) + len(us), 'furo ja usado'
assert r(no('a11')) == r(no(CI[2])) and r(no('a14')) == r(no(CI[5])) and r(no('j15')) == r(no(CI[9])) and r(no('c12')) == r(no(CI[3]))
assert r('t4') not in (G, V) and r('t8') not in (G, V) and r('b18') not in (G, V)
d.rectangle((0, 0, W, 200), fill='white')
d.text((W/2,45), 'Protoboard ligada ao ESP32: teste dos 3 canais', font=F(46), fill='#111', anchor='mm')
d.text((W/2,105), 'fios novos destacados; mude o fio de teste só com o carregador fora da tomada', font=F(30), fill='#555', anchor='mm')
def etq(p, t, c, dx, dy, anc='mm'):
    q = (p[0]+dx, p[1]+dy); d.line((*p, *q), fill=c, width=7); dot(p, c)
    bb = d.textbbox(q, t, font=F(25), anchor=anc); d.rounded_rectangle((bb[0]-10,bb[1]-8,bb[2]+10,bb[3]+8), 8, fill=c); d.text(q, t, font=F(25), fill='white', anchor=anc)
etq((x(25),Y['T+']), 'VIN do ESP32', '#d11', -20, 62)
etq((x(3),Y['B-']), 'GND do ESP32', '#111', 30, 120)
etq(pos('j4'), '3V3 do ESP32', '#d97706', 40, -50)
p, q = pos('i4'), pos('i8'); d.line((*p,*q), fill='#888', width=7); dot(p,'#9333ea'); dot(q,'#9333ea'); m=(p[0]+q[0])/2
d.rounded_rectangle((m-62,p[1]-22,m+62,p[1]+22), 14, fill='#9333ea'); d.text((m,p[1]), '1 kΩ', font=F(27), fill='white', anchor='mm')
p, q = pos('c12'), pos('c18'); d.line((*p,*q), fill='#888', width=7); dot(p,'#f97316'); m=(p[0]+q[0])/2
d.rounded_rectangle((m-62,p[1]-22,m+62,p[1]+22), 14, fill='#f97316'); d.text((m,p[1]), '330 Ω', font=F(27), fill='white', anchor='mm')
etq(pos('h8'), 'fio de TESTE', '#db2777', -110, 62)
for f, t, dx, dy in (('a11','TESTE 1',0,64),('a14','TESTE 2',30,64),('j15','TESTE 3',90,-48)): etq(pos(f), t, '#db2777', dx, dy)
for f, t, dx, dy in (('c18','MEDE 1',110,0),('d21','MEDE 2',60,62),('g22','MEDE 3',60,62)): etq(pos(f), t, '#0f766e', dx, dy)
im.save(os.path.join(AQUI, 'protoboard-teste.png'))
print('circuito conferido: OK')
