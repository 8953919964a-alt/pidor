import numpy as np, struct, zlib, random, os, zipfile, hashlib, re, sys
from collections import defaultdict

TEST = os.environ.get("TEST")=="1"
W = 2016
X0 = Z0 = 1304
CX, CZ = 2304, 2304
CH0 = 81
NCH = 126

BLOCKS=[]; BMAP={}
def bid(name, props=None):
    if not name.startswith("minecraft:"): name="minecraft:"+name
    key=(name, tuple(sorted(props.items())) if props else ())
    if key not in BMAP:
        BMAP[key]=len(BLOCKS); BLOCKS.append((name, props or {}))
    return BMAP[key]
AIR=bid("air"); WATER=bid("water")
LEAFPROP={"persistent":"true","distance":"1"}
def LOGP(axis="y"): return {"axis":axis}
def STAIR(facing, half="lower"): return {"facing":facing,"half":half,"shape":"straight","waterlogged":"false"}

def fbm_region(x0,z0,w,h,cells,seed):
    total=np.zeros((h,w),dtype=np.float32); wsum=0.0
    rng=np.random.default_rng(seed)
    xs=np.arange(x0,x0+w,dtype=np.float32); zs=np.arange(z0,z0+h,dtype=np.float32)
    for cell,wt in cells:
        gw=int((x0+w)/cell)+3; gh=int((z0+h)/cell)+3
        g=rng.random((gh,gw)).astype(np.float32)
        fx=xs/cell; fz=zs/cell
        ix=np.floor(fx).astype(np.int32); iz=np.floor(fz).astype(np.int32)
        tx=(fx-ix)[None,:]; tz=(fz-iz)[:,None]
        ix1=ix+1; iz1=iz+1
        v00=g[np.ix_(iz,ix)]; v10=g[np.ix_(iz,ix1)]; v01=g[np.ix_(iz1,ix)]; v11=g[np.ix_(iz1,ix1)]
        top=v00*(1-tx)+v10*tx; bot=v01*(1-tx)+v11*tx
        total += (top*(1-tz)+bot*tz)*wt; wsum+=wt
    return total/wsum
def fbm(cells,seed): return fbm_region(X0,Z0,W,W,cells,seed)
def ss(a,b,x):
    t=np.clip((x-a)/max(b-a,1e-5),0,1); return t*t*(3-2*t)

XS=np.arange(X0,X0+W)[None,:].astype(np.float32); ZS=np.arange(Z0,Z0+W)[:,None].astype(np.float32)
warp_x=fbm([(220,1.0)],11)*150-75; warp_z=fbm([(220,1.0)],12)*150-75
WX=XS+warp_x; WZ=ZS+warp_z

w_snow  = 1-ss(1680,1900,WZ)
w_desert= ss(2520,2720,WX)*(1-ss(1980,2180,WZ))
w_mesa  = ss(2480,2680,WX)*ss(2420,2640,WZ)
w_swamp = (1-ss(1880,2080,WX))*(1-ss(1980,2180,WZ))
w_lush  = (1-ss(2080,2280,WX))*ss(2320,2520,WZ)
w_forest= ss(1900,2050,WX)*(1-ss(2500,2620,WX))*ss(1850,1980,WZ)*(1-ss(2280,2420,WZ))

base=(fbm([(512,.45),(256,.3),(128,.25)],21)-0.5)*2
hills=fbm([(128,.6),(64,.4)],22)-0.5
detail=fbm([(32,1.)],23)-0.5
H=3.0 + base*7.0 + hills*4.0 + detail*1.6
H += w_snow*2.5
H += w_forest*1.2
H += w_lush*0.8
H += w_swamp*(-2.0)
mesa_n=fbm([(160,.6),(80,.4)],24)
H += w_mesa*(4.0+mesa_n*5.0)
H += w_desert*( (fbm([(48,1.)],25)-0.5)*3.0 )
pond_n=fbm([(96,.6),(48,.4)],26)
H -= w_swamp*ss(0.58,0.74,pond_n)*4.5
del base,hills,detail,mesa_n,pond_n,w_snow,w_desert,w_mesa,w_swamp,w_lush,w_forest,warp_x,warp_z,WX,WZ

bw_x=fbm([(180,1.)],31)*170-85; bw_z=fbm([(180,1.)],32)*170-85
BX=XS+bw_x; BZ=ZS+bw_z
BIOME=np.zeros((W,W),dtype=np.uint8)
BIOME[(BZ>=2050)&(BZ<2380)&(BX>=1880)&(BX<=2620)]=1
BIOME[(BZ>=2050)&(BZ<=2420)&(BX<2160)]=1
BIOME[(BZ<1790)]=2
BIOME[(BX<2160)&(BZ>2400)]=6
BIOME[(BX>2560)&(BZ>2500)]=4
BIOME[(BX>2600)&(BZ<2070)]=3
BIOME[(BX<1920)&(BZ<2070)]=5
del bw_x,bw_z,BX,BZ

dx=(XS-CX)/1008.0; dz=(ZS-CZ)/1008.0
r=np.sqrt(dx*dx+dz*dz)
fall=np.clip((1.0-r)/0.16,0,1); fall=fall*fall*(3-2*fall)
H=H*fall+(-9.0)*(1-fall)
del dx,dz,r,fall,XS,ZS

def flatten_rect(x0,z0,x1,z1,target,soft=10):
    global H
    xa,xb=max(x0,X0),min(x1,X0+W-1); za,zb=max(z0,Z0),min(z1,Z0+W-1)
    subx=np.arange(xa,xb+1)[None,:]; subz=np.arange(za,zb+1)[:,None]
    mx=np.clip((subx-(x0-soft))/(2*soft),0,1)*np.clip(((x1+soft)-subx)/(2*soft),0,1)
    mz=np.clip((subz-(z0-soft))/(2*soft),0,1)*np.clip(((z1+soft)-subz)/(2*soft),0,1)
    m=(mx*mz).astype(np.float32)
    reg=H[za-Z0:zb-Z0+1, xa-X0:xb-X0+1]
    H[za-Z0:zb-Z0+1, xa-X0:xb-X0+1]=reg*(1-m)+target*m

def flatten_circle(cx,cz,rad,target,soft=5):
    global H
    xa,xb=int(cx-rad-soft-1),int(cx+rad+soft+1); za,zb=int(cz-rad-soft-1),int(cz+rad+soft+1)
    xa,xb=max(xa,X0),min(xb,X0+W-1); za,zb=max(za,Z0),min(zb,Z0+W-1)
    subx=np.arange(xa,xb+1)[None,:]; subz=np.arange(za,zb+1)[:,None]
    d=np.sqrt((subx-cx)**2+(subz-cz)**2)
    m=np.clip((rad+soft-d)/max(soft,1),0,1).astype(np.float32)
    reg=H[za-Z0:zb-Z0+1, xa-X0:xb-X0+1]
    H[za-Z0:zb-Z0+1, xa-X0:xb-X0+1]=reg*(1-m)+target*m

CAMP_RECT=(2430,2190,2750,2420)
flatten_rect(*CAMP_RECT,0,22)
flatten_rect(2360,2276,2450,2332,0,26)
def _hcen(x,z): return float(H[z-Z0,x-X0])
flatten_circle(1650,1650,14,_hcen(1650,1650),8)
flatten_circle(2920,1680,18,_hcen(2920,1680),8)
flatten_circle(2100,1550,26,-1,6)
flatten_circle(2860,2860,13,_hcen(2860,2860),8)
flatten_circle(1842,2662,10,_hcen(1842,2662),8)
flatten_circle(2662,2652,10,_hcen(2662,2652),8)

PATHS=[
 [(2586,2304),(2460,2304)],
 [(2440,2304),(2280,2380),(2050,2520),(1900,2610),(1848,2658)],
 [(2440,2304),(2200,2220),(1950,1980),(1720,1720),(1664,1664)],
 [(2440,2304),(2400,2050),(2280,1800),(2140,1600),(2106,1556)],
 [(2440,2304),(2560,2050),(2750,1850),(2900,1700)],
 [(2440,2304),(2560,2380),(2620,2560),(2660,2646)],
 [(2620,2560),(2760,2790),(2846,2846)],
]
def path_samples(pts,step=4):
    out=[]
    for (x1,z1),(x2,z2) in zip(pts,pts[1:]):
        L=max(abs(x2-x1),abs(z2-z1)); n=max(1,L//step)
        for i in range(n):
            t=i/n; out.append((x1+(x2-x1)*t, z1+(z2-z1)*t))
    out.append(pts[-1]); return out

AH=np.zeros((W,W),dtype=np.float32); AW=np.zeros((W,W),dtype=np.float32)
for pts in PATHS:
    smp=path_samples(pts,4)
    ys=np.array([H[int(round(z))-Z0,int(round(x))-X0] for x,z in smp],dtype=np.float32)
    k=9; ker=np.ones(k)/k
    ys_s=np.convolve(np.pad(ys,(k//2,k//2),mode="edge"),ker,"valid")[:len(ys)]
    R=8
    for (x,z),yv in zip(smp,ys_s):
        cx,cz=int(round(x)),int(round(z))
        xa,xb=max(cx-R,X0),min(cx+R,X0+W-1); za,zb=max(cz-R,Z0),min(cz+R,Z0+W-1)
        if xa>xb or za>zb: continue
        gx=np.arange(xa,xb+1)[None,:]; gz=np.arange(za,zb+1)[:,None]
        d=np.sqrt((gx-cx)**2+(gz-cz)**2)
        w=np.clip(1-d/(R+1),0,1)**2
        sl=(slice(za-Z0,zb-Z0+1),slice(xa-X0,xb-X0+1))
        AH[sl]+=w*yv; AW[sl]+=w
mask=AW>0
H[mask]=(H[mask]*(1-np.clip(AW[mask]*0.55,0,0.9)) + (AH[mask]/AW[mask])*np.clip(AW[mask]*0.55,0,0.9)).astype(np.float32)
del AH,AW,mask
H=np.rint(H).astype(np.int16)
def h_at(x,z): return int(H[z-Z0,x-X0])

TOP=np.empty((W,W),dtype=np.uint16); SUB1=np.empty_like(TOP); SUB2=np.empty_like(TOP); SUB3=np.empty_like(TOP)
nz=fbm([(48,1.)],41); nz2=fbm([(24,1.)],42)
def fill(ids_top,ids_sub,m):
    TOP[m]=ids_top[0]; SUB1[m]=ids_sub[0]; SUB2[m]=ids_sub[1]; SUB3[m]=ids_sub[2]
fill((bid("grass_block"),),(bid("dirt"),bid("dirt"),bid("dirt")), BIOME==0)
fill((bid("grass_block"),),(bid("dirt"),bid("dirt"),bid("podzol")), BIOME==1)
p=bid("podzol"); TOP[(BIOME==1)&(nz>0.82)]=p
fill((bid("snow_block"),),(bid("dirt"),bid("dirt"),bid("dirt")), BIOME==2)
fill((bid("sand"),),(bid("sand"),bid("sand"),bid("sandstone")), BIOME==3)
fill((bid("red_sand"),),(bid("red_terracotta"),bid("orange_terracotta"),bid("terracotta")), BIOME==4)
fill((bid("mud"),),(bid("mud"),bid("mud"),bid("dirt")), BIOME==5)
fill((bid("grass_block"),),(bid("dirt"),bid("dirt"),bid("dirt")), BIOME==6)
moss=bid("moss_block"); TOP[(BIOME==6)&(nz<0.30)]=moss
TOP[(BIOME==5)&(nz>0.75)]=bid("grass_block")
uw=H<0
grv=bid("gravel")
sel=uw&(nz>0.45); TOP[sel]=grv
sel2=uw&(BIOME==3); TOP[sel2]=bid("sand")
del uw,sel,sel2
LAKE=np.zeros((W,W),dtype=bool)
lx0,lx1,lz0,lz1=2100-26-X0,2100+26-X0,1550-26-Z0,1550+26-Z0
subx=np.arange(2100-26,2100+27)[None,:]; subz=np.arange(1550-26,1550+27)[:,None]
LAKE[lz0:lz1+1,lx0:lx1+1]=((subx-2100)**2+(subz-1550)**2)<=26**2
TOP[LAKE]=bid("packed_ice")

PATH=np.zeros((W,W),dtype=bool); PEDGE=np.zeros((W,W),dtype=bool)
def raster_path(pts,wid,inmask):
    xs=[p[0] for p in pts]; zs=[p[1] for p in pts]
    xa,xb=max(min(xs)-8,X0),min(max(xs)+8,X0+W-1); za,zb=max(min(zs)-8,Z0),min(max(zs)+8,Z0+W-1)
    gx=np.arange(xa,xb+1)[None,:].astype(np.float32); gz=np.arange(za,zb+1)[:,None].astype(np.float32)
    best=np.full(gz.shape,1e9,np.float32)
    for (x1,z1),(x2,z2) in zip(pts,pts[1:]):
        vx,vz=x2-x1,z2-z1; L2=vx*vx+vz*vz
        t=np.clip(((gx-x1)*vx+(gz-z1)*vz)/L2,0,1)
        d2=(gx-(x1+vx*t))**2+(gz-(z1+vz*t))**2
        best=np.minimum(best,d2)
    inmask[za-Z0:zb-Z0+1, xa-X0:xb-X0+1] |= best<=wid*wid
for pts in PATHS:
    raster_path(pts,2,PATH); raster_path(pts,4,PEDGE)
PEDGE &= ~PATH
TOP[PATH]=bid("dirt_path")
e1=bid("gravel"); e2=bid("cobblestone"); e3=bid("mossy_cobblestone"); e4=bid("stone_bricks"); e5=bid("coarse_dirt")
m=PEDGE&(nz2<0.35); TOP[m]=e1
m=PEDGE&(nz2>=0.35)&(nz2<0.58); TOP[m]=e2
m=PEDGE&(nz2>=0.58)&(nz2<0.78); TOP[m]=e3
m=PEDGE&(nz2>=0.78)&(nz2<0.92); TOP[m]=e4
m=PEDGE&(nz2>=0.92); TOP[m]=e5
del nz,nz2
fx0,fx1,fz0,fz1=2520,2596,2338,2372
sub=TOP[fz0-Z0:fz1-Z0+1, fx0-X0:fx1-X0+1].copy()
colx=np.arange(fx0,fx1+1)[None,:]
m4=np.broadcast_to((colx%4)==0, sub.shape)
sub[m4]=bid("coarse_dirt")
sub[~m4]=bid("dirt")
TOP[fz0-Z0:fz1-Z0+1, fx0-X0:fx1-X0+1]=sub

# ---------- stamps ----------
stamps=defaultdict(list)
def put(x,y,z,name,props=None):
    stamps[(x//16,z//16)].append((x%16,int(y),z%16,bid(name,props)))
def box(x0,y0,z0,x1,y1,z1,name,props=None,shell=False):
    for yy in range(y0,y1+1):
        for zz in range(z0,z1+1):
            for xx in range(x0,x1+1):
                if shell and yy>y0 and yy<y1 and zz>z0 and zz<z1 and xx>x0 and xx<x1: continue
                put(xx,yy,zz,name,props)
def line3d(a,b,name,props=None):
    steps=max(abs(b[0]-a[0]),abs(b[1]-a[1]),abs(b[2]-a[2]),1)
    for i in range(steps+1):
        t=i/steps
        put(round(a[0]+(b[0]-a[0])*t), round(a[1]+(b[1]-a[1])*t), round(a[2]+(b[2]-a[2])*t), name, props)
def thick_line(a,b,name,props=None,thick=1):
    line3d(a,b,name,props)
    if thick:
        for dx,dz in [(1,0),(0,1)]:
            line3d((a[0]+dx,a[1],a[2]+dz),(b[0]+dx,b[1],b[2]+dz),name,props)

# ---------- trees v2 ----------
def roots(x,z,hs,log,stripped,rng,n=5,ln=(3,6)):
    for i in range(n):
        a=i/n*6.28318+rng.uniform(-0.3,0.3)
        dx,dz=np.cos(a),np.sin(a); L=rng.randint(*ln)
        for s in range(1,L+1):
            px=x+round(dx*s); pz=z+round(dz*s)
            yy=hs+1 if s<=2 else hs
            if rng.random()<0.18: put(px,hs,pz,rng.choice(["coarse_dirt","rooted_dirt","moss_block"]))
            if s<=L: put(px,yy,pz,log,LOGP("y" if rng.random()<0.6 else ("x" if abs(dx)>abs(dz) else "z")))
    for gx in range(-2,3):
        for gz in range(-2,3):
            if rng.random()<0.35: put(x+gx,hs,z+gz,rng.choice(["coarse_dirt","podzol","rooted_dirt"]))

def blob(cx,cy,cz,rx,ry,rz,leafA,leafB,rng,holep=0.16,mixp=0.18):
    for ddx in range(-rx,rx+1):
        for ddy in range(-ry,ry+1):
            for ddz in range(-rz,rz+1):
                v=(ddx/max(rx,1))**2+(ddy/max(ry,1))**2+(ddz/max(rz,1))**2
                if v<=1.0:
                    if v>0.55 and rng.random()<holep: continue
                    nm=leafB if (leafB and rng.random()<mixp) else leafA
                    put(cx+ddx,cy+ddy,cz+ddz,nm,LEAFPROP)
                elif v<=1.25 and rng.random()<0.30:
                    put(cx+ddx,cy+ddy,cz+ddz,leafA,LEAFPROP)
    # ragged underside: a few hanging singles
    for _ in range(int(rx*rz*0.5)):
        hx=cx+rng.randint(-rx,rx); hz=cz+rng.randint(-rz,rz)
        if rng.random()<0.6: put(hx,cy-ry-1,hz,leafA,LEAFPROP)

def trunk2(x,z,by,th,log,leanx,leanz,rng):
    pts=[]
    for dy in range(th):
        ox=round(leanx*dy/max(th-1,1)); oz=round(leanz*dy/max(th-1,1))
        w=2 if dy<th*0.55 else 1
        cells=[(0,0)]+([(1,0),(0,1)] if w==2 else [])
        for dx,dz in cells: put(x+ox+dx,by+dy,z+oz+dz,log,LOGP("y"))
        pts.append((x+ox,by+dy,z+oz))
    return pts

def tree_great_oak(x,z,hs,rng,leafA="oak_leaves",leafB="flowering_azalea_leaves",log="oak_log",stripped="stripped_oak_log",big=False):
    by=hs+1; th=rng.randint(10,14)+(4 if big else 0)
    lx,lz=rng.choice([-1,0,1]),rng.choice([-1,0,1])
    roots(x,z,hs,log,stripped,rng,5,(3,6 if big else 5))
    pts=trunk2(x,z,by,th,log,lx,lz,rng)
    top=pts[-1]
    nb=rng.randint(4,5)
    tips=[]
    for i in range(nb):
        a=i/nb*6.28318+rng.uniform(-0.4,0.4)
        L=rng.randint(4,6 if big else 5); rise=rng.randint(2,4)
        ex=top[0]+round(np.cos(a)*L); ez=top[2]+round(np.sin(a)*L); ey=top[1]+rise
        thick_line(top,(ex,ey,ez),log,LOGP("x" if abs(np.cos(a))>abs(np.sin(a)) else "z"),thick=1 if rng.random()<0.5 else 0)
        tips.append((ex,ey,ez))
    for (ex,ey,ez) in tips:
        r=rng.randint(3,4 if big else 4)
        blob(ex,ey+1,ez,r,rng.randint(2,3),r,leafA,leafB,rng)
    blob(top[0],top[1]+4,top[2],rng.randint(3,4),3,rng.randint(3,4),leafA,leafB,rng)
    if rng.random()<0.3: put(top[0],top[1]+2,top[2]+1,"shroomlight")

def tree_birch2(x,z,hs,rng):
    by=hs+1; th=rng.randint(12,16); cx,cz=x,z
    roots(x,z,hs,"birch_log","stripped_oak_log",rng,3,(2,4))
    for dy in range(th):
        if dy>3 and rng.random()<0.30: cx+=rng.choice([-1,0,1]); cz+=rng.choice([-1,0,0])
        put(cx,by+dy,cz,"birch_log",LOGP("y"))
        if dy==th//3: put(cx,by+dy,cz,"oak_log",LOGP("y"))
    for i in range(3):
        a=rng.uniform(0,6.28); L=rng.randint(2,4)
        ex=cx+round(np.cos(a)*L); ez=cz+round(np.sin(a)*L); ey=by+th-rng.randint(0,2)
        line3d((cx,ey-2,cz),(ex,ey+1,ez),"birch_log",LOGP("x"))
        blob(ex,ey+2,ez,rng.randint(2,3),rng.randint(2,3),rng.randint(2,3),"birch_leaves","oak_leaves",rng,holep=0.22)
    blob(cx,by+th+2,cz,3,3,3,"birch_leaves","oak_leaves",rng,holep=0.2)

def tree_pine_tall(x,z,hs,rng,snowy=False):
    by=hs+1; th=rng.randint(17,25); cx,cz=x,z
    for dy in range(th):
        if dy>6 and rng.random()<0.22: cx+=rng.choice([-1,0,0,1])
        put(cx,by+dy,cz,"spruce_log",LOGP("y"))
        if dy<3: put(cx+1,by+dy,cz,"spruce_log",LOGP("y"))
    yy=by+4; r0=4
    while yy<by+th-2:
        r=max(1,r0-(yy-by)//5)
        for ddx in range(-r,r+1):
            for ddz in range(-r,r+1):
                if (ddx*ddx+ddz*ddz)>r*r+1: continue
                if rng.random()<0.28: continue
                put(cx+ddx,yy,cz+ddz,"spruce_leaves",LEAFPROP)
                if snowy and abs(ddx)<r and rng.random()<0.30: put(cx+ddx,yy+1,cz+ddz,"snow_block")
        if rng.random()<0.4:
            put(cx+r,yy,cz,"spruce_log",LOGP("x")); put(cx-r,yy,cz,"spruce_log",LOGP("x"))
        yy+=rng.choice([2,2,3]); r0=max(r0, r)
    put(cx,by+th-1,cz,"spruce_leaves",LEAFPROP); put(cx,by+th,cz,"spruce_leaves",LEAFPROP)
    if snowy: put(cx,by+th+1,cz,"snow_block")

def tree_dark_gnarled(x,z,hs,rng,willow=False):
    by=hs+1; th=rng.randint(8,11); lx=rng.choice([-2,-1,1,2]); lz=rng.choice([-1,0,1])
    roots(x,z,hs,"dark_oak_log","stripped_dark_oak_log",rng,5,(3,6))
    pts=trunk2(x,z,by,th,"dark_oak_log",lx,lz,rng)
    top=pts[-1]
    for i in range(4):
        a=i/4*6.28318+rng.uniform(-.3,.3)
        ex=top[0]+round(np.cos(a)*rng.randint(3,5)); ez=top[2]+round(np.sin(a)*rng.randint(3,5)); ey=top[1]+rng.randint(1,3)
        thick_line(top,(ex,ey,ez),"dark_oak_log",LOGP("x"),thick=1)
        blob(ex,ey+1,ez,rng.randint(3,4),2,rng.randint(3,4),"dark_oak_leaves","oak_leaves",rng,mixp=0.3)
        if willow:
            for _ in range(4):
                hx=ex+rng.randint(-3,3); hz=ez+rng.randint(-3,3)
                for s in range(rng.randint(3,6)): put(hx,ey-s,hz,"dark_oak_leaves",LEAFPROP)
    blob(top[0],top[1]+3,top[2],4,2,4,"dark_oak_leaves","oak_leaves",rng,mixp=0.3)
    if willow:
        for _ in range(6):
            hx=top[0]+rng.randint(-3,3); hz=top[2]+rng.randint(-3,3)
            for s in range(rng.randint(3,5)): put(hx,top[1]+1-s,hz,"oak_leaves",LEAFPROP)

def tree_willow(x,z,hs,rng):
    by=hs+1; th=rng.randint(7,9); dx=rng.choice([-1,1])
    # arching mangrove-style roots
    for i in range(5):
        a=i/5*6.28318+rng.uniform(-.3,.3)
        for s in range(1,5):
            px=x+round(np.cos(a)*s); pz=z+round(np.sin(a)*s)
            put(px,hs+1 if s<3 else hs,pz,"mangrove_log",LOGP("x" if abs(np.cos(a))>abs(np.sin(a)) else "z"))
            if s<3: put(px,hs,pz,"mud")
    pts=trunk2(x,z,by,th,"mangrove_log",dx*3,rng.choice([-1,0,1]),rng)
    top=pts[-1]
    blob(top[0],top[1]+3,top[2],5,2,5,"oak_leaves","birch_leaves",rng,holep=0.24,mixp=0.25)
    for _ in range(16):
        a=rng.uniform(0,6.28); rr=rng.randint(2,5)
        hx=top[0]+round(np.cos(a)*rr); hz=top[2]+round(np.sin(a)*rr)
        for s in range(1,rng.randint(4,8)): put(hx,top[1]+2-s,hz,"oak_leaves",LEAFPROP)
    for i in range(3):
        a=i/3*6.28318; ex=top[0]+round(np.cos(a)*4); ez=top[2]+round(np.sin(a)*4)
        thick_line(top,(ex,top[1]+2,ez),"mangrove_log",LOGP("x"),thick=1)
        blob(ex,top[1]+3,ez,3,2,3,"oak_leaves",None,rng,holep=0.25)

def tree_acacia2(x,z,hs,rng):
    by=hs+1; dx=rng.choice([-1,1]); dz=rng.choice([-1,1])
    roots(x,z,hs,"acacia_log","stripped_acacia_log",rng,4,(2,5))
    put(x,by,z,"acacia_log",LOGP("y")); put(x,by+1,z,"acacia_log",LOGP("y"))
    top=(x+dx*2,by+6,z+dz)
    for dy in range(2,6): put(x+dx*(dy//3),by+dy,z+dz*(dy//5),"acacia_log",LOGP("y"))
    ends=[(top[0],top[1]+2,top[2])]
    for ex,ez in [(3,0),(-3,1),(0,-3),(1,3),(-2,-2)]:
        e=(top[0]+ex,top[1]+rng.randint(1,2),top[2]+ez); ends.append(e)
        thick_line(top,e,"acacia_log",LOGP("x"),thick=0)
    for (ex,ey,ez) in ends:
        blob(ex,ey,ez,rng.randint(3,4),1,rng.randint(3,4),"acacia_leaves",None,rng,holep=0.28)

def tree_palm2(x,z,hs,rng):
    by=hs+1; th=rng.randint(8,11); dx=rng.choice([-1,1]); dz=rng.choice([-1,0,1])
    for dy in range(th):
        t=dy/max(th-1,1); ox=round(t*t*4)*dx; oz=round(t*t*1)*dz
        put(x+ox,by+dy,z+oz,"jungle_log",LOGP("y"))
        if dy<2: put(x+ox+1,by+dy,z+oz,"jungle_log",LOGP("y"))
    tx,tz=x+4*dx,z+dz; ty=by+th-1
    for i in range(8):
        a=i/8*6.28318+rng.uniform(-.2,.2)
        wx,wz=np.cos(a),np.sin(a)
        for s in range(1,6):
            px=tx+round(wx*s); pz=tz+round(wz*s); py=ty+1-(s*s)//6
            put(px,py,pz,"jungle_leaves",LEAFPROP)
            if s>2: put(px,py-1,pz,"jungle_leaves",LEAFPROP)
    put(tx,ty+1,tz,"jungle_log",LOGP("y"))
    if rng.random()<0.7:
        for dx2,dz2 in [(1,0),(-1,0),(0,1)]: put(tx+dx2,ty,tz+dz2,"brown_mushroom_block")

def tree_dead2(x,z,hs,rng):
    by=hs+1; th=rng.randint(6,9); cx,cz=x,z
    roots(x,z,hs,"dark_oak_log","stripped_dark_oak_log",rng,4,(2,4))
    for dy in range(th):
        if dy>=2 and rng.random()<0.35: cx+=rng.choice([-1,0,1]); cz+=rng.choice([-1,0,1])
        put(cx,by+dy,cz,"dark_oak_log",LOGP("y"))
        if dy<2: put(cx+1,by+dy,cz,"dark_oak_log",LOGP("y"))
    for _ in range(rng.randint(4,6)):
        sx,sy,sz=cx,by+rng.randint(2,th),cz
        a=rng.uniform(0,6.28); dx,dz=round(np.cos(a)),round(np.sin(a))
        for s in range(1,rng.randint(3,6)):
            put(sx+dx*s,sy+s//2,sz+dz*s,"dark_oak_log",LOGP("x" if abs(dx)>abs(dz) else "z"))
            if s>2 and rng.random()<0.5: put(sx+dx*s,sy+s//2+1,sz+dz*s,"dark_oak_log",LOGP("z" if abs(dx)>abs(dz) else "x"))

def tree_azalea2(x,z,hs,rng):
    by=hs+1; th=rng.randint(4,6)
    for dy in range(th):
        put(x,by+dy,z,"oak_log",LOGP("y"))
        if rng.random()<0.4: put(x,by+dy,z,"moss_block") if False else put(x+rng.choice([-1,1]),by+dy,z,"moss_block")
    blob(x,by+th+2,z,3,2,3,"flowering_azalea_leaves","azalea_leaves",rng,holep=0.15,mixp=0.4)
    blob(x+rng.choice([-2,2]),by+th+1,z+rng.choice([-2,2]),2,2,2,"azalea_leaves","flowering_azalea_leaves",rng,mixp=0.4)
    for s in range(1,4): put(x+rng.choice([-1,1]),by+th+3-s,z+rng.choice([-1,1]),"flowering_azalea_leaves",LEAFPROP)

def tree_cactus2(x,z,hs,rng):
    by=hs+1; th=rng.randint(4,7)
    for dy in range(th): put(x,by+dy,z,"cactus")
    for sgn in ([-1,1] if th>4 and rng.random()<0.5 else [rng.choice([-1,1])]):
        sx=x+sgn
        put(sx,by+2,z,"cactus"); put(sx,by+3,z,"cactus")
        if rng.random()<0.7: put(sx,by+4,z,"cactus")
    put(x,by+th,z,"cactus")

SPECIES={0:[(tree_great_oak,3),(tree_birch2,2)],
 1:[(tree_great_oak,3),(tree_pine_tall,2),(tree_birch2,1),(tree_dark_gnarled,1)],
 2:[(tree_pine_tall,3),(tree_birch2,1)],
 3:[(tree_palm2,2),(tree_dead2,2),(tree_cactus2,2)],
 4:[(tree_acacia2,3),(tree_dead2,1)],
 5:[(tree_willow,2),(tree_dark_gnarled,1)],
 6:[(tree_great_oak,2),(tree_azalea2,2),(tree_dark_gnarled,1)]}
def plant(x,z,rng):
    b=int(BIOME[z-Z0,x-X0]); hs=h_at(x,z)
    lst=SPECIES[b]; tot=sum(w for _,w in lst); r=rng.random()*tot; fn=lst[0][0]
    for f,w in lst:
        r-=w
        if r<=0: fn=f; break
    if fn is tree_pine_tall: fn(x,z,hs,rng,snowy=(b==2))
    elif fn is tree_dark_gnarled and b==5: tree_willow(x,z,hs,rng)
    elif fn is tree_great_oak and b==6 and rng.random()<0.45: tree_great_oak(x,z,hs,rng,big=True)
    else: fn(x,z,hs,rng)

rng=random.Random(777)
DENS={0:.045,1:.16,2:.10,3:.04,4:.03,5:.09,6:.13}
EXCL_CIRCLES=[(1842,2662,11),(2662,2652,11),(1650,1650,15),(2920,1680,19),(2860,2860,13),(2100,1550,28)]
ntree=0
for gz in range(Z0+6, Z0+W-6, 9):
    for gx in range(X0+6, X0+W-6, 9):
        x=gx+rng.randint(-3,3); z=gz+rng.randint(-3,3)
        if not (X0<=x<X0+W and Z0<=z<Z0+W): continue
        if CAMP_RECT[0]-10<=x<=CAMP_RECT[2]+10 and CAMP_RECT[1]-10<=z<=CAMP_RECT[3]+10: continue
        if fx0-5<=x<=fx1+5 and fz0-5<=z<=fz1+5: continue
        b=int(BIOME[z-Z0,x-X0])
        if rng.random()>DENS[b]: continue
        hh=int(H[z-Z0,x-X0])
        if hh<0: continue
        if abs(int(H[z-Z0,x-X0+1])-hh)>2 or abs(int(H[z-Z0+1,x-X0])-hh)>2: continue
        if PEDGE[z-Z0,x-X0]: continue
        if any((x-cx)**2+(z-cz)**2<rr*rr for cx,cz,rr in EXCL_CIRCLES): continue
        plant(x,z,rng); ntree+=1
print("деревьев:", ntree, flush=True)

# ---------- buildings helpers ----------
def winx(x,y,z,facing,shut=True):
    put(x,y,z,"glass")
    if shut: put(x,y,z+( -1 if facing=="north" else 1 if facing=="south" else 0), "spruce_trapdoor", {"facing":facing,"half":"bottom","open":"false"})
def winz(x,y,z,facing,shut=True):
    put(x,y,z,"glass")
    if shut: put(x,y,z,"spruce_trapdoor", {"facing":facing,"half":"bottom","open":"false"})
def door(x,y,z,facing):
    for dy,half in [(0,"lower"),(1,"upper")]:
        put(x,y+dy,z,"spruce_door",{"facing":facing,"half":half,"hinge":"left","open":"false","powered":"false"})
def lamp_post(x,z,mat="oak_fence",hy=0):
    gy=hy if hy else h_at(x,z)
    put(x,gy+1,z,mat); put(x,gy+2,z,mat); put(x,gy+3,z,"lantern")

def gable_roof(x0,z0,x1,z1,y,axis,mat,trimlog,over=1):
    smat=mat[:-7]+"_stairs" if mat.endswith("_planks") else mat
    if axis=="x":
        for d in range(60):
            yy=y+d; a=z0-over+d; b=z1+over-d
            if a>b: break
            if a==b:
                for xx in range(x0-over,x1+over+1): put(xx,yy,a,trimlog,LOGP("x"))
                break
            for xx in range(x0-over,x1+over+1):
                if d==0: put(xx,yy,a,mat); put(xx,yy,b,mat)
                else: put(xx,yy,a,smat,STAIR("north")); put(xx,yy,b,smat,STAIR("south"))
            for xe in (x0,x1):
                for zz in range(a+1,b): put(xe,yy,zz,mat)
    else:
        for d in range(60):
            yy=y+d; a=x0-over+d; b=x1+over-d
            if a>b: break
            if a==b:
                for zz in range(z0-over,z1+over+1): put(a,yy,zz,trimlog,LOGP("z"))
                break
            for zz in range(z0-over,z1+over+1):
                if d==0: put(a,yy,zz,mat); put(b,yy,zz,mat)
                else: put(a,yy,zz,smat,STAIR("west")); put(b,yy,zz,smat,STAIR("east"))
            for ze in (z0,z1):
                for xx in range(a+1,b): put(xx,yy,ze,mat)

def walls_rect(x0,z0,x1,z1,y0,y1,mat,corner=None):
    for yy in range(y0,y1+1):
        for xx in range(x0,x1+1):
            put(xx,yy,z0,mat); put(xx,yy,z1,mat)
        for zz in range(z0+1,z1):
            put(x0,yy,zz,mat); put(x1,yy,zz,mat)
    if corner:
        for yy in range(y0,y1+1):
            for (cx,cz) in [(x0,z0),(x1,z0),(x0,z1),(x1,z1)]:
                put(cx,yy,cz,corner,LOGP("y"))

# ---------- camp: main lodge ----------
def lodge():
    x0,z0,x1,z1=2470,2286,2490,2298
    box(x0,1,z0,x1,1,z1,"cobblestone")                      # фундамент
    box(x0+1,2,z0+1,x1-1,2,z1-1,"spruce_planks")            # пол
    for yy in range(2,11):
        m="cobblestone" if yy==2 else "spruce_planks" if yy<=4 else "oak_planks" if yy<=5 else "spruce_log" if yy==6 else "oak_planks" if yy<=9 else "spruce_planks"
        ax="x" if yy in (6,) else "y"
        for xx in range(x0,x1+1):
            if not (yy in (3,4) and xx==2480 and z0==2286): pass
            put(xx,yy,z0,m,LOGP("x") if m.endswith("_log") else None); put(xx,yy,z1,m,LOGP("x") if m.endswith("_log") else None)
        for zz in range(z0+1,z1):
            put(x0,yy,zz,m,LOGP("z") if m.endswith("_log") else None); put(x1,yy,zz,m,LOGP("z") if m.endswith("_log") else None)
        for (cx,cz) in [(x0,z0),(x1,z0),(x0,z1),(x1,z1)]: put(cx,yy,cz,"spruce_log",LOGP("y"))
    # потолок 1 этажа с отверстием под лестницу (юг, x 2483..2486)
    box(x0+1,6,z0+1,x1-1,6,z1-1,"oak_planks")
    for xx in range(2483,2487):
        for zz in range(z1-3,z1): put(xx,6,zz,"air")
    # окна 1 этаж (y4) и 2 этаж (y8)
    for wx in (2474,2477,2484,2487):
        put(wx,4,z1,"air"); put(wx,4,z1,"glass"); put(wx,4,z1+1,"spruce_trapdoor",{"facing":"south","half":"bottom","open":"false"})
        put(wx,8,z1,"glass"); put(wx,8,z1+1,"spruce_trapdoor",{"facing":"south","half":"bottom","open":"false"})
    for wx in (2474,2478,2482,2486):
        put(wx,4,z0,"glass"); put(wx,4,z0-1,"spruce_trapdoor",{"facing":"north","half":"bottom","open":"false"})
        put(wx,8,z0,"glass")
    for wz in (2290,2294):
        put(x0,4,wz,"glass"); put(x0-1,4,wz,"spruce_trapdoor",{"facing":"west","half":"bottom","open":"false"})
        put(x0,8,wz,"glass")
        put(x1,4,wz,"glass"); put(x1+1,4,wz,"spruce_trapdoor",{"facing":"east","half":"bottom","open":"false"})
        put(x1,8,wz,"glass")
    # дверь юг
    for dy in (3,4):
        put(2480,dy,z1,"air")
    door(2480,3,z1,"south")
    put(2479,3,z1+1,"spruce_log",LOGP("y")); put(2481,3,z1+1,"spruce_log",LOGP("y"))
    put(2480,5,z1+1,"oak_stairs",STAIR("south"))  # козырёк: подъём к стене
    box(2479,6,z1+1,2481,6,z1+1,"spruce_planks")
    # крыша
    gable_roof(x0,z0,x1,z1,11,"x","oak_planks","spruce_log")
    # труба + камин (западная стена внутри)
    box(2472,2,2290,2473,16,2292,"stone_bricks")
    put(2472,17,2291,"chiseled_stone_bricks")
    for yy in range(3,6):
        for xx in (2472,2473):
            for zz in (2290,2292): put(xx,yy,zz,"stone_bricks")
    put(2472,3,2291,"air"); put(2473,3,2291,"air"); put(2472,4,2291,"air"); put(2473,4,2291,"air")
    put(2472,2,2291,"campfire"); put(2473,2,2291,"campfire",{"lit":"true","signal_fire":"false"})
    box(2471,6,2290,2474,6,2292,"spruce_log")
    put(2471,8,2290,"lantern"); put(2474,8,2292,"lantern")
    # лестница на 2 этаж вдоль южной стены, подъём на восток
    for i in range(4):
        put(2483+i,3+i,z1-2,"oak_stairs",STAIR("west"))
        put(2483+i,3+i,z1-1,"oak_stairs",STAIR("west"))
    # интерьер 1 этаж: стол, стулья, кухня, полки
    box(2478,3,2291,2482,3,2292,"spruce_planks")
    for (lx,lz) in [(2478,2291),(2482,2291),(2478,2292),(2482,2292)]: put(lx,2,lz,"spruce_log",LOGP("y"))
    for sx in (2478,2480,2482): put(sx,3,2290,"oak_planks"); put(sx,3,2293,"oak_planks")
    box(2486,2,2288,2488,2,2288,"barrel"); box(2486,2,2289,2487,2,2289,"barrel")
    put(2488,3,2288,"furnace"); put(2488,3,2289,"smoker"); put(2487,3,2288,"crafting_table"); put(2486,3,2289,"cauldron")
    put(2488,2,2290,"furnace"); put(2488,4,2288,"oak_planks")
    for bx in range(2485,2490):
        put(bx,3,z0+1,"bookshelf"); put(bx,4,z0+1,"bookshelf")
        put(bx,5,z0+1,"spruce_log",LOGP("x"))
    put(2476,5,2288,"lantern"); put(2476,5,2295,"lantern"); put(2484,5,2293,"lantern")
    put(2475,3,2289,"chest"); put(2476,3,2289,"chest"); put(2475,3,2296,"barrel")
    box(2478,3,2295,2482,3,2295,"red_carpet")
    put(2478,3,2288,"flower_pot"); put(2478,4,2288,"poppy")
    # люстра над столом
    put(2480,5,2291,"chain",{"axis":"y"}); put(2480,4,2291,"lantern")
    # 2 этаж: две спальни
    for (bx,bz,blanket) in [(2473,2292,"red_wool"),(2486,2292,"blue_wool")]:
        box(bx,7,bz,bx+1,7,bz,"spruce_planks")
        box(bx,8,bz,bx+1,8,bz,blanket); put(bx,8,bz,"white_wool")
        put(bx+2,7,bz,"chest"); put(bx-1,7,bz,"lantern")
    box(2479,7,2288,2483,7,2288,"red_carpet")
    put(2480,9,2291,"chain",{"axis":"y"}); put(2480,8,2291,"lantern")
    put(2472,7,2288,"bookshelf"); put(2472,8,2288,"bookshelf")
lodge()

def forge():
    x0,z0,x1,z1=2514,2332,2528,2342
    box(x0,1,z0,x1,1,z1,"cobblestone")
    for (px,pz) in [(x0,z0),(x1,z0),(x0,z1),(x1,z1),(x0,(z0+z1)//2),(x1,(z0+z1)//2)]:
        for yy in range(2,7): put(px,yy,pz,"spruce_log",LOGP("y"))
    walls_rect(x0,z0,x1,z0,2,3,"stone_bricks")  # северная стена (partial below)
    box(x0,2,z0,x1,3,z0,"stone_bricks")
    gable_roof(x0,z0,x1,z1,7,"z","spruce_planks","oak_log")
    # горн и оборудование
    box(x0+1,2,z1-1,x0+1,4,z1-1,"stone_bricks"); put(x0+1,3,z1-1,"campfire")
    put(x0+1,5,z1-1,"chiseled_stone_bricks")
    put(x0+2,2,z1-1,"furnace"); put(x0+3,2,z1-1,"blast_furnace"); put(x0+4,2,z1-1,"furnace")
    put(x0+2,3,z1-1,"anvil"); put(x0+3,3,z1-1,"smithing_table"); put(x0+4,3,z1-1,"grindstone")
    put(x0+5,2,z1-1,"cauldron"); put(x1-2,2,z0+1,"barrel"); put(x1-2,2,z0+2,"barrel")
    put(x1-1,2,z1-1,"hay_block",{"axis":"y"}); put(x1-1,3,z1-1,"hay_block",{"axis":"y"})
    put((x0+x1)//2,2,(z0+z1)//2,"campfire")
    for (lx,lz) in [(x0+3,z0+3),(x0+10,z0+3),(x0+3,z1-4),(x0+10,z1-4)]: put(lx,2,lz,"lantern")
forge()

def watchtower():
    x0,z0,x1,z1=2454,2350,2459,2355
    box(x0,1,z0,x1,1,z1,"stone_bricks")
    walls_rect(x0,z0,x1,z1,2,9,"stone_bricks")
    for yy in (4,7):
        put(x0,yy,(z0+z1)//2,"glass"); put(x1,yy,(z0+z1)//2,"glass")
        put((x0+x1)//2,yy,z0,"glass"); put((x0+x1)//2,yy,z1,"glass")
    for dy in (2,3): put((x0+x1)//2,dy,z1,"air")
    door((x0+x1)//2,2,z1,"south")
    # площадка
    box(x0-1,10,z0-1,x1+1,10,z1+1,"oak_planks")
    for xx in range(x0-1,x1+2):
        for zz in range(z0-1,z1+2):
            if xx in (x0-1,x1+1) or zz in (z0-1,z1+1):
                if (xx+zz)%2==0: put(xx,11,zz,"stone_bricks")
    for (px,pz) in [(x0-1,z0-1),(x1+1,z0-1),(x0-1,z1+1),(x1+1,z1+1)]:
        put(px,11,pz,"spruce_log",LOGP("y")); put(px,12,pz,"lantern")
    # лестница: марш1 вдоль восточной стены вверх на север, марш2 вдоль северной на запад
    for i in range(5):
        put(x1-1,2+i,z1-1-i,"oak_stairs",STAIR("south"))
    for i in range(4):
        put(x1-2-i,7+i,z0+1,"oak_stairs",STAIR("east"))
    box(x0+1,2,z0+1,x0+2,2,z0+1,"barrel"); put(x0+1,3,z0+1,"lantern")
watchtower()

def stable():
    x0,z0,x1,z1=2468,2234,2484,2242
    box(x0,1,z0,x1,1,z1,"dirt")
    walls_rect(x0,z0,x1,z1,2,5,"oak_planks","spruce_log")
    box(x0,6,z0,x1,6,z1,"spruce_log",shell=False) if False else None
    gable_roof(x0,z0,x1,z1,6,"x","spruce_planks","oak_log")
    # широкие ворота юг
    for wx in (2475,2476,2477):
        for dy in (2,3,4): put(wx,dy,z1,"air")
    put(2475,2,z1,"spruce_door",{"facing":"south","half":"lower","hinge":"left","open":"true","powered":"false"})
    put(2475,3,z1,"spruce_door",{"facing":"south","half":"upper","hinge":"left","open":"true","powered":"false"})
    put(2477,2,z1,"spruce_door",{"facing":"south","half":"lower","hinge":"right","open":"true","powered":"false"})
    put(2477,3,z1,"spruce_door",{"facing":"south","half":"upper","hinge":"right","open":"true","powered":"true"})
    for zz in range(z0+2,z1-1,3):
        for xx in (2471,2474,2479,2482):
            put(xx,2,zz,"oak_fence"); put(xx,2,zz+1,"oak_fence"); put(xx,2,zz+2,"oak_fence")
    put(2470,2,z0+1,"hay_block",{"axis":"y"}); put(2470,3,z0+1,"hay_block",{"axis":"y"})
    put(2483,2,z1-1,"hay_block",{"axis":"x"}); put(2472,2,z1-1,"barrel")
    for lx in (2472,2476,2480): put(lx,5,(z0+z1)//2,"lantern")
stable()

def granary():
    cx,cz=2550,2252
    for yy in range(1,7):
        rr=3 if yy<5 else 2
        mat="stone_bricks" if yy<=3 else "oak_planks"
        for dx in range(-rr,rr+1):
            for dz in range(-rr,rr+1):
                if dx*dx+dz*dz<=rr*rr+1: put(cx+dx,yy,cz+dz,mat)
    for dy,rr in [(7,3),(8,2),(9,1)]:
        for dx in range(-rr,rr+1):
            for dz in range(-rr,rr+1):
                if dx*dx+dz*dz<=rr*rr+1: put(cx+dx,dy,cz+dz,"spruce_planks" if dy<9 else "spruce_log", LOGP("y") if dy==9 else None)
    put(cx,10,cz,"spruce_log",LOGP("y")); put(cx,5,cz+3,"air"); put(cx,4,cz+3,"air")
    door(cx,4,cz+3,"south")
    put(cx-2,2,cz+2,"chest"); put(cx+2,2,cz-1,"barrel"); put(cx,2,cz-2,"hay_block",{"axis":"y"})
granary()

def well():
    cx,cz=2562,2300
    box(cx-1,1,cz-1,cx+1,1,cz+1,"stone_bricks")
    box(cx-1,2,cz-1,cx+1,2,cz+1,"stone_bricks",shell=True)
    put(cx,1,cz,"cauldron")
    for (px,pz) in [(cx-1,cz-1),(cx+1,cz-1),(cx-1,cz+1),(cx+1,cz+1)]:
        put(px,3,pz,"spruce_log",LOGP("y")); put(px,4,pz,"spruce_log",LOGP("y"))
    put(cx-1,5,cz-1,"oak_stairs",STAIR("north")); put(cx+1,5,cz-1,"oak_stairs",STAIR("north")); put(cx,5,cz-1,"oak_stairs",STAIR("north"))
    put(cx-1,5,cz+1,"oak_stairs",STAIR("south")); put(cx+1,5,cz+1,"oak_stairs",STAIR("south")); put(cx,5,cz+1,"oak_stairs",STAIR("south"))
    put(cx-1,6,cz,"oak_log",LOGP("x")); put(cx+1,6,cz,"oak_log",LOGP("x")); put(cx,6,cz,"oak_log",LOGP("x"))
    put(cx,5,cz,"chain",{"axis":"y"})
well()

def stall(cx,cz,facing_north,awningA,awningB):
    for (px,pz) in [(cx-2,cz-1),(cx+2,cz-1),(cx-2,cz+1),(cx+2,cz+1)]:
        for yy in range(2,5): put(px,yy,pz,"oak_log",LOGP("y"))
    box(cx-2,2,cz,cx+2,2,cz,"oak_planks")
    sd = -1 if facing_north else 1
    for xx in range(cx-2,cx+3):
        put(xx,5,cz-sd*1, awningA); put(xx,5,cz, awningA if (xx-cx)%2==0 else awningB); put(xx,4,cz+sd*1, awningB)
    put(cx-1,3,cz,"barrel"); put(cx+1,3,cz,"pumpkin"); put(cx,3,cz,"melon_block")
    put(cx-2,3,cz,"hay_block",{"axis":"y"})
stall(2536,2294,False,"red_wool","white_wool")
stall(2536,2314,True,"blue_wool","white_wool")

# площадь портала
def portal_plaza():
    cx,cz=2586,2304
    for dx in range(-9,10):
        for dz in range(-9,10):
            d2=dx*dx+dz*dz
            if d2<=81: put(cx+dx,1,cz+dz,"stone_bricks" if d2>49 else "cracked_stone_bricks" if d2>16 else "smooth_stone")
    for (ox,oz) in [(cx-7,cz-7),(cx+7,cz-7),(cx-7,cz+7),(cx+7,cz+7)]:
        box(ox,1,oz,ox,3,oz,"stone_bricks"); put(ox,4,oz,"lantern"); put(ox,1,oz,"chiseled_stone_bricks")
    for (ox,oz) in [(cx-4,cz-9),(cx+4,cz-9),(cx-4,cz+9),(cx+4,cz+9)]:
        put(ox,1,oz,"oak_fence"); put(ox,2,oz,"oak_fence"); put(ox,3,oz,"lantern")
portal_plaza()

# уличные фонари и костёр отдыха
for lx in range(2460,2580,14):
    lamp_post(lx,2300); lamp_post(lx+7,2308)
for (lx,lz) in [(2500,2304)]:
    put(lx,1,lz,"campfire")
    for a in range(8):
        px=lx+round(np.cos(a/8*6.283)*2); pz=lz+round(np.sin(a/8*6.283)*2)
        put(px,1,pz,"oak_log",LOGP("x" if a%2 else "z"))
# огороды: пшеница на грядах
wrng=random.Random(99)
for gx in range(fx0,fx1+1):
    for gz in range(fz0,fz1+1):
        if gx%4!=0 and wrng.random()<0.92: put(gx,1,gz,"wheat",{"age":"7"})
        if gx%4!=0 and (gx%8==1) and gz%6==0: put(gx,2,gz,"poppy")
# клумбы и кусты у лоджи
for (bx,bz) in [(2472,2301),(2488,2301),(2472,2283),(2488,2283)]:
    blob(bx,2,bz,2,1,1,"oak_leaves",None,wrng,holep=0.3)
    put(bx-1,1,bz+1,"poppy"); put(bx+1,1,bz+1,"dandelion")
# фонари вдоль тропинок (вне лагеря)
for pts in PATHS[1:]:
    smp=path_samples(pts,6)
    for i,(x,z) in enumerate(smp):
        if i%5!=0: continue
        xi,zi=int(round(x)),int(round(z))
        if CAMP_RECT[0]-6<=xi<=CAMP_RECT[2]+6 and CAMP_RECT[1]-6<=zi<=CAMP_RECT[3]+6: continue
        nxt=smp[min(i+1,len(smp)-1)]
        vx,vz=nxt[0]-x,nxt[1]-z; L=max((vx*vx+vz*vz)**0.5,0.01)
        side=1 if i%10==0 else -1
        px=int(round(x-vz/L*3.5*side)); pz=int(round(z+vx/L*3.5*side))
        if 0<=px-X0<W and 0<=pz-Z0<W and h_at(px,pz)>=0:
            lamp_post(px,pz,"spruce_fence" if int(BIOME[pz-Z0,px-X0])==2 else "oak_fence")

# ---------- POI (будущие локации) ----------
def swamp_tower2():
    cx,cz=1650,1650; hs=h_at(cx,cz)
    for yy in range(hs+1,hs+19):
        m="mossy_stone_bricks" if yy<hs+7 else "stone_bricks"
        box(cx-2,yy,cz-2,cx+2,yy,cz+2,m,shell=True)
        if yy in (hs+6,hs+12): box(cx-2,yy,cz-2,cx+2,yy,cz+2,"oak_planks")
    box(cx-3,hs+19,cz-3,cx+3,hs+19,cz+3,"dark_oak_planks")
    box(cx-2,hs+20,cz-2,cx+2,hs+20,cz+2,"dark_oak_planks",shell=True)
    for (px,pz) in [(cx-3,cz-3),(cx+3,cz-3),(cx-3,cz+3),(cx+3,cz+3)]:
        put(px,hs+20,pz,"dark_oak_log",LOGP("y")); put(px,hs+21,pz,"lantern")
    put(cx,hs+1,cz+2,"air"); put(cx,hs+2,cz+2,"air"); put(cx,hs+2,cz+3,"oak_log",LOGP("y"))
    put(cx+1,hs+9,cz-2,"glass"); put(cx-2,hs+14,cz,"glass"); put(cx,hs+8,cz,"lantern"); put(cx,hs+13,cz,"lantern")
swamp_tower2()

def desert_temple2():
    cx,cz=2920,1680; hs=h_at(cx,cz)
    box(cx-6,hs+1,cz-6,cx+6,hs+1,cz+6,"smooth_sandstone")
    box(cx-5,hs+2,cz-5,cx+5,hs+2,cz+5,"sandstone",shell=True)
    for (px,pz) in [(cx-5,cz-5),(cx+5,cz-5),(cx-5,cz+5),(cx+5,cz+5)]:
        for yy in range(hs+3,hs+8): put(px,yy,pz,"sandstone")
        put(px,hs+8,pz,"chiseled_sandstone"); put(px,hs+9,pz,"cut_sandstone")
    box(cx-1,hs+2,cz-1,cx+1,hs+3,cz+1,"smooth_sandstone")
    put(cx,hs+4,cz,"gold_block"); put(cx,hs+5,cz,"gold_block")
    put(cx,hs+2,cz+5,"air"); put(cx,hs+3,cz+5,"air")
    put(cx-3,hs+2,cz+3,"tnt") if False else None
    for s in range(6): put(cx-3,h_at(cx-3,cz+7),cz+7-s,"sandstone")
desert_temple2()

def mesa_tower2():
    cx,cz=2860,2860; hs=h_at(cx,cz)
    for yy in range(hs+1,hs+15):
        m="terracotta" if yy<hs+4 else "orange_terracotta" if yy<hs+9 else "red_terracotta"
        box(cx-2,yy,cz-2,cx+2,yy,cz+2,m,shell=True)
        if yy==hs+8: box(cx-2,yy,cz-2,cx+2,yy,cz+2,"stone_bricks")
    box(cx-3,hs+15,cz-3,cx+3,hs+15,cz+3,"stone_bricks")
    for (px,pz) in [(cx-3,cz-3),(cx+3,cz-3),(cx-3,cz+3),(cx+3,cz+3)]:
        put(px,hs+16,pz,"orange_terracotta"); put(px,hs+17,pz,"lantern")
    put(cx,hs+1,cz-2,"air"); put(cx,hs+2,cz-2,"air")
    put(cx+2,hs+11,cz,"glass"); put(cx,hs+13,cz,"lantern")
mesa_tower2()

def ruins2(cx,cz,mats):
    hs=h_at(cx,cz); rr=random.Random(cx*3+cz)
    for _ in range(5):
        px,pz=cx+rr.randint(-6,6),cz+rr.randint(-6,6); ph=rr.randint(2,6)
        for yy in range(1,ph+1): put(px,hs+yy,pz,rr.choice(mats))
        if ph>=3 and rr.random()<0.6: put(px,hs+ph+1,pz,"chiseled_stone_bricks")
        for s in range(1,4):
            if rr.random()<0.7: put(px+s,hs,pz+rr.choice([-1,0,1]),rr.choice(mats))
    for xx in range(cx-4,cx+3):
        if rr.random()<0.8: put(xx,hs,cz+4,rr.choice(mats))
for (rx,rz) in [(2200,2100),(2450,2500),(1950,2250),(2750,2050),(1750,1900),(2550,1750)]:
    ruins2(rx,rz,["stone_bricks","mossy_stone_bricks","cracked_stone_bricks","cobblestone"])

# рамы входов в пещеры (камень/руины на поверхности)
def cave_entry_frame(cx,cz,face):
    hs=h_at(cx,cz)
    dx,dz={"south":(0,1),"north":(0,-1),"east":(1,0),"west":(-1,0)}[face]
    px,pz=dz,-dx
    for s in (-1,1):
        a=(cx+px*s*2,cz+pz*s*2)
        for yy in range(1,5): put(a[0],hs+yy,a[1],"stone_bricks" if yy<4 else "cracked_stone_bricks")
        put(a[0],hs+5,a[1],"lantern")
    for s in (-2,-1,0,1,2):
        put(cx+px*s,hs+5,cz+pz*s,"chiseled_stone_bricks")
        if abs(s)<2: put(cx+px*s,hs+6,cz+pz*s,"cracked_stone_bricks")
    for s in range(-3,4):
        if random.Random(cx+s).random()<0.6:
            put(cx+px*s+dx*2,hs+1,cz+pz*s+dz*2,random.Random(cz+s).choice(["cobblestone","mossy_stone_bricks"]))
cave_entry_frame(1842,2662,"south")
cave_entry_frame(2662,2652,"east")

# ---------- caves v2: branching networks, deep, ruins, magma fissures (NO lava liquid) ----------
def seg_field_multi(xa,xb,za,zb,allpaths):
    gx=np.arange(xa,xb+1)[None,:].astype(np.float32); gz=np.arange(za,zb+1)[:,None].astype(np.float32)
    shp=(zb-za+1,xb-xa+1)
    best=np.full(shp,1e12,np.float32); bf=np.zeros(shp,np.float32); br=np.zeros(shp,np.float32)
    for pts in allpaths:
        for (x1,z1,f1,r1),(x2,z2,f2,r2) in zip(pts,pts[1:]):
            vx,vz=x2-x1,z2-z1; L2=vx*vx+vz*vz
            t=np.clip(((gx-x1)*vx+(gz-z1)*vz)/max(L2,1e-6),0,1)
            d2=(gx-(x1+vx*t))**2+(gz-(z1+vz*t))**2
            upd=d2<best
            best[upd]=d2[upd]; bf[upd]=(f1+(f2-f1)*t)[upd]; br[upd]=(r1+(r2-r1)*t)[upd]
    return np.sqrt(best), bf, br

def cave_prep2(bbox,paths,chambers,seed,hbase,hvar,ent_paths):
    xa,xb,za,zb=bbox
    dist,fl,rad=seg_field_multi(xa,xb,za,zb,paths)
    nzc=fbm_region(xa,za,xb-xa+1,zb-za+1,[(90,.6),(36,.4)],seed)
    hh=hbase+nzc*hvar
    mid=fl+hh/2
    ell=np.clip(dist/np.maximum(rad,1),0,1)
    sq=np.sqrt(np.clip(1-ell**2,0,1))
    floor_top=np.floor(mid-(hh/2)*sq).astype(np.int16)
    ceil_top=np.ceil(mid+(hh/2)*sq).astype(np.int16)
    gx=np.arange(xa,xb+1)[None,:].astype(np.float32); gz=np.arange(za,zb+1)[:,None].astype(np.float32)
    for (ccx,ccz,fy,rx_,ry_,rz_) in chambers:
        q=((gx-ccx)/rx_)**2+((gz-ccz)/rz_)**2
        m=q<1
        if not m.any(): continue
        dome=(fy+ry_*(1-q**0.8*0.62)).astype(np.int16)
        distc=(np.sqrt(np.maximum(q,0))*min(rx_,rz_)).astype(np.float32)
        radc=min(rx_,rz_)
        dist=np.where(m,np.minimum(dist,distc),dist)
        rad=np.where(m,np.maximum(rad,radc),rad)
        floor_top=np.where(m,np.int16(fy),floor_top)
        ceil_top=np.where(m,np.maximum(ceil_top,dome),ceil_top)
    if ent_paths:
        ed,ef,er=seg_field_multi(xa,xb,za,zb,ent_paths)
        ent=ed<er
    else:
        ent=np.zeros(dist.shape,dtype=bool)
    return {"bbox":bbox,"dist":dist,"rad":rad,"floor":floor_top,"ceil":ceil_top,"ent":ent}

surfL=h_at(1842,2662); surfV=h_at(2662,2652)
ENT_L=[(1842,2662,surfL-1,3.0),(1858,2680,surfL-7,3.4),(1878,2697,-14,4.2),(1898,2708,-23,5.2),(1906,2710,-25,6.0)]
MAIN_L=[(1906,2710,-25,6),(1960,2750,-26,9),(2030,2780,-26,11),(2070,2770,-26,12),(2140,2700,-24,9),(2210,2605,-22,8),(2280,2525,-20,7)]
BRA_L=[(1940,2735,-26,6),(1925,2650,-28,7),(1920,2550,-29,8)]
BRB_L=[(2030,2780,-26,8),(2045,2845,-25,7),(2060,2885,-24,8)]
CH_L=[(1906,2710,-25,9,9,9),(2070,2770,-26,16,12,12),(2285,2520,-20,10,8,9),(1920,2545,-29,11,9,10),(2060,2890,-24,10,8,10)]
lush=cave_prep2((1700,2450,2440,2960),[ENT_L,MAIN_L,BRA_L,BRB_L],CH_L,41,10,7,[ENT_L])

ENT_V=[(2662,2652,surfV-1,3.2),(2684,2676,surfV-8,3.8),(2706,2698,-12,4.6),(2726,2718,-21,5.6),(2740,2730,-24,7)]
MAIN_V=[(2740,2730,-24,7),(2810,2790,-26,11),(2880,2775,-26,12),(2960,2830,-25,10),(3035,2910,-24,11)]
BRA_V=[(2755,2745,-25,6),(2765,2650,-27,7),(2750,2560,-28,8)]
BRB_V=[(2810,2790,-26,8),(2870,2900,-27,8),(2885,2970,-26,9)]
CH_V=[(2740,2730,-24,9,9,9),(2880,2775,-26,18,13,14),(3040,2915,-24,13,10,11),(2748,2555,-28,11,9,10),(2885,2975,-26,10,9,10)]
lava=cave_prep2((2540,3180,2480,3080),[ENT_V,MAIN_V,BRA_V,BRB_V],CH_V,42,13,10,[ENT_V])

def cave_slice(cav,cx,cz):
    xa,xb,za,zb=cav["bbox"]
    x0,x1=cx*16,cx*16+15; z0,z1=cz*16,cz*16+15
    if x1<xa or x0>xb or z1<za or z0>zb: return None
    sx0,sx1=max(x0,xa)-xa,min(x1,xb)-xa; sz0,sz1=max(z0,za)-za,min(z1,zb)-za
    sl=(slice(sz0,sz1+1),slice(sx0,sx1+1))
    return (sl, cav["dist"][sl], cav["rad"][sl], cav["floor"][sl], cav["ceil"][sl], cav["ent"][sl])

def cav_at(cav,x,z):
    xa,xb,za,zb=cav["bbox"]; i,j=z-za,x-xa
    if not (0<=i<cav["dist"].shape[0] and 0<=j<cav["dist"].shape[1]): return None
    return int(cav["floor"][i,j]), int(cav["ceil"][i,j]), float(cav["dist"][i,j]), float(cav["rad"][i,j])

def path_interp(pts,step=3):
    out=[]
    for (x1,z1,_,_),(x2,z2,_,_) in zip(pts,pts[1:]):
        L=max(abs(x2-x1),abs(z2-z1),1); n=max(1,int(L//step))
        for i in range(n):
            t=i/n; out.append((round(x1+(x2-x1)*t), round(z1+(z2-z1)*t)))
    out.append((pts[-1][0],pts[-1][1])); return out

crng=random.Random(4242)
def decor_lush():
    xa,xb,za,zb=lush["bbox"]
    for zz in range(za+1,zb,2):
        for xx in range(xa+1,xb,2):
            got=cav_at(lush,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if dist>=rad*0.95 or ce-fl<4: continue
            r=crng.random()
            if r<0.045:
                ln=crng.randint(1,4)
                for s in range(ln): put(xx,ce-1-s,zz,"pointed_dripstone",{"vertical_direction":"down","thickness":"frustum" if s==0 else "tip","waterlogged":"false"})
            elif r<0.075:
                ln=crng.randint(1,3)
                for s in range(ln): put(xx,fl+1+s,zz,"pointed_dripstone",{"vertical_direction":"up","thickness":"frustum" if s==0 else "tip","waterlogged":"false"})
            elif r<0.09: put(xx,ce-1,zz,"shroomlight")
            elif r<0.13: put(xx,ce-1,zz,"hanging_roots")
            elif r<0.16: put(xx,ce-1,zz,"spore_blossom")
            elif r<0.20: put(xx,ce-1,zz,"glow_lichen",{"up":"true","down":"false","north":"false","south":"false","east":"false","west":"false"})
    # кусты азалии на полу вдоль путей
    for pts in (MAIN_L,BRA_L,BRB_L):
        smp=path_interp(pts,6)
        for i,(xx,zz) in enumerate(smp):
            if i%7!=0 or crng.random()<0.4: continue
            got=cav_at(lush,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if ce-fl<5: continue
            bx,bz=xx+crng.randint(-2,2),zz+crng.randint(-2,2)
            g2=cav_at(lush,bx,bz)
            if g2: blob(bx,g2[0]+2,bz,crng.randint(1,2),1,crng.randint(1,2),"azalea_leaves","flowering_azalea_leaves",crng,holep=0.25,mixp=0.5)
    # руины вдоль главного пути: обломки колонн и арка
    mats=["stone_bricks","mossy_stone_bricks","cracked_stone_bricks"]
    smp=path_interp(MAIN_L,4)
    for i,(xx,zz) in enumerate(smp):
        if i%14!=0: continue
        got=cav_at(lush,xx,zz)
        if not got: continue
        fl,ce,dist,rad=got
        if abs(xx-2070)<18 and abs(zz-2770)<14: continue
        px,pz=xx+crng.randint(-3,3),zz+crng.randint(-3,3)
        ph=crng.randint(2,5)
        for yy in range(1,ph+1): put(px,fl+yy,pz,crng.choice(mats))
        if ph>=3: put(px,fl+ph+1,pz,"chiseled_stone_bricks")
        for s in range(3):
            if crng.random()<0.7: put(px+crng.randint(1,3),fl+1,pz+crng.randint(-1,1),crng.choice(mats))
    # арка на главном пути (место ~2090,2755... точнее по сэмплам)
    for (ax,az) in [(1995,2768),(2185,2648)]:
        got=cav_at(lush,ax,az)
        if not got: continue
        fl,ce,dist,rad=got; R=int(rad)-1
        for sdx,sdz in [(R,0),(-R,0)]:
            for yy in range(1,7): put(ax+sdx,fl+yy,az+sdz,"stone_bricks")
            put(ax+sdx,fl+7,az+sdz,"chiseled_stone_bricks")
        for sxx in range(ax-R,ax+R+1): put(sxx,fl+7,az,"cracked_stone_bricks")
decor_lush()

def cave_temple2():
    cx,cz=2070,2770
    got=cav_at(lush,cx,cz); fy=got[0]
    box(cx-6,fy+1,cz-4,cx+6,fy+1,cz+4,"smooth_stone")
    box(cx-6,fy,cz-4,cx+6,fy,cz+4,"calcite")
    box(cx-7,fy+1,cz-5,cx+7,fy+1,cz+5,"cracked_stone_bricks",shell=True)
    for (px,pz) in [(cx-5,cz-3),(cx+5,cz-3),(cx-5,cz+3),(cx+5,cz+3),(cx,cz-3),(cx,cz+3)]:
        for yy in range(2,7): put(px,fy+yy,pz,"calcite")
        put(px,fy+7,pz,"chiseled_stone_bricks"); put(px,fy+8,pz,"lantern")
    box(cx-1,fy+2,cz-2,cx+1,fy+3,cz-1,"gold_block"); put(cx,fy+4,cz-2,"gold_block")
    box(cx-2,fy+1,cz+2,cx+2,fy+1,cz+3,"cracked_stone_bricks")
    put(cx,fy+5,cz+2,"shroomlight")
    for s in range(-4,5):
        if crng.random()<0.6: put(cx+s,fy+1,cz+4,crng.choice(["mossy_cobblestone","cobblestone","stone_bricks"]))

cave_temple2()

def decor_lava():
    xa,xb,za,zb=lava["bbox"]
    for zz in range(za+2,zb,3):
        for xx in range(xa+2,xb,3):
            got=cav_at(lava,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if dist>=rad*0.8 or ce-fl<6: continue
            r=crng.random()
            if r<0.05:
                hh2=crng.randint(3,max(4,ce-fl-2))
                for yy in range(1,hh2): put(xx,fl+yy,zz,"basalt")
                put(xx,fl+hh2,zz,"polished_basalt")
            elif r<0.08:
                put(xx,ce-1,zz,"basalt"); put(xx,ce-2,zz,"blackstone")
            elif r<0.10: put(xx,ce-1,zz,"glowstone")
    # магмовые трещины: линии по полу камер и главного пути
    def fissure(pts_xz):
        cur=pts_xz[0]
        for (x,z) in pts_xz[1:]:
            steps=max(abs(x-cur[0]),abs(z-cur[1]),1)
            for i in range(steps+1):
                t=i/steps; px=round(cur[0]+(x-cur[0])*t); pz=round(cur[1]+(cur[1]-cur[1])*t+ (z-cur[1])*t) if False else round(cur[1]+(z-cur[1])*t)
                got=cav_at(lava,px,pz)
                if not got: continue
                fl,ce,dist,rad=got
                if dist>rad: continue
                put(px,fl,pz,"magma_block")
                if crng.random()<0.35: put(px+crng.choice([-1,1]),fl,pz+crng.choice([-1,0,1]),"magma_block")
                if crng.random()<0.06:
                    hh2=crng.randint(2,5)
                    for yy in range(1,hh2+1): put(px,fl+yy,pz,"basalt")
            cur=(x,z)
    fissure([(2855,2765),(2905,2790)])
    fissure([(2870,2750),(2890,2805),(2915,2760)])
    fissure([(3010,2895),(3065,2935)])
    fissure([(2720,2710),(2770,2750),(2830,2795)])
    fissure([(2740,2560),(2760,2620),(2755,2690)])
    # руины из чёрного камня вдоль путей
    mats=["polished_blackstone_bricks","cracked_polished_blackstone_bricks","blackstone"]
    for pts in (MAIN_V,BRA_V):
        smp=path_interp(pts,4)
        for i,(xx,zz) in enumerate(smp):
            if i%15!=0: continue
            got=cav_at(lava,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if abs(xx-2880)<20 and abs(zz-2775)<16: continue
            px,pz=xx+crng.randint(-3,3),zz+crng.randint(-3,3)
            ph=crng.randint(2,5)
            for yy in range(1,ph+1): put(px,fl+yy,pz,crng.choice(mats))
            if ph>=3: put(px,fl+ph+1,pz,"chiseled_polished_blackstone")
            for s in range(3):
                if crng.random()<0.7: put(px+crng.randint(1,3),fl+1,pz+crng.randint(-1,1),crng.choice(mats))
    # алтарь в магмовой камере
    cx,cz=2880,2775
    got=cav_at(lava,cx,cz); fy=got[0]
    box(cx-3,fy+1,cz-2,cx+3,fy+2,cz+2,"blackstone")
    box(cx-1,fy+3,cz,cx+1,fy+3,cz,"chiseled_polished_blackstone")
    put(cx,fy+4,cz,"glowstone")
    for (px,pz) in [(cx-4,cz-3),(cx+4,cz-3),(cx-4,cz+3),(cx+4,cz+3)]:
        for yy in range(1,6): put(px,fy+yy,pz,"polished_blackstone_bricks")
        put(px,fy+6,pz,"glowstone")
decor_lava()

# освещение входов-коридоров: фонари у стен + редкие деревянные рамы
def entrance_lighting(entpath,cav):
    smp=path_interp(entpath,3)
    for i,(xx,zz) in enumerate(smp):
        if i%4!=0: continue
        got=cav_at(cav,xx,zz)
        if not got: continue
        fl,ce,dist,rad=got
        if ce-fl<4: continue
        # фонарь у стены
        px,pz=xx+crng.choice([-2,2]),zz+crng.choice([-1,0,1])
        g2=cav_at(cav,px,pz)
        if g2 and g2[3]>2: put(px,g2[0]+2,pz,"lantern")
        # деревянная рама первые 2/3 хода
        if i<len(smp)*2//3 and i%12==6:
            for sdx,sdz in [(2,0),(-2,0)]:
                for yy in range(1,4): put(xx+sdx,fl+yy,zz+sdz,"oak_log",LOGP("y"))
            for sxx in range(xx-2,xx+3): put(sxx,fl+4,zz,"oak_log",LOGP("x"))
entrance_lighting(ENT_L,lush)
entrance_lighting(ENT_V,lava)

# ---------- chunk build ----------
def biome_name(bid_,secY,cx,cz):
    if secY<0:
        xa,xb,za,zb=lush["bbox"]
        if xa<=cx*16<=xb and za<=cz*16<=zb: return "lush_caves"
        xa,xb,za,zb=lava["bbox"]
        if xa<=cx*16<=xb and za<=cz*16<=zb: return "basalt_deltas"
    return {0:"plains",1:"forest",2:"snowy_plains",3:"desert",4:"savanna",5:"swamp",6:"forest"}[bid_]

STONE=bid("stone"); DEEPS=bid("deepslate"); BEDR=bid("bedrock"); AIRID=AIR
def build_chunk(cx,cz):
    x0,z0=cx*16,cz*16
    ax0,az0=x0-X0,z0-Z0
    arr=np.zeros((128,16,16),dtype=np.uint16)
    YS=np.arange(-64,64,dtype=np.int16)
    hh=H[az0:az0+16,ax0:ax0+16].astype(np.int32)
    Y3=YS[:,None,None]; H3=(hh-3)[None,:,:]
    arr[(Y3<H3)&(Y3>=-12)]=STONE; arr[(Y3<H3)&(Y3<-12)]=DEEPS; arr[0]=BEDR
    top=TOP[az0:az0+16,ax0:ax0+16]; s1=SUB1[az0:az0+16,ax0:ax0+16]; s2=SUB2[az0:az0+16,ax0:ax0+16]; s3=SUB3[az0:az0+16,ax0:ax0+16]
    zz,xx=np.mgrid[0:16,0:16]
    def setcol(yarr,vals):
        m=(yarr>=-64)&(yarr<64)
        arr[yarr[m]+64, zz[m], xx[m]]=vals[m]
    setcol(hh,top); setcol(hh-1,s1); setcol(hh-2,s2); setcol(hh-3,s3)
    lake=LAKE[az0:az0+16,ax0:ax0+16]
    for yy in range(-1,-11,-1):
        m=(hh<yy)&(~lake)
        arr[yy+64][m]=WATER
    if lake.any():
        arr[64][lake]=bid("packed_ice")
    for cav,kind in ((lush,"lush"),(lava,"lava")):
        got=cave_slice(cav,cx,cz)
        if not got: continue
        sl,dist,rad,fl,ce,ent=got
        sz0=sl[0].start-(z0-cav["bbox"][2]); sx0=sl[1].start-(x0-cav["bbox"][0])
        hsub,wsub=dist.shape
        Yg=YS[:,None,None]
        dist3=np.broadcast_to(dist,(128,hsub,wsub)); rad3=np.broadcast_to(rad,(128,hsub,wsub))
        fl3=np.broadcast_to(fl,(128,hsub,wsub)); ce3=np.broadcast_to(ce,(128,hsub,wsub))
        carve=(dist3<rad3)&(Yg>fl3)&(Yg<ce3)
        sub=arr[:,sz0:sz0+hsub,sx0:sx0+wsub]
        sub[carve]=AIRID
        gx=np.arange(x0+sx0,x0+sx0+wsub)[None,:]; gz=np.arange(z0+sz0,z0+sz0+hsub)[:,None]
        if kind=="lush":
            fids=np.where(((gx*7+gz*13)%9)==0, bid("calcite"), np.where(((gx+gz)%5)==0, bid("dirt"), bid("moss_block")))
        else:
            fids=np.where(((gx*5+gz*11)%4)==0, bid("blackstone"), np.where(((gx+gz)%3)==0, bid("polished_basalt"), bid("basalt")))
        efids=np.where(((gx*3+gz)%3)==0, bid("stone_bricks"), np.where(((gx+gz)%2)==0, bid("cobblestone"), bid("stone")))
        fids=np.where(ent, efids, fids).ravel()
        flr=fl.ravel()
        rows=np.arange(hsub*wsub)//wsub; cols=np.arange(hsub*wsub)%wsub
        valid=(flr>=-63)&(flr<63)&(dist.ravel()<rad.ravel())
        sub[flr[valid]+64, rows[valid], cols[valid]]=fids[valid]
        arr[:,sz0:sz0+hsub,sx0:sx0+wsub]=sub
    for (lx,yy,lz,b) in stamps.get((cx,cz),()):
        if -64<=yy<64: arr[yy+64,lz,lx]=b
    return arr

def pack_vals(vals,bits):
    n=len(vals); nlongs=(n*bits+63)//64
    packed=np.zeros(nlongs,dtype=np.uint64)
    idx=np.arange(n,dtype=np.int64); bp=idx*bits
    li=(bp//64).astype(np.int64); off=(bp%64).astype(np.uint64)
    v=vals.astype(np.uint64)
    np.bitwise_or.at(packed,li,v<<off)
    m=(off+bits>64)
    if m.any(): np.bitwise_or.at(packed,li[m]+1,v[m]>>(np.uint64(64)-off[m]))
    return packed

def encode_sections(arr,cx,cz):
    secs=[]
    center_biome=int(BIOME[cz*16+8-Z0,cx*16+8-X0])
    is_water=np.zeros(len(BLOCKS),dtype=bool); is_leaf=np.zeros(len(BLOCKS),dtype=bool)
    for i,(nm,pr) in enumerate(BLOCKS):
        if nm=="minecraft:water": is_water[i]=True
        if nm.endswith("_leaves"): is_leaf[i]=True
    # heightmaps
    def top_vals(mask):
        anyv=mask.any(axis=0)
        rev=np.argmax(mask[::-1],axis=0)
        topy=np.where(anyv,127-rev-64,-65)
        return np.where(anyv,topy+65,0).astype(np.uint64).ravel()
    hm_surf=top_vals(arr!=AIRID)
    hm_motion=top_vals((arr!=AIRID)&(~is_water[arr]))
    hm_no62=top_vals((arr!=AIRID)&(~is_water[arr])&(~is_leaf[arr]))
    hmaps={"WORLD_SURFACE":hm_surf,"MOTION_BLOCKING":hm_motion,"MOTION_BLOCKING_NO_LEAVES":hm_no62,"OCEAN_FLOOR":hm_motion}
    for si in range(24):
        sub=arr[si*16:(si+1)*16]
        uniq=np.unique(sub)
        pal=[int(u) for u in uniq]
        if not pal: pal=[AIRID]
        secY=si-4
        entry={"Y":secY,"pal":pal}
        if len(pal)>1:
            remap={g:i for i,g in enumerate(pal)}
            lut=np.zeros(int(max(pal))+1,dtype=np.uint16)
            for g,i in remap.items(): lut[g]=i
            vals=lut[sub].ravel()
            bits=max(4,int(np.ceil(np.log2(len(pal)))))
            entry["data"]=pack_vals(vals.astype(np.uint64),bits)
        entry["biome"]=biome_name(center_biome,secY,cx,cz)
        # сме898 index
        fwd=[BLOCKS[g] for g in pal]
        entry["pal_states"]=fwd
        secs.append(entry)
    return secs,hmaps

# NBT writer
def nstr(s):
    b=s.encode(); return struct.pack(">H",len(b))+b
def pcomp(items):
    out=bytearray()
    for nm,tid,payload in items:
        out.append(tid); out+=nstr(nm); out+=payload
    out.append(0); return bytes(out)
def plist(elem_tid,payloads):
    return struct.pack(">b",elem_tid)+struct.pack(">i",len(payloads))+b"".join(payloads)
def plongarr(u64arr):
    a=u64arr.view(np.int64).astype(">i8").tobytes()
    return struct.pack(">i",len(u64arr))+a
def chunk_bytes(cx,cz,secs,hmaps):
    sec_payloads=[]
    for s in secs:
        pal_payloads=[]
        for (nm,props) in s["pal_states"]:
            items=[("Name",8,nstr(nm))]
            if props: items.append(("Properties",10,pcomp([(k,8,nstr(v)) for k,v in props.items()])))
            pal_payloads.append(pcomp(items))
        bs_items=[("palette",9,plist(10,pal_payloads))]
        if "data" in s: bs_items.append(("data",12,plongarr(s["data"])))
        bs=pcomp(bs_items)
        bi=pcomp([("palette",9,plist(8,[nstr(s["biome"])]))])
        sec_payloads.append(pcomp([("Y",1,struct.pack(">b",s["Y"])),("block_states",10,bs),("biomes",10,bi)]))
    hm_items=[(k,12,plongarr(pack_vals(v.astype(np.uint64),9))) for k,v in hmaps.items()]
    root_items=[
        ("DataVersion",3,struct.pack(">i",4189)),
        ("xPos",3,struct.pack(">i",cx)),("zPos",3,struct.pack(">i",cz)),("yPos",3,struct.pack(">i",-4)),
        ("Status",8,nstr("minecraft:full")),
        ("sections",9,plist(10,sec_payloads)),
        ("Heightmaps",10,pcomp(hm_items)),
        ("block_entities",9,plist(10,[])),
        ("block_ticks",9,plist(10,[])),
        ("fluid_ticks",9,plist(10,[])),
        ("structures",10,pcomp([("starts",10,pcomp([])),("References",10,pcomp([]))])),
        ("PostProcessing",9,plist(10,[])),
        ("isLightOn",1,struct.pack(">b",0)),
        ("InhabitedTime",4,struct.pack(">q",0)),
        ("LastUpdate",4,struct.pack(">q",0)),
    ]
    return bytes([10])+nstr("")+pcomp(root_items)
def write_region(path,chunks):
    header=bytearray(8192); body=bytearray()
    for idx in sorted(chunks):
        comp=zlib.compress(chunks[idx],6)
        ln=1+len(comp)
        file_off=8192+len(body)
        pad=(-file_off)%4096
        body+=b"\x00"*pad
        sector=(8192+len(body))//4096
        body+=struct.pack(">i",ln)+bytes([2])+comp
        nsec=(4+ln+4095)//4096
        header[idx*4:idx*4+3]=sector.to_bytes(3,"big"); header[idx*4+3]=nsec
    with open(path,"wb") as f: f.write(bytes(header)); f.write(bytes(body))

# контроль: в лагере нет лавы и воды в штампах построек
bad=[]
for (cx,cz),lst in stamps.items():
    for (lx,yy,lz,b) in lst:
        wx,wz=cx*16+lx,cz*16+lz
        if CAMP_RECT[0]<=wx<=CAMP_RECT[2] and CAMP_RECT[1]<=wz<=CAMP_RECT[3] and yy>=1:
            nm=BLOCKS[b][0]
            if "lava" in nm or nm=="minecraft:water": bad.append((wx,yy,wz,nm))
print("лагерь: лава/вода в постройках:", len(bad), bad[:5], flush=True)
assert not bad

if TEST:
    spots=[("arrive",2596,2304),("lodge-in",2480,2292),("lodge-door",2480,2299),
           ("forge",2521,2337),("tower-top",2456,2352),
           ("lush-ent",1843,2663),("lava-ent",2663,2653),
           ("lush-temple",2070,2770),("magma-chamber",2880,2775),
           ("swamp-tower",1650,1650),("desert-temple",2920,1680)]
    cache={}
    for lab,wx,wz in spots:
        cx,cz=wx//16,wz//16
        if (cx,cz) not in cache: cache[(cx,cz)]=build_chunk(cx,cz)
        arr=cache[(cx,cz)]; lx,lz=wx%16,wz%16
        runs=[]
        for yy in range(-45,40):
            nm=BLOCKS[int(arr[yy+64,lz,lx])][0].split(":")[-1]
            if runs and runs[-1][2]==nm: runs[-1][1]=yy
            else: runs.append([yy,yy,nm])
        print(f"=== {lab} ({wx},{wz}) chunk=({cx},{cz})")
        print("   ", runs)
    sys.exit(0)

os.makedirs("/tmp/ch2regions",exist_ok=True)
regions=defaultdict(dict)
total=0
for cz in range(CH0,CH0+NCH):
    for cx in range(CH0,CH0+NCH):
        arr=build_chunk(cx,cz)
        secs,hmaps=encode_sections(arr,cx,cz)
        regions[(cx//32,cz//32)][(cx%32)+(cz%32)*32]=chunk_bytes(cx,cz,secs,hmaps)
        total+=1
    if cz%16==0: print("chunk row",cz,"готово",flush=True)
for (rx,rz),chunks in regions.items():
    write_region(f"/tmp/ch2regions/r.{rx}.{rz}.mca",chunks)
print("регионов записано:",len(regions),"чанков:",total)

pat=re.compile(r"Oskolki_Eivara_6/region/r\.(-?\d+)\.(-?\d+)\.mca$")
def update_zip(path):
    zin=zipfile.ZipFile(path); names=zin.namelist()
    keep=[]; before={}
    for n in names:
        m=pat.match(n)
        if m and 2<=int(m.group(1))<=6 and 2<=int(m.group(2))<=6: continue
        keep.append(n)
        if not n.endswith("/"): before[n]=hashlib.sha256(zin.read(n)).hexdigest()
    tmp=path+".tmp2"
    with zipfile.ZipFile(tmp,"w",zipfile.ZIP_DEFLATED,compresslevel=1) as z:
        for n in keep: z.writestr(n, zin.read(n)) if not n.endswith("/") else z.writestr(n,"")
        for fn in sorted(os.listdir("/tmp/ch2regions")):
            z.write(os.path.join("/tmp/ch2regions",fn), "Oskolki_Eivara_6/region/"+fn)
    zin.close(); os.replace(tmp,path)
    z=zipfile.ZipFile(path); ok=True
    for n,h in before.items():
        if hashlib.sha256(z.read(n)).hexdigest()!=h: ok=False; print("ИЗМЕНИЛСЯ:",n)
    print(path,"прочие записи неизменны:",ok,"размер:",os.path.getsize(path)//1048576,"MB")
update_zip("Oskolki_Eivara_6_updated.zip")
update_zip("Oskol _fresh.zip") if False else update_zip("Oskolki_Eivara_6_fresh.zip")
print("ГОТОВО")
