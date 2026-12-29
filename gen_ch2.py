import numpy as np, struct, zlib, random, os, zipfile, hashlib, re, sys
from collections import defaultdict

TEST = os.environ.get("TEST")=="1"
W = 2016
X0 = Z0 = 1304
CX, CZ = 2304, 2304
CH0 = 81          # chunk x/z start (81*16=1296)
NCH = 126         # chunks per axis (81..206)

# ---------- block registry ----------
BLOCKS=[]; BMAP={}
def bid(name, props=None):
    if not name.startswith("minecraft:"): name="minecraft:"+name
    key=(name, tuple(sorted(props.items())) if props else ())
    if key not in BMAP:
        assert "stairs" not in name and "_slab" not in name, name
        BMAP[key]=len(BLOCKS); BLOCKS.append((name, props or {}))
    return BMAP[key]
AIR=bid("air"); WATER=bid("water")
LEAFPROP={"persistent":"true","distance":"1"}
def L(name): return bid(name, LEAFPROP)

# ---------- noise ----------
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

# ---------- height & biomes ----------
XS=np.arange(X0,X0+W)[None,:].astype(np.float32); ZS=np.arange(Z0,Z0+W)[:,None].astype(np.float32)
warp_x=fbm([(200,1.0)],11)*170-85; warp_z=fbm([(200,1.0)],12)*170-85
WX=XS+warp_x; WZ=ZS+warp_z
BIOME=np.zeros((W,W),dtype=np.uint8)  # 0 meadow 1 forest 2 snow 3 desert 4 mesa 5 swamp 6 lush
m_forest=(((WZ>=2070)&(WZ<2360)&(WX>=1900)&(WX<=2620))|((WX<2160)&(WZ>=2070)&(WZ<=2400)))
m_lush=(WX<2160)&(WZ>2400)
m_mesa=(WX>2560)&(WZ>2500)
m_swamp=(WX<1920)&(WZ<2070)
m_desert=(WX>2600)&(WZ<2070)
m_snow=(WZ<1790)
BIOME[m_forest]=1; BIOME[m_lush]=6; BIOME[m_mesa]=4; BIOME[m_swamp]=5; BIOME[m_desert]=3; BIOME[m_snow]=2
del warp_x, warp_z, WX, WZ

n1=fbm([(256,.4),(128,.3),(64,.2),(32,.1)],21)
H=(n1*3).astype(np.float32)
H[m_forest]=fbm([(128,.5),(48,.3),(24,.2)],22)[m_forest]*9
H[m_lush]=fbm([(96,.5),(40,.3),(20,.2)],23)[m_lush]*7
tm=fbm([(160,.6),(64,.4)],24)
H[m_mesa]=(4+np.floor(tm[m_mesa]*5)*4 + (fbm([(48,1.)],25)[m_mesa]>0.72)*2)
H[m_swamp]=fbm([(96,.6),(40,.4)],26)[m_swamp]*3-1
H[m_desert]=fbm([(64,.7),(28,.3)],27)[m_desert]*4
H[m_snow]=fbm([(128,.5),(48,.3),(24,.2)],28)[m_snow]*6
del n1, tm
dx=(XS-CX)/1008.0; dz=(ZS-CZ)/1008.0
r=np.sqrt(dx*dx+dz*dz)
fall=np.clip((1.0-r)/0.18,0,1); fall=fall*fall*(3-2*fall)
H=H*fall+(-9)*(1-fall)
del dx,dz,r,fall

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

flatten_rect(2565,2265,2715,2335,0,12)     # портал+деревня
flatten_rect(2460,2290,2565,2320,0,14)     # подход к порталу с запада
flatten_circle(1650,1650,15,1)             # башня в болоте
flatten_circle(2920,1680,20,0)             # пустынный храм
flatten_circle(2100,1550,26,-1)            # замёрзшее озеро
tm_h=int(H[2860-Z0,2860-X0]); flatten_circle(2860,2860,13,tm_h)  # башня месы
H=np.rint(H).astype(np.int16)
def h_at(x,z): return int(H[z-Z0,x-X0])

# ---------- top/sub blocks ----------
TOP=np.empty((W,W),dtype=np.uint16); SUB1=np.empty_like(TOP); SUB2=np.empty_like(TOP); SUB3=np.empty_like(TOP)
nz=fbm([(48,1.)],31)
def fill(ids_top,ids_sub,mask):
    TOP[mask]=ids_top[0]; SUB1[mask]=ids_sub[0]; SUB2[mask]=ids_sub[1]; SUB3[mask]=ids_sub[2]
fill((bid("grass_block"),),(bid("dirt"),bid("dirt"),bid("dirt")), BIOME==0)
fill((bid("grass_block"),),(bid("dirt"),bid("dirt"),bid("podzol")), BIOME==1)
p=bid("podzol"); TOP[(BIOME==1)&(nz>0.82)]=p
fill((bid("snow_block"),),(bid("dirt"),bid("dirt"),bid("dirt")), BIOME==2)
fill((bid("sand"),),(bid("sand"),bid("sand"),bid("sandstone")), BIOME==3)
fill((bid("red_sand"),),(bid("red_terracotta"),bid("orange_terracotta"),bid("terracotta")), BIOME==4)
fill((bid("mud_block") if False else bid("mud"),),(bid("mud"),bid("mud"),bid("dirt")), BIOME==5)
fill((bid("grass_block"),),(bid("dirt"),bid("dirt"),bid("dirt")), BIOME==6)
moss=bid("moss_block"); TOP[(BIOME==6)&(nz<0.30)]=moss
TOP[(BIOME==5)&(nz>0.75)]=bid("grass_block")
uw = H<0
TOP[uw & (BIOME!=3) & (BIOME!=4)] = bid("gravel") if False else TOP[uw & (BIOME!=3) & (BIOME!=4)]
grv=bid("gravel"); sand=bid("sand")
sel=uw&(nz>0.45); TOP[sel]=grv
del nz
LAKE=np.zeros((W,W),dtype=bool)
lx0,lx1,lz0,lz1=2100-26-X0,2100+26-X0,1550-26-Z0,1550+26-Z0
subx=np.arange(2100-26,2100+27)[None,:]; subz=np.arange(1550-26,1550+27)[:,None]
LAKE[lz0:lz1+1,lx0:lx1+1]=((subx-2100)**2+(subz-1550)**2)<=26**2
TOP[LAKE]=bid("packed_ice")

# paths (top = gravel)
PATH=np.zeros((W,W),dtype=bool)
def raster_path(pts,wid=2):
    xs=[p[0] for p in pts]; zs=[p[1] for p in pts]
    xa,xb=max(min(xs)-8,X0),min(max(xs)+8,X0+W-1); za,zb=max(min(zs)-8,Z0),min(max(zs)+8,Z0+W-1)
    gx=np.arange(xa,xb+1)[None,:].astype(np.float32); gz=np.arange(za,zb+1)[:,None].astype(np.float32)
    best=np.full(gz.shape,1e9,np.float32)
    for (x1,z1),(x2,z2) in zip(pts,pts[1:]):
        vx,vz=x2-x1,z2-z1; L2=vx*vx+vz*vz
        t=np.clip(((gx-x1)*vx+(gz-z1)*vz)/L2,0,1)
        d2=(gx-(x1+vx*t))**2+(gz-(z1+vz*t))**2
        best=np.minimum(best,d2)
    PATH[za-Z0:zb-Z0+1, xa-X0:xb-X0+1] |= best<=wid*wid
raster_path([(2586,2304),(2660,2304),(2660,2362)])
raster_path([(2565,2304),(2400,2304),(2150,2400),(1980,2580),(1850,2680)])
raster_path([(2620,2280),(2500,2100),(2350,1920)])
TOP[PATH]=grv
# поля у деревни
fx0,fx1,fz0,fz1=2620,2684,2338,2374
colx=np.arange(fx0,fx1+1)[None,:]
sub=TOP[fz0-Z0:fz1-Z0+1, fx0-X0:fx1-X0+1]
sub[:,:]=bid("farmland",{"moisture":"7"})
sub[:, (colx[0]%8)==0]=WATER
TOP[fz0-Z0:fz1-Z0+1, fx0-X0:fx1-X0+1]=sub

# ---------- stamps (trees/structures/caves decor) ----------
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

LEAF=lambda n: (n, LEAFPROP)
def tree_oak(x,z,hs,rng,big=False):
    by=hs+1; th=rng.randint(7,10)+(3 if big else 0)
    lw="oak_log"; lf="oak_leaves"
    for dx,dz in [(1,0),(-1,0),(0,1),(0,-1)]:
        put(x+dx,by,z+dz,lw,{"axis":"x" if dz==0 else "z"})
        put(x+dx,by+1,z+dz,lw,{"axis":"y"})
    for dy in range(th):
        put(x,by+dy,z,lw,{"axis":"y"})
        if big:
            put(x+1,by+dy,z,lw,{"axis":"y"})
            if dy<3: put(x,by+dy,z+1,lw,{"axis":"y"}); put(x+1,by+dy,z+1,lw,{"axis":"y"})
    top=(x,by+th-1,z); ct=(x+(1 if big else 0),by+th+1,z)
    for dx,dz in [(1,1),(1,-1),(-1,1),(-1,-1)]:
        line3d(top,(top[0]+dx*2,top[1]+2,top[2]+dz*2),lw,{"axis":"x" if dx!=0 else "z"})
    rx=rng.randint(3,4)+(1 if big else 0); rz=rx; ry=2
    for ddx in range(-rx,rx+1):
        for ddy in range(-1,ry+1):
            for ddz in range(-rz,rz+1):
                v=(ddx/rx)**2+(ddy/ry)**2+(ddz/rz)**2 if ry else 9
                if v<=1 or (v<=1.25 and rng.random()<0.45):
                    put(ct[0]+ddx,ct[1]+ddy,ct[2]+ddz,lf,LEAFPROP)
    put(ct[0],ct[1]+ry+1,ct[2],lf,LEAFPROP)

def tree_birch(x,z,hs,rng):
    by=hs+1; th=rng.randint(8,12)
    for dx,dz in [(1,0),(-1,0),(0,1),(0,-1)]:
        if rng.random()<0.7: put(x+dx,by,z+dz,"birch_log",{"axis":"x" if dz==0 else "z"})
    for dy in range(th): put(x,by+dy,z,"birch_log",{"axis":"y"})
    ct=(x,by+th+1,z); rx=rng.randint(2,3); ry=3
    for ddx in range(-rx,rx+1):
        for ddy in range(-2,ry+1):
            for ddz in range(-rx,rx+1):
                v=(ddx/rx)**2+(ddy/2.2)**2+(ddz/rx)**2
                if v<=1 or (v<=1.3 and rng.random()<0.4):
                    put(ct[0]+ddx,ct[1]+ddy,ct[2]+ddz,"birch_leaves",LEAFPROP)

def tree_pine(x,z,hs,rng,snowy=False):
    by=hs+1; th=rng.randint(9,14)
    for dy in range(th): put(x,by+dy,z,"spruce_log",{"axis":"y"})
    lf="spruce_leaves"
    lvl=3
    while lvl<th+2:
        r=max(1,4-(lvl-3)//2)
        yy=by+lvl
        for ddx in range(-r,r+1):
            for ddz in range(-r,r+1):
                if abs(ddx)==r and abs(ddz)==r and rng.random()<0.6: continue
                put(x+ddx,yy,z+ddz,lf,LEAFPROP)
                if snowy and abs(ddx)<r and abs(ddz)<r and rng.random()<0.35:
                    put(x+ddx,yy+1,z+ddz,"snow_block")
        lvl+=rng.choice([1,1,2])
    put(x,by+th+2,z,lf,LEAFPROP)

def tree_dark(x,z,hs,rng,willow=False):
    by=hs+1; th=rng.randint(6,8)
    for dx,dz in [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]:
        put(x+dx,by,z+dz,"dark_oak_log",{"axis":"x" if dz==0 else "z"})
        if rng.random()<0.6: put(x+dx*2,by,z+dz*2,"dark_oak_log",{"axis":"x" if dz==0 else "z"})
    cx,cz=x,z
    for dy in range(th):
        if dy>=3 and rng.random()<0.4: cx+=rng.choice([-1,0,1]); cz+=rng.choice([-1,0,1])
        put(cx,by+dy,cz,"dark_oak_log",{"axis":"y"})
        if dy<3: put(cx+1,by+dy,cz,"dark_oak_log",{"axis":"y"})
    ty=by+th
    if willow:
        for ddx in range(-3,4):
            for ddz in range(-3,4):
                if (ddx/3)**2+(ddz/3)**2<=1:
                    put(cx+ddx,ty,cz+ddz,"dark_oak_leaves",LEAFPROP)
                    put(cx+ddx,ty+1,cz+ddz,"dark_oak_leaves",LEAFPROP)
        for _ in range(10):
            ex=cx+rng.randint(-3,3); ez=cz+rng.randint(-3,3)
            for s in range(rng.randint(3,6)): put(ex,ty-1-s,ez,"dark_oak_leaves",LEAFPROP)
    else:
        for ddx in range(-4,5):
            for ddz in range(-4,5):
                v=(ddx/4)**2+(ddz/4)**2
                if v<=1 or (v<=1.2 and rng.random()<0.5):
                    put(cx+ddx,ty,cz+ddz,"dark_oak_leaves",LEAFPROP)
                    if rng.random()<0.7: put(cx+ddx,ty+1,cz+ddz,"dark_oak_leaves",LEAFPROP)
                if v>0.7 and v<=1.05 and rng.random()<0.25:
                    put(cx+ddx,ty-1,cz+ddz,"dark_oak_leaves",LEAFPROP)

def tree_acacia(x,z,hs,rng):
    by=hs+1; dx=rng.choice([-1,1]); dz=rng.choice([-1,1])
    put(x,by,z,"acacia_log",{"axis":"y"})
    for dy in range(1,6):
        put(x+dx*(dy//3),by+dy,z+dz*(dy//4),"acacia_log",{"axis":"y"})
    top=(x+dx*2,by+6,z+dz*1)
    ends=[top]
    for ex,ez in [(2,0),(-2,1),(0,-2),(1,2)]:
        e=(top[0]+ex,top[1]+1,top[2]+ez); ends.append(e)
        line3d(top,e,"acacia_log",{"axis":"x"})
    for (ex,ey,ez) in ends:
        for ddx in range(-2,3):
            for ddz in range(-2,3):
                if abs(ddx)==2 and abs(ddz)==2 and rng.random()<0.5: continue
                put(ex+ddx,ey,ez+ddz,"acacia_leaves",LEAFPROP)

def tree_dead(x,z,hs,rng):
    by=hs+1; th=rng.randint(4,7); cx,cz=x,z
    put(x,by,z,"dark_oak_log",{"axis":"x"}); put(x,by,z+1,"dark_oak_log",{"axis":"z"})
    for dy in range(th):
        if dy>=2 and rng.random()<0.3: cx+=rng.choice([-1,0,1])
        put(cx,by+dy,cz,"dark_oak_log",{"axis":"y"})
    for _ in range(rng.randint(3,5)):
        sx,sy,sz=cx+rng.choice([-1,0,1]),by+rng.randint(2,th),cz+rng.choice([-1,0,1])
        dx,dz=rng.choice([(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,1)])
        for s in range(1,rng.randint(2,5)):
            put(sx+dx*s,sy+s//2,sz+dz*s,"dark_oak_log",{"axis":"x" if dz==0 else "z"})

def tree_palm(x,z,hs,rng):
    by=hs+1; th=rng.randint(6,8); dx=rng.choice([-1,1]); dz=rng.choice([-1,0,1])
    for dy in range(th):
        ox=round((dy/max(th-1,1))**2*3)*dx; oz=round((dy/max(th-1,1))**2*1)*dz
        put(x+ox,by+dy,z+oz,"jungle_log",{"axis":"y"})
    tx,tz=x+3*dx,z+1*dz; ty=by+th
    for ang in range(7):
        a=ang/7*2*3.14159; wx=round(np.cos(a)); wz=round(np.sin(a))
        for s in range(1,5):
            put(tx+wx*s,ty+1-(s//2),tz+wz*s,"jungle_leaves",LEAFPROP)

def tree_cactus(x,z,hs,rng):
    by=hs+1; th=rng.randint(3,6)
    for dy in range(th): put(x,by+dy,z,"cactus")
    if th>3 and rng.random()<0.7:
        sx=x+rng.choice([-1,1])
        put(sx,by+2,z,"cactus"); put(sx,by+3,z,"cactus")

def tree_azalea(x,z,hs,rng):
    by=hs+1; th=rng.randint(3,4)
    for dy in range(th): put(x,by+dy,z,"oak_log",{"axis":"y"})
    ct=(x,by+th+1,z); r=2
    for ddx in range(-r,r+1):
        for ddy in range(-1,2):
            for ddz in range(-r,r+1):
                if (ddx/r)**2+(ddy/1.5)**2+(ddz/r)**2<=1.15:
                    put(ct[0]+ddx,ct[1]+ddy,ct[2]+ddz, rng.choice(["azalea_leaves","flowering_azalea_leaves"]) ,LEAFPROP)

SPECIES={0:[(tree_oak,3),(tree_birch,2)],1:[(tree_oak,3),(tree_pine,2),(tree_birch,1)],
2:[(tree_pine,3)],3:[(tree_palm,2),(tree_dead,2),(tree_cactus,2)],4:[(tree_acacia,3),(tree_dead,1)],
5:[(tree_dark,2),(tree_dark,1)],6:[(tree_oak,2),(tree_azalea,2)]}
def plant(x,z,rng):
    b=int(BIOME[z-Z0,x-X0]); hs=h_at(x,z)
    lst=SPECIES[b]; tot=sum(w for _,w in lst); r=rng.random()*tot; fn=lst[0][0]
    for f,w in lst:
        r-=w
        if r<=0: fn=f; break
    if fn is tree_dark and rng.random()<0.45:
        tree_dark(x,z,hs,rng,willow=True)
    elif fn is tree_oak and b==6 and rng.random()<0.4:
        tree_oak(x,z,hs,rng,big=True)
    elif fn is tree_pine:
        tree_pine(x,z,hs,rng,snowy=(b==2))
    else:
        fn(x,z,hs,rng)

rng=random.Random(777)
DENS={0:.05,1:.22,2:.12,3:.05,4:.035,5:.11,6:.18}
EXCL_CIRCLES=[(1850,2680,10),(2670,2670,10),(1650,1650,13),(2920,1680,17),(2860,2860,11),(2100,1550,26)]
ntree=0
for gz in range(Z0+4, Z0+W-4, 8):
    for gx in range(X0+4, X0+W-4, 8):
        x=gx+rng.randint(-3,3); z=gz+rng.randint(-3,3)
        if not (X0<=x<X0+W and Z0<=z<Z0+W): continue
        if 2555<=x<=2725 and 2255<=z<=2345: continue
        if fx0-4<=x<=fx1+4 and fz0-4<=z<=fz1+4: continue
        b=int(BIOME[z-Z0,x-X0])
        if rng.random()>DENS[b]: continue
        hh=int(H[z-Z0,x-X0])
        if hh<0: continue
        if abs(int(H[z-Z0,x-X0+1])-hh)>2 or abs(int(H[z-Z0+1,x-X0])-hh)>2: continue
        if PATH[z-Z0,x-X0]: continue
        if any((x-cx)**2+(z-cz)**2<rr*rr for cx,cz,rr in EXCL_CIRCLES): continue
        plant(x,z,rng); ntree+=1
print("деревьев:", ntree, flush=True)

# ---------- structures ----------
def house(cx,cz,w,d,door,wall,roof,trim,rng):
    x0=cx-w//2; z0=cz-d//2; x1=x0+w-1; z1=z0+d-1
    box(x0,0,z0,x1,0,z1,"cobblestone")
    box(x0+1,1,z0+1,x1-1,1,z1-1,"spruce_planks")
    for yy in range(1,4):
        mat=trim if yy==3 else wall
        for xx in range(x0,x1+1):
            put(xx,yy,z0,mat); put(xx,yy,z1,mat)
        for zz in range(z0+1,z1):
            put(x0,yy,zz,mat); put(x1,yy,zz,mat)
    for (wx,wz) in [(x0,z0),(x0,z1),(x1,z0),(x1,z1)]:
        for yy in range(1,4): put(wx,yy,wz,trim)
    for (wx,wz) in [(x0+2,z0),(x1-2,z0),(x0+2,z1),(x1-2,z1),(x0,z0+2),(x0,z1-2),(x1,z0+2),(x1,z1-2)]:
        if x0<wx<x1 or z0<wz<z1: put(wx,2,wz,"glass")
    if door=="S": dx,dz=cx,z1
    elif door=="N": dx,dz=cx,z0
    elif door=="E": dx,dz=x1,cz
    else: dx,dz=x0,cz
    put(dx,1,dz,"air"); put(dx,2,dz,"air"); put(dx,3,dz,"air")
    put(dx,1,dz,"red_carpet")
    layers=[(x0-1,4,z0-1,x1+1,4,z1+1),(x0,5,z0,x1,5,z1),(x0+1,6,z0+1,x1-1,6,z1-1),(x0+2,7,z0+2,x1-2,7,z1-2)]
    for (a,b,c,e2,f,g) in layers: box(a,b,c,e2,f,g,roof)
    box(cx,8,z0+2,cx,8,z1-2,roof)
    box(x0-1,4,z0-1,x0-1,8,z0-1,"bricks"); put(x0-1,9,z0-1,"lantern")
    put(cx-1,2,z0+1,"crafting_table"); put(cx+1,2,z0+1,"furnace"); put(cx+2,2,z0+1,"bookshelf")
    put(x1-1,2,z1-1,"chest"); put(x0+1,2,z1-1,"smoker")
    put(cx+1,2,z1-2,"red_wool"); put(cx+2,2,z1-2,"red_wool"); put(cx+1,2,z1-3,"white_wool")
    put(cx,3,cz,"lantern"); put(x0+1,3,z0+1,"lantern")
    put(cx-1,3,z0+1,"flower_pot"); put(cx-1,4-1,z0+1,"poppy")
    put(cx,2,cz,rng.choice(["blue_carpet","green_carpet","yellow_carpet"]))

house(2638,2284,9,7,"S","oak_planks","dark_oak_planks","oak_log",rng)
house(2662,2278,7,6,"S","spruce_planks","oak_planks","spruce_log",rng)
house(2688,2296,9,7,"W","birch_planks","spruce_planks","birch_log",rng)
house(2642,2322,7,6,"N","oak_planks","spruce_planks","oak_log",rng)
house(2692,2318,8,7,"W","spruce_planks","dark_oak_planks","spruce_log",rng)
# колодец в центре деревни
wx,wz=2660,2304
for dx,dz in [(1,0),(-1,0),(0,1),(0,-1),(1,1),(1,-1),(-1,1),(-1,-1)]:
    put(wx+dx,1,wz+dz,"cobblestone"); put(wx+dx,2,wz+dz,"cobblestone")
put(wx,1,wz,"water")
for dx,dz in [(1,1),(1,-1),(-1,1),(-1,-1)]: put(wx+dx,3,wz+dz,"oak_log",{"axis":"y"})
box(wx-1,4,wz-1,wx+1,4,wz+1,"spruce_planks"); put(wx,5,wz,"lantern")
# фонари вдоль дороги
for (lx,lz) in [(2600,2300),(2600,2308),(2630,2301),(2630,2307),(2680,2301),(2680,2307),(2658,2288),(2658,2320)]:
    put(lx,1,lz,"oak_log",{"axis":"y"}); put(lx,2,lz,"oak_log",{"axis":"y"}); put(lx,3,lz,"lantern")
# поля: пшеница
for xx in range(fx0,fx1+1):
    if xx%8==0: continue
    for zz in range(fz0,fz1+1):
        if rng.random()<0.92: put(xx,1,zz,"wheat",{"age":"7"})
put(2658,1,2356,"hay_bale"); put(2658,2,2356,"hay_bale"); put(2666,1,2344,"carved_pumpkin")

def tower(cx,cz):
    x0,z0=cx-3,cz-3; x1,z1=cx+3,cz+3; topY=17
    box(x0,0,z0,x1,0,z1,"mossy_stone_bricks")
    for yy in range(1,topY+1):
        m="mossy_stone_bricks" if yy<=2 else ("stone_bricks" if yy>5 or rng.random()<0.8 else "cracked_stone_bricks")
        for xx in range(x0,x1+1): put(xx,yy,z0,m); put(xx,yy,z1,m)
        for zz in range(z0+1,z1): put(x0,yy,zz,m); put(x1,yy,zz,m)
    for wy in (7,11,15):
        put(cx,wy,z1,"glass"); put(cx,wy,z0,"glass"); put(x0,wy,cz,"glass"); put(x1,wy,cz,"glass")
    put(cx,2,z1,"air"); put(cx,1,z1,"air"); put(cx,3,z1,"iron_door",{"facing":"south","open":"false","half":"lower"})
    put(cx,2,z1,"iron_door",{"facing":"south","open":"false","half":"upper"}) if False else None
    for fy in (6,11,16):
        box(x0+1,fy,z0+1,x1-1,fy,z1-1,"oak_planks")
    put(cx-1,7,z0+1,"bookshelf"); put(cx+1,7,z0+1,"bookshelf"); put(cx,7,z0+1,"enchanting_table")
    put(cx-1,12,z1-1,"crafting_table"); put(cx+1,12,z1-1,"furnace"); put(cx,12,z1-1,"chest")
    put(cx,17,z0+1,"lantern"); put(cx,17,z1-1,"lantern")
    for i,(a,b,c,e2,f,g) in enumerate([(x0-1,topY+1,z0-1,x1+1,topY+1,z1+1),(x0,topY+2,z0,x1,topY+2,z1),(x0+1,topY+3,z0+1,x1-1,topY+3,z1-1),(x0+2,topY+4,z0+2,x1-2,topY+4,z1-2)]):
        box(a,b,c,e2,f,g,"dark_oak_planks")
    box(cx-1,topY+5,cz-1,cx+1,topY+5,cz+1,"dark_oak_planks"); put(cx,topY+6,cz,"lantern")
tower(1650,1650)

def desert_temple(cx,cz):
    x0,z0=cx-8,cz-6; x1,z1=cx+8,cz+6
    box(x0,0,z0,x1,0,z1,"sandstone"); box(x0+1,1,z0+1,x1-1,1,z1-1,"cut_sandstone")
    for (px,pz) in [(x0+1,z0+1),(x1-1,z0+1),(x0+1,z1-1),(x1-1,z1-1),(cx,z0+1),(cx,z1-1)]:
        for yy in range(2,7): put(px,yy,pz,"sandstone")
        put(px,7,pz,"chiseled_sandstone")
    box(x0+1,6,z0+1,x1-1,6,z1-1,"sandstone",shell=True)
    box(x0+2,7,z0+2,x1-2,7,z1-2,"smooth_sandstone",shell=True)
    box(cx-2,8,cz-2,cx+2,8,cz+2,"chiseled_sandstone"); put(cx,9,cz,"gold_block")
    for yy in range(2,6):
        put(cx-1,yy,z1,"air"); put(cx,yy,z1,"air"); put(cx+1,yy,z1,"air")
    box(cx-1,2,cz-1,cx+1,2,cz+1,"gold_block"); put(cx,3,cz,"gold_block")
    box(cx-3,2,cz-2,cx-1,2,cz,"stone_bricks"); put(cx+2,2,cz-1,"lantern"); put(cx-2,2,cz+1,"lantern")
    for (px,pz) in [(x0+3,z1-1),(x1-3,z1-1)]:
        put(px,2,pz,"spruce_log",{"axis":"y"}); put(px,3,pz,"soul_lantern")
desert_temple(2920,1680)

def mesa_tower(cx,cz):
    x0,z0=cx-2,cz-2; x1,z1=cx+2,cz+2; base=h_at(cx,cz)+1
    box(x0,base-1,z0,x1,base-1,z1,"stone_bricks")
    for yy in range(base,base+11):
        m="terracotta" if yy%3 else "orange_terracotta"
        for xx in range(x0,x1+1): put(xx,yy,z0,m); put(xx,yy,z1,m)
        for zz in range(z0+1,z1): put(x0,yy,zz,m); put(x1,yy,zz,m)
    for yy in range(base+11,base+13):
        for xx in range(x0,x1+1):
            for zz in range(z0,z1+1):
                if rng.random()<0.75: put(xx,yy,zz,"orange_terracotta")
    put(cx,base+5,z1,"glass"); put(cx,base+5,z0,"glass")
    box(x0+1,base+5,z0+1,x1-1,base+5,z1-1,"oak_planks")
    put(cx,base+6,z0+1,"lantern"); put(cx,base+1,z1,"air"); put(cx,base+2,z1,"air")
mesa_tower(2860,2860)

def ruins(cx,cz,mats):
    hs=h_at(cx,cz)+1
    for i in range(rng.randint(3,5)):
        px,pz=cx+rng.randint(-6,6),cz+rng.randint(-6,6); ph=rng.randint(1,5)
        m=rng.choice(mats)
        for yy in range(ph): put(px,hs+yy,pz,m)
        if ph>=3 and rng.random()<0.6: put(px,hs+ph,pz,"chiseled_stone_bricks")
        if rng.random()<0.5:
            for s in range(1,4): put(px+s,hs,pz+rng.choice([-1,0,1]),m)
    for xx in range(cx-4,cx+2):
        if rng.random()<0.8: put(xx,hs,cz+4,rng.choice(mats))
        if rng.random()<0.5: put(xx,hs+1,cz+4,rng.choice(mats))
for (rx,rz) in [(2200,2100),(2450,2500),(1950,2250),(2750,2050),(1750,1900),(2550,1750)]:
    ruins(rx,rz,["stone_bricks","mossy_stone_bricks","cracked_stone_bricks","cobblestone"])

# ---------- caves ----------
def seg_dist_field(xa,xb,za,zb,pts):
    gx=np.arange(xa,xb+1)[None,:].astype(np.float32); gz=np.arange(za,zb+1)[:,None].astype(np.float32)
    shp=(zb-za+1,xb-xa+1)
    best=np.full(shp,1e12,np.float32); bf=np.zeros(shp,np.float32); br=np.zeros(shp,np.float32)
    for (x1,z1,f1,r1),(x2,z2,f2,r2) in zip(pts,pts[1:]):
        vx,vz=x2-x1,z2-z1; L2=vx*vx+vz*vz
        t=np.clip(((gx-x1)*vx+(gz-z1)*vz)/L2,0,1)
        d2=(gx-(x1+vx*t))**2+(gz-(z1+vz*t))**2
        upd=d2<best
        best[upd]=d2[upd]; bf[upd]=(f1+(f2-f1)*t)[upd]; br[upd]=(r1+(r2-r1)*t)[upd]
    return np.sqrt(best), bf, br

def cave_prep(bbox,path,temple_pt,seed):
    xa,xb,za,zb=bbox
    dist,fl,rad=seg_dist_field(xa,xb,za,zb,path)
    nzc=fbm_region(xa,za,xb-xa+1,zb-za+1,[(90,.6),(36,.4)],seed)
    hh=11+nzc*9
    if temple_pt:
        gx=np.arange(xa,xb+1)[None,:]; gz=np.arange(za,zb+1)[:,None]
        dt=np.sqrt((gx-temple_pt[0])**2+(gz-temple_pt[1])**2)
        hh=hh+6*np.clip(1-dt/70,0,1)
    mid=fl+hh/2
    ell=np.clip(dist/np.maximum(rad,1),0,1)
    sq=np.sqrt(np.clip(1-ell**2,0,1))
    floor_top=np.floor(mid-(hh/2)*sq).astype(np.int16)
    ceil_top=np.ceil(mid+(hh/2)*sq).astype(np.int16)
    return {"bbox":bbox,"dist":dist,"rad":rad,"floor":floor_top,"ceil":ceil_top,"hh":hh}

LUSH_PATH=[(1850,2680,-15,7),(1900,2750,-20,12),(2020,2790,-24,17),(2140,2730,-22,16),(2220,2610,-20,13),(2300,2520,-16,10)]
LAVA_PATH=[(2670,2670,-16,9),(2750,2780,-24,20),(2880,2850,-26,26),(2980,2750,-22,20),(3050,2900,-24,16)]
lush=cave_prep((1720,2420,2450,2920),LUSH_PATH,(2070,2770),41)
lava=cave_prep((2550,3150,2550,3150),LAVA_PATH,None,42)
lava["hh"]=lava["hh"]*1.7+5
# пересчёт пола/потолка лавы под новую высоту
mid=(lava["floor"]+lava["ceil"])/2
SQ=np.sqrt(np.clip(1-np.clip(lava["dist"]/np.maximum(lava["rad"],1),0,1)**2,0,1))
lava["floor"]=np.floor(mid-(lava["hh"]/2)*SQ).astype(np.int16)
lava["ceil"]=np.ceil(mid+(lava["hh"]/2)*SQ).astype(np.int16)
del SQ, mid

def cave_slice(cav,cx,cz):
    xa,xb,za,zb=cav["bbox"]
    x0,x1=cx*16,cx*16+15; z0,z1=cz*16,cz*16+15
    if x1<xa or x0>xb or z1<za or z0>zb: return None
    sx0,sx1=max(x0,xa)-xa,min(x1,xb)-xa; sz0,sz1=max(z0,za)-za,min(z1,zb)-za
    sl=(slice(sz0,sz1+1),slice(sx0,sx1+1))
    return (sl, cav["dist"][sl], cav["rad"][sl], cav["floor"][sl], cav["ceil"][sl])

# декор пещер штампами
crng=random.Random(4242)
def cave_decor(cav,entrance,temple=None):
    xa,xb,za,zb=cav["bbox"]
    for zz in range(za+1,zb,2):
        for xx in range(xa+1,xb,2):
            i,j=zz-za,xx-xa
            if cav["dist"][i,j]>=cav["rad"][i,j]*0.92: continue
            fl=int(cav["floor"][i,j]); ce=int(cav["ceil"][i,j])
            if ce-fl<4: continue
            if temple and abs(xx-temple[0])<12 and abs(zz-temple[1])<10: continue
            r=crng.random()
            if r<0.055:  # сталактит
                ln=crng.randint(1,3)
                put(xx,ce-1,zz,"pointed_dripstone",{"vertical_direction":"down","thickness":"frustum","waterlogged":"false"})
                if ln>=2: put(xx,ce-2,zz,"pointed_dripstone",{"vertical_direction":"down","thickness":"tip","waterlogged":"false"})
                if ln>=3: put(xx,ce-3,zz,"pointed_dripstone",{"vertical_direction":"down","thickness":"tip","waterlogged":"false"})
            elif r<0.085:  # сталагмит
                ln=crng.randint(1,3)
                put(xx,fl+1,zz,"pointed_dripstone",{"vertical_direction":"up","thickness":"frustum","waterlogged":"false"})
                if ln>=2: put(xx,fl+2,zz,"pointed_dripstone",{"vertical_direction":"up","thickness":"tip","waterlogged":"false"})
                if ln>=3: put(xx,fl+3,zz,"pointed_dripstone",{"vertical_direction":"up","thickness":"tip","waterlogged":"false"})
            elif r<0.105:
                put(xx,ce-1,zz,"shroomlight")
            elif r<0.15:
                put(xx,fl+1,zz,"glow_lichen",{"up":"true","down":"false","north":"false","south":"false","east":"false","west":"false"})
    # воронка входа: кольцо камней на поверхности
    ex,ez=entrance
    for ang in range(16):
        a=ang/16*6.28318; rx=int(round(ex+np.cos(a)*6)); rz=int(round(ez+np.sin(a)*6))
        hy=h_at(rx,rz)
        put(rx,hy+1,rz,crng.choice(["stone_bricks","mossy_stone_bricks","cobblestone"]))
        if crng.random()<0.5: put(rx,hy+2,rz,crng.choice(["stone_bricks","cobblestone"]))
cave_decor(lush,(1850,2680),(2070,2770))
cave_decor(lava,(2670,2670))
# базальтовые колонны лавовой пещеры
xa,xb,za,zb=lava["bbox"]
for zz in range(za+2,zb,3):
    for xx in range(xa+2,xb,3):
        i,j=zz-za,xx-xa
        if lava["dist"][i,j]>=lava["rad"][i,j]*0.75: continue
        if crng.random()>0.05: continue
        fl=int(lava["floor"][i,j]); ce=int(lava["ceil"][i,j])
        for yy in range(fl+1,ce): put(xx,yy,zz,"basalt")
# храм руин в lush-пещере
def cave_temple(cx,cz):
    # пол и потолок в точке
    i,j=cz-lush["bbox"][2],cx-lush["bbox"][0]
    fy=int(lush["floor"][i,j])+1
    x0,z0=cx-6,cz-4; x1,z1=cx+6,cz+4
    box(x0,fy-1,z0,x1,fy-1,z1,"calcite"); box(x0,fy,z0,x1,fy,z1,"calcite"); box(x0+1,fy+1,z0+1,x1-1,fy+1,z1-1,"smooth_stone")
    for (px,pz) in [(x0+1,z0+1),(x1-1,z0+1),(x0+1,z1-1),(x1-1,z1-1),(cx,z0+1),(cx,z1-1)]:
        for yy in range(fy+1,fy+6): put(px,yy,pz,"calcite")
        put(px,fy+6,pz,"chiseled_stone_bricks"); put(px,fy+7,pz,"lantern")
    for xx in range(x0+2,x1-1):
        if crng.random()<0.85: put(xx,fy+1,z0,"stone_bricks")
        if crng.random()<0.5: put(xx,fy+2,z0,"mossy_stone_bricks")
    box(cx-1,fy+1,z0+2,cx+1,fy+1,z0+3,"gold_block"); put(cx,fy+2,z0+2,"gold_block")
    box(cx-2,fy+1,z1-1,cx+2,fy+1,z1-1,"cracked_stone_bricks")
cave_temple(2070,2770)

# ---------- chunk build ----------
BIOME_NAMES=["plains","forest","snowy_plains","desert","savanna","swamp","lush"]  # lush->замена ниже по секциям
def biome_name(bid_,secY,cx,cz):
    if secY<0:
        # пещерные биомы по bbox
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
    # вода/лёд
    lake=LAKE[az0:az0+16,ax0:ax0+16]
    for yy in range(0,-11,-1):
        m=(hh<yy)&(~lake)
        arr[yy+64][m]=WATER
    if lake.any():
        arr[64][lake]=bid("packed_ice")
    # пещеры
    for cav,kind in ((lush,"lush"),(lava,"lava")):
        got=cave_slice(cav,cx,cz)
        if not got: continue
        sl,dist,rad,fl,ce=got
        # локальные координаты внутри чанка
        sz0,sz1=sl[0].start,sl[0].stop-1; sx0,sx1=sl[1].start,sl[1].stop-1
        wxa,wzb=cav["bbox"][0],cav["bbox"][2]
        lz0=sz0-(z0-wzb); lx0=sx0-(x0-wxa)
        hsub,wsub=dist.shape
        Yg=YS[:,None,None]
        dist3=np.broadcast_to(dist,(128,hsub,wsub)); rad3=np.broadcast_to(rad,(128,hsub,wsub))
        fl3=np.broadcast_to(fl,(128,hsub,wsub)); ce3=np.broadcast_to(ce,(128,hsub,wsub))
        carve=(dist3<rad3)&(Yg>fl3)&(Yg<ce3)
        sub=arr[:,lz0:lz0+hsub,lx0:lx0+wsub]
        sub[carve]=AIRID
        # пол пещеры
        if kind=="lush":
            fids=np.where((np.arange(hsub*wsub)%5)==0, bid("calcite"), bid("moss_block"))
            # шум по мировым координатам вместо индекса: простой выбор по (x+z)%5
            gx=np.arange(x0+lx0,x0+lx0+wsub)[None,:]; gz=np.arange(z0+lz0,z0+lz0+hsub)[:,None]
            fids=np.where(((gx+gz)%5)==0, bid("calcite"), bid("moss_block")).ravel()
            poolmask=((gx+gz)%7)==0
        else:
            gx=np.arange(x0+lx0,x0+lx0+wsub)[None,:]; gz=np.arange(z0+lz0,z0+lz0+hsub)[:,None]
            fids=np.where(((gx+gz)%4)==0, bid("blackstone"), bid("basalt")).ravel()
            poolmask=((gx*3+gz)%5)==0
        flr=fl.ravel()
        sub[flr+64, np.arange(hsub*wsub)//wsub, np.arange(hsub*wsub)%wsub]=fids
        # бассейны на дне
        pm=poolmask.ravel()
        if pm.any():
            rows=np.arange(hsub*wsub)//wsub; cols=np.arange(hsub*wsub)%wsub
            valid=pm & (flr+1<int(ce.min()) if False else pm)
            sub[flr[pm]+1+64, rows[pm], cols[pm]] = WATER if kind=="lush" else bid("lava")
        arr[:,lz0:lz0+hsub,lx0:lx0+wsub]=sub
    # шахты входов (вертикальные стволы)
    for (ex,ez,cav) in [(1850,2680,lush),(2670,2670,lava)]:
        if abs(ex-x0)>24 or abs(ez-z0)>24: continue
        gx=np.arange(x0,x0+16)[None,:]; gz=np.arange(z0,z0+16)[:,None]
        d2=(gx-ex)**2+(gz-ez)**2
        mask2=d2<=36
        if not mask2.any(): continue
        got=cave_slice(cav,cx,cz)
        if not got: continue
        sl,dist,rad,fl,ce=got
        offz=sl[0].start-(z0-cav["bbox"][2]); offx=sl[1].start-(x0-cav["bbox"][0])
        for lzz in range(16):
            for lxx in range(16):
                if not mask2[lzz,lxx]: continue
                top_y=int(hh[lzz,lxx])
                flv=int(fl[lzz+offz,lxx+offx]) if 0<=lzz+offz<fl.shape[0] and 0<=lxx+offx<fl.shape[1] else -20
                arr[flv+65:top_y+65, lzz, lxx]=AIRID
    # штампы (деревья/постройки/декор)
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
    # chunks: dict local_idx -> nbt bytes (uncompressed)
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

if TEST:
    for (cx,cz,lab) in [(162,144,"arrive"),(161,144,"portal"),(129,173,"cave-temple"),(118,171,"lush-cave"),(178,178,"lava")]:
        arr=build_chunk(cx,cz)
        print("===",lab,cx,cz)
        for (lx,lz) in [(4,0),(8,8)]:
            col=[]
            for yy in range(-40,44):
                b=int(arr[yy+64,lz,lx])
                if yy%1==0: col.append((yy,BLOCKS[b][0].split(":")[-1]))
            # сжать подряд одинаковые
            runs=[]
            for y,nm in col:
                if runs and runs[-1][2]==nm: runs[-1][1]=y
                else: runs.append([y,y,nm])
            print(f" col({lx},{lz}):", runs[:14])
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

# инъекция в оба zip, прочие записи не трогаем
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
update_zip("Oskolki_Eivara_6_fresh.zip")
print("ГОТОВО")
