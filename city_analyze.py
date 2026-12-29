import sys, os, struct, zlib, json, math
sys.path.insert(0,'/tmp')
from poi_parse import BR, chunks

BX0,BX1,BZ0,BZ1 = 850,1150,-300,450
W = BX1-BX0+1; D = BZ1-BZ0+1
MINY=-64

def unpack(longs, bits, count):
    if bits==0: return [0]*count
    out=[]; acc=0; accbits=0; idx=0
    mask=(1<<bits)-1
    for i in range(count):
        while accbits<bits:
            acc |= (longs[idx]&0xFFFFFFFFFFFFFFFF)<<accbits; accbits+=64; idx+=1
        out.append(acc&mask); acc>>=bits; accbits-=bits
    return out

def hm_values(longs):
    vals=[]
    for lng in longs:
        u=lng&0xFFFFFFFFFFFFFFFF
        for k in range(7):
            vals.append((u>>(k*9))&0x1FF)
    return vals[:256]

# collect chunks
chunkmap={}
for rx,rz in [(1,-1),(1,0),(2,-1),(2,0)]:
    path=f'onedrive/region/r.{rx}.{rz}.mca'
    for (lx,lz,root) in chunks(path):
        cx=rx*32+lx; cz=rz*32+lz
        if cx*16>BX1 or (cx+1)*16<=BX0 or cz*16>BZ1 or (cz+1)*16<=BZ0: continue
        chunkmap[(cx,cz)]=root
print('chunks in bbox:',len(chunkmap))

H={}  # (x,z)->topY
for (cx,cz),root in chunkmap.items():
    hms=root.get('Heightmaps') or root.get('heightmaps') or {}
    arr=hms.get('MOTION_BLOCKING')
    if not arr: continue
    vals=hm_values(arr)
    for lz in range(16):
        for lx in range(16):
            v=vals[lz*16+lx]
            H[(cx*16+lx,cz*16+lz)]=MINY+v-1
print('heightmap cols:',len(H))
ys=[H[k] for k in H]
print('Y range',min(ys),max(ys))

# surface blocks: decode needed sections
surf={}
def sec_block_name(sec, lx, ly, lz):
    bs=sec.get('block_states')
    if not bs: return 'minecraft:air'
    pal=bs.get('palette')
    if pal is None: return None
    if len(pal)==1: return pal[0].get('Name')
    bits=max(2, math.ceil(math.log2(len(pal))))
    data=bs.get('data') or []
    idx=lx+lz*16+ly*256
    per=64//bits
    li=idx//per; slot=idx%per
    if li>=len(data): return None
    v=((data[li]&0xFFFFFFFFFFFFFFFF)>>(slot*bits))&((1<<bits)-1)
    return pal[v].get('Name') if v<len(pal) else None

bad=0; tot=0
for (cx,cz),root in chunkmap.items():
    secs=root.get('sections') or root.get('Sections') or []
    secby={s.get('Y'):s for s in secs if isinstance(s,dict)}
    for lx in range(16):
        for lz in range(16):
            x=cx*16+lx; z=cz*16+lz
            if x<BX0 or x>BX1 or z<BZ0 or z>BZ1: continue
            top=H.get((x,z))
            if top is None: continue
            tot+=1
            sy=top//16; ly=top%16
            sec=secby.get(sy)
            name=sec_block_name(sec,lx,ly,lz) if sec else None
            if name is None or name=='minecraft:air':
                # scan down a few sections
                found=None
                for yy in range(top, top-24, -1):
                    s2=secby.get(yy//16)
                    if not s2: continue
                    n2=sec_block_name(s2,lx,yy%16,lz)
                    if n2 and n2!='minecraft:air': found=n2; break
                name=found or (name or 'unknown')
                bad+=1
            surf[(x,z)]=name
print('surface resolved:',len(surf),'fallback:',bad,'of',tot)
json.dump({f'{x},{z}':H[(x,z)] for x,z in H}, open('/tmp/city_h.json','w'))
json.dump({f'{x},{z}':surf[(x,z)] for x,z in surf}, open('/tmp/city_surf.json','w'))

from collections import Counter
print('top surface:',Counter(surf.values()).most_common(15))

# POI overlay
pts=[]
try:
    pts=json.load(open('/tmp/poi_pts.json'))
except Exception:
    pts=[]
city_pts=[p for p in pts if BX0<=p[0]<=BX1 and BZ0<=p[2]<=BZ1 and p[3]!='minecraft:nether_portal']
print('poi in bbox:',len(city_pts), Counter(p[3] for p in city_pts).most_common(6))

# plaza search: integral images
HH=[[0]*W for _ in range(D)]; HH2=[[0]*W for _ in range(D)]; WA=[[0]*W for _ in range(D)]
for z in range(BZ0,BZ1+1):
    for x in range(BX0,BX1+1):
        h=H.get((x,z),-64); s=surf.get((x,z),'')
        HH[z-BZ0][x-BX0]=h; HH2[z-BZ0][x-BX0]=h*h; WA[z-BZ0][x-BX0]=1 if 'water' in s else 0
def integral(a):
    ii=[[0]*(W+1) for _ in range(D+1)]
    for r in range(D):
        row=0
        for c in range(W):
            row+=a[r][c]; ii[r+1][c+1]=ii[r][c+1]+row
    return ii
IH,I2,IW=integral(HH),integral(HH2),integral(WA)
def wsum(ii,x0,z0,x1,z1):
    x0-=BX0; z0-=BZ0; x1-=BX0; z1-=BZ0
    return ii[z1+1][x1+1]-ii[z0][x1+1]-ii[z1+1][x0]+ii[z0][x0]
WIN=12
cands=[]
for z in range(BZ0+WIN,BZ1-WIN):
    for x in range(BX0+WIN,BX1-WIN):
        n=(2*WIN+1)**2
        s=wsum(IH,x-WIN,z-WIN,x+WIN,z+WIN); s2=wsum(I2,x-WIN,z-WIN,x+WIN,z+WIN)
        var=s2/n-(s/n)**2
        wat=wsum(IW,x-WIN,z-WIN,x+WIN,z+WIN)
        dist=math.hypot(x-968,z-190)
        score=var + wat*50 + max(0,dist-120)*0.05
        cands.append((score,x,z,var,wat))
cands.sort()
print('top plaza candidates (score,x,z,var,watercells):')
for c in cands[:8]:
    print(' ',[round(v,2) if isinstance(v,float) else v for v in c], 'groundY~', H.get((c[1],c[2])))
best=cands[0]
bx,bz=best[1],best[2]
print('plaza surface histogram:', Counter(surf.get((x,z)) for x in range(bx-12,bx+13) for z in range(bz-12,bz+13)).most_common(8))

# render PNG
SCALE=2
IW2=W*SCALE; IH2=D*SCALE
img=bytearray([18,18,22])*(IW2*IH2)
def put(px,py,r,g,b):
    for dy in range(SCALE):
        for dx in range(SCALE):
            X,Y=px*SCALE+dx,py*SCALE+dy
            if 0<=X<IW2 and 0<=Y<IH2:
                i=(Y*IW2+X)*3; img[i:i+3]=bytes((r,g,b))
def color(name,h):
    n=name.replace('minecraft:','')
    if 'water' in n: return (40,90,220)
    if n=='grass_block': return (70,160,60)
    if n=='dirt_path': return (190,160,110)
    if 'path' in n or 'cobblestone' in n or 'stone_bricks' in n or n in('smooth_stone','stone','andesite','diorite','granite'): return (150,150,150)
    if 'planks' in n or 'log' in n or 'wood' in n: return (150,110,60)
    if 'leaves' in n: return (40,110,40)
    if n in('sand','red_sand','gravel'): return (210,195,150)
    if 'deepslate' in n or 'basalt' in n: return (90,90,100)
    if 'snow' in n or n=='white_concrete': return (240,240,245)
    if 'bedrock' in n: return (30,30,30)
    if h<55: return (60,120,200)
    return (200,80,200)
for z in range(BZ0,BZ1+1):
    for x in range(BX0,BX1+1):
        h=H.get((x,z),-64); nm=surf.get((x,z),'air')
        put(x-BX0,z-BZ0,*color(nm,h))
for (x,y,z,t) in city_pts:
    px,py=x-BX0,z-BZ0
    if 0<=px<W and 0<=py<D:
        col=(255,220,80) if t=='minecraft:home' else (255,255,255)
        for dy in(-1,0,1):
            for dx in(-1,0,1):
                if (dx or dy) and abs(dx)+abs(dy)<2 and 0<=px+dx<W and 0<=py+dy<D: put(px+dx,py+dy,*col)
# plaza cross + centroid
for (cxp,czp,col) in [(968,190,(255,0,0)),(bx,bz,(0,255,255))]:
    for s in range(-8,9):
        for (xx,zz) in [(cxp+s,czp),(cxp,czp+s)]:
            if BX0<=xx<=BX1 and BZ0<=zz<=BZ1: put(xx-BX0,zz-BZ0,*col)
raw=b''.join(b'\x00'+bytes(img[y*IW2*3:(y+1)*IW2*3]) for y in range(IH2))
def chunk(tp,data):
    c=struct.pack('>I',len(data))+tp+data
    return c+struct.pack('>I',zlib.crc32(tp+data)&0xffffffff)
png=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',IW2,IH2,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(bytes(raw),9))+chunk(b'IEND',b'')
open('city1_map.png','wb').write(png)
print('city map written',len(png),IW2,IH2,'plaza=',bx,bz,'Y=',H.get((bx,bz)))
