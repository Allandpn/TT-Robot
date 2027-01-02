#!/usr/bin/env python3
"""Treino de solda em placa perfurada (etapa 1.4, passo 3): canto livre e solda boa x ruim."""
import os, re
from PIL import Image, ImageDraw, ImageFont
AQUI = os.path.dirname(os.path.abspath(__file__))
# furos do treino, vistos pelo lado das pecas; nenhum pode ser usado pela plaquinha
TREINO = ['Q2','U2'] + [c+'4' for c in 'QRST']
src = open(os.path.join(AQUI, 'plaquinha.py'), encoding='utf8').read()
usados = set(re.findall(r"'([A-U]\d{1,2})'", re.sub(r"\('R\d+',", '(', src)))  # tira os nomes R1..R16
assert not set(TREINO) & usados, 'treino em cima da plaquinha'
F = lambda n: ImageFont.truetype('/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf', n)
W, H = 1700, 1500
im = Image.new('RGB', (W, H), 'white'); d = ImageDraw.Draw(im)
t = lambda x, y, s, n=30, c='#111', a='mm': d.text((x, y), s, font=F(n), fill=c, anchor=a)
t(W/2, 45, 'Treino: canto livre da plaquinha', 46)
t(W/2, 100, 'lado das PEÇAS, canto de cima à direita; a placa continua para a esquerda e para baixo', 29, '#555')
P = 110; X0 = 480; Y0 = 230; C = 'OPQRSTU'
pos = lambda h: (X0+C.index(h[0])*P, Y0+(int(h[1:])-1)*P)
d.rectangle((X0-70, Y0-60, X0+6*P+60, Y0+4*P+60), fill='#f3ead2', outline='#777', width=3)
for c in C: t(pos(c+'1')[0], Y0-88, c, 32)
for r in range(1, 6): t(X0-105, pos('O%d' % r)[1], str(r), 32)
for c in C:
    for r in range(1, 6):
        x, y = pos(c+str(r)); d.ellipse((x-18,y-18,x+18,y+18), fill='#d9a05b'); d.ellipse((x-8,y-8,x+8,y+8), fill='white')
a, b = pos('Q2'), pos('U2'); d.line((*a,*b), fill='#888', width=9); m = (a[0]+b[0])/2
d.rounded_rectangle((m-120,a[1]-32,m+120,a[1]+32), 16, fill='#2563eb'); t(m, a[1], 'resistor 10 kΩ', 27, 'white')
a, b = pos('Q4'), pos('T4')
for i in range(0, 3*P, 24): d.line((a[0]+i,a[1],min(a[0]+i+13,b[0]),a[1]), fill='#dc2626', width=9)
for h in ('Q2','U2','Q4','T4'): x, y = pos(h); d.ellipse((x-15,y-15,x+15,y+15), fill='#2563eb' if h[1]=='2' else '#dc2626')
t((a[0]+b[0])/2, a[1]+52, 'fio nu, por BAIXO (lado do cobre)', 27, '#dc2626')
# cortes laterais
y = 1180
t(W/2, 850, 'Como fica a solda, vista de lado (cobre virado para cima)', 38)
def corte(cx, nome, cor, sub, kind):
    d.rectangle((cx-190,y,cx+190,y+70), fill='#e7d9ae', outline='#999'); d.rectangle((cx-22,y,cx+22,y+70), fill='white')
    for s in (-1,1): d.rectangle((min(cx+s*22,cx+s*85),y-12,max(cx+s*22,cx+s*85),y), fill='#d9853b')
    S = '#aab4c0'
    if kind == 'boa':
        pts = [(cx-85,y-12)]+[(cx-85+73*(i/20), y-12-120*(i/20)**2.4) for i in range(21)]
        d.polygon(pts+[(2*cx-p[0],p[1]) for p in reversed(pts)], fill=S)
    elif kind == 'bola': d.ellipse((cx-62,y-118,cx+62,y-22), fill=S)
    else: d.polygon([(cx-85,y-12),(cx-60,y-80),(cx+40,y-95),(cx+190,y-60),(cx+190,y-12)], fill=S)
    if kind == 'ponte': d.rectangle((cx+125,y-12,cx+190,y), fill='#d9853b')
    d.rectangle((cx-8,y-165,cx+8,y+150), fill='#6b7280')
    t(cx, y+190, nome, 34, cor)
    for i, l in enumerate(sub): t(cx, y+232+i*34, l, 26, '#444')
corte(310, 'BOA', '#15803d', ['forma de vulcão, brilhante,','encosta no cobre em toda a volta'], 'boa')
corte(850, 'FRIA', '#b91c1c', ['bolinha presa só na perna;','falta calor no cobre'], 'bola')
corte(1390, 'PONTE', '#b91c1c', ['estanho demais:','encostou no furo vizinho'], 'ponte')
im.save(os.path.join(AQUI, 'treino-solda.png')); print('treino conferido: OK')
