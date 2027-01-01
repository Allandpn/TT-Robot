# Simulacao do disco dosador com bolas (DEC-060). pip install mujoco shapely trimesh mapbox_earcut scipy
#   python sim.py --n 10 --rev 1            -> so a lamina v3.1: repete o travamento da foto
#   python sim.py --ramp 3 --n 28 --mu .4   -> v3.1 + lamina de entrada v1.0 (18_lamina_entrada_v1.scad)
#   python sim.py --ramp 3 --fin 1 --r1 55 --span 45 --n 28 --mu .4  -> com o defletor
#   --ramp 1 e a rampa que desviava p/ o centro (v3.2, descartada)
# fill = cavidades cheias ao passar em --chk graus; stall = segundos com o disco parado (inclui 0,01 s da partida).
# Limites: atrito estimado, torque de 1 N.m suposto, e a bola some ao entrar no furo (a saida nao e avaliada).
import os,mujoco,numpy as np,sys,math,warnings,argparse
from shapely.geometry import Polygon,box,Point,LineString
from shapely.ops import unary_union,triangulate
import trimesh
warnings.simplefilter('ignore')
R=114.4;S=.001
def P(r,a): a=math.radians(a); return (r*math.cos(a),r*math.sin(a))
def cav():
    xc,ra,al,a0=91.5,22,65,232.41; k=math.tan(math.radians(90-al))
    p0=(xc+ra*math.cos(math.radians(a0)),ra*math.sin(math.radians(a0))); r0=math.hypot(*p0); ph0=math.degrees(math.atan2(p0[1],p0[0]))
    f=lambda r: ph0-k*math.log(r/r0)*180/math.pi
    pts=[P(r,f(r)) for r in np.linspace(r0,125,12)]
    pts+=[P(138,a) for a in np.linspace(f(125),math.degrees(math.atan2(ra,138)),6)]+[(138,ra)]
    pts+=[(xc+ra*math.cos(math.radians(a)),ra*math.sin(math.radians(a))) for a in np.linspace(90,a0,14)]
    return Polygon(pts).buffer(0)
from shapely import affinity as af
def disk2d():
    c=cav(); d=Point(0,0).buffer(112,quad_segs=18).difference(unary_union([c,af.rotate(c,180,origin=(0,0))]))
    return d.buffer(-2).buffer(2,quad_segs=3).simplify(.15)
class M:
    def __init__(s): s.a=[];s.n=0
    def prism(s,poly,z0,z1,z0b=None):
        out=[]
        for g in getattr(poly,'geoms',[poly]):
            if g.is_empty or g.area<.5: continue
            v,f=trimesh.creation.triangulate_polygon(g,engine='earcut')
            for t in f:
                T=v[t]
                if Polygon(T).area<.05: continue
                s.hull([(x,y,z) for x,y in T for z in (z0,z1)],out)
        return out
    def hull(s,pts,out):
        s.n+=1; nm=f"m{s.n}"
        s.a.append(f'<mesh name="{nm}" vertex="{" ".join(f"{c*S:.6f}" for p in pts for c in p)}"/>'); out.append(nm); return out
def g(names,extra=""): return "".join(f'<geom type="mesh" mesh="{n}" {extra}/>' for n in names)
def spiral(r0,a0,r1,a1,n=12): # log spiral
    return [(r0*(r1/r0)**(i/n),a0+(a1-a0)*i/n) for i in range(n+1)]
def ramp_poly(alfa=40,rin=72.,ain=-16):
    da=math.degrees(math.log(R/rin)/math.tan(math.radians(alfa)))
    face=[P(r,a) for r,a in spiral(rin,ain,R-.6,ain-da)]
    wall=[P(R-.6,a) for a in np.linspace(ain-da,-15.1,10)]
    return Polygon(face+wall[1:]+[(103,-28.5),(73,-20.5)]).buffer(0)
def build(o):
    m=M(); st=[]; dk=[]
    d=disk2d(); dk+=m.prism(d,16.85,23.15)
    c30=None
    # cupula
    pts=[P(67,a)+(z,) for a in range(0,360,10) for z in (23.15,24.35)]+[P(26,a)+(32.15,) for a in range(0,360,20)]
    m.hull(pts,dk); m.hull([P(13,a)+(32.15,) for a in range(0,360,30)]+[P(2,a)+(34.65,) for a in range(0,360,60)],dk)
    zd=lambda r:1.2+7.8*(67-r)/41
    for k in range(12):
        L=[(r,15+30*k-math.tan(math.radians(20))*math.log(r/26)*180/math.pi) for r in np.linspace(26,65,5)]
        for (r1,a1),(r2,a2) in zip(L,L[1:]):
            q=[]
            for r,a in((r1,a1),(r2,a2)):
                x,y=P(r,a); t=math.radians(a+90)
                for s_ in(-1.5,1.5):
                    for z in(23.15+zd(r)-1,23.15+zd(r)+2.5): q.append((x+s_*math.cos(t),y+s_*math.sin(t),z))
            m.hull(q,dk)
    # lamina v3.1
    import json
    L=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'lam_v3_1.json')))
    for z0,z1,p in L: st+=m.prism(Polygon(p).buffer(0),z0,78 if (z1==52 and o.ramp==1) else z1)
    # contra-chapa
    for y0,y1 in((-25,0),(0,25)):
        st+=m.prism(Polygon([(math.sqrt(104.5**2-y0*y0),y0),(115,y0),(115,y1),(math.sqrt(104.5**2-y1*y1),y1)]),56,71)
    st+=m.prism(box(104.5,-27,113,-13),56,70); st+=m.prism(box(104.5,13,113,27),56,70)
    if o.ramp==1: st+=m.prism(ramp_poly(o.alfa),42,78)
    if o.ramp==3:
        def zt(a):   # dois trechos: s1 ate z=45, slope dai em diante; z=42 em o.ac
            d=math.radians(a-o.ac)*92; t1=math.tan(math.radians(o.s1)); d1=3/t1
            return 42+d*t1 if d<d1 else 45+(d-d1)*math.tan(math.radians(o.slope))
        def low(r,a=0):
            Q=21.5+o.flare*max(0,1-(a-o.a0)/o.fl)
            d=max(89.5-r,r-94.4,0); return max(25.,20+math.sqrt(max(0,Q*Q-d*d))) if d<Q else 25.
        from scipy.spatial import ConvexHull
        RR=[o.rin,74,77,80,83,86,89.5,94.4,97.5,100.5,103.5,106.5,109,111.5,113.8]
        def ast(r): # inicio da peca neste raio: espessura = fio
            for a in np.arange(-75,o.a1,.1):
                if zt(a)-max(low(r),o.zf)>=o.fio: return a
        def pt(r,u):
            a=ast(r)+(o.a1-ast(r))*u; x,y=P(r,a); return a,x,min(y,-28.5)
        U=[0,.12,.25,.4,.55,.7,.85,1]
        for u1,u2 in zip(U,U[1:]):
            for r1,r2 in zip(RR,RR[1:]):
                q=[]
                for r in(r1,r2):
                    for u in(u1,u2):
                        a,x,y=pt(r,u); q+=[(x,y,max(low(r),o.zf)),(x,y,min(zt(a),o.zmax))]
                try:
                    if ConvexHull(np.array(q)).volume<4: continue
                except Exception: continue
                m.hull(q,st)
    if o.fin:
        sp=spiral(o.r0,o.amid-o.span/2,o.r1,o.amid+o.span/2,8)
        for (r1,a1),(r2,a2) in zip(sp,sp[1:]):
            z0=max(23.15+(zd(r)+2.5 if r<67 else 0)+1.5 for r in(r1,r2))
            q=LineString([P(r1,a1),P(r2,a2)]).buffer(2,quad_segs=2)
            m.hull([(x,y,z) for x,y in q.exterior.coords for z in(z0,o.ztop)],st)
        st+=m.prism(LineString([P(50,o.amid),P(R-2,o.amid)]).buffer(6),o.ztop-8,o.ztop)
    if o.gate:  # comporta: placa sobre a pista
        a=o.gate; lean=math.tan(math.radians(o.lean))
        q=[]
        for z in(o.gz,o.gz+36):
            off=(z-o.gz)*lean
            for r in(o.gr,R-.8):
                x,y=P(r,a); t=math.radians(a+90)
                for w in(0,4): q.append((x+(off+w)*math.cos(t),y+(off+w)*math.sin(t),z))
        m.hull(q,st)
    wall=""
    hw=R*math.tan(math.radians(2.5))+.6
    for i in range(72):
        a=i*5; c,s=P(R+(1.05 if min(a,360-a)<=20 else 3),a); hole=min(a,360-a)<=10
        z0,z1=(50,330) if hole else (-1,330)
        wall+=f'<geom type="box" size="{(1.05 if min(a,360-a)<=20 else 3)*S} {hw*S} {(z1-z0)/2*S}" pos="{c*S} {s*S} {(z0+z1)/2*S}" euler="0 0 {a}"/>'
    rng=np.random.default_rng(o.seed); balls=""
    for i in range(o.n):
        lay=i//7; k=i%7; r=0 if k==6 else 68; x,y=P(r,60*k+lay*30+rng.uniform(-5,5))
        balls+=f'<body name="b{i}" pos="{x*S} {y*S} {(75+lay*42)*S}"><freejoint/><geom name="gb{i}" type="sphere" size=".02" mass=".0027" friction="{o.mu} .0002 .0001" condim="4"/></body>'
    xml=f'''<mujoco><compiler angle="degree"/><option timestep="{o.dt}" integrator="implicitfast" cone="elliptic" impratio="3"/><size memory="200M"/>
<default><geom friction="{o.mu} .0002 .0001" solref=".004 1" solimp=".95 .99 .0005"/></default><asset>{"".join(m.a)}</asset><worldbody>
<geom type="cylinder" size=".16 .01" pos="0 0 -.01"/>{wall}{g(st)}
<body name="d"><joint name="j" type="hinge" axis="0 0 1" damping="0"/><inertial pos="0 0 .02" mass=".35" diaginertia=".002 .002 .004"/>{g(dk)}</body>{balls}</worldbody>
<actuator><velocity joint="j" kv="2" ctrlrange="-20 20" forcerange="-{o.tmax} {o.tmax}"/></actuator></mujoco>'''
    return xml
def run(o,rec=None):
    mm=mujoco.MjModel.from_xml_string(build(o)); D=mujoco.MjData(mm)
    w=o.rpm*2*math.pi/60; Nset=int(.8/o.dt)
    adr=[mm.jnt_qposadr[mm.body_jntadr[mm.body(f'b{i}').id]] for i in range(o.n)]
    va=[mm.jnt_dofadr[mm.body_jntadr[mm.body(f'b{i}').id]] for i in range(o.n)]
    exits=[];fill=[];tq=[];jam=0;stall=0;last=None;jampos=[]
    T=int(o.rev*60/o.rpm/o.dt); rng=np.random.default_rng(1)
    for s in range(Nset+T):
        D.ctrl[0]=0 if s<Nset else w
        mujoco.mj_step(mm,D)
        if s<Nset: continue
        if s%10==0:
            th=math.degrees(D.qpos[0]); f=abs(D.actuator_force[0]); tq.append(f)
            if abs(D.qvel[0])<.2*w: 
                stall+=10*o.dt
                if len(jampos)<1 and stall>.5:
                    X=np.array([D.qpos[a:a+3]*1000 for a in adr]); jampos.append((round(th%360),[tuple(int(v) for v in x) for x in X if x[2]<90]))
            for i in range(o.n):
                p=D.qpos[adr[i]:adr[i]+3]
                if math.hypot(p[0],p[1])>o.rx or p[2]<-.02:
                    exits.append((s*o.dt-.8,th)); D.qpos[adr[i]:adr[i]+3]=[rng.uniform(-.05,.05),rng.uniform(-.05,.05),.30]; D.qvel[va[i]:va[i]+6]=0
            # cava cruza 'o.chk' graus -> cheia?
            for c in(0,1):
                k=math.floor((th+180*c-o.chk)/360)
                key=(c,k)
                if last is not None and s>Nset+20 and key not in last:
                    a=math.radians(o.chk); X=np.array([D.qpos[q:q+3] for q in adr])
                    fill.append(bool(np.any((np.hypot(X[:,0]-.092*math.cos(a),X[:,1]-.092*math.sin(a))<.018)&(X[:,2]<.026))))
                if last is None: last=set()
                last.add(key)
            if rec is not None and s%rec[0]==0: rec[1].append(D.qpos.copy())
    revs=math.degrees(D.qpos[0])/360
    tq=np.array(tq)
    return dict(exits=len(exits),revs=round(revs,2),per_half=round(len(exits)/max(.01,2*revs),2),fill=f"{sum(fill)}/{len(fill)}",stall=round(stall,2),t99=round(float(np.percentile(tq,99)),3),tmax=round(float(tq.max()),3),jam=jampos)
def opts(a=None):
    q=argparse.ArgumentParser()
    for k,v in dict(ramp=0,ac=-40.,s1=28.,zf=34.5,fio=.8,flare=0.,fl=12.,slope=50.,a0=-50.,a1=-14.,zi=26.,zmax=72.,rin=72.,tilt=0.,alfa=40.,fin=0,r0=35.,r1=69.,amid=180.,span=56.,ztop=94.,gate=0.,gz=42.,gr=76.,lean=0.,n=35,mu=.3,rpm=30.,rev=4.,dt=.0005,tmax=1.,seed=0,chk=250.,rx=.113).items(): q.add_argument('--'+k,type=type(v),default=v)
    return q.parse_args(a)
if __name__=="__main__":
    o=opts(); print(' '.join(sys.argv[1:]),'|',run(o),flush=True)
