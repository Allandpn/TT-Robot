#!/usr/bin/env python3
"""Plaquinha SN74AHCT125N: confere o circuito e gera os desenhos furo a furo.
No codigo, colunas A..U e linhas 1..21, vistas pelo lado das PECAS. Nos desenhos as colunas
sao numeros (A=1 ... U=21) e o furo se escreve coluna/linha: N9 = 14/9. Uso: python3 docs/img/plaquinha.py"""
import os
from PIL import Image, ImageDraw, ImageFont
C = 'ABCDEFGHIJKLMNOPQRSTU'
def rc(h): return C.index(h[0]), int(h[1:]) - 1
# (nome, valor, furo 1, furo 2)
R = [('R1','150','C1','G1'),('R2','10k','C3','G3'),('R3','1k','I3','M3'),('R4','150','C5','G5'),('R5','10k','C7','G7'),
     ('R6','10k','G9','C9'),('R7','10k','G12','C12'),('R8','330','I13','E13'),('R9','10k','P13','T13'),('R10','330','N14','R14'),
     ('R11','10k','C17','G17'),('R12','330','I17','M17'),('R13','10k','C19','G19'),('R14','330','I19','M19'),
     ('R15','10k','C21','G21'),('R16','330','I21','M21')]
CAP = ('C1','100n','N8','N9')
CI = {**{i+1: 'J%d' % (8+i) for i in range(7)}, **{14-i: 'M%d' % (8+i) for i in range(7)}}
# ligacoes no lado do cobre (fio nu, retas)
J = [('B1','C1'),('C1','C7'),('G1','H1'),('G3','I3'),('M3','N3'),('G5','H5'),('G7','I7'),
     ('G9','J9'),('H10','J10'),('G12','J12'),('I13','J13'),('E13','E14'),
     ('C9','C21'),('K8','K15'),('C15','T15'),('T13','T15'),
     ('J8','K8'),('J11','K11'),('J14','K14'),('K9','N9'),('M9','M10'),('K12','M12'),
     ('M8','O8'),('M13','P13'),('M14','N14'),('R14','S14'),
     ('G17','I17'),('M17','N17'),('G19','I19'),('M19','N19'),('G21','I21'),('M21','N21'),
     ('B11','C11'),('B13','C13'),('B17','C17'),('B19','C19')]
# fios que saem da placa: furo -> (texto, rede esperada)
W = {'B1':('3V3 do ESP32','3V3'),'H1':('SINAL 7 (br/marrom)','IRLED_CAB'),'H3':('SINAL 8 (marrom)','IR_CAB'),'N3':('GPIO 35','G35'),
     'H5':('emissor IR do cesto','IRLED_CES'),'H7':('receptor IR do cesto','G34'),'I7':('GPIO 34','G34'),
     'H9':('GPIO 22','G22'),'H10':('LED 1 (br/laranja) DADOS','LED_OUT'),'H12':('GPIO 19','G19'),'E14':('SINAL 4 (azul)','GIRO_CAB'),
     'O13':('GPIO 21','G21'),'S14':('SINAL 5 (br/azul)','INCL_CAB'),'O8':('+5 V (BUCK2-LED)','5V'),
     'H17':('GPIO 16','G16'),'N17':('SINAL 1 (br/laranja)','ESC1'),'H19':('GPIO 17','G17'),'N19':('SINAL 3 (br/verde)','ESC2'),
     'H21':('GPIO 18','G18'),'N21':('SINAL 6 (verde)','ESC3'),
     'B11':('GND do BUCK2-LED','GND'),'B13':('GND do ESP32','GND'),'B17':('GND: SINAL 2 (laranja)','GND'),'B19':('GND do IR do cesto','GND')}
# circuito esperado
EXP_CI = {1:'GND',2:'G22',3:'LED_OUT',4:'GND',5:'G19',6:'GIRO_Y',7:'GND',8:'INCL_Y',9:'G21',10:'GND',11:None,12:'GND',13:'GND',14:'5V'}
EXP_R = sorted([('150','3V3','IRLED_CAB'),('10k','3V3','IR_CAB'),('1k','G35','IR_CAB'),('150','3V3','IRLED_CES'),('10k','3V3','G34'),
     ('10k','G22','GND'),('10k','G19','GND'),('10k','G21','GND'),('10k','G16','GND'),('10k','G17','GND'),('10k','G18','GND'),
     ('330','GIRO_CAB','GIRO_Y'),('330','INCL_CAB','INCL_Y'),('330','ESC1','G16'),('330','ESC2','G17'),('330','ESC3','G18')])

def reta(a, b):
    (x0,y0),(x1,y1) = rc(a), rc(b); assert x0 == x1 or y0 == y1, (a, b)
    return [C[x]+str(y+1) for x in range(min(x0,x1),max(x0,x1)+1) for y in range(min(y0,y1),max(y0,y1)+1)]
def conferir():
    pai = {}
    def f(x):
        pai.setdefault(x, x)
        while pai[x] != x: x = pai[x]
        return x
    for a, b in J:
        p = reta(a, b)
        for q in p[1:]: pai[f(q)] = f(p[0])
    usados = [h for r in R for h in r[2:]] + list(CAP[2:]) + list(CI.values()) + list(W)
    assert len(usados) == len(set(usados)), 'furo usado duas vezes'
    nome = {}
    def dar(h, n): assert nome.setdefault(f(h), n) == n, (h, n, nome[f(h)])
    for h, (_, n) in W.items(): dar(h, n)
    for p, n in EXP_CI.items():
        if n: dar(CI[p], n)
    assert f(CI[11]) not in nome, 'pino 11 deve ficar livre'
    assert len(set(nome.values())) == len(nome), 'mesma rede em ilhas separadas'
    for x in usados: assert x == CI[11] or f(x) in nome, ('furo sem rede', x)
    assert sorted((v, *sorted((nome[f(a)], nome[f(b)]))) for _, v, a, b in R) == EXP_R
    assert {nome[f(CAP[2])], nome[f(CAP[3])]} == {'5V', 'GND'}
    # fios externos nao podem cair debaixo do corpo de um resistor ou do CI
    for r in R:
        for h in reta(r[2], r[3])[1:-1]: assert h not in usados, ('sob', r[0], h)
    for h in W: assert not (C.index(h[0]) in range(9,13) and 8 <= int(h[1:]) <= 14)
    return {h: nome.get(f(h)) for a, b in J for h in reta(a, b)}
redes = conferir()

P, M = 74, 150
COR = {'GND':'#222','3V3':'#d97706','5V':'#d11'}
VAL = {'330':('#f97316','330 Ω'),'10k':('#2563eb','10 kΩ'),'150':('#16a34a','150 Ω'),'1k':('#9333ea','1 kΩ')}
def F(n):
    return ImageFont.truetype('/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf', n)
def base(titulo, sub, espelho):
    im = Image.new('RGB', (M*2+20*P, M*2+20*P+190), 'white'); d = ImageDraw.Draw(im)
    def xy(h):
        c, r = rc(h); return M + (20-c if espelho else c)*P, 190+M + r*P
    d.text((im.width/2, 45), titulo, font=F(46), fill='#111', anchor='mm'); d.text((im.width/2, 105), sub, font=F(31), fill='#555', anchor='mm')
    d.rounded_rectangle((M-60, 190+M-60, M+20*P+60, 190+M+20*P+60), 16, fill='#f3ead2' if not espelho else '#dfe8d4', outline='#777', width=3)
    for c in C:
        for y in (190+M-90, 190+M+20*P+90): d.text((xy(c+'1')[0], y), str(C.index(c)+1), font=F(32), fill='#1d4ed8', anchor='mm')
    d.text((im.width/2, 190+M-128), 'COLUNA', font=F(26), fill='#1d4ed8', anchor='mm')
    d.text((M-95, 190+M-60), 'LINHA', font=F(24), fill='#111', anchor='mm')
    for r in range(1, 22):
        for x in (M-95, M+20*P+95): d.text((x, xy('A%d' % r)[1]), str(r), font=F(32), fill='#111', anchor='mm')
        for c in C:
            x, y = xy(c+str(r)); d.ellipse((x-13,y-13,x+13,y+13), fill='#d9a05b'); d.ellipse((x-6,y-6,x+6,y+6), fill='white')
    return im, d, xy
def ponto(d, p, cor): d.ellipse((p[0]-11,p[1]-11,p[0]+11,p[1]+11), fill=cor)

def pecas(saida):
    im, d, xy = base('Lado das PEÇAS: resistores e capacitor', 'Cobre virado para baixo. O chip ainda NÃO entra.', False)
    a, b = xy('J8'), xy('M14')
    d.rounded_rectangle((a[0]-22,a[1]-30,b[0]+22,b[1]+30), 10, outline='#999', width=4)
    d.arc((a[0]+P*1.5-20,a[1]-50,a[0]+P*1.5+20,a[1]-10), 0, 180, fill='#999', width=4)
    d.text(((a[0]+b[0])/2, (a[1]+b[1])/2), 'lugar\ndo chip', font=F(28), fill='#777', anchor='mm', align='center')
    for n, v, h1, h2 in R:
        p, q = sorted((xy(h1), xy(h2))); cor, t = VAL[v]
        d.line((*p, *q), fill='#888', width=7); ponto(d, p, cor); ponto(d, q, cor)
        m = (p[0]+q[0])/2; d.rounded_rectangle((m-88,p[1]-27,m+88,p[1]+27), 16, fill=cor)
        d.text((m, p[1]), f'{n}  {t}', font=F(28), fill='white', anchor='mm')
    p, q = xy('N8'), xy('N9'); d.line((*p,*q), fill='#888', width=7)
    d.ellipse((p[0]-22,p[1]+12,p[0]+22,q[1]-12), fill='#eab308'); ponto(d,p,'#a16207'); ponto(d,q,'#a16207')
    d.text((p[0]+38, (p[1]+q[1])/2+2), 'C1  104', font=F(28), fill='#a16207', anchor='lm')
    im.save(saida)
def cobre(saida):
    im, d, xy = base('Lado do COBRE: ligações', 'Placa virada como página de livro: a coluna 1 fica na DIREITA', True)
    for a, b in J:
        d.line((*xy(a), *xy(b)), fill=COR.get(redes[a], '#2563eb'), width=17)
    for a, b in J:
        for h in (a, b): ponto(d, xy(h), '#fff')
    for p, h in CI.items():
        x, y = xy(h); d.ellipse((x-19,y-19,x+19,y+19), fill='white', outline='#111', width=3); d.text((x,y), str(p), font=F(24), fill='#111', anchor='mm')
    im.save(saida)
# testes de bipe do passo 8: nenhum pode apitar enquanto nao ha ligacoes no cobre
BIPE = [('N8','N9'),('C12','E13'),('G12','I13'),('P13','R14'),('N14','P13')]
num = lambda h: '%d/%d' % (C.index(h[0])+1, int(h[1:]))
def soldas(saida):
    # antes das ligacoes, cada solda de peca e uma ilha separada
    pad = {h for r in R for h in r[2:]} | set(CAP[2:]); assert all(a in pad and b in pad for a, b in BIPE)
    base0, d0, _ = base('Lado das SOLDAS: o que medir', 'Coluna 1 na DIREITA, como você vê a placa virada. Furo = coluna/linha', True)
    im = Image.new('RGB', (base0.width, base0.height+560), 'white'); im.paste(base0, (0, 0)); d = ImageDraw.Draw(im)
    xy = lambda h: (M+(20-rc(h)[0])*P, 190+M+rc(h)[1]*P)
    for n, v, a, b in R:
        p, q = sorted((xy(a), xy(b))); cor, t = VAL[v]
        for i in range(0, q[0]-p[0], 20): d.line((p[0]+i, p[1], min(p[0]+i+11, q[0]), p[1]), fill=cor, width=6)
        for k in (p, q): d.ellipse((k[0]-19,k[1]-19,k[0]+19,k[1]+19), fill=cor, outline='#111', width=2)
        m = (p[0]+q[0])/2; d.rounded_rectangle((m-62,p[1]-22,m+62,p[1]+22), 12, fill=cor); d.text((m,p[1]), t, font=F(27), fill='white', anchor='mm')
    for h in CAP[2:]:
        k = xy(h); d.ellipse((k[0]-19,k[1]-19,k[0]+19,k[1]+19), fill='#eab308', outline='#111', width=2)
    k = xy('N8'); d.text((k[0]-32, k[1]+P/2), 'capacitor', font=F(26), fill='#a16207', anchor='rm')
    y = base0.height+5; d.text((im.width/2, y), 'Bipe: NENHUM destes pares pode apitar', font=F(40), fill='#b91c1c', anchor='mm')
    for i, (a, b) in enumerate(BIPE):
        p, q = xy(a), xy(b); d.line((*p, *q), fill='#dc2626', width=7); u = 0.5
        m = (p[0]+(q[0]-p[0])*u, p[1]+(q[1]-p[1])*u)
        d.ellipse((m[0]-20,m[1]-20,m[0]+20,m[1]+20), fill='white', outline='#dc2626', width=4); d.text(m, str(i+1), font=F(28), fill='#dc2626', anchor='mm')
        yy = y+75+i*80; d.ellipse((230,yy-26,282,yy+26), fill='white', outline='#dc2626', width=4); d.text((256,yy), str(i+1), font=F(32), fill='#dc2626', anchor='mm')
        obs = '   capacitor: um bipe bem curto é normal' if i == 0 else ''
        d.text((320,yy), f'{num(a)}  com  {num(b)}'+obs, font=F(36), fill='#111', anchor='lm')
    im.save(saida)
# passo 9: ligacoes que nao chegam no chip nem terminam em furo de fio externo.
# As outras curtas sao feitas com a ponta do proprio fio externo; a coluna K (11) e feita com o chip.
P9 = [('C1','C7'),('C9','C21'),('C15','T15'),('T13','T15'),('G3','I3'),('G17','I17'),('G19','I19'),('G21','I21')]
SOLDAR = ['C1','C3','C5','C7','C9','C12','C15','C17','C19','C21','G15','K15','P15','T15','T13','G3','I3','G17','I17','G19','I19','G21','I21']
BIPE9_SIM = [('C1','C7'),('C9','C21'),('C21','T13'),('G3','I3'),('G17','I17'),('G19','I19'),('G21','I21')]
BIPE9_NAO = [('C7','C9'),('C1','T13'),('C17','G17'),('I17','I19'),('I19','I21'),('P13','T13')]
def passo9(saida):
    assert set(P9) <= set(J)
    pai = {}
    def f(x):
        pai.setdefault(x, x)
        while pai[x] != x: x = pai[x]
        return x
    cob = set()
    for a, b in P9:
        q = reta(a, b); cob |= set(q)
        for h in q[1:]: pai[f(h)] = f(q[0])
    assert not cob & set(CI.values()) and set(SOLDAR) <= cob and not set(SOLDAR) & set(W), 'furo de chip ou de fio tapado'
    assert all(f(a) == f(b) for a, b in BIPE9_SIM) and all(f(a) != f(b) for a, b in BIPE9_NAO)
    im0, d, xy = base('Lado das SOLDAS: primeiras ligações', 'Coluna 1 na DIREITA. Furo = coluna/linha', True)
    for r in R:
        for h in r[2:]:
            x, y = xy(h); d.ellipse((x-17,y-17,x+17,y+17), fill='#aab4c0', outline='#777')
    for h in CAP[2:]:
        x, y = xy(h); d.ellipse((x-17,y-17,x+17,y+17), fill='#aab4c0', outline='#777')
    for a, b in P9: d.line((*xy(a), *xy(b)), fill=COR.get(redes[a], '#2563eb'), width=15)
    for h in SOLDAR:
        x, y = xy(h); d.ellipse((x-17,y-17,x+17,y+17), fill='#cbd5e1', outline='#111', width=4)
    for h in W:
        x, y = xy(h)
        if h in cob: d.ellipse((x-20,y-20,x+20,y+20), fill='white', outline='#dc2626', width=5)
    for i, (a, b) in enumerate(P9):
        n = {1:'2', 2:'3', 3:'4'}.get(i, str(i+1)); q = reta(a, b); m = {1:('C10','C11'), 2:('J15','K15'), 3:('T13','T14')}.get(i, (a, b) if i else ('C4','C4'))
        if i >= 4: x, y = xy(b)[0]-46, xy(b)[1]
        else: x, y = xy(m[0])[0]+(-46 if i == 3 else 46 if i < 2 else 0), xy(m[1])[1]+(40 if i == 2 else 0)
        d.ellipse((x-21,y-21,x+21,y+21), fill='white', outline='#7c3aed', width=4); d.text((x,y), n, font=F(28), fill='#7c3aed', anchor='mm')
    x, y = xy('C8'); d.line((x-20,y-20,x+20,y+20), fill='#dc2626', width=7); d.line((x-20,y+20,x+20,y-20), fill='#dc2626', width=7)
    d.text((x-38, y), 'NÃO ligar aqui', font=F(28), fill='#dc2626', anchor='rm')
    im = Image.new('RGB', (im0.width, im0.height+150), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im); y = im0.height+20
    d.ellipse((120,y-17,154,y+17), fill='#cbd5e1', outline='#111', width=4); d.text((175,y), 'soldar o fio neste furo', font=F(32), fill='#111', anchor='lm')
    d.ellipse((120,y+48,160,y+88), fill='white', outline='#dc2626', width=5); d.text((175,y+68), 'deixar o furo ABERTO: ali entra um fio depois', font=F(32), fill='#dc2626', anchor='lm')
    im.save(saida)
# bipe geral antes do chip: (par, caminho desenhado)
B10_SIM = [['C1','C7'],['C9','C15','T15','T13'],['G3','I3'],['G17','I17'],['G19','I19'],['G21','I21']]
B10_NAO = [('N8','N9'),('C7','C9'),('C17','G17'),('I17','I19'),('I19','I21'),('P13','T13')]
def bipe10(saida):
    pai = {}
    def f(x):
        pai.setdefault(x, x)
        while pai[x] != x: x = pai[x]
        return x
    for a, b in P9:
        q = reta(a, b)
        for h in q[1:]: pai[f(h)] = f(q[0])
    assert all(f(c[0]) == f(c[-1]) for c in B10_SIM) and all(f(a) != f(b) for a, b in B10_NAO)
    im0, d, xy = base('Mapa do BIPE: lado das soldas', 'Coluna 1 na DIREITA. Encoste as pontas nas duas bolinhas de cada número', True)
    for h in [x for r in R for x in r[2:]] + list(CAP[2:]):
        x, y = xy(h); d.ellipse((x-16,y-16,x+16,y+16), fill='#aab4c0', outline='#777')
    for a, b in P9: d.line((*xy(a), *xy(b)), fill='#9ca3af', width=9)
    V, X = '#15803d', '#dc2626'; marca = []
    for i, c in enumerate(B10_SIM):
        for a, b in zip(c, c[1:]): d.line((*xy(a), *xy(b)), fill=V, width=13)
        for h in (c[0], c[-1]): x, y = xy(h); d.ellipse((x-21,y-21,x+21,y+21), fill=V, outline='#111', width=2)
        m = {0: (xy('C4')[0]+44, xy('C4')[1]), 1: (xy('K15')[0], xy('K15')[1]+42)}.get(i, (xy('H1')[0], xy(c[0])[1]-38)); marca.append((m, i+1, V))
    for i, (a, b) in enumerate(B10_NAO):
        p, q = xy(a), xy(b); n = 12
        for k in range(0, n, 2): d.line((p[0]+(q[0]-p[0])*k/n, p[1]+(q[1]-p[1])*k/n, p[0]+(q[0]-p[0])*(k+1)/n, p[1]+(q[1]-p[1])*(k+1)/n), fill=X, width=8)
        for h in (a, b):
            x, y = xy(h); d.ellipse((x-25,y-25,x+25,y+25), outline=X, width=6)
        m = [(p[0]+q[0])/2, (p[1]+q[1])/2]
        if p[0] == q[0]: m[0] -= 46
        else: m[1] -= 36
        marca.append((tuple(m), i+7, X))
    for m, n, c in marca: d.ellipse((m[0]-23,m[1]-23,m[0]+23,m[1]+23), fill='white', outline=c, width=4); d.text(m, str(n), font=F(27), fill=c, anchor='mm')
    im = Image.new('RGB', (im0.width, im0.height+540), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im); y = im0.height+15
    d.text((470, y), 'TEM que apitar', font=F(40), fill=V, anchor='mm'); d.text((1300, y), 'NÃO pode apitar', font=F(40), fill=X, anchor='mm')
    for x0, c, L, k in ((250, V, [(c[0], c[-1]) for c in B10_SIM], 1), (1040, X, B10_NAO, 7)):
        for i, (a, b) in enumerate(L):
            yy = y+70+i*72; d.ellipse((x0,yy-25,x0+50,yy+25), fill='white', outline=c, width=4); d.text((x0+25,yy), str(i+k), font=F(29), fill=c, anchor='mm')
            d.text((x0+80,yy), f'{num(a)}  com  {num(b)}', font=F(36), fill='#111', anchor='lm')
    d.text((im.width/2, y+505), 'No 7 (capacitor), um bipe bem curto é normal.', font=F(30), fill='#555', anchor='mm')
    im.save(saida)
# ordem de solda do chip: alterna os lados para não esquentar sempre o mesmo ponto
ORDEM = [1,8,14,7,4,11,2,9,6,13,3,10,5,12]
def solda_chip(saida):
    assert sorted(ORDEM) == list(range(1, 15))
    im0, d, xy = base('Soldar o CHIP: lado das soldas', 'Coluna 1 na DIREITA. O número na bolinha é a ORDEM de solda', True)
    for h in [x for r in R for x in r[2:]] + list(CAP[2:]):
        x, y = xy(h); d.ellipse((x-16,y-16,x+16,y+16), fill='#aab4c0', outline='#777')
    for a, b in P9: d.line((*xy(a), *xy(b)), fill='#9ca3af', width=9)
    a, b = xy('M8'), xy('J14'); d.rectangle((a[0]-40,a[1]-45,b[0]+40,b[1]+45), outline='#555', width=3)
    for i, n in enumerate(ORDEM):
        x, y = xy(f'J{7+n}' if n <= 7 else f'M{22-n}'); c = '#dc2626' if i < 2 else '#1d4ed8'
        d.ellipse((x-27,y-27,x+27,y+27), fill=c, outline='#111', width=2); d.text((x,y), str(i+1), font=F(30), fill='white', anchor='mm')
    im = Image.new('RGB', (im0.width, im0.height+150), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im)
    for k, l in enumerate(('Comece pelas duas VERMELHAS (1 = furo 10/8, 2 = furo 13/14) e confira se o chip está encostado.', 'Depois as azuis, na ordem. 2 segundos por pino. Não solde os pinos entre si.')):
        d.text((im.width/2, im0.height+30+k*55), l, font=F(30), fill='#111', anchor='mm')
    im.save(saida)
# passo 12: GND do chip. Solda nos furos de cada trecho
P12 = [('K8','K15'),('J8','K8'),('J11','K11'),('J14','K14'),('K9','N9'),('M9','M10'),('K12','M12')]
P12_SOLDA = ['K8','K9','K11','K12','K14','K15','J8','J11','J14','M9','N9','M10','M12']
def passo12(saida, rede):
    assert all(p in J for p in P12)
    gnd = rede['C9']; pinos = list(CI.values())
    assert all(rede[h] == gnd for a, b in P12 for h in reta(a, b))
    sim = [h for h in pinos if rede.get(h) == gnd]; nao = [h for h in pinos if h not in sim]
    assert sorted(sim) == sorted(['J8','J11','J14','M9','M10','M12'])
    im0, d, xy = base('Passo 12: GND do chip (lado das soldas)', 'Coluna 1 na DIREITA. VERDE = fio novo. Bolinha PRETA = soldar. VERMELHO = não encostar', True)
    for h in [x for r in R for x in r[2:]] + list(CAP[2:]):
        x, y = xy(h); d.ellipse((x-16,y-16,x+16,y+16), fill='#aab4c0', outline='#777')
    for a, b in P9: d.line((*xy(a), *xy(b)), fill='#9ca3af', width=9)
    for a, b in P12: d.line((*xy(a), *xy(b)), fill='#15803d', width=14)
    for h in P12_SOLDA: x, y = xy(h); d.ellipse((x-17,y-17,x+17,y+17), fill='#111')
    for h in nao + ['N8']:
        x, y = xy(h); d.ellipse((x-22,y-22,x+22,y+22), fill='#fecaca', outline='#dc2626', width=6)
    for n, (h, dx, dy) in {'A': ('K10', 33, 35), 'B': ('J8', 36, -40), 'C': ('J11', 52, 0), 'D': ('J14', 52, 0), 'E': ('L9', 0, 36), 'F': ('M10', -52, 0), 'G': ('L12', 0, 36)}.items():
        x, y = xy(h); x += dx; y += dy
        d.ellipse((x-22,y-22,x+22,y+22), fill='white', outline='#15803d', width=4); d.text((x,y), n, font=F(27), fill='#15803d', anchor='mm')
    im = Image.new('RGB', (im0.width, im0.height+400), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im); y = im0.height+25
    d.text((im.width/2, y), 'BIPE: uma ponta parada em 3/9 (GND), a outra em cada pino do chip', font=F(34), fill='#111', anchor='mm')
    for x0, c, t1, hs in ((70, '#15803d', 'TEM que apitar', sim), (900, '#dc2626', 'NÃO pode apitar', nao)):
        d.text((x0, y+75), t1, font=F(38), fill=c, anchor='lm')
        for k, col in enumerate('JM'):
            d.text((x0, y+145+k*65), '   '.join(num(h) for h in sorted((h for h in hs if h[0] == col), key=lambda h: int(h[1:]))), font=F(36), fill='#111', anchor='lm')
    d.text((im.width/2, y+310), 'Número na tela sem apito é normal (é o chip).', font=F(30), fill='#555', anchor='mm')
    im.save(saida)
# passo 13: sinais curtos do chip (8/10-10/10 e 14/8-15/8 ficam para a ponta dos fios externos)
P13 = [('J13','I13'),('M14','N14'),('M8','N8'),('G9','J9'),('G12','J12'),('M13','P13')]
B13_NAO = [('C9','J9'),('C9','J12'),('C9','J13'),('C9','M8'),('C9','M13'),('C9','M14'),('J9','J10'),('J12','J13'),('M13','M14')]
def passo13(saida, rede):
    assert all(any(set(reta(*p)) <= set(reta(*j)) for j in J) for p in P13)
    assert all(rede[a] != rede[b] for a, b in B13_NAO)
    livres = [h for a, b in P13 for h in reta(a, b) if h in W]
    assert sorted(livres) == sorted(['H9','H12','O13'])
    im0, d, xy = base('Passo 13: sinais do chip (lado das soldas)', 'Coluna 1 na DIREITA. AZUL e VERMELHO = fio novo. Bolinha PRETA = soldar', True)
    for h in [x for r in R for x in r[2:]] + list(CAP[2:]) + list(CI.values()):
        x, y = xy(h); d.ellipse((x-16,y-16,x+16,y+16), fill='#aab4c0', outline='#777')
    for a, b in P9 + P12: d.line((*xy(a), *xy(b)), fill='#9ca3af', width=9)
    for i, (a, b) in enumerate(P13):
        c = '#dc2626' if rede[a] == '5V' else '#1d4ed8'; p, q = xy(a), xy(b); pts = [p, q]
        if len(reta(a, b)) > 2:  # desvia para a linha de cima, deixando os furos livres
            s = 1 if q[0] > p[0] else -1; pts = [p, (p[0]+s*36, p[1]-20), (q[0]-s*36, q[1]-20), q]
        d.line(pts, fill=c, width=12, joint='curve')
        for h in (a, b): x, y = xy(h); d.ellipse((x-17,y-17,x+17,y+17), fill='#111')
        x, y = (p[0]+q[0])/2, (p[1]+q[1])/2
        x, y = {0: (x, y+40), 1: (x, y+40), 2: (x, y-42), 3: (x, y-46), 4: (x, y-46), 5: (x, y-46)}[i]
        d.ellipse((x-22,y-22,x+22,y+22), fill='white', outline=c, width=4); d.text((x,y), 'HIJKLM'[i], font=F(27), fill=c, anchor='mm')
    for h in livres: x, y = xy(h); d.ellipse((x-20,y-20,x+20,y+20), outline='#f59e0b', width=6)
    im = Image.new('RGB', (im0.width, im0.height+620), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im); y = im0.height+15
    d.text((im.width/2, y), 'Furos com anel AMARELO (8/9, 8/12 e 15/13): não tapar, vão receber fio.', font=F(32), fill='#b45309', anchor='mm')
    d.text((110, y+75), 'TEM que apitar', font=F(38), fill='#15803d', anchor='lm'); d.text((860, y+75), 'NÃO pode apitar', font=F(38), fill='#dc2626', anchor='lm')
    for i, (a, b) in enumerate(P13): d.text((110, y+140+i*60), f"{'HIJKLM'[i]}:  {num(a)}  com  {num(b)}", font=F(34), fill='#111', anchor='lm')
    d.text((860, y+140), '3/9 (GND) com:', font=F(34), fill='#111', anchor='lm')
    g = [num(b) for a, b in B13_NAO if a == 'C9']
    d.text((900, y+200), '   '.join(g[:3]), font=F(34), fill='#111', anchor='lm'); d.text((900, y+260), '   '.join(g[3:]), font=F(34), fill='#111', anchor='lm')
    for i, (a, b) in enumerate([p for p in B13_NAO if p[0] != 'C9']): d.text((860, y+330+i*60), f'{num(a)}  com  {num(b)}', font=F(34), fill='#111', anchor='lm')
    d.text((im.width/2, y+560), 'No 13/8 (ligado ao capacitor), um bipe bem curto é normal.', font=F(30), fill='#555', anchor='mm')
    im.save(saida)
def bipe13(saida):
    V, X = '#15803d', '#dc2626'
    im0, d, xy = base('Mapa do BIPE do passo 13: lado das soldas', 'Coluna 1 na DIREITA', True)
    for h in [x for r in R for x in r[2:]] + list(CAP[2:]) + list(CI.values()):
        x, y = xy(h); d.ellipse((x-14,y-14,x+14,y+14), fill='#cbd5e1', outline='#888')
    for a, b in P9 + P12: d.line((*xy(a), *xy(b)), fill='#cbd5e1', width=8)
    def selo(x, y, n, c): d.ellipse((x-21,y-21,x+21,y+21), fill='white', outline=c, width=4); d.text((x,y), str(n), font=F(25), fill=c, anchor='mm')
    off = {1: (0,42), 2: (0,42), 3: (0,-42), 4: (0,-36), 5: (0,-36), 6: (0,-36)}
    for i, (a, b) in enumerate(P13, 1):
        p, q = xy(a), xy(b); d.line((*p, *q), fill=V, width=12)
        for x, y in (p, q): d.ellipse((x-20,y-20,x+20,y+20), fill=V, outline='#111', width=2)
        selo((p[0]+q[0])/2+off[i][0], (p[1]+q[1])/2+off[i][1], i, V)
    x, y = xy('C9'); d.ellipse((x-34,y-34,x+34,y+34), fill='#111'); d.text((x,y), 'GND', font=F(24), fill='white', anchor='mm')
    g = [b for a, b in B13_NAO if a == 'C9']; o = [p for p in B13_NAO if p[0] != 'C9']
    for h in {h for p in B13_NAO for h in p} - {'C9'}: x, y = xy(h); d.ellipse((x-26,y-26,x+26,y+26), outline=X, width=5)
    im = Image.new('RGB', (im0.width, im0.height+800), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im); y0 = im0.height+15
    def lin(x, y, n, c, txt): d.ellipse((x,y-25,x+50,y+25), fill='white', outline=c, width=4); d.text((x+25,y), str(n), font=F(27), fill=c, anchor='mm'); d.text((x+75,y), txt, font=F(35), fill='#111', anchor='lm')
    d.text((400, y0), 'TEM que apitar (verde)', font=F(36), fill=V, anchor='mm'); d.text((1270, y0), 'NÃO pode apitar (vermelho)', font=F(36), fill=X, anchor='mm')
    for i, (a, b) in enumerate(P13, 1): lin(170, y0+i*68, i, V, f'{num(a)}  com  {num(b)}')
    d.text((960, y0+66), 'Uma ponta parada no GND (3/9):', font=F(30), fill='#111', anchor='lm')
    for i, h in enumerate(g): lin(960, y0+130+i*64, i+7, X, '3/9  com  ' + num(h))
    d.text((960, y0+130+6*64), 'Entre pinos vizinhos:', font=F(30), fill='#111', anchor='lm')
    for i, (a, b) in enumerate(o): lin(960, y0+130+(7+i)*64, i+13, X, f'{num(a)}  com  {num(b)}')
    d.text((420, y0+560), 'No 10 (13/8), um bipe\nbem curto é normal:\né o capacitor.', font=F(30), fill='#555', anchor='mm', align='center')
    im.save(saida)
# passo 14: 10 jumpers para a expansao do ESP32: furo, escrito na expansao, cor, ponto onde a ponta nua chega, ponto do bipe
P14 = [('B1','V (3,3 V)','vermelho','C1','C7'),('B13','G (GND)','preto','C13','C9'),('N3','D35','laranja','M3','M3'),('I7','D34','amarelo','G7','G7'),
       ('H9','D22','verde',None,'J9'),('H12','D19','azul',None,'J12'),('O13','D21','roxo',None,'M13'),
       ('H17','RX2','cinza',None,'I17'),('H19','TX2','branco',None,'I19'),('H21','D18','marrom',None,'I21')]
P14_COR = dict(vermelho='#dc2626',preto='#111111',laranja='#f97316',amarelo='#facc15',verde='#16a34a',azul='#2563eb',roxo='#9333ea',cinza='#9ca3af',branco='#ffffff',marrom='#7c3f10')
P14_REDE = {'V (3,3 V)':'3V3','G (GND)':'GND','RX2':'G16','TX2':'G17'}
def passo14(saida, rede):
    feito = {h for a, b in P9 + P12 + P13 for h in reta(a, b)}
    assert len({c for _, _, c, _, _ in P14}) == len(P14) == 10
    for h, esc, _, ponta, bip in P14:
        n = P14_REDE.get(esc, 'G' + esc[1:])
        assert W[h][1] == n == rede[h] == rede[bip], h
        assert (ponta is None) == (h in feito), h
        if ponta: assert any({h, ponta} <= set(reta(*j)) for j in J)
    im0, d, xy = base('Passo 14: fios para o ESP32 (lado das soldas)', 'Coluna 1 na DIREITA. O fio entra pelo lado das PEÇAS e é soldado aqui', True)
    for h in [x for r in R for x in r[2:]] + list(CAP[2:]) + list(CI.values()):
        x, y = xy(h); d.ellipse((x-14,y-14,x+14,y+14), fill='#cbd5e1', outline='#888')
    for a, b in P9 + P12 + P13: d.line((*xy(a), *xy(b)), fill='#b6c0cc', width=9)
    tinta = lambda c: '#111' if c in ('branco','amarelo','cinza','laranja') else 'white'
    def bola(d, x, y, i, c, r=27): d.ellipse((x-r,y-r,x+r,y+r), fill=P14_COR[c], outline='#111', width=3); d.text((x,y), str(i), font=F(28), fill=tinta(c), anchor='mm')
    for i, (h, esc, c, ponta, _) in enumerate(P14, 1):
        x, y = xy(h)
        if ponta:
            q = xy(ponta); m = ((x+q[0])/2, y-(22 if h == 'I7' else 0)); d.line((x, y, *m, *q), fill='#111', width=16, joint='curve'); d.line((x, y, *m, *q), fill=P14_COR[c], width=10, joint='curve'); d.ellipse((q[0]-15,q[1]-15,q[0]+15,q[1]+15), fill='#111')
        bola(d, x, y, i, c)
    im = Image.new('RGB', (im0.width, im0.height+960), 'white'); im.paste(im0, (0, 0)); d = ImageDraw.Draw(im); y0 = im0.height+10
    cols = (150, 310, 560, 880, 1330)
    for x, k in zip(cols, ('Fio', 'Cor', 'Furo', 'Solda também em', 'Vai para')): d.text((x, y0), k, font=F(32), fill='#1d4ed8', anchor='lm')
    for i, (h, esc, c, ponta, _) in enumerate(P14, 1):
        y = y0+i*72; bola(d, cols[0]+25, y, i, c)
        d.text((cols[1], y), c, font=F(33), fill='#111', anchor='lm'); d.text((cols[2], y), num(h), font=F(37), fill='#111', anchor='lm')
        d.text((cols[3], y), num(ponta) + ' (ponta nua)' if ponta else 'no fio que já passa ali', font=F(28), fill='#111' if ponta else '#555', anchor='lm'); d.text((cols[4], y), esc, font=F(37), fill='#111', anchor='lm')
    d.text((im.width/2, y0+820), '"Vai para" = o que está escrito na placa de expansão. NÃO ligar no ESP32 ainda.', font=F(32), fill='#dc2626', anchor='mm')
    d.text((im.width/2, y0+875), 'No fio 4, a ponta nua desvia do furo 8/7, que fica livre para outro fio.', font=F(30), fill='#555', anchor='mm')
    im.save(saida)
def bipe14(saida):
    im = Image.new('RGB', (1780, 1130), 'white'); d = ImageDraw.Draw(im); V, X = '#15803d', '#dc2626'
    d.text((890, 50), 'Mapa do BIPE do passo 14: fios do ESP32', font=F(46), fill='#111', anchor='mm')
    d.text((890, 105), 'Uma ponta do multímetro no conector do fio, a outra no furo (lado das soldas)', font=F(30), fill='#555', anchor='mm')
    d.text((80, 180), 'TEM que apitar', font=F(38), fill=V, anchor='lm')
    for i, (h, esc, c, _, b) in enumerate(P14, 1):
        y = 180+i*78; d.rounded_rectangle((80, y-24, 300, y+24), 8, fill=P14_COR[c], outline='#111', width=3); d.text((190, y), f'{i}  {c}', font=F(28), fill='#111' if c in ('branco','amarelo','cinza','laranja') else 'white', anchor='mm')
        d.line((305, y, 560, y), fill=V, width=8); d.ellipse((560, y-20, 600, y+20), fill=V, outline='#111', width=2); d.text((620, y), num(b), font=F(36), fill='#111', anchor='lm')
    d.line((840, 160, 840, 1080), fill='#ddd', width=3)
    d.text((900, 180), 'NÃO pode apitar', font=F(38), fill=X, anchor='lm')
    for k, (c, t2) in enumerate((('preto', 'GND'), ('vermelho', '3,3 V'))):
        y = 300+k*330; d.rounded_rectangle((900, y-32, 1130, y+32), 8, fill=P14_COR[c], outline='#111', width=3); d.text((1015, y), c, font=F(30), fill='white', anchor='mm'); d.text((1015, y+55), f'({t2}) parada aqui', font=F(24), fill='#555', anchor='mm')
        outros = [q for q in P14 if q[2] != c and not (k and q[2] == 'preto')]
        for j, q in enumerate(outros):
            x, yy = 1260+(j % 3)*175, y-50+(j//3)*72; d.line((1135, y, 1235, y), fill=X, width=6)
        for j, q in enumerate(outros):
            x, yy = 1260+(j % 3)*175, y-50+(j//3)*72; d.rounded_rectangle((x, yy-26, x+160, yy+26), 8, fill=P14_COR[q[2]], outline=X, width=4); d.text((x+80, yy), q[2], font=F(25), fill='#111' if q[2] in ('branco','amarelo','cinza','laranja') else 'white', anchor='mm')
    d.text((900, 960), 'Tudo desligado. Nenhum fio encaixado no ESP32.', font=F(30), fill='#555', anchor='lm')
    im.save(saida)
def chip(saida):
    im, d, xy = base('Lado das PEÇAS: onde entra o chip', 'Coluna 1 na ESQUERDA. Meia-lua do chip para cima, na direção da linha 1', False)
    for n, v, h1, h2 in R:
        p, q = sorted((xy(h1), xy(h2))); d.line((*p, *q), fill='#bbb', width=7); m = (p[0]+q[0])/2
        d.rounded_rectangle((m-88,p[1]-25,m+88,p[1]+25), 16, fill='#d1d5db'); d.text((m, p[1]), VAL[v][1], font=F(26), fill='#6b7280', anchor='mm')
    p, q = xy('N8'), xy('N9'); d.ellipse((p[0]-20,p[1]-8,p[0]+20,q[1]+8), fill='#d1d5db')
    a, b = xy('J8'), xy('M14'); d.rounded_rectangle((a[0]+22,a[1]-34,b[0]-22,b[1]+34), 10, fill='#222')
    m = (a[0]+b[0])/2; d.pieslice((m-26,a[1]-60,m+26,a[1]-8), 0, 180, fill='#f3ead2')
    d.text((m, (a[1]+b[1])/2), 'SN74\nAHCT\n125N', font=F(32), fill='white', anchor='mm', align='center')
    for n, h in CI.items():
        x, y = xy(h); c = '#dc2626' if n == 1 else '#1d4ed8'; d.ellipse((x-25,y-25,x+25,y+25), fill='white', outline=c, width=5); d.text((x,y), str(n), font=F(28), fill=c, anchor='mm')
    x, y = xy('J8'); d.text((x-42, y), 'pino 1 em 10/8', font=F(28), fill='#dc2626', anchor='rm')
    im.save(saida)
if __name__ == '__main__':
    D = os.path.dirname(os.path.abspath(__file__))
    pecas(D+'/plaquinha-pecas.png'); cobre(D+'/plaquinha-cobre.png'); soldas(D+'/plaquinha-soldas.png'); passo9(D+'/plaquinha-ligacoes-1.png'); chip(D+'/plaquinha-chip.png'); bipe10(D+'/plaquinha-bipe.png'); solda_chip(D+'/plaquinha-solda-chip.png'); passo12(D+'/plaquinha-ligacoes-2.png', redes); passo13(D+'/plaquinha-ligacoes-3.png', redes); bipe13(D+'/plaquinha-bipe-2.png'); passo14(D+'/plaquinha-fios-esp32.png', redes); bipe14(D+'/plaquinha-bipe-3.png'); print('circuito conferido: OK')
