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
    t=np.clip((x-a)/((b-a) if b!=a else 1e-5),0,1); return t*t*(3-2*t)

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
H=4.0 + base*8.0 + hills*5.0 + detail*1.8
H += w_snow*2.5
H += w_forest*1.2
H += w_lush*0.8
H += w_swamp*(-2.0)
mesa_n=fbm([(160,.6),(80,.4)],24)
H += w_mesa*(4.0+mesa_n*5.0)
rn=fbm([(300,.5),(150,.3),(70,.2)],51)
ridge=np.clip(1-np.abs(rn-0.5)*2,0,1)**2
mmask=np.clip((fbm([(420,1.)],52)-0.42)*3,0,1)
mmask=np.maximum(mmask, ss(2150,1850,XS)*0.85)
mmask=np.maximum(mmask, ss(1850,1600,ZS)*0.7)
H += ridge*mmask*30.0
del rn,ridge,mmask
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

_bx=(XS-2290)/70.0; _bz=(ZS-2470)/70.0
H += 15.0*np.exp(-(_bx*_bx+_bz*_bz)*1.4)
del _bx,_bz
dx=(XS-CX)/1008.0; dz=(ZS-CZ)/1008.0
r=np.sqrt(dx*dx+dz*dz)
fall=np.clip((1.0-r)/0.16,0,1); fall=fall*fall*(3-2*fall)
H=H*fall+(-9.0)*(1-fall)
del dx,dz,r,fall,XS,ZS
BIOME[(H>27)&((BIOME==0)|(BIOME==1)|(BIOME==2)|(BIOME==6))]=2

def flatten_rect(x0,z0,x1,z1,target,soft=10):
    global H
    xa,xb=max(x0-soft,X0),min(x1+soft,X0+W-1); za,zb=max(z0-soft,Z0),min(z1+soft,Z0+W-1)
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
flatten_circle(1650,1650,17,_hcen(1650,1650),10)
flatten_circle(2920,1680,20,_hcen(2920,1680),10)
flatten_circle(2100,1550,26,-1,6)
flatten_circle(2860,2860,15,_hcen(2860,2860),9)
flatten_circle(2342,2398,13,_hcen(2342,2398),8)

PATHS=[
 [(2586,2304),(2460,2304)],
 [(2440,2304),(2400,2338),(2362,2380),(2350,2392)],
 [(2440,2304),(2200,2220),(1950,1980),(1720,1720),(1664,1664)],
 [(2440,2304),(2400,2050),(2280,1800),(2140,1600),(2106,1556)],
 [(2440,2304),(2560,2050),(2750,1850),(2900,1700)],
 [(2440,2304),(2560,2380),(2620,2560),(2700,2720),(2846,2846)],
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
fx0,fx1,fz0,fz1=0,-1,0,-1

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

def tree_oak_wide(x,z,hs,rng):
    by=hs+1; th=rng.randint(6,8)
    roots(x,z,hs,"oak_log","stripped_oak_log",rng,4,(3,5))
    pts=trunk2(x,z,by,th,"oak_log",rng.choice([-1,1]),rng.choice([-1,0,1]),rng)
    top=pts[-1]
    for i in range(5):
        a=i/5*6.28318+rng.uniform(-.4,.4)
        ex=top[0]+round(np.cos(a)*rng.randint(4,6)); ez=top[2]+round(np.sin(a)*rng.randint(4,6)); ey=top[1]+rng.randint(1,3)
        thick_line(top,(ex,ey,ez),"oak_log",LOGP("x" if abs(np.cos(a))>abs(np.sin(a)) else "z"),thick=0)
        blob(ex,ey+1,ez,rng.randint(3,5),2,rng.randint(3,5),"oak_leaves","birch_leaves",rng,holep=0.2,mixp=0.25)
    blob(top[0],top[1]+3,top[2],4,2,4,"oak_leaves",None,rng,holep=0.2)

def tree_pine_dense(x,z,hs,rng,snowy=False):
    by=hs+1; th=rng.randint(13,18); cx,cz=x,z
    for dy in range(th):
        if dy>5 and rng.random()<0.18: cx+=rng.choice([-1,0,0,1])
        put(cx,by+dy,cz,"spruce_log",LOGP("y"))
        if dy<2: put(cx+1,by+dy,cz,"spruce_log",LOGP("y"))
    yy=by+3; r0=5
    while yy<by+th-1:
        r=max(1,r0-(yy-by)//4)
        for ddx in range(-r,r+1):
            for ddz in range(-r,r+1):
                if (ddx*ddx+ddz*ddz)>r*r+1: continue
                if rng.random()<0.12: continue
                put(cx+ddx,yy,cz+ddz,"spruce_leaves",LEAFPROP)
                if snowy and abs(ddx)<r and rng.random()<0.22: put(cx+ddx,yy+1,cz+ddz,"snow_block")
        yy+=rng.choice([1,2,2])
    put(cx,by+th-1,cz,"spruce_leaves",LEAFPROP); put(cx,by+th,cz,"spruce_leaves",LEAFPROP)

SPECIES={0:[(tree_great_oak,3),(tree_birch2,2),(tree_oak_wide,2)],
 1:[(tree_great_oak,3),(tree_pine_tall,2),(tree_birch2,1),(tree_dark_gnarled,1)],
 2:[(tree_pine_tall,3),(tree_pine_dense,2),(tree_birch2,1)],
 3:[(tree_palm2,2),(tree_dead2,2),(tree_cactus2,2)],
 4:[(tree_acacia2,3),(tree_dead2,1),(tree_cactus2,1)],
 5:[(tree_willow,2),(tree_dark_gnarled,1),(tree_dead2,1)],
 6:[(tree_great_oak,2),(tree_azalea2,2),(tree_dark_gnarled,1)]}
def plant(x,z,rng):
    b=int(BIOME[z-Z0,x-X0]); hs=h_at(x,z)
    lst=SPECIES[b]; tot=sum(w for _,w in lst); r=rng.random()*tot; fn=lst[0][0]
    for f,w in lst:
        r-=w
        if r<=0: fn=f; break
    if fn in (tree_pine_tall,tree_pine_dense): fn(x,z,hs,rng,snowy=(b==2))
    elif fn is tree_dark_gnarled and b==5: tree_willow(x,z,hs,rng)
    elif fn is tree_great_oak and b==6 and rng.random()<0.45: tree_great_oak(x,z,hs,rng,big=True)
    else: fn(x,z,hs,rng)

rng=random.Random(777)
DENS={0:.045,1:.16,2:.10,3:.04,4:.03,5:.09,6:.13}
EXCL_CIRCLES=[(2342,2398,15),(2232,2416,10),(1650,1650,19),(2920,1680,22),(2860,2860,17),(2100,1550,28)]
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

# ---------- camp: expedition ----------
def bedroll(x,z,mat):
    box(x,1,z,x+2,1,z,"spruce_planks"); box(x,2,z,x+2,2,z,mat)
def lean_to(cx,cz):
    # односкатный навес: задняя стена северная, скат спускается на юг
    box(cx-3,2,cz-3,cx+3,4,cz-3,"oak_planks")
    box(cx-3,5,cz-3,cx+3,5,cz-3,"spruce_log",LOGP("x"))
    for (px,pz,ph) in [(cx-3,cz+3,4),(cx+3,cz+3,4),(cx-3,cz,5),(cx+3,cz,5)]:
        for yy in range(2,ph+1): put(px,yy,pz,"spruce_log",LOGP("y"))
    rows=[(cz-4,6,None),(cz-3,6,None),(cz-2,5,"south"),(cz-1,5,"south"),(cz,4,"south"),(cz+1,4,"south"),(cz+2,4,"south")]
    for (zz,yy,fc) in rows:
        for xx in range(cx-4,cx+5):
            if fc: put(xx,yy,zz,"oak_stairs",STAIR(fc))
            else: put(xx,yy,zz,"oak_planks")
    bedroll(cx-2,cz-1,"red_wool"); bedroll(cx+1,cz-1,"blue_wool")
    put(cx-3,2,cz+1,"barrel"); put(cx+3,2,cz,"chest")
    put(cx,4,cz+1,"lantern")
lean_to(2476,2289)
def tent(cx,cz):
    for xx in range(cx-3,cx+4):
        put(xx,3,cz-2,"spruce_planks"); put(xx,3,cz+2,"spruce_planks")
        put(xx,4,cz-1,"spruce_stairs",STAIR("north")); put(xx,4,cz+1,"spruce_stairs",STAIR("south"))
        put(xx,5,cz,"oak_log",LOGP("x"))
    for ex in (cx-3,cx+3):
        for zz in range(cz-1,cz+2):
            put(ex,2,zz,"white_wool")
            put(ex,3,cz,"white_wool")
        put(ex,3,cz-1,"white_wool"); put(ex,3,cz+1,"white_wool")
    for zz in range(cz-1,cz+2): put(cx+3,2,zz,"air")
    put(cx+3,2,cz,"air"); put(cx+3,3,cz,"air")
    bedroll(cx-1,cz,"green_wool"); put(cx+2,2,cz,"lantern")
tent(2470,2324)
def canopy_map(cx,cz):
    for (px,pz) in [(cx-3,cz-2),(cx+3,cz-2),(cx-3,cz+2),(cx+3,cz+2)]:
        for yy in range(2,6): put(px,yy,pz,"oak_log",LOGP("y"))
    rows=[(cz-3,6,None),(cz-2,6,None),(cz-1,5,"south"),(cz,5,"south"),(cz+1,4,"south"),(cz+2,4,"south")]
    for (zz,yy,fc) in rows:
        for xx in range(cx-4,cx+5):
            if fc: put(xx,yy,zz,"spruce_stairs",STAIR(fc))
            else: put(xx,yy,zz,"spruce_planks")
    box(cx-2,2,cz-1,cx+2,2,cz+1,"spruce_planks")
    for (lx,lz) in [(cx-2,cz-1),(cx+2,cz-1),(cx-2,cz+1),(cx+2,cz+1)]: put(lx,1,lz,"spruce_log",LOGP("y"))
    box(cx-1,3,cz,cx+1,3,cz,"white_carpet")
    put(cx+2,3,cz+1,"lantern"); put(cx-2,3,cz-1,"bookshelf")
    bedroll(cx-3,cz+1,"yellow_wool")
canopy_map(2524,2292)
def campfire_site(cx,cz):
    put(cx,1,cz,"campfire")
    put(cx,2,cz,"cauldron")
    for a in range(8):
        px=cx+round(np.cos(a/8*6.283)*2); pz=cz+round(np.sin(a/8*6.283)*2)
        put(px,1,pz,"oak_log",LOGP("x" if a%2 else "z"))
    for (px,pz) in [(cx-1,cz-2),(cx+1,cz+2)]:
        put(px,2,pz,"oak_fence"); put(px,3,pz,"oak_fence")
    line3d((cx-1,4,cz-2),(cx+1,4,cz+2),"oak_log",LOGP("x"))
    put(cx,3,cz,"chain",{"axis":"y"})
    put(cx-2,2,cz,"lantern"); put(cx+2,2,cz,"lantern")
campfire_site(2502,2304)
def supplies(x,z):
    put(x,1,z,"barrel"); put(x+1,1,z,"barrel"); put(x,2,z,"barrel")
    put(x+2,1,z,"chest"); put(x+2,1,z+1,"chest")
    put(x-1,1,z+1,"hay_block",{"axis":"y"}); put(x-1,1,z,"pumpkin"); put(x-1,1,z-1,"melon_block")
    put(x+1,1,z+1,"white_wool"); put(x+2,1,z-1,"white_wool")
supplies(2488,2320); supplies(2518,2322)
def woodpile(x,z):
    for xx in range(x,x+3): put(xx,1,z,"oak_log",LOGP("x" if xx%2 else "z"))
    for xx in range(x,x+2): put(xx,2,z,"oak_log",LOGP("x"))
    put(x+1,3,z,"oak_log",LOGP("z"))
woodpile(2458,2312); woodpile(2528,2318)
bedroll(2494,2300,"red_wool"); bedroll(2508,2308,"blue_wool")
wrng=random.Random(99)
for (bx,bz) in [(2472,2301),(2488,2301),(2472,2283),(2520,2286)]:
    blob(bx,2,bz,2,1,1,"oak_leaves",None,wrng,holep=0.3)
    put(bx-1,1,bz+1,"poppy"); put(bx+1,1,bz+1,"dandelion")
for (lx,lz) in [(2490,2299),(2512,2309),(2480,2312),(2532,2300),(2466,2304)]:
    lamp_post(lx,lz)

# площадь портала
def portal_plaza():
    cx,cz=2586,2304
    for dx in range(-8,9):
        for dz in range(-8,9):
            d2=dx*dx+dz*dz
            if d2<=64: put(cx+dx,1,cz+dz,"stone_bricks" if d2>36 else "cracked_stone_bricks" if d2>12 else "smooth_stone")
    for (ox,oz) in [(cx-6,cz-6),(cx+6,cz-6),(cx-6,cz+6),(cx+6,cz+6)]:
        box(ox,1,oz,ox,3,oz,"stone_bricks"); put(ox,4,oz,"lantern"); put(ox,1,oz,"chiseled_stone_bricks")
    for (ox,oz) in [(cx-3,cz-8),(cx+3,cz-8),(cx-3,cz+8),(cx+3,cz+8)]:
        put(ox,1,oz,"oak_fence"); put(ox,2,oz,"oak_fence"); put(ox,3,oz,"lantern")
portal_plaza()
for lx in range(2462,2576,18):
    lamp_post(lx,2300); lamp_post(lx+9,2308)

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

def cave_prep2(bbox,paths,chambers,seed,hbase,hvar,ent_paths,sinkholes=None):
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
    if sinkholes:
        for (sx_,sz_,sr_) in sinkholes:
            dm=np.sqrt((gx-sx_)**2+(gz-sz_)**2)
            ms=dm<sr_
            if not ms.any(): continue
            dist=np.where(ms,np.minimum(dist,dm),dist)
            rad=np.where(ms,np.maximum(rad,sr_),rad)
            ceil_top=np.where(ms,np.int16(62),ceil_top)
    if ent_paths:
        ed,ef,er=seg_field_multi(xa,xb,za,zb,ent_paths)
        ent=ed<er
    else:
        ent=np.zeros(dist.shape,dtype=bool)
    return {"bbox":bbox,"dist":dist,"rad":rad,"floor":floor_top,"ceil":ceil_top,"ent":ent}

surfE=h_at(2342,2398)
f1=surfE-16; f2=surfE-20
ENT_C=[(2344,2396,surfE-1,6.0),(2330,2408,surfE-6,5.2),(2314,2422,surfE-12,5.6),(2302,2436,f1,6.5)]
MAIN_C=[(2302,2436,f1,7),(2280,2452,f1-2,9),(2255,2472,f2,11),(2228,2498,f2,12),(2208,2522,f2,12)]
BR_B=[(2314,2422,surfE-12,4.5),(2295,2425,f1-1,5),(2268,2422,f1-2,6),(2245,2418,f1-3,7)]
BR_C=[(2208,2545,f2,7),(2204,2568,f2-4,7)]
BR_D=[(2255,2472,f2,5),(2272,2462,f1-4,5)]
CH_C=[(2282,2452,f1,26,19,20),(2208,2522,f2,28,24,22),(2232,2416,f1-3,15,13,13),(2203,2582,f2-5,14,12,12),(2280,2458,f1-4,10,9,9)]
cave=cave_prep2((2160,2380,2360,2620),[ENT_C,MAIN_C,BR_B,BR_C,BR_D],CH_C,41,11,8,[ENT_C],sinkholes=[(2232,2416,5)])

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
            tt=i/n; out.append((round(x1+(x2-x1)*tt), round(z1+(z2-z1)*tt)))
    out.append((pts[-1][0],pts[-1][1])); return out

crng=random.Random(4242)
def decor_cave():
    xa,xb,za,zb=cave["bbox"]
    for zz in range(za+1,zb,2):
        for xx in range(xa+1,xb,2):
            got=cav_at(cave,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if dist>=rad*0.95 or ce-fl<4: continue
            if ce>60: continue
            r=crng.random()
            if r<0.05:
                ln=crng.randint(1,4)
                for s in range(ln): put(xx,ce-1-s,zz,"pointed_dripstone",{"vertical_direction":"down","thickness":"frustum" if s==0 else "tip","waterlogged":"false"})
            elif r<0.08:
                ln=crng.randint(1,3)
                for s in range(ln): put(xx,fl+1+s,zz,"pointed_dripstone",{"vertical_direction":"up","thickness":"frustum" if s==0 else "tip","waterlogged":"false"})
            elif r<0.12: put(xx,ce-1,zz,"hanging_roots")
            elif r<0.16:
                ln=crng.randint(1,3)
                for s in range(ln): put(xx,ce-1-s,zz,"weeping_vines",{"age":str(s)})
            elif r<0.19: put(xx,ce-1,zz,"spore_blossom")
            elif r<0.22: put(xx,ce-1,zz,"shroomlight")
            elif r<0.27: put(xx,ce-1,zz,"glow_lichen",{"up":"true","down":"false","north":"false","south":"false","east":"false","west":"false"})
    # мшистые пятна на полу
    for zz in range(za+1,zb,3):
        for xx in range(xa+1,xb,3):
            got=cav_at(cave,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if dist>=rad*0.75 or crng.random()>0.10: continue
            mat=crng.choice(["moss_block","moss_block","calcite","dirt"])
            for (ox,oz) in [(0,0),(1,0),(0,1),(-1,0)]:
                g2=cav_at(cave,xx+ox,zz+oz)
                if g2 and g2[2]<g2[3]: put(xx+ox,g2[0],zz+oz,mat)
    # кусты азалии вдоль ходов
    for pts in (MAIN_C,BR_B,BR_C):
        smp=path_interp(pts,6)
        for i,(xx,zz) in enumerate(smp):
            if i%6!=0 or crng.random()<0.35: continue
            got=cav_at(cave,xx,zz)
            if not got: continue
            fl,ce,dist,rad=got
            if ce-fl<5: continue
            bx,bz=xx+crng.randint(-2,2),zz+crng.randint(-2,2)
            g2=cav_at(cave,bx,bz)
            if g2: blob(bx,g2[0]+2,bz,crng.randint(1,2),1,crng.randint(1,2),"azalea_leaves","flowering_azalea_leaves",crng,holep=0.25,mixp=0.5)
    # подземные деревца
    for (tx,tz) in [(2245,2412),(2270,2440),(2223,2532)]:
        g2=cav_at(cave,tx,tz)
        if g2: tree_azalea2(tx,tz,g2[0],crng)
    # руины: обломки колонн вдоль главного хода
    mats=["stone_bricks","mossy_stone_bricks","cracked_stone_bricks"]
    smp=path_interp(MAIN_C,4)
    for i,(xx,zz) in enumerate(smp):
        if i%12!=0: continue
        got=cav_at(cave,xx,zz)
        if not got: continue
        fl,ce,dist,rad=got
        if abs(xx-2208)<30 and abs(zz-2522)<24: continue
        px,pz=xx+crng.randint(-3,3),zz+crng.randint(-3,3)
        ph=crng.randint(2,6)
        for yy in range(1,ph+1): put(px,fl+yy,pz,crng.choice(mats))
        if ph>=3: put(px,fl+ph+1,pz,"chiseled_stone_bricks")
        for s in range(3):
            if crng.random()<0.7: put(px+crng.randint(1,3),fl+1,pz+crng.randint(-1,1),crng.choice(mats))
    # арка на входе в зал1
    got=cav_at(cave,2306,2432)
    if got:
        fl=got[0]
        for (px,pz) in [(2303,2429),(2309,2435)]:
            for yy in range(1,7): put(px,fl+yy,pz,"stone_bricks")
            put(px,fl+7,pz,"chiseled_stone_bricks")
        line3d((2303,fl+7,2429),(2309,fl+7,2435),"cracked_stone_bricks")
    temple_hall()
    sealed_gate()
    entrance_facade()
def temple_hall():
    cx,cz=2208,2522
    fy=cav_at(cave,cx,cz)[0]
    box(cx-9,fy+1,cz-6,cx+9,fy+1,cz+6,"smooth_stone")
    box(cx-7,fy+2,cz-5,cx+7,fy+2,cz+5,"calcite")
    box(cx-7,fy+3,cz-5,cx+7,fy+3,cz+5,"smooth_stone")
    heights=[9,5,2,10,6,3,8]
    for side in (-5,5):
        for idx,vx in enumerate(range(cx-9,cx+10,3)):
            h=heights[idx]
            for yy in range(4,4+h): put(vx,fy+yy,cz+side,"calcite")
            if h>=7:
                put(vx,fy+4+h,cz+side,"chiseled_stone_bricks")
                if crng.random()<0.6: put(vx,fy+5+h,cz+side,"lantern")
            elif h>=4:
                put(vx,fy+4+h,cz+side,"cracked_stone_bricks")
            # упавшая секция рядом
            if h<=4 and crng.random()<0.7:
                line3d((vx,fy+4,cz+side+ (1 if side<0 else -1)),(vx+2,fy+4,cz+side+(1 if side<0 else -1)),"calcite")
    # уцелевший архитрав над западной половиной
    for xx in range(cx-10,cx+1): put(xx,fy+13,cz-5,"stone_bricks")
    for xx in range(cx-10,cx+1): put(xx,fy+13,cz+5,"stone_bricks")
    # алтарь у дальней (западной) стены
    box(cx-9,fy+4,cz-2,cx-7,fy+4,cz+2,"gold_block")
    box(cx-8,fy+5,cz-1,cx-8,fy+5,cz+1,"gold_block")
    put(cx-8,fy+6,cz,"glowstone")
    put(cx-6,fy+4,cz,"lantern")
    # обломки вокруг
    for _ in range(26):
        px,pz=cx+crng.randint(-13,13),cz+crng.randint(-9,9)
        g2=cav_at(cave,px,pz)
        if g2 and g2[2]<g2[3]: put(px,g2[0]+1,pz,crng.choice(["cracked_stone_bricks","mossy_cobblestone","cobblestone","calcite"]))
    for (px,pz) in [(cx-12,cz-7),(cx+12,cz+7),(cx+11,cz-8)]:
        put(px,fy+1,pz,"shroomlight")

def sealed_gate():
    cx,cz=2203,2582
    fy=cav_at(cave,cx,cz)[0]
    box(cx-1,fy+1,cz+10,cx+1,fy+5,cz+11,"blackstone")
    for (px,pz) in [(cx-3,cz+10),(cx+3,cz+10)]:
        for yy in range(1,7): put(px,fy+yy,pz,"chiseled_polished_blackstone")
        put(px,fy+7,pz,"polished_blackstone_bricks")
    for xx in range(cx-3,cx+4): put(xx,fy+7,cz+10,"polished_blackstone_bricks")
    for xx in range(cx-2,cx+3):
        put(xx,fy+1,cz+9,"cobblestone"); put(xx,fy+2,cz+9,"mossy_cobblestone")
    put(cx-4,fy+1,cz+8,"lantern")

def entrance_facade():
    # фасад "дверь в скале": портал по диагонали (перпендикуляр ходу (-1,+1) -> (1,1))
    ccx,ccz=2338,2402
    tops={}
    for k in (-7,-5,5,7):
        tops[k]=h_at(ccx+k,ccz+k)
    topy=max(tops.values())+8
    def pillar(k,top):
        px,pz=ccx+k,ccz+k
        hs=tops[k]
        put(px,hs,pz,"chiseled_stone_bricks")
        for yy in range(hs+1,top): put(px,yy,pz,"stone_bricks")
        put(px,top,pz,"lantern")
    pillar(-7,topy); pillar(7,topy); pillar(-5,topy-2); pillar(5,topy-2)
    for k in range(-8,9):
        put(ccx+k,topy,ccz+k,"chiseled_stone_bricks")
        if abs(k)<=6: put(ccx+k,topy+1,ccz+k,"cracked_stone_bricks")
    # боковые стены-крылья в скалу
    for s in range(1,6):
        for sgn in (-1,1):
            px,pz=ccx+sgn*7-s,ccz+sgn*7+s
            hs=h_at(px,pz)
            hh2=max(2,8-s)
            for yy in range(1,hh2): put(px,hs+yy,pz,"stone_bricks")
    # ступени снаружи и жаровни
    for (ox,oz) in [(2346,2394),(2350,2390)]:
        for k in range(-5,6):
            px,pz=ox+k,oz+k
            put(px,h_at(px,pz)+1,pz,"stone_bricks")
    for (px,pz) in [(2348,2412),(2328,2392)]:
        hs=h_at(px,pz)
        box(px-1,hs+1,pz-1,px+1,hs+1,pz+1,"cobblestone",shell=True)
        put(px,hs+1,pz,"campfire")
    for s in range(6):
        if crng.random()<0.7:
            px,pz=2344+crng.randint(-2,2),2396+crng.randint(-2,2)
            put(px,h_at(px,pz)+1,pz,crng.choice(["cobblestone","mossy_stone_bricks","stone_bricks"]))

decor_cave()

def entrance_lighting(entpath,cav):
    smp=path_interp(entpath,3)
    for i,(xx,zz) in enumerate(smp):
        if i%4!=0: continue
        got=cav_at(cav,xx,zz)
        if not got: continue
        fl,ce,dist,rad=got
        if ce-fl<4 or ce>60: continue
        px,pz=xx+crng.choice([-2,2]),zz+crng.choice([-1,0,1])
        g2=cav_at(cav,px,pz)
        if g2 and g2[3]>2: put(px,g2[0]+2,pz,"lantern")
        if i<len(smp)*2//3 and i%12==6:
            for sdx,sdz in [(2,0),(-2,0)]:
                for yy in range(1,4): put(xx+sdx,fl+yy,zz+sdz,"oak_log",LOGP("y"))
            for sxx in range(xx-2,xx+3): put(sxx,fl+4,zz,"oak_log",LOGP("x"))
entrance_lighting(ENT_C,cave)

# ---------- chunk build ----------
def biome_name(bid_,secY,cx,cz):
    if secY<0:
        xa,xb,za,zb=cave["bbox"]
        if xa<=cx*16<=xb and za<=cz*16<=zb: return "lush_caves"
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
    for cav,kind in ((cave,"lush"),):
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
    spots=[("arrive",2596,2304),("campfire",2502,2304),("tent",2470,2324),("canopy",2524,2292),
           ("cave-out",2346,2394),("cave-tunnel",2322,2415),("hall1",2282,2452),
           ("hall2-temple",2208,2522),("sinkhole-ch",2232,2416),("sealed-gate",2203,2582)]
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
