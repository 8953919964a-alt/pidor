# Эйвара II — генератор датапака локации 1 (город №1). Все статы — наши, по ТЗ-соотношениям.
import json, os, math, hashlib, zipfile, random
random.seed(42)
ROOT='datapacks/eiv2'
import shutil as _sh
if os.path.isdir(ROOT): _sh.rmtree(ROOT)
def W(rel, text):
    p=os.path.join(ROOT,rel); os.makedirs(os.path.dirname(p),exist_ok=True)
    open(p,'w',encoding='utf-8').write(text)
def F(name, text):  # mcfunction
    W('data/eiv2/function/%s.mcfunction'%name.replace('/','_'), text.rstrip('\n')+'\n')
def J(rel, obj):
    W(rel, json.dumps(obj, ensure_ascii=False, indent=1))

# ---------- точки с рельефа ----------
try:
    PTS=json.load(open('design/loc1_points.json'))
except Exception:
    PTS=json.load(open('/tmp/loc1_points.json'))
SURF={}
try: SURF=json.load(open('/tmp/city_surf.json'))
except Exception: pass
def find_near(want, cx, cz, r=70):
    best=None
    for k,v in SURF.items():
        if v not in want: continue
        x,z=map(int,k.split(','))
        d=(x-cx)**2+(z-cz)**2
        if d<r*r and (best is None or d<best[0]): best=(d,x,z)
    if best:
        h=json.load(open('/tmp/city_h.json')).get(f'{best[1]},{best[2]}',64)
        return [best[1], h+1, best[2]]
    return [cx,66,cz]
BOSS_PTS={
 'mage':   [991,69,48],
 'hybrid': [914,53,71],
 'phys':   [1070,85,94],
 'baron':  [1040,71,283],
 'raid':   [902,69,304],
}

# ---------- предметы ----------
# dp/dm в десятых. spd — скорость атаки. cls: 0 любой, 1 меч, 2 маг, 3 топор
ITEMS={}
def it(i,mat,name,color,tier,kind,cls=0,dp=0,dm=0,crit=0,vamp=0,tag=0,par=0,marm=0,res=0,hp=0,spd=0.0,lore=None):
    ITEMS[i]=dict(id=i,mat=mat,name=name,color=color,tier=tier,kind=kind,cls=cls,dp=dp,dm=dm,
        crit=crit,vamp=vamp,tag=tag,par=par,marm=marm,res=res,hp=hp,spd=spd,lore=lore or [])
# оружие мечника
it('sword_t1','iron_sword','Прибрежный клинок','green',1,'sword',1,dp=45,crit=12,vamp=4,spd=1.6)
it('sword_t2l','diamond_sword','Катана стража залива','blue',2,'sword',1,dp=65,crit=22,vamp=4,spd=1.6)
it('sword_t2m','diamond_sword','Двуруч глубин','dark_purple',2,'sword',1,dp=40,dm=35,crit=10,vamp=12,spd=1.4)
it('sword_t3','netherite_sword','Клеймор шторма','gold',3,'sword',1,dp=80,crit=14,vamp=14,spd=1.6)
it('sword_leg','netherite_sword','Парацесис Залива','gold',4,'sword',1,dp=60,dm=25,crit=24,vamp=8,spd=1.6)
it('sword_art','netherite_sword','Кисть Падшего','light_purple',5,'sword',1,dp=30,dm=65,crit=26,vamp=18,spd=1.6)
# топор танка
it('axe_t1','iron_axe','Прибрежный тесак','green',1,'axe',3,dp=60,crit=8,vamp=6,spd=1.0)
it('axe_t2l','diamond_axe','Дробитель глубин','blue',2,'axe',3,dp=72,crit=16,vamp=6,spd=1.0)
it('axe_t2m','diamond_axe','Булава глубин','dark_purple',2,'axe',3,dp=50,dm=35,crit=8,vamp=14,spd=0.9)
it('axe_t3','netherite_axe','Секира шторма','gold',3,'axe',3,dp=82,crit=10,vamp=18,spd=1.0)
it('axe_leg','netherite_axe','Фрагр Глубины','gold',4,'axe',3,dp=62,dm=30,crit=22,vamp=10,spd=1.0)
it('axe_art','netherite_axe','Жатва Бездны','light_purple',5,'axe',3,dp=96,crit=18,vamp=20,spd=1.0)
# маг
it('wand_t1','blaze_rod','Прибрежная палочка','green',1,'staff',2,dp=42,crit=10,vamp=4,spd=1.6)
it('scep_t2','iron_hoe','Скипетр стража','blue',2,'staff',2,dp=48,crit=20,vamp=5,tag=10,spd=1.2)
it('staff_t2m','blaze_rod','Великий посох глубин','dark_purple',2,'staff',2,dm=62,crit=20,vamp=6,spd=1.6)
it('staff_t3','blaze_rod','Посох архимага шторма','gold',3,'staff',2,dm=72,crit=12,vamp=14,spd=1.6)
it('wand_art','blaze_rod','Воля Бездны','light_purple',5,'staff',2,dp=85,crit=24,vamp=16,spd=1.6)
# броня т1 (кожа)
it('helm_t1','leather_helmet','Прибрежный берет','green',1,'helm',par=1,marm=2,hp=2)
it('chest_t1','leather_chestplate','Прибрежный мундир','green',1,'helm',par=3,marm=3,hp=4)
it('legs_t1','leather_leggings','Прибрежные поножи','green',1,'helm',par=2,marm=3,hp=3)
it('boots_t1','leather_boots','Прибрежные боты','green',1,'helm',par=1,marm=2,hp=2)
# броня т2 физ (железо)
it('helm_t2p','iron_helmet','Морской армет','blue',2,'helm',par=3,marm=0,res=1,hp=4)
it('chest_t2p','iron_chestplate','Морская кираса','blue',2,'helm',par=8,marm=1,res=2,hp=8)
it('legs_t2p','iron_leggings','Морские поножи','blue',2,'helm',par=6,marm=1,res=1,hp=6)
it('boots_t2p','iron_boots','Морские сапоги','blue',2,'helm',par=2,marm=2,res=1,hp=3)
# броня т2 маг (золото)
it('helm_t2m','golden_helmet','Капюшон глубин','dark_purple',2,'helm',par=0,marm=3,res=1,hp=4)
it('chest_t2m','golden_chestplate','Плащ глубин','dark_purple',2,'helm',par=1,marm=8,res=1,hp=8)
it('legs_t2m','golden_leggings','Леггинсы глубин','dark_purple',2,'helm',par=1,marm=6,res=1,hp=6)
it('boots_t2m','golden_boots','Сапоги глубин','dark_purple',2,'helm',par=2,marm=2,res=1,hp=3)
# броня т3 (алмаз, смешанная)
it('helm_t3','diamond_helmet','Корона шторма','gold',3,'helm',par=4,marm=2,res=2,hp=6)
it('chest_t3','diamond_chestplate','Доспех рыцаря шторма','gold',3,'helm',par=9,marm=5,res=3,hp=12)
it('legs_t3','diamond_leggings','Поножи шторма','gold',3,'helm',par=7,marm=4,res=2,hp=9)
it('boots_t3','diamond_boots','Ботфорты шторма','gold',3,'helm',par=3,marm=3,res=2,hp=5)
# легендарный сет боссов (сумма ~50/50)
it('leg_helm','netherite_helmet','Корона Бездны','gold',4,'helm',par=8,marm=16,res=4,hp=14)
it('leg_chest','netherite_chestplate','Нагрудник Стража','gold',4,'helm',par=14,marm=14,res=4,hp=20)
it('leg_legs','netherite_leggings','Поножи Колосса','gold',4,'helm',par=16,marm=6,res=3,hp=16)
it('leg_boots','netherite_boots','Боты Хранителя','gold',4,'helm',par=4,marm=12,res=3,hp=10)
it('shield_t1','shield','Прибрежный щит','green',1,'shield',marm=2,res=1)
ITORDER=list(ITEMS.keys())
# материалы и расходка
def mat(i,m,name,color,lore=None,tier=0):
    it(i,m,name,color,tier,'mat',lore=lore)
mat('lake_ore','raw_iron','Озёрная руда','white')
mat('lake_iron','iron_ingot','Озёрное железо','white')
mat('bay_flower','poppy','Цветок залива','white')
mat('flower_essence','glow_berries','Эссенция цветка','white')
mat('candle','candle','Свеча маяка','white')
mat('pearl','ender_pearl','Жемчужина левиафана','aqua')
mat('alloy','netherite_ingot','Штормовой сплав','gold',tier=3)
mat('living_gold','emerald','Живое злато','gold')
mat('shard','amethyst_shard','Осколок врат','light_purple',tier=3)
mat('essence_fallen','echo_shard','Эссенция падшего','light_purple',tier=5)
mat('star_s','nether_star','Звезда заточки','white')
mat('star_b','dragon_head','Благословенная звезда заточки','aqua')
mat('potion_hp','potion','Зелье лечения','red')
mat('bread2','bread','Хлеб','white')
mat('pork','cooked_porkchop','Жареная свинина','white')
mat('hide','leather','Шкура зверя','white')
mat('flesh','rotten_flesh','Гниющая плоть','dark_red')
mat('fiber','string','Волокно тростника','white')
# рецепты-предметы (разблокировки крафта)
RECIPE_ITEMS={}
def recipe_item(i,name):
    mat(i,'paper',name,'yellow',tier=2)
    RECIPE_ITEMS[i]=i
recipe_item('rec_living_gold','Рецепт: Живое злато')
for iid in ['sword_t2l','sword_t2m','axe_t2l','axe_t2m','scep_t2','staff_t2m','helm_t2p','chest_t2p','legs_t2p','boots_t2p','helm_t2m','chest_t2m','legs_t2m','boots_t2m']:
    recipe_item('rec_'+iid, 'Рецепт: '+ITEMS[iid]['name'])
for iid in ['sword_t3','axe_t3','staff_t3','helm_t3','chest_t3','legs_t3','boots_t3']:
    recipe_item('rec_'+iid, 'Рецепт: '+ITEMS[iid]['name'])

# ---------- мобы (локация = зоны арен; шкала 1-5) ----------
# typeid: 1..6 белые (ур.1-2), 7..8 слабые элитки (ур.3), 9..11 крутые элитки (ур.4), 21 босс ур.3, 22..24 боссы ур.4, 25 финальный ур.5
MOBS={
 1:dict(key='vor',    et='zombie',        name='Прибрежный вор',      lvl=1,hp=12, pd=2, md=0, arm=0, spd=0.27,xp=12, money=5, scale=1.0),
 2:dict(key='toplyak',et='husk',          name='Топляк-грузчик',      lvl=2,hp=18, pd=2, md=0, arm=1, spd=0.20,xp=18, money=7, scale=1.15),
 3:dict(key='reed',   et='cave_spider',        name='Тростниковая тварь',  lvl=2,hp=14, pd=2, md=0, arm=0, spd=0.34,xp=18, money=5, scale=1.0),
 4:dict(key='slime',  et='slime',         name='Озёрный слизень',     lvl=2,hp=22, pd=2, md=0, arm=0, spd=0.22,xp=26, money=3, scale=1.6),
 5:dict(key='boar',   et='piglin_brute',        name='Дикий вепрь',         lvl=2,hp=20, pd=3, md=0, arm=1, spd=0.30,xp=30, money=7, scale=1.0),
 6:dict(key='drowner',et='drowned',       name='Утопленник-рыбак',    lvl=2,hp=22, pd=3, md=0, arm=1, spd=0.26,xp=36, money=9, scale=1.0),
 7:dict(key='overseer',et='pillager',     name='Портовый надзиратель',lvl=3,hp=60,pd=4, md=0, arm=3, spd=0.26,xp=45, money=20,scale=1.05, elite=True),
 8:dict(key='keeper', et='witch',         name='Страж маяка',         lvl=3,hp=55,pd=2, md=4, arm=2, spd=0.24,xp=50,money=22,scale=1.0, elite=True),
 9:dict(key='shadow', et='wither_skeleton',         name='Тень под пирсом',     lvl=4,hp=80,pd=5, md=0, arm=3, spd=0.36,xp=70,money=28,scale=1.05, elite=True),
 10:dict(key='captain',et='zombie_villager',name='Капитан утопленников',lvl=4,hp=105,pd=5, md=2, arm=4, spd=0.25,xp=90,money=34,scale=1.2, elite=True),
 11:dict(key='leviathan',et='zombified_piglin',name='Левиафан-молодняк',lvl=4,hp=135,pd=6,md=0, arm=5, spd=0.24,xp=120,money=45,scale=1.3, elite=True),
}
BOSSES={
 21:dict(key='mage',  et='evoker',    name='Хранитель Маяка',   lvl=3, hp=120,pd=2, md=4, arm=3, marm=3, spd=0.26,xp=400, money=200, scale=1.15, resp=300, leg='leg_boots', sig=['staff_t3','rec_staff_t3']),
 22:dict(key='hybrid',et='vindicator',name='Страж Карьера',     lvl=4, hp=150,pd=5, md=3, arm=5,  marm=4, spd=0.30,xp=550, money=300,scale=1.2,  resp=300, leg='leg_chest', sig=['sword_t3','rec_chest_t3']),
 23:dict(key='phys',  et='ravager',   name='Громила Залива',    lvl=4, hp=180,pd=7,md=0, arm=4,  marm=6,spd=0.28,xp=700, money=400,scale=1.35, resp=300, leg='leg_legs',  sig=['axe_leg','rec_axe_t3']),
 24:dict(key='baron', et='wither',    name='Хозяйка Глубин',    lvl=4, hp=240,pd=5,md=6,arm=6, marm=6,spd=0.32,xp=1100, money=800,scale=1.0,  resp=600, leg='leg_helm',  sig=['sword_leg','rec_sword_t3']),
 25:dict(key='raid',  et='warden',    name='Архаэль, Утопший Бог',lvl=5,hp=350,pd=7,md=6,arm=7, marm=7,spd=0.30,xp=1500,money=2000,scale=1.2, resp=1200,leg=None,       sig=['essence_fallen']),
}
ALLMOBS={**MOBS,**BOSSES}

# ---------- SNBT предметов ----------
def uuid_for(s):
    h=hashlib.md5(s.encode()).digest()
    return '[I;%d,%d,%d,%d]'%(int.from_bytes(h[0:4],'little',signed=True),int.from_bytes(h[4:8],'little',signed=True),int.from_bytes(h[8:12],'little',signed=True),int.from_bytes(h[12:16],'little',signed=True))
def J_(o): return json.dumps(o,ensure_ascii=False,separators=(',',':'))
def snbt_item(iid, lvl=0):
    it=ITEMS[iid]; k=it['kind']
    f=1+0.12*lvl
    dp=round(it['dp']*f); dm=round(it['dm']*f)
    par=round(it['par']*f); marm=round(it['marm']*f); hp=round(it['hp']*(1+0.10*lvl)) if it['hp'] else 0
    res=it['res']+(1 if lvl>=4 else 0)
    crit=it['crit']+lvl//3; vamp=it['vamp']+lvl//3
    nm=it['name']+(f" +{lvl}" if lvl else '')
    lore=[]
    KINDNAME={'sword':'Меч • Мечник','axe':'Топор • Танк','staff':'Посох • Маг','helm':'Броня','mat':'Материал • Ресурс'}
    if k in KINDNAME: lore.append({'text':KINDNAME[k],'color':'gray'}); lore.append({'text':'','color':'gray'})
    if dp: lore.append({'text':f'⚔ Физ. урон: {dp/10:g}','color':'red'})
    if dm: lore.append({'text':f'✦ Маг. урон: {dm/10:g}','color':'light_purple'})
    if crit: lore.append({'text':f'💥 Крит: {crit}%','color':'yellow'})
    if vamp: lore.append({'text':f'🩸 Вампиризм: {vamp}%','color':'dark_red'})
    if it['tag']: lore.append({'text':f'⚡ Метка: {it["tag"]}%','color':'aqua'})
    if par: lore.append({'text':f'🛡 Физ. броня: +{par}','color':'white'})
    if marm: lore.append({'text':f'🔮 Маг. броня: +{marm}','color':'blue'})
    if res: lore.append({'text':f'✺ Сопротивление: +{res}','color':'gray'})
    if hp: lore.append({'text':f'❤ Здоровье: +{hp}','color':'green'})
    if lvl: lore.append({'text':f'⬆ Заточка: +{lvl}','color':'gold'})
    for extra in it['lore']: lore.append(extra)
    mods=[]
    def mod(attr,amt,op=0,sfx=''):
        mods.append('{AttributeName:"%s",Name:"e2_%s%s",Amount:%s,Operation:%d,UUID:%s}'%(attr,iid,sfx,amt,op,uuid_for(iid+attr+sfx)))
    if dp and k in('sword','axe','staff'): mod('minecraft:attack_damage','%.1f'%(dp/10))
    if dm and k in('sword','axe','staff'): mod('minecraft:attack_damage','%.1f'%(dm/10))
    if it['spd'] and k in('sword','axe','staff'): mod('minecraft:attack_speed','%.2f'%(it['spd']-4))
    if par: mod('minecraft:armor',par)
    if hp: mod('minecraft:max_health',hp)
    tag=['e2_item:"%s"'%iid,'e2_tier:%d'%it['tier'],'e2_enh:%d'%lvl,'e2_dp:%d'%dp,'e2_dm:%d'%dm,
         'e2_crit:%d'%crit,'e2_vamp:%d'%vamp,'e2_tag:%d'%it['tag'],'e2_par:%d'%par,'e2_marm:%d'%marm,'e2_res:%d'%res]
    if iid=='potion_hp': tag.append('Potion:"minecraft:strong_healing"')
    if iid in RECIPE_ITEMS: tag.append('e2_recipe:"%s"'%iid)
    cmd=1000+ITORDER.index(iid) if iid in ITORDER else 2000+list(ITEMS).index(iid)
    disp="'%s'"%J_({'Name':J_({'text':nm,'color':it['color'],'bold':it['tier']>=4}),'Lore':[J_(l) for l in lore]})
    s='{'+','.join(tag)+',CustomModelData:%d,display:%s'%(cmd,disp)
    if mods: s+=',AttributeModifiers:[%s]'%','.join(mods)
    s+='}'
    return s
def comp_item(iid, lvl=0):
    it=ITEMS[iid]; k=it['kind']
    f=1+0.12*lvl
    dp=round(it['dp']*f); dm=round(it['dm']*f)
    par=round(it['par']*f); marm=round(it['marm']*f); hp=round(it['hp']*(1+0.10*lvl)) if it['hp'] else 0
    res=it['res']+(1 if lvl>=4 else 0)
    crit=it['crit']+lvl//3; vamp=it['vamp']+lvl//3
    nm=it['name']+(f" +{lvl}" if lvl else '')
    lore=[]
    KINDNAME={'sword':'Меч • Мечник','axe':'Топор • Танк','staff':'Посох • Маг','helm':'Броня','mat':'Материал • Ресурс'}
    if k in KINDNAME: lore.append({'text':KINDNAME[k],'color':'gray'}); lore.append({'text':'','color':'gray'})
    if dp: lore.append({'text':f'⚔ Физ. урон: {dp/10:g}','color':'red'})
    if dm: lore.append({'text':f'✦ Маг. урон: {dm/10:g}','color':'light_purple'})
    if crit: lore.append({'text':f'💥 Крит: {crit}%','color':'yellow'})
    if vamp: lore.append({'text':f'🩸 Вампиризм: {vamp}%','color':'dark_red'})
    if it['tag']: lore.append({'text':f'⚡ Метка: {it["tag"]}%','color':'aqua'})
    if par: lore.append({'text':f'🛡 Физ. броня: +{par}','color':'white'})
    if marm: lore.append({'text':f'🔮 Маг. броня: +{marm}','color':'blue'})
    if res: lore.append({'text':f'✺ Сопротивление: +{res}','color':'gray'})
    if hp: lore.append({'text':f'❤ Здоровье: +{hp}','color':'green'})
    if lvl: lore.append({'text':f'⬆ Заточка: +{lvl}','color':'gold'})
    for extra in it['lore']: lore.append(extra)
    lore=[{**_l,'italic':False} for _l in lore]
    mods=[]
    def mod(attr,amt,sfx):
        mods.append({'type':attr,'amount':float(amt),'operation':'add_value','id':f'e2:{iid}_{sfx}'})
    if dp and k in('sword','axe','staff'): mod('minecraft:attack_damage','%.1f'%(dp/10),'atk')
    if dm and k in('sword','axe','staff'): mod('minecraft:attack_damage','%.1f'%(dm/10),'mag')
    if it['spd'] and k in('sword','axe','staff'): mod('minecraft:attack_speed','%.2f'%(it['spd']-4),'spd')
    if par: mod('minecraft:armor',par,'arm')
    if hp: mod('minecraft:max_health',hp,'hp')
    cd={'e2_item':iid,'e2_tier':it['tier'],'e2_enh':lvl,'e2_dp':dp,'e2_dm':dm,'e2_crit':crit,'e2_vamp':vamp,'e2_tag':it['tag'],'e2_par':par,'e2_marm':marm,'e2_res':res,'e2_hp':hp}
    if iid in RECIPE_ITEMS: cd['e2_recipe']=iid
    cmd=1000+ITORDER.index(iid) if iid in ITORDER else 2000+list(ITEMS).index(iid)
    comp={'minecraft:custom_data':cd,'minecraft:custom_model_data':{'floats':[float(cmd)]},
          'minecraft:custom_name':J_({'text':nm,'color':it['color'],'italic':False}),
          'minecraft:lore':[J_(l) for l in lore]}
    if k in ('sword','axe','staff'):
        comp['minecraft:attribute_modifiers']=[
            {'type':'minecraft:attack_damage','amount':round(dp/10-1,2),'operation':'add_value','id':f'e2:{iid}_atk','slot':'mainhand'},
            {'type':'minecraft:attack_damage','amount':round(dm/10,2),'operation':'add_value','id':f'e2:{iid}_mag','slot':'mainhand'}]
    # attribute_modifiers в лут не кладём: надёжность загрузки важнее, урон — через custom_data
    comp['minecraft:unbreakable']={}
    if iid=='potion_hp': comp['minecraft:potion_contents']={'potion':'minecraft:strong_healing'}
    return comp
def give_str(iid,lvl=0,count=1):
    return 'minecraft:%s%s %d'%(ITEMS[iid]['mat'], snbt_item(iid,lvl) if ITEMS[iid]['kind']!='mat' or iid in RECIPE_ITEMS or iid=='potion_hp' else '', count)

# --- фикс: материалы тоже с NBT (иначе не отличить от ванильных) ---
def _snbt(v):
    if isinstance(v,bool): return 'true' if v else 'false'
    if isinstance(v,dict): return '{'+','.join('"%s":%s'%(k,_snbt(x)) for k,x in v.items())+'}'
    if isinstance(v,(list,tuple)): return '['+','.join(_snbt(x) for x in v)+']'
    if isinstance(v,str): return '"'+v.replace('\\','\\\\').replace('"','\\"')+'"'
    if isinstance(v,float): return repr(v)+'f'
    return str(v)
def give_str(iid,lvl=0,count=1):
    # 1.21.4: выдачи компонентным синтаксисом (старый NBT {CustomModelData:..} в /give не работает)
    comp=comp_item(iid,lvl)
    comp['minecraft:custom_name']=json.loads(comp['minecraft:custom_name'])
    comp['minecraft:lore']=[json.loads(x) for x in comp['minecraft:lore']]
    parts=[]
    for k,v in comp.items():
        if k=='minecraft:custom_name': parts.append("%s='%s'"%(k,json.dumps(v,ensure_ascii=False,separators=(',',':'))))
        elif k=='minecraft:lore': parts.append('%s=[%s]'%(k,','.join("'%s'"%json.dumps(x,ensure_ascii=False,separators=(',',':')) for x in v)))
        else: parts.append('%s=%s'%(k,_snbt(v)))
    body=','.join(parts)
    return 'minecraft:%s[%s] %d'%(ITEMS[iid]['mat'],body,count)

# ---------- лутовые таблицы ----------
def L(iid, chance, cnt=1):
    e={'type':'minecraft:item','name':'minecraft:'+ITEMS[iid]['mat'],
       'functions':[{'function':'minecraft:set_components','components':comp_item(iid)}]}
    if cnt!=1: e['functions'].append({'function':'minecraft:set_count','count':{'type':'minecraft:uniform','min':cnt[0],'max':cnt[1]}})
    if chance is not None: e['conditions']=[{'condition':'minecraft:random_chance','chance':chance}]
    return e
def LV(iid, chance, cnt=1):  # ванильный предмет без NBT
    e={'type':'minecraft:item','name':'minecraft:'+iid}
    if cnt!=1: e['functions']=[{'function':'minecraft:set_count','count':{'type':'minecraft:uniform','min':cnt[0],'max':cnt[1]}}]
    if chance is not None: e['conditions']=[{'condition':'minecraft:random_chance','chance':chance}]
    return e
def loot_table(entries):
    return {'type':'minecraft:entity','pools':[{'rolls':1,'conditions':[{'condition':'minecraft:killed_by_player'}],'entries':entries}]}
def white_entries(mob):
    e=[L('sword_t1',.03),L('axe_t1',.03),L('wand_t1',.03),L('shield_t1',.025),
       L('helm_t1',.05),L('chest_t1',.035),L('legs_t1',.04),L('boots_t1',.05),
       L('lake_ore',.18),L('bay_flower',.16),L('lake_iron',.08),L('flower_essence',.07),
       L('star_s',.08)]
    k=mob['key']
    if k=='boar': e+=[L('axe_t2l',.004),L('helm_t2p',.004),L('pork',.8)]
    if k=='slime': e+=[L('chest_t2m',.004),L('staff_t2m',.004)]
    if k=='drowner': e+=[L('sword_t2l',.004),L('scep_t2',.004),L('rec_living_gold',.008)]
    if k=='vor': e+=[L('hide',.3)]
    if k=='toplyak': e+=[L('flesh',.7)]
    if k=='reed': e+=[L('fiber',.5)]
    if k=='drowner': e+=[L('flesh',.6)]
    return e
def elite_entries(mob):
    e=[L('sword_t1',.05),L('axe_t1',.05),L('wand_t1',.05),L('shield_t1',.04),
       L('helm_t1',.08),L('chest_t1',.06),L('legs_t1',.065),L('boots_t1',.08),
       L('lake_ore',.20),L('bay_flower',.18),L('lake_iron',.12),L('flower_essence',.07),
       L('candle',.02),L('pearl',.025),L('star_s',.25),L('star_b',.06)]
    k=mob['key']
    theme={'overseer':['sword_t2l','helm_t2p','rec_sword_t2l','rec_helm_t2p','shard'],
           'keeper':['staff_t2m','chest_t2m','rec_staff_t2m','rec_chest_t2m','shard'],
           'shadow':['axe_t2l','scep_t2','rec_axe_t2l','rec_scep_t2','rec_living_gold','shard'],
           'captain':['sword_t2m','legs_t2p','rec_sword_t2m','rec_legs_t2p','rec_sword_t3','rec_chest_t3','shard'],
           'leviathan':['axe_t2m','chest_t2p','rec_axe_t2m','rec_chest_t2p','rec_axe_t3','rec_legs_t3']}
    for iid in theme.get(k,[]):
        ch=.02 if iid=='shard' else (.015 if iid.startswith('rec_') and not iid.endswith('_t3') else .006 if iid.endswith('_t3') else .015)
        e.append(L(iid,ch))
    if k=='leviathan': e+=[L('alloy',.01),L('living_gold',.01)]
    if k=='keeper': e+=[L('rec_living_gold',.02)]
    return e
def boss_entries(b):
    e=[L('star_s',.8,(2,4)),L('star_b',.35),L('alloy',.25),L('candle',.15),L('pearl',.15),
       L('shard',.4),L('sword_t2l',.003),L('staff_t2m',.003),L('axe_t2m',.003),
       L('sword_t3',.0006),L('staff_t3',.0006)]
    k=b['key']
    if k=='mage':   e+=[L('rec_living_gold',.11),L('staff_t3',.035),L('rec_staff_t3',.02),L('leg_boots',.008)]
    if k=='hybrid': e+=[L('sword_t3',.035),L('rec_chest_t3',.02),L('leg_chest',.008),L('rec_living_gold',.03)]
    if k=='phys':   e+=[L('axe_leg',.015),L('rec_axe_t3',.02),L('leg_legs',.008)]
    if k=='baron':  e+=[L('sword_leg',.01),L('rec_sword_t3',.02),L('leg_helm',.008),L('star_b',.15)]
    if k=='raid':   e+=[L('essence_fallen',1.0,(2,2)),L('leg_helm',.35),L('leg_chest',.35),L('leg_legs',.35),L('leg_boots',.35),
                        L('star_b',.5,(1,2)),L('alloy',.4),L('living_gold',.3),L('sword_leg',.01),
                        L('rec_helm_t3',.03),L('rec_legs_t3',.03),L('rec_boots_t3',.03)]
    return e
for mid,m in ALLMOBS.items():
    if mid<7: ent=white_entries(m)
    elif mid<21: ent=elite_entries(m)
    else: ent=boss_entries(m)
    J(f'data/minecraft/loot_table/entities/{m["et"]}.json', loot_table(ent))
# лут блоков-узлов (руда/цветы)
def block_loot(iid, extra=None):
    e=[L(iid,1.0)]
    if extra: e+=extra
    J(f'data/minecraft/loot_table/blocks/{iid}.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':e}]})
# (файлы блоков ниже именованы по ванильным блокам)
J('data/minecraft/loot_table/blocks/poppy.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('bay_flower',1.0)]}]})
J('data/minecraft/loot_table/blocks/dandelion.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('bay_flower',1.0),L('flower_essence',.08)]}]})
J('data/minecraft/loot_table/blocks/iron_ore.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('lake_ore',1.0,(1,2))]}]})
J('data/minecraft/loot_table/blocks/copper_ore.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('lake_ore',1.0,(1,2)),L('lake_iron',.12)]}]})

# ---------- спавн мобов/боссов ----------
VIS_GEAR={1:('stone_sword','leather_chestplate'),2:('stone_axe','chainmail_chestplate'),3:(None,None),
 4:(None,None),5:('iron_axe','leather_chestplate'),6:('trident','None'),7:('crossbow','iron_chestplate'),
 8:('splash_potion','None'),9:('stone_sword','chainmail_chestplate'),10:('iron_sword','iron_chestplate'),11:('iron_axe','chainmail_chestplate')}
def spawn_fn(mid, point=None):
    m=ALLMOBS[mid]; boss=mid>=21
    key=m['key']
    if point is None and boss: point=BOSS_PTS[key]
    if point: x,y,z=point
    else: x,y,z=0,70,0
    col='red' if boss or m.get('elite') else 'white'
    star='⭐ ' if m.get('elite') else ('👑 ' if boss else '')
    namej=J_({'text':f"Lv{m['lvl']} {star}{m['name']}",'color':col,'bold':boss})
    gear=VIS_GEAR.get(mid,(None,None))
    hand='{id:"minecraft:%s",Count:1b}'%gear[0] if gear[0] else '{}'
    chest='{id:"minecraft:%s",Count:1b}'%gear[1] if gear[1] and gear[1]!='None' else '{}'
    sy=''
    if key=='slime': sy=',Size:1'
    tags='e2_mob,e2_boss,e2_boss_%s'%key if boss else (('e2_mob,e2_elite' if m.get('elite') else 'e2_mob,e2_white')+',e2pt_'+key)
    tags+=',e2_new'
    uniq='e2_new'
    arm=''
    if m['et'] in ('zombie','wither_skeleton','zombie_villager','skeleton','stray','bogged'):
        _helm='iron_helmet' if (boss or m.get('elite')) else 'leather_helmet'
        arm=f",ArmorItems:[{{}},{{}},{{}},{{id:\"minecraft:{_helm}\",Count:1b}}]"
    lines=[]
    lines.append(f"execute at @e[tag=e2_drop_{key},limit=1] run summon minecraft:{m['et']} ~ ~1 ~ {{CustomName:'{namej}',CustomNameVisible:1b,Silent:1b,NoAI:0b,active_effects:[{{id:\"minecraft:fire_resistance\",duration:-1,show_particles:0b}}],PersistenceRequired:1b,Tags:[\"e2_tmp\",{','.join(chr(34)+t+chr(34) for t in tags.split(','))}]{sy}{arm}}}")
    lines.append(f"execute as @e[tag={uniq},limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10")
    lines.append(f"execute as @e[tag={uniq},limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10")
    lines.append(f"execute as @e[tag={uniq},limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10")
    for attr,val in [('minecraft:max_health',m['hp']),('minecraft:attack_damage',m['pd']),('minecraft:armor',m['arm']),('minecraft:knockback_resistance',1),('minecraft:follow_range',32),
                     ('minecraft:movement_speed',str(m['spd'])),('minecraft:scale',m['scale'])]:
        lines.append(f"execute as @e[tag={uniq},limit=1] run attribute @s {attr} base set {val}")
    lines.append(f"execute as @e[tag={uniq},limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp {m['hp']}")
    lines.append(f"execute store result score @e[tag={uniq},limit=1] e2_typeid run scoreboard players set #v e2_tmp {mid}")
    lines.append(f"execute store result score @e[tag={uniq},limit=1] e2_mlvl run scoreboard players set #v e2_tmp {m['lvl']}")
    pass
    lines.append(f"execute as @e[tag={uniq},limit=1] run function eiv2:combat/nameplate_prep")
    lines.append(f"execute as @e[tag={uniq},limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp {m['hp']*10}")
    lines.append("tag @e[tag=e2_new] remove e2_new")
    lines.append("# init по уникальному тегу завершена")
    if boss:
        lines.append(f"scoreboard players set #alive_{key} e2_state 1")
        lines.append(f"scoreboard players set #bage_{key} e2_state 0")
        lines.append(f"scoreboard players set #t_{key} e2_state {m['resp']}")
        lines.append('bossbar set e2_bossbar visible true')
        lines.append(f'bossbar set e2_bossbar name {{"text":"{m["name"]}","color":"red","bold":true}}')
        lines.append(f'execute at @e[tag=e2_drop_{key},limit=1] run bossbar set e2_bossbar players @a[distance=..60]')
        lines.append('execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100')
        lines.append(f'execute at @e[tag=e2_drop_{key},limit=1] run tellraw @a[distance=..80] {{"text":"⚔ Появился босс: {m["name"]} (Lv{m["lvl"]})","color":"red","bold":true}}')
        lines.append(f'playsound minecraft:entity.{m["et"]}.ambient master @a[distance=..60] {x} {y} {z}')
        lines.insert(0, f'execute if entity @e[tag=e2_boss_{key}] run return 0')
        lines.append(f'kill @e[tag=e2_drop_{key}]')
        F(f'boss/land_{key}', '\n'.join(lines))
        F(f'boss/spawn_{key}', '\n'.join([f'summon minecraft:armor_stand {x} {y+40} {z} {{Tags:["e2_dropmark","e2_drop_{key}"],Invisible:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,DisabledSlots:127}}', f'schedule function eiv2:boss/land_{key} 60t']))
    else:
        lines.append(f'kill @e[tag=e2_drop_{key}]')
        F(f'mob/land_{key}', '\n'.join(lines))
        F(f'mob/spawn_{key}', '\n'.join([f'summon minecraft:armor_stand {x} {y+40} {z} {{Tags:["e2_dropmark","e2_drop_{key}"],Invisible:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,DisabledSlots:127}}', f'schedule function eiv2:mob/land_{key} 60t']))
for mid in list(MOBS.keys()): spawn_fn(mid)
for mid in list(BOSSES.keys()): spawn_fn(mid)

# ---------- заточка (функции по предметам) ----------
ENH_CHANCE=[85,78,70,60,50,42,34,26,18,12]
ENH_COST=lambda l: 10+15*l
for iid,it in ITEMS.items():
    if it['kind'] in ('mat',) or iid=='shield_t1': continue
    lines=['# %s: caller задал #el #roll; успех ставит #succeed'%iid,'scoreboard players set #succeed e2_tmp 0']
    for lvl in range(10):
        ch=ENH_CHANCE[lvl]
        lines.append(f'execute if score #el e2_tmp matches {lvl} if score #roll e2_tmp matches ..{ch} run item replace entity @s weapon.mainhand with {give_str(iid,lvl+1)}')
        lines.append(f'execute if score #el e2_tmp matches {lvl} if score #roll e2_tmp matches ..{ch} run scoreboard players set #succeed e2_tmp 1')
    F(f'enhance/{iid}', '\n'.join(lines))
print('part2: items',len(ITEMS),'loot tables + spawns + enhance written')

# ---------- мета: пак, теги, тип урона ----------
J('pack.mcmeta', {'pack':{'pack_format':61,'description':'Эйвара II — локация 1: Портовый город'}})
J('data/minecraft/tags/function/load.json', {'values':['eiv2:main_load']})
J('data/minecraft/tags/function/tick.json', {'values':['eiv2:main_tick']})
J('data/eiv2/advancement/boot_tick.json',{'criteria':{'tick':{'trigger':'minecraft:tick'},'inv':{'trigger':'minecraft:inventory_changed'}},'requirements':[['tick'],['inv']],'rewards':{'function':'eiv2:boot'}})
J('data/eiv2/damage_type/magic.json', {'message_id':'magic_eiv2','exhaustion':0.1,'scaling':'when_caused_by_living_non_player','death_message_type':'default','effects':'hurt','damage_type_tags':['eiv2:magic_dmg']})
J('data/eiv2/tags/damage_type/magic_dmg.json', {'values':['eiv2:magic','minecraft:magic','minecraft:indirect_magic','minecraft:sonic_boom','minecraft:fireball','minecraft:wither_skull']})

# ---------- load / tick ----------
OBJ=['e2_lvl','e2_xp','e2_need','e2_money','e2_cls','e2_state','e2_tmp','e2_mlvl','e2_mtype','e2_typeid','e2_bossdmg',
     'e2_ph','e2_marm','e2_gres','e2_qstage','e2_qprog','e2_qneed','e2_recipes','e2_raidkills','e2_bk','e2_hpd','e2_mhpd','e2_heal100','e2_heal10','e2_healw','e2_healf','e2_hx','e2_hy','e2_hz','e2_hintcd','e2_loadid','e2_lasthp','e2_hflash','e2_ghp','e2_vrem','e2_swing','e2_side','e2_rega','e2_wdp','e2_wdm','e2_wcrit','e2_wvamp','e2_wtag','e2_pend','e2_hst','e2_mhp10','e2_sat10','e2_food','e2_fcd','e2_vflag','e2_mhpdisp']
load=[
 'setworldspawn 991 70 178']
for o in OBJ: load.append('scoreboard objectives add %s dummy'%o)
load.append('scoreboard objectives modify e2_side displayname {"text":"⚔ Задания","color":"gold","bold":true,"italic":false}')
load.append('scoreboard objectives setdisplay sidebar e2_side')
for _i in range(1,6):
    load.append(f'team add e2q{_i}')
    load.append(f'team join e2q{_i} #q{_i}')
    load.append(f'scoreboard players set #q{_i} e2_side {6-_i}')
load.append('scoreboard objectives add e2_trig trigger')
load.append('scoreboard objectives add e2_rc minecraft.used:minecraft.carrot_on_a_stick')
for bk in ['mage','hybrid','phys','baron','raid']:
    load.append('scoreboard objectives add e2_pit_'+bk+' dummy')
load+=['bossbar add e2_bossbar {"text":"Эйвара II","color":"red"}',
 'bossbar set e2_bossbar max 100','bossbar set e2_bossbar style progress','bossbar set e2_bossbar visible false',
 'scoreboard players set #c3 e2_tmp 3','scoreboard players set #c5 e2_tmp 5','scoreboard players set #c10 e2_tmp 10',
 'scoreboard players set #c75 e2_tmp 75','scoreboard players set #c100 e2_tmp 100','scoreboard players set #c40 e2_tmp 40',
 'scoreboard players set #gt e2_state 0',
 'scoreboard players add #loadn e2_state 1',
 'bossbar add eiv2:quest {"text":"","italic":false}',
 'bossbar set eiv2:quest visible false',
 'execute unless entity @e[tag=e2_npc] run function eiv2:setup',
 'schedule function eiv2:loop_fast 10t replace',
 'schedule function eiv2:sess_pulse 10t replace',
 'schedule function eiv2:welcome 40t',
 'scoreboard players set #hb_sess e2_state 0','scoreboard players set #hb_tick e2_state 0','scoreboard players set #hb_drv e2_state 0','scoreboard players set #hb_loop e2_state 0',
 'function eiv2:load_reset']
F('main_load','\n'.join(load))
F('setup','\n'.join(['function eiv2:gather/init']+[f'scoreboard players set #alive_{k} e2_state 0' for k in ('mage','hybrid','phys','baron','raid')]+[f'scoreboard players set #{p}_{k} e2_state 0' for k in ('mage','hybrid','phys','baron','raid') for p in ('ph','ph1','ph2','enr','ab')]+['scoreboard players set #shstage e2_state 0','scoreboard players set #shield_up e2_state 0','scoreboard players set #ab2_baron e2_state 0','scoreboard players set #t_mage e2_state 8','scoreboard players set #t_hybrid e2_state 14','scoreboard players set #t_phys e2_state 20','scoreboard players set #t_baron e2_state 30','scoreboard players set #t_raid e2_state 40']))
F('main_tick','\n'.join([
 'execute unless score #loadn e2_state matches 1.. run function eiv2:main_load',
 'execute unless score #loopn e2_state matches 1.. run schedule function eiv2:loop_fast 1t',
 'scoreboard players add #hb_tick e2_state 1',
 'scoreboard players add #tickn e2_state 1',
 'scoreboard players add #gt e2_state 1',
 'execute if score #gt e2_state matches 20.. run scoreboard players set #gt e2_state 0',
 'execute as @a at @s run function eiv2:player/tick',
 'execute if score #gt e2_state matches 0 run function eiv2:boss/labels',
 'execute if score #gt e2_state matches 8 unless score #spmode e2_state matches 1 run function eiv2:spawner/tick_a',
 'execute if score #gt e2_state matches 12 unless score #spmode e2_state matches 1 run function eiv2:spawner/tick_b',
 'execute if score #gt e2_state matches 16 run function eiv2:npc/ensure',
 'execute if score #gt e2_state matches 16 run function eiv2:gather/tick',
 'execute if score #gt e2_state matches 16 run kill @e[type=#minecraft:monsters,tag=!e2_mob,tag=!e2_npc,x=900,y=40,z=120,dx=200,dy=70,dz=140]',
 'function eiv2:boss/tick_all',
 'execute if score #gt e2_state matches 0 run function eiv2:npc/tick20']))
F('main_driver','\n'.join(['scoreboard players set #drvdead e2_tmp 1','scoreboard players add #hb_drv e2_state 1','function eiv2:main_tick']))
F('sess_pulse','\n'.join(['scoreboard players add #hb_sess e2_state 1','schedule function eiv2:sess_pulse 10t replace']))
F('welcome','title @a title {"text":"EIVARA II v49","color":"gold","bold":true}\ntellraw @a [{"text":"[EIV2] v49 LOAD OK","color":"green"}]')
F('load','function eiv2:main_load')
F('tick','function eiv2:main_tick')
F('boot','\n'.join([
 'advancement revoke @s only eiv2:boot_tick',
 'execute unless score #loadn e2_state matches 1.. run function eiv2:main_load',
 'execute unless score #hb_sess e2_state matches 0.. run scoreboard players set #hb_sess e2_state 0',
 'execute unless score #hb_tick e2_state matches 0.. run scoreboard players set #hb_tick e2_state 0',
 'execute unless score #hb_drv e2_state matches 0.. run scoreboard players set #hb_drv e2_state 0',
 'execute unless score #hb_loop e2_state matches 0.. run scoreboard players set #hb_loop e2_state 0',
 'execute unless score #bs_prev e2_state matches 0.. run scoreboard players set #bs_prev e2_state 0',
 'execute unless score #bt_prev e2_state matches 0.. run scoreboard players set #bt_prev e2_state 0',
 'execute unless score #bd_prev e2_state matches 0.. run scoreboard players set #bd_prev e2_state 0',
 'execute unless score #bl_prev e2_state matches 0.. run scoreboard players set #bl_prev e2_state 0',
 'scoreboard players add #bcnt e2_state 1',
 'execute if score #bcnt e2_state matches 20.. run scoreboard players set #bcnt e2_state 0',
 'execute if score #bcnt e2_state matches 0 run function eiv2:boot/watchdog']))
F('boot/watchdog','\n'.join([
 'scoreboard players operation #bs_sess e2_state = #hb_sess e2_state',
 'execute if score #bs_sess e2_state = #bs_prev e2_state run scoreboard players add #bs_wait e2_state 1',
 'execute unless score #bs_sess e2_state = #bs_prev e2_state run scoreboard players set #bs_wait e2_state 0',
 'scoreboard players operation #bs_prev e2_state = #bs_sess e2_state',
 'execute if score #bs_wait e2_state matches 30.. run function eiv2:main_load',
 'execute if score #bs_wait e2_state matches 30.. run scoreboard players set #bs_wait e2_state 0',
 'scoreboard players operation #bt_cur e2_state = #hb_tick e2_state',
 'scoreboard players operation #bd_cur e2_state = #hb_drv e2_state',
 'execute if score #bt_cur e2_state = #bt_prev e2_state if score #bd_cur e2_state = #bd_prev e2_state run scoreboard players add #bt_wait e2_state 1',
 'execute unless score #bt_cur e2_state = #bt_prev e2_state run scoreboard players set #bt_wait e2_state 0',
 'execute unless score #bd_cur e2_state = #bd_prev e2_state run scoreboard players set #bt_wait e2_state 0',
 'scoreboard players operation #bt_prev e2_state = #bt_cur e2_state',
 'scoreboard players operation #bd_prev e2_state = #bd_cur e2_state',
 'execute if score #bt_wait e2_state matches 10.. run scoreboard players set #bt_wait e2_state 0',
 'execute if score #bt_wait e2_state matches 10.. run scoreboard players set #bt_wait e2_state 0',
 'scoreboard players operation #bl_cur e2_state = #hb_loop e2_state',
 'execute if score #bl_cur e2_state = #bl_prev e2_state run scoreboard players add #bl_wait e2_state 1',
 'execute unless score #bl_cur e2_state = #bl_prev e2_state run scoreboard players set #bl_wait e2_state 0',
 'scoreboard players operation #bl_prev e2_state = #bl_cur e2_state',
 'execute if score #bl_wait e2_state matches 30.. run schedule function eiv2:loop_fast 1t replace',
 'execute if score #bl_wait e2_state matches 30.. run scoreboard players set #bl_wait e2_state 0']))

# ---------- игрок ----------
NEEDTAB={1:120,2:300,3:600,4:1000}  # своя таблица e2 (кап 12)
CARROT_NBT='[minecraft:custom_data={e2_menu:1b},minecraft:custom_name=\'{"text":"Меню Эйвары","color":"yellow"}\',minecraft:lore=[\'{"text":"ПКМ рядом с NPC","color":"gray"}\']]'
F('player/init','\n'.join([
 'scoreboard players set @s e2_lvl 1','scoreboard players set @s e2_xp 0','scoreboard players set @s e2_need %d'%NEEDTAB[1],
 'scoreboard players set @s e2_money 50','scoreboard players set @s e2_cls 0','scoreboard players set @s e2_qstage 0',
 'scoreboard players set @s e2_qprog 0','scoreboard players set @s e2_qneed 0','scoreboard players set @s e2_recipes 0',
 'scoreboard players set @s e2_raidkills 0','scoreboard players set @s e2_pend 0','scoreboard players set @s e2_hst 0','scoreboard players set @s e2_fcd 0','scoreboard players set @s e2_vflag 0','scoreboard players set @s e2_mhpdisp 20','scoreboard players set @s e2_mtype 0','scoreboard players set @s e2_bk 0','scoreboard players set @s e2_pit_mage 0','scoreboard players set @s e2_pit_hybrid 0','scoreboard players set @s e2_pit_phys 0','scoreboard players set @s e2_pit_baron 0','scoreboard players set @s e2_pit_raid 0','scoreboard players set @s e2_vrem 0','scoreboard players set @s e2_vshow 0',
 'attribute @s minecraft:max_health base set 20',
 'gamemode survival @s','spawnpoint @s 991 71 178','tp @s 991 71 178',
 'give @s minecraft:carrot_on_a_stick'+CARROT_NBT+' 1',
 'give @s '+give_str('bread2',0,6),
 'tellraw @s [{"text":"⚓ Эйвара II: Портовый город","color":"gold","bold":true}]',
 'tellraw @s [{"text":"ПКМ по груди NPC. v49 · diag: /trigger e2_trig set 200","color":"gray"}]',
 'playsound minecraft:ui.button.click master @s']))
lines=['execute if score @s e2_xp < @s e2_need run return 0',
 'scoreboard players operation @s e2_xp -= @s e2_need',
 'scoreboard players add @s e2_lvl 1']
for l in range(2,13):
    lines.append(f'execute if score @s e2_lvl matches {l} run scoreboard players set @s e2_need {NEEDTAB.get(l,2000000000)}')
lines+=['scoreboard players operation #hp e2_tmp = @s e2_lvl',
 'scoreboard players operation #hp e2_tmp -= #c1 e2_tmp',
 'scoreboard players operation #hp e2_tmp *= #c3 e2_tmp',
 'scoreboard players operation #hp e2_tmp += #c20 e2_tmp',
 'scoreboard players operation #hp e2_tmp += @s e2_ghp',
 'execute store result storage e2:tmp hp int 1 run scoreboard players get #hp e2_tmp',
 'function eiv2:player_sethp with storage e2:tmp',
 'execute store result entity @s Health float 1 run scoreboard players get #hp e2_tmp',
 'tellraw @s [{"text":"⬆ Новый уровень: ","color":"gold"},{"score":{"name":"@s","objective":"e2_lvl"},"color":"gold","bold":true}]',
 'playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1',
 'particle minecraft:happy_villager ~ ~1 ~ 0.5 0.5 0.5 0.1 24',
 'function eiv2:player/levelup_check']
F('player/levelup_check','\n'.join(lines))
F('player/gain_xp','$scoreboard players add @s e2_xp $(amt)\nfunction eiv2:player/levelup_check')
F('player/gain_money','$scoreboard players add @s e2_money $(amt)')
F('player/reward','\n'.join([
 '$scoreboard players add @s e2_xp $(xp)','$scoreboard players add @s e2_money $(money)',
 'function eiv2:player/levelup_check','tag @s add e2_killer',
 '$execute store result storage e2:tmph xp int 1 run scoreboard players set #hx e2_tmp $(xp)',
 '$execute store result storage e2:tmph money int 1 run scoreboard players set #hm e2_tmp $(money)',
 'scoreboard players operation #hx e2_tmp /= #c2 e2_tmp',
 'scoreboard players operation #hm e2_tmp /= #c2 e2_tmp',
 'execute store result storage e2:tmph xp int 1 run scoreboard players get #hx e2_tmp',
 'execute store result storage e2:tmph money int 1 run scoreboard players get #hm e2_tmp',
 'execute as @a[distance=..32,limit=10,sort=nearest] unless entity @s[tag=e2_killer] run function eiv2:player/reward_half with storage e2:tmph',
 'tag @s remove e2_killer']))
F('player/reward_half','$scoreboard players add @s e2_xp $(xp)\n$scoreboard players add @s e2_money $(money)\nfunction eiv2:player/levelup_check')
F('player_sethp','$attribute @s minecraft:max_health base set $(hp)')
# constants c1,c2,c4,c20
load_extra=['scoreboard players set #c1 e2_tmp 1','scoreboard players set #c2 e2_tmp 2','scoreboard players set #c4 e2_tmp 4','scoreboard players set #c20 e2_tmp 20','gamerule doDaylightCycle false','time set day','weather clear 1000000','difficulty normal','gamerule doMobSpawning false','gamerule doFireTick false','gamerule naturalRegeneration false','data modify storage e2:hud heal set value 0.0']
_t=open(os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')).read()
_t=_t.replace('scoreboard players set #c3 e2_tmp 3', 'scoreboard players set #c3 e2_tmp 3\n'+'\n'.join(load_extra))
open(os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction'),'w').write(_t)

gear=['scoreboard players set @s e2_marm 0','scoreboard players set @s e2_gres 0','scoreboard players set @s e2_ghp 0']
for slot in (103,102,101,100,-106):
    gear.append(f'execute store result score #g e2_tmp run data get entity @s Inventory[{{Slot:{slot}b}}].components."minecraft:custom_data".e2_marm 1')
    gear.append('scoreboard players operation @s e2_marm += #g e2_tmp')
    gear.append(f'execute store result score #g e2_tmp run data get entity @s Inventory[{{Slot:{slot}b}}].components."minecraft:custom_data".e2_res 1')
    gear.append('scoreboard players operation @s e2_gres += #g e2_tmp')
    gear.append(f'execute store result score #g e2_tmp run data get entity @s Inventory[{{Slot:{slot}b}}].components."minecraft:custom_data".e2_hp 1')
    gear.append('scoreboard players operation @s e2_ghp += #g e2_tmp')
gear+=['execute store result score #hdp e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_dp 1',
 'execute store result score #hdm e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_dm 1',
 'execute store result score #hv e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_vamp 1',
 'execute store result score #hc e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_crit 1',
 'execute store result score #ht e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_tag 1',
 'scoreboard players operation @s e2_wdp = #hdp e2_tmp',
 'scoreboard players operation @s e2_wdm = #hdm e2_tmp',
 'scoreboard players operation @s e2_wvamp = #hv e2_tmp',
 'scoreboard players operation @s e2_wcrit = #hc e2_tmp',
 'scoreboard players operation @s e2_wtag = #ht e2_tmp',
 'scoreboard players operation @s e2_heal100 = #hdp e2_tmp',
 'scoreboard players operation @s e2_heal100 += #hdm e2_tmp',
 'scoreboard players operation @s e2_heal100 *= #hv e2_tmp',
 'scoreboard players operation @s e2_heal100 /= #c10 e2_tmp',
 'execute store result storage e2:hud heal float 0.01 run scoreboard players get @s e2_heal100']
F('player/gear_stats','\n'.join(gear))
F('player/gap_aura','\n'.join([
 'scoreboard players set #ml e2_tmp 0',
 'execute store result score #ml e2_tmp run scoreboard players get @e[tag=e2_mob,sort=nearest,limit=1,distance=..6] e2_mlvl',
 'scoreboard players operation #gap e2_tmp = #ml e2_tmp',
 'scoreboard players operation #gap e2_tmp -= @s e2_lvl',
 'scoreboard players operation #gap e2_tmp -= #c3 e2_tmp',
 'execute if score #gap e2_tmp matches 4.. run effect give @s minecraft:weakness 2 3 true',
 'execute if score #gap e2_tmp matches 3 run effect give @s minecraft:weakness 2 2 true',
 'execute if score #gap e2_tmp matches 2 run effect give @s minecraft:weakness 2 1 true',
 'execute if score #gap e2_tmp matches 1 run effect give @s minecraft:weakness 2 0 true']))
F('player/tick','\n'.join([
 'execute unless score @s e2_loadid = #loadn e2_state run function eiv2:player/reset',
 'execute unless score @s e2_lvl matches 1.. run function eiv2:player/init',
 'execute store result score @s e2_ph run data get entity @s Health 10',
 'execute if score @s e2_hst matches 2.. run scoreboard players remove @s e2_hst 1',
 'execute if score @s e2_hst matches 1 run function eiv2:combat/heal_done',
 'execute if score @s e2_hst matches 1 run scoreboard players set @s e2_hst 0',
 'execute if score @s e2_pend matches 100.. unless score @s e2_hst matches 1.. run function eiv2:combat/heal_apply',
 'execute if score @s e2_ph matches 1.. run function eiv2:player/regen_food',
 'execute if score @s e2_rc matches 1.. run function eiv2:npc/interact',
 'execute if score @s e2_rc matches 1.. run scoreboard players set @s e2_rc 0',
 'execute if score @s e2_trig matches 1.. run function eiv2:admin/menu',
 'execute if score @s e2_trig matches 1.. run scoreboard players set @s e2_trig 0',
 'execute if score #gt e2_state matches 0 run function eiv2:player/tick20',
 'execute if score #gt e2_state matches 4 run function eiv2:player/recipe_scan',
   'execute if score @s e2_hintcd matches 1.. run scoreboard players remove @s e2_hintcd 1']))
F('player/reset','\n'.join(['title @s title {"text":"EIVARA II v49","color":"gold","bold":true}','tellraw @s [{"text":"EIV2 v49: пак активен. Диагностика: /trigger e2_trig set 200","color":"green"}]','clear @s','function eiv2:player/init','scoreboard players set @s e2_hintcd 0','scoreboard players operation @s e2_loadid = #loadn e2_state']))
F('player/tick20','\n'.join([
 'function eiv2:player/gear_stats',
 'function eiv2:player/gap_aura',
 'attribute @s minecraft:attack_speed base set 1024',
 'scoreboard players operation @s e2_tmp = @s e2_lvl',
 'scoreboard players operation @s e2_tmp -= #c1 e2_tmp',
 'scoreboard players operation @s e2_tmp *= #c3 e2_tmp',
 'scoreboard players operation @s e2_tmp += #c20 e2_tmp',
 'scoreboard players operation @s e2_tmp += @s e2_ghp',
 'execute store result storage e2:tmph hp int 1 run scoreboard players get @s e2_tmp',
 'scoreboard players operation @s e2_mhpdisp = @s e2_tmp',
 'function eiv2:player_sethp with storage e2:tmph',
 'scoreboard players operation @s e2_mhpd = @s e2_mhpdisp',
 'scoreboard players operation @s e2_mhp10 = @s e2_mhpdisp',
 'scoreboard players operation @s e2_mhp10 *= #c10 e2_tmp',
 'execute store result score @s e2_sat10 run data get entity @s saturationLevel 10',
 'execute store result score @s e2_food run data get entity @s foodLevel 1',
 'execute store result score @s e2_ph run data get entity @s Health 10',
 'scoreboard players operation @s e2_tmp = @s e2_mhp10',
 'scoreboard players operation @s e2_tmp /= #c2 e2_tmp',
 'execute if score @s e2_ph matches 1.. run scoreboard players operation @s e2_pend += @s e2_tmp',
 'execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig',
 'scoreboard players operation #mt e2_tmp = @s e2_mhpdisp',
 'scoreboard players operation #mt e2_tmp *= #c10 e2_tmp',
 'scoreboard players operation #over e2_tmp = @s e2_ph',
 'scoreboard players operation #over e2_tmp -= #mt e2_tmp',
 'execute store result storage e2:ovx v double 0.1 run scoreboard players get #over e2_tmp',
 'execute if score #over e2_tmp matches 1.. run function eiv2:player/clamp_over with storage e2:ovx',
 'execute at @s as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..7] run function eiv2:gui_draw']))
F('admin/menu','\n'.join([
 'execute if score @s e2_trig matches 1 run effect give @s minecraft:instant_health 1 4 true',
 'execute if score @s e2_trig matches 1 run effect give @s minecraft:saturation 1 10 true',
 'execute if score @s e2_trig matches 2 run give @s '+give_str('star_s',0,3),
 'execute if score @s e2_trig matches 2 run give @s '+give_str('star_b',0,1),
 'execute if score @s e2_trig matches 3 run scoreboard players add @s e2_money 500',
 'execute if score @s e2_trig matches 4 run tp @s 991 71 178',
 'execute if score @s e2_trig matches 5 run function eiv2:boss/spawn_mage',
 'execute if score @s e2_trig matches 6 run scoreboard players set @s e2_lvl 8',
 'execute if score @s e2_trig matches 100 run function eiv2:npc/ensure',
 'execute if score @s e2_trig matches 101 run function eiv2:admin/give',
 'execute if score @s e2_trig matches 200 run function eiv2:admin/diag',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_elder,type=minecraft:zombie_villager] run tellraw @s [{"text":"DIAG нет тела: elder","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_elder] run tellraw @s [{"text":"DIAG нет текста: elder","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_merchant,type=minecraft:zombie_villager] run tellraw @s [{"text":"DIAG нет тела: merchant","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_merchant] run tellraw @s [{"text":"DIAG нет текста: merchant","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_trainer,type=minecraft:zombie_villager] run tellraw @s [{"text":"DIAG нет тела: trainer","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_trainer] run tellraw @s [{"text":"DIAG нет текста: trainer","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_smith,type=minecraft:zombie_villager] run tellraw @s [{"text":"DIAG нет тела: smith","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_smith] run tellraw @s [{"text":"DIAG нет текста: smith","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_crafter,type=minecraft:zombie_villager] run tellraw @s [{"text":"DIAG нет тела: crafter","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_crafter] run tellraw @s [{"text":"DIAG нет текста: crafter","color":"red"}]',
 'execute if score @s e2_trig matches 100 if entity @e[tag=e2_elder,type=minecraft:zombie_villager] if entity @e[tag=e2_text_elder] run tellraw @s [{"text":"DIAG: NPC-комплект Ульрика на месте","color":"green"}]',
 'execute if score @s e2_trig matches 0 run tellraw @s [{"text":"Админ: /trigger e2_trig set 1=хил 2=звёзды 3=+500 монет 4=ТФ на площадь 5=спавн маг-босса 6=ур.8 101=все мечи","color":"gray"}]']))
print('part3a done')

# ---------- бой ----------
F('combat/hurt_entity','tag @s add e2_atk\nexecute as @e[tag=e2_mob,sort=nearest,limit=1,distance=..8] run function eiv2:combat/hit\ntag @s remove e2_atk')
_np=['execute store result score #chp e2_tmp run data get entity @s Health 10','execute if score #chp e2_tmp = @s e2_lasthp run return 0','scoreboard players operation @s e2_lasthp = #chp e2_tmp','data remove storage e2:tmpname name','data remove storage e2:tmpname c','execute store result storage e2:tmpname lvl int 1 run scoreboard players get @s e2_mlvl',
     'execute store result storage e2:tmpname hp int 1 run data get entity @s Health 1',
     'execute store result storage e2:tmpname max int 1 run attribute @s minecraft:max_health get']
for _mid,_m in sorted(ALLMOBS.items()):
    _np.append(f'execute if score @s e2_typeid matches {_mid} run data modify storage e2:tmpname name set value "{_m["name"]}"')
    _cc='red' if _mid>=21 else ('gold' if _m.get('elite') else 'white')
    _np.append(f'execute if score @s e2_typeid matches {_mid} run data modify storage e2:tmpname c set value "{_cc}"')
_np.append('function eiv2:combat/nameplate with storage e2:tmpname')
F('combat/nameplate_prep','\n'.join(_np))
F('combat/nameplate','''$data modify entity @s CustomName set value '{"text":"Lv$(lvl) ","extra":[{"text":"$(name)","color":"$(c)"},{"text":" ❤$(hp)/$(max)","color":"red"}]}' ''')
def summon_inline(et,hp,pd,arm,spd,scale,typid,lvl,extra_tags=''):
    tg='"e2csum","e2_mob"'+extra_tags
    return [f'summon minecraft:{et} ~ ~ ~ {{Tags:[{tg}],PersistenceRequired:1b,Silent:1b,NoAI:0b,active_effects:[{{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}}]}}',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:max_health base set {hp}',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:attack_damage base set {pd}',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:armor base set {arm}',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:knockback_resistance base set 1',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:follow_range base set 32',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:movement_speed base set {spd}',
      f'execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:scale base set {scale}',
      f'execute as @e[tag=e2csum,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp {hp}',
      f'execute store result score @e[tag=e2csum,limit=1] e2_typeid run scoreboard players set #v e2_tmp {typid}',
      f'execute store result score @e[tag=e2csum,limit=1] e2_mlvl run scoreboard players set #v e2_tmp {lvl}',
      f'execute as @e[tag=e2csum,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10',
      f'execute as @e[tag=e2csum,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10',
      f'execute as @e[tag=e2csum,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10',
      'execute as @e[tag=e2csum,limit=1] run function eiv2:combat/nameplate_prep',
      f'execute as @e[tag=e2csum,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp {hp*10}',
      'tag @e[tag=e2csum,limit=1] remove e2csum']
F('combat/captain_summon', '\n'.join(['scoreboard players set @s e2_tmp 1',
  'tellraw @a[distance=..20] [{"text":"Капитан зовёт утопленников!","color":"red"}]']+summon_inline('drowned',22,3,1,0.26,1.0,6,4)+summon_inline('drowned',22,3,1,0.26,1.0,6,4)))
F('combat/hit','\n'.join([
 'scoreboard players set #swept e2_tmp 0',
 'execute if score @a[tag=e2_atk,limit=1] e2_swing = #tickn e2_state run scoreboard players set #swept e2_tmp 1',
 'execute unless score @a[tag=e2_atk,limit=1] e2_swing = #tickn e2_state run scoreboard players operation @a[tag=e2_atk,limit=1] e2_swing = #tickn e2_state',
 'execute store result score @a[tag=e2_atk,limit=1] e2_mlvl run scoreboard players get @s e2_mlvl',
 'execute store result score @a[tag=e2_atk,limit=1] e2_mtype run scoreboard players get @s e2_typeid',
 'scoreboard players operation #wdp e2_tmp = @a[tag=e2_atk,limit=1] e2_wdp',
 'scoreboard players operation #wdm e2_tmp = @a[tag=e2_atk,limit=1] e2_wdm',
 'scoreboard players operation #wcrit e2_tmp = @a[tag=e2_atk,limit=1] e2_wcrit',
 'scoreboard players operation #wvamp e2_tmp = @a[tag=e2_atk,limit=1] e2_wvamp',
 'scoreboard players operation #wtag e2_tmp = @a[tag=e2_atk,limit=1] e2_wtag',
 'execute store result score #curhp e2_tmp run data get entity @s Health 10',
 'scoreboard players operation #expd e2_tmp = #wdp e2_tmp',
 'scoreboard players operation #expd e2_tmp += #wdm e2_tmp',
 'scoreboard players set #dealt e2_tmp 0',
 'scoreboard players set #fixf e2_tmp 0',
 'execute if score @s e2_lasthp matches 1.. if score #curhp e2_tmp matches 1.. if score #expd e2_tmp matches 1.. run scoreboard players operation #dealt e2_tmp = @s e2_lasthp',
 'execute if score #dealt e2_tmp matches 1.. run scoreboard players operation #dealt e2_tmp -= #curhp e2_tmp',
 'execute if score #dealt e2_tmp > #expd e2_tmp run scoreboard players set #fixf e2_tmp 1',
 'execute if score #fixf e2_tmp matches 1 run scoreboard players operation #curhp e2_tmp = @s e2_lasthp',
 'execute if score #fixf e2_tmp matches 1 run scoreboard players operation #curhp e2_tmp -= #expd e2_tmp',
 'execute if score #fixf e2_tmp matches 1 run execute store result entity @s Health float 0.1 run scoreboard players get #curhp e2_tmp',
 'execute if score #swept e2_tmp matches 1 if score @s e2_lasthp matches 1.. run execute store result entity @s Health float 0.1 run scoreboard players get @s e2_lasthp',
 'execute if score #swept e2_tmp matches 1 run return 0',
 'execute if entity @s[tag=e2_boss] run scoreboard players operation @a[tag=e2_atk,limit=1] e2_bossdmg += #wdp e2_tmp',
 'execute if entity @s[tag=e2_boss] run scoreboard players operation @a[tag=e2_atk,limit=1] e2_bossdmg += #wdm e2_tmp',
 'execute store result score #roll e2_tmp run random value 1..100',
 'execute if score #roll e2_tmp <= #wcrit e2_tmp run function eiv2:combat/crit',
 'execute store result score #roll2 e2_tmp run random value 1..100',
 'execute if score #wtag e2_tmp matches 1.. if score #roll2 e2_tmp <= #wtag e2_tmp run function eiv2:combat/taghit',
 'scoreboard players operation #heal e2_tmp = #wdp e2_tmp',
 'scoreboard players operation #heal e2_tmp += #wdm e2_tmp',
 'scoreboard players operation #heal e2_tmp *= #wvamp e2_tmp',
 'scoreboard players operation #heal e2_tmp /= #c10 e2_tmp',
 '# vamp: #heal в сотых HP -> pend игрока; применение (instant_health) в player_tick',
 'execute if score #wvamp e2_tmp matches 1.. if score #heal e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_pend += #heal e2_tmp',
 'execute if score #wvamp e2_tmp matches 1.. if score #heal e2_tmp matches 1.. run scoreboard players set @a[tag=e2_atk,limit=1] e2_vflag 1',
 'execute if score @s e2_typeid matches 10 if score @s e2_tmp matches 0 run function eiv2:combat/captain_summon',
 'function eiv2:combat/nameplate_prep',
 'execute store result score @s e2_lasthp run data get entity @s Health 10']))
F('combat/crit','\n'.join([
 'scoreboard players operation #bd e2_tmp = #wdp e2_tmp',
 'scoreboard players operation #bd e2_tmp += #wdm e2_tmp',
 'scoreboard players operation #bd e2_tmp *= #15 e2_state',
 'scoreboard players operation #bd e2_tmp /= #c100 e2_tmp',
 'execute store result storage e2:tmpdmg amt double 0.1 run scoreboard players get #bd e2_tmp',
 'function eiv2:combat/bonus_dmg with storage e2:tmpdmg',
 'particle minecraft:crit ~ ~1 ~ 0.4 0.4 0.4 0.1 8']))
F('combat/taghit','\n'.join([
 'scoreboard players operation #bd e2_tmp = #wdp e2_tmp',
 'scoreboard players operation #bd e2_tmp += #wdm e2_tmp',
 'scoreboard players operation #bd e2_tmp /= #c2 e2_tmp',
 'execute store result storage e2:tmpdmg amt double 0.1 run scoreboard players get #bd e2_tmp',
 'function eiv2:combat/bonus_dmg with storage e2:tmpdmg']))
F('combat/bonus_dmg','$damage @s $(amt) minecraft:player_attack by @a[tag=e2_atk,limit=1,distance=..10]')
F('player/regen_food','\n'.join([
 'execute if score @s e2_fcd matches 1.. run scoreboard players remove @s e2_fcd 1',
 'execute if score @s e2_fcd matches 1.. run return 0',
 'execute if score @s e2_ph matches ..0 run return 0',
 'execute if score @s e2_sat10 matches 1.. run scoreboard players set @s e2_fcd 10',
 'execute if score @s e2_sat10 matches 1.. run scoreboard players operation @s e2_pend += #c100 e2_tmp',
 'execute if score @s e2_sat10 matches 1.. run scoreboard players remove @s e2_sat10 20',
 'execute if score @s e2_sat10 matches ..0 run scoreboard players set @s e2_sat10 0',
 'execute if score @s e2_fcd matches 10 store result entity @s saturationLevel float 0.1 run scoreboard players get @s e2_sat10',
 'execute if score @s e2_fcd matches 10 run return 0',
 'execute if score @s e2_food matches 18.. run scoreboard players operation @s e2_pend += #c100 e2_tmp',
 'execute if score @s e2_food matches 18.. run scoreboard players remove @s e2_food 1',
 'execute if score @s e2_food matches 18.. run scoreboard players set @s e2_fcd 80',
 'execute if score @s e2_fcd matches 80 store result entity @s foodLevel int 1 run scoreboard players get @s e2_food']))
F('player/clamp_over','$damage @s $(v) minecraft:fell_out_of_world')
F('combat/healmod','$attribute @s minecraft:max_health modifier add e2:heal $(d) add_value')
F('combat/heal_done','attribute @s minecraft:max_health modifier remove e2:heal')
F('combat/heal_apply','\n'.join([
 'execute store result score @s e2_ph run data get entity @s Health 10',
 'execute if score @s e2_ph matches ..0 run scoreboard players set @s e2_vflag 0',
 'execute if score @s e2_ph matches ..0 run return run scoreboard players set @s e2_pend 0',
 'execute store result score #m e2_tmp run attribute @s minecraft:max_health get 10',
 'execute if score @s e2_ph >= #m e2_tmp run scoreboard players set @s e2_vflag 0',
 'execute if score @s e2_ph >= #m e2_tmp run return run scoreboard players set @s e2_pend 0',
 'scoreboard players operation #add e2_tmp = @s e2_pend',
 'scoreboard players operation #add e2_tmp /= #c10 e2_tmp',
 'scoreboard players operation #d e2_tmp = @s e2_ph',
 'scoreboard players operation #d e2_tmp += #add e2_tmp',
 'scoreboard players operation #d e2_tmp < #m e2_tmp',
 'scoreboard players operation #d e2_tmp -= #m e2_tmp',
 'execute store result storage e2:hv d double 0.1 run scoreboard players get #d e2_tmp',
 'function eiv2:combat/healmod with storage e2:hv',
 'effect give @s minecraft:instant_health 1 5 true',
 'scoreboard players operation #addx e2_tmp = #add e2_tmp',
 'scoreboard players operation #addx e2_tmp *= #c10 e2_tmp',
 'scoreboard players operation @s e2_pend -= #addx e2_tmp',
 'scoreboard players set @s e2_hst 2',
 'scoreboard players operation #appl e2_tmp = #d e2_tmp',
 'scoreboard players operation #appl e2_tmp += #m e2_tmp',
 'scoreboard players operation #appl e2_tmp -= @s e2_ph',
 'execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run scoreboard players operation @s e2_heal100 = #appl e2_tmp',
 'execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run scoreboard players operation @s e2_heal100 *= #c10 e2_tmp',
 'execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run scoreboard players set @s e2_hflash 3',
 'execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 1',
 'scoreboard players set @s e2_vflag 0']))
F('combat/heal_attacker','\n'.join([
 'execute store result score @a[tag=e2_atk,limit=1] e2_ph run data get entity @a[tag=e2_atk,limit=1] Health 10',
 'scoreboard players operation @a[tag=e2_atk,limit=1] e2_vrem += #heal e2_tmp',
 'scoreboard players operation #appl e2_tmp = @a[tag=e2_atk,limit=1] e2_vrem',
 'scoreboard players operation #appl e2_tmp /= #c10 e2_tmp',
 'scoreboard players operation #hvd e2_tmp = #appl e2_tmp',
 'scoreboard players operation #hvd e2_tmp *= #c10 e2_tmp',
 'execute if score #appl e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_vrem -= #hvd e2_tmp',
 'execute if score #appl e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_ph += #appl e2_tmp',
 'execute store result score @a[tag=e2_atk,limit=1] e2_mhpd run attribute @a[tag=e2_atk,limit=1] minecraft:max_health get 1',
 'scoreboard players operation @a[tag=e2_atk,limit=1] e2_mhpd *= #c10 e2_tmp',
 'execute if score @a[tag=e2_atk,limit=1] e2_ph > @a[tag=e2_atk,limit=1] e2_mhpd run scoreboard players operation @a[tag=e2_atk,limit=1] e2_ph = @a[tag=e2_atk,limit=1] e2_mhpd',
 'execute if score #appl e2_tmp matches 1.. run scoreboard players set @a[tag=e2_atk,limit=1] e2_hflash 2',
 'execute store result entity @a[tag=e2_atk,limit=1] Health float 0.1 run scoreboard players get @a[tag=e2_atk,limit=1] e2_ph',
 'execute if score #appl e2_tmp matches 1.. at @a[tag=e2_atk,limit=1] run function eiv2:combat/popup_heal']))
F('combat/player_hurt_magic','\n'.join([
 'execute store result score #cur e2_tmp run data get entity @s Health 10',
 'scoreboard players operation #taken e2_tmp = @s e2_ph',
 'scoreboard players operation #taken e2_tmp -= #cur e2_tmp',
 'execute if score #taken e2_tmp matches ..0 run return 0',
 'scoreboard players operation #cap e2_tmp = @s e2_lvl',
 'scoreboard players operation #cap e2_tmp *= #c10 e2_tmp',
 'execute if score #cap e2_tmp matches 0 run scoreboard players set #cap e2_tmp 10',
 'scoreboard players operation #red e2_tmp = @s e2_marm',
 'scoreboard players operation #red e2_tmp *= #c75 e2_tmp',
 'scoreboard players operation #red e2_tmp /= #cap e2_tmp',
 'execute if score #red e2_tmp matches 76.. run scoreboard players set #red e2_tmp 75',
 'scoreboard players operation #res10 e2_tmp = @s e2_gres',
 'scoreboard players operation #res10 e2_tmp *= #c10 e2_tmp',
 'scoreboard players operation #taken2 e2_tmp = #taken e2_tmp',
 'scoreboard players operation #taken2 e2_tmp -= #res10 e2_tmp',
 'execute if score #taken2 e2_tmp matches ..-1 run scoreboard players set #taken2 e2_tmp 0',
 'scoreboard players operation #heal e2_tmp = #taken e2_tmp',
 'scoreboard players operation #heal e2_tmp -= #taken2 e2_tmp',
 'scoreboard players operation #x e2_tmp = #taken2 e2_tmp',
 'scoreboard players operation #x e2_tmp *= #red e2_tmp',
 'scoreboard players operation #x e2_tmp /= #c100 e2_tmp',
 'scoreboard players operation #heal e2_tmp += #x e2_tmp',
 'scoreboard players operation #nh e2_tmp = #cur e2_tmp',
 'scoreboard players operation #nh e2_tmp += #heal e2_tmp',
 'execute store result entity @s Health float 0.1 run scoreboard players get #nh e2_tmp',
 'scoreboard players operation @s e2_ph = #nh e2_tmp']))
_dl=['execute if score @s e2_mtype matches 21 run return run function eiv2:boss/death_mage',
 'execute if score @s e2_mtype matches 22 run return run function eiv2:boss/death_hybrid',
 'execute if score @s e2_mtype matches 23 run return run function eiv2:boss/death_phys',
 'execute if score @s e2_mtype matches 24 run return run function eiv2:boss/death_baron',
 'execute if score @s e2_mtype matches 25 run return run function eiv2:boss/death_raid']
_dl+=['scoreboard players set #rxp e2_tmp 0','scoreboard players set #rmon e2_tmp 0']
for _tid,_m in sorted(MOBS.items()):
    _dl.append(f'execute if score @s e2_mtype matches {_tid} run scoreboard players set #rxp e2_tmp {_m["xp"]}')
    _dl.append(f'execute if score @s e2_mtype matches {_tid} run scoreboard players set #rmon e2_tmp {_m["money"]}')
_dl+=['execute if score #rxp e2_tmp matches 1.. run scoreboard players operation @s e2_xp += #rxp e2_tmp',
 'execute if score #rmon e2_tmp matches 1.. run scoreboard players operation @s e2_money += #rmon e2_tmp',
 'execute if score #rxp e2_tmp matches 1.. run function eiv2:player/levelup_check',
 'execute if score #rxp e2_tmp matches 1.. run tag @s add e2_killer',
 'scoreboard players operation #hx e2_tmp = #rxp e2_tmp',
 'scoreboard players operation #hx e2_tmp /= #c2 e2_tmp',
 'scoreboard players operation #hm e2_tmp = #rmon e2_tmp',
 'scoreboard players operation #hm e2_tmp /= #c2 e2_tmp',
 'execute store result storage e2:tmph xp int 1 run scoreboard players get #hx e2_tmp',
 'execute store result storage e2:tmph money int 1 run scoreboard players get #hm e2_tmp',
 'execute if score #rxp e2_tmp matches 1.. as @a[distance=..32,limit=10,sort=nearest] unless entity @s[tag=e2_killer] run function eiv2:player/reward_half with storage e2:tmph',
 'tag @s remove e2_killer',
 'execute if score @s e2_qstage matches 1 if score @s e2_mtype matches 1..6 run function eiv2:quest/progress',
 'execute if score @s e2_qstage matches 3 if score @s e2_mtype matches 7..8 run function eiv2:quest/progress',
 'tag @s add e2_vac','schedule function eiv2:combat/vacuum 2t','scoreboard players set @s e2_mtype 0']
F('combat/death','\n'.join(_dl))
F('combat/vacuum','\n'.join(['execute as @a[tag=e2_vac] at @s as @e[type=minecraft:item,distance=..6] run tp @s ~ ~1 ~','tag @a[tag=e2_vac] remove e2_vac']))
F('combat/leash','execute as @e[tag=e2_mob,tag=!e2_boss] at @s unless entity @a[distance=..32] run tp @s ~ -300 ~')
F('combat/leash_home','\n'.join(['scoreboard players add @s e2_hx 0','execute if score @s e2_hx matches 0 run return run kill @s','execute store result entity @s Pos[0] double 0.1 run scoreboard players get @s e2_hx','execute store result entity @s Pos[1] double 0.1 run scoreboard players get @s e2_hy','execute store result entity @s Pos[2] double 0.1 run scoreboard players get @s e2_hz']))
F('combat/leash_back','\n'.join(['execute as @s run function eiv2:combat/leash_home','execute store result entity @s Health float 1 run attribute @s minecraft:max_health get 1','scoreboard players set @s e2_lasthp -1']))
F('quest/progress','\n'.join([
 'scoreboard players add @s e2_qprog 1',
 'execute if score @s e2_qprog >= @s e2_qneed run tellraw @s [{"text":"✔ Цель квеста выполнена! Возвращайся к Старейшине.","color":"green","bold":true}]',
 'execute if score @s e2_qprog >= @s e2_qneed run playsound minecraft:ui.toast.challenge_complete master @s']))
# адвансменты боя
J('data/eiv2/advancement/combat/hurt_entity.json', {'criteria':{'hit':{'trigger':'minecraft:player_hurt_entity'}},'rewards':{'function':'eiv2:combat/hurt_entity'}})
J('data/eiv2/advancement/combat/death.json', {'criteria':{'kill':{'trigger':'minecraft:player_killed_entity'}},'rewards':{'function':'eiv2:combat/death'}})
J('data/eiv2/advancement/combat/hurt_magic.json', {'criteria':{'hurt':{'trigger':'minecraft:entity_hurt_player','conditions':{'damage':{'type':{'tag':'eiv2:magic_dmg'}}}}},'rewards':{'function':'eiv2:combat/player_hurt_magic'}})
# клик по хитбоксу на груди NPC (как в eivar): interaction-сущность + player_interacted_with_entity
for _k in ['elder','merchant','trainer','smith','crafter','archivist']:
    J(f'data/eiv2/advancement/npc/{_k}.json', {'criteria':{'a':{'trigger':'minecraft:player_interacted_with_entity','conditions':{'entity':{'type':'minecraft:interaction','nbt':'{Tags:["e2_hit_'+_k+'"]}'}}}},'rewards':{'function':f'eiv2:npc/{_k}'}})

# ---------- рецепты-предметы (разблокировки) ----------
RECBITS={}
for _i,_rid in enumerate(['rec_living_gold']+['rec_'+x for x in ['sword_t2l','sword_t2m','axe_t2l','axe_t2m','scep_t2','staff_t2m','helm_t2p','chest_t2p','legs_t2p','boots_t2p','helm_t2m','chest_t2m','legs_t2m','boots_t2m']]+['rec_'+x for x in ['sword_t3','axe_t3','staff_t3','helm_t3','chest_t3','legs_t3','boots_t3']]):
    RECBITS[_rid]=_i
ARTIFACT_BIT=len(RECBITS)
for _rid,_bi in RECBITS.items():
    F(f'unlock/{_rid}','\n'.join([
     f'scoreboard players set #bit{_bi} e2_tmp {1<<_bi}',
     f'scoreboard players operation #q e2_tmp = @s e2_recipes',
     f'scoreboard players operation #q e2_tmp /= #bit{_bi} e2_tmp',
     'scoreboard players operation #q e2_tmp %= #c2 e2_tmp',
     f'execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_recipes += #bit{_bi} e2_tmp',
     'tellraw @s [{"text":"📜 Изучен рецепт: %s","color":"yellow"}]'%ITEMS[_rid]['name'].replace('Рецепт: ',''),
     'playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2']))
    pass # рецепты проверяются hasitem-ом в player/tick20

# рецепты: проверка наличия предмета-рецепта в tick20 (без адвансментов)
_rs=['execute if score @s e2_recipes matches 4194303 run return 0']
for _rid,_bi in sorted(RECBITS.items()):
    _rs+=[ 'execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes',
     f'scoreboard players set #bit{_bi} e2_tmp {1<<_bi}',
     f'scoreboard players operation #q e2_tmp = #bits e2_tmp',
     f'scoreboard players operation #q e2_tmp /= #bit{_bi} e2_tmp',
     'scoreboard players operation #q e2_tmp %= #c2 e2_tmp',
     f'scoreboard players operation #bits e2_tmp = #q e2_tmp',
     f'scoreboard players operation #bits e2_tmp *= #bit{_bi} e2_tmp',
     f'execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{{e2_recipe:"{_rid}"}}] run function eiv2:unlock/{_rid}']
F('player/recipe_scan','\n'.join(_rs))
# ---------- NPC ----------
NPCS=[('elder','Старейшина Ульрик','gold',988,70,178,'librarian','квесты'),
 ('merchant','Торговка Ярина','aqua',996,70,174,'farmer','лавка'),
 ('trainer','Наставник Олаф','green',991,70,186,'weaponsmith','класс'),
 ('smith','Кузнец Дурин','red',984,70,171,'armorer','заточка'),
 ('crafter','Алхимик Ремиус','light_purple',1000,70,182,'cleric','крафты'),('archivist','Архивариус Таль','yellow',984,70,189,'librarian','база мобов и боссов')]
_npc=['kill @e[tag=e2_npc]','kill @e[type=minecraft:chest_minecart,tag=e2_gui]','kill @e[tag=e2_hit_elder]','kill @e[tag=e2_hit_merchant]','kill @e[tag=e2_hit_trainer]','kill @e[tag=e2_hit_smith]','kill @e[tag=e2_hit_crafter]','kill @e[tag=e2_npc_text]']
_ensure=['kill @e[type=minecraft:villager,tag=e2_npc]','kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]','kill @e[type=minecraft:villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]','kill @e[type=minecraft:chest_minecart,tag=e2_gui,tag=!e2_v14]','kill @e[type=minecraft:text_display,tag=e2_npc_text,tag=!e2_text_elder,tag=!e2_text_merchant,tag=!e2_text_trainer,tag=!e2_text_smith,tag=!e2_text_crafter,tag=!e2_text_archivist]']
for key,name,col,x,y,z,prof,hint in NPCS:
    nj=J_({'text':name,'color':col,'bold':True})
    tj=J_({'text':name,'color':col,'bold':True,'extra':[{'text':' — ПКМ: '+hint,'color':'gray','bold':False}]})
    _ensure.append(f'execute positioned {x} {y} {z} as @e[tag=e2_{key},type=minecraft:zombie_villager,sort=nearest,limit=1,distance=..6] run tag @s add e2_keep')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.mainhand with minecraft:air')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s weapon.offhand with minecraft:air')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.head with minecraft:air')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.chest with minecraft:air')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.legs with minecraft:air')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep] run item replace entity @s armor.feet with minecraft:air')
    _ensure.append(f'kill @e[tag=e2_{key},type=minecraft:zombie_villager,tag=!e2_keep]')
    _ensure.append('tag @e[tag=e2_keep] remove e2_keep')
    _npc.append(f'summon minecraft:zombie_villager {x} {y} {z} {{Tags:["e2_npc","e2_{key}","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{{id:\"minecraft:fire_resistance\",duration:-1,show_particles:0b}}],Rotation:[180f,0f],VillagerData:{{type:"minecraft:plains",profession:"minecraft:{prof}",level:5}},Offers:{{Recipes:[]}},CanPickUpLoot:0b,ArmorItems:[{{}},{{}},{{}},{{id:\"minecraft:leather_helmet\",Count:1b}}]}}')
    _npc.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager] at @s run data merge entity @s {{CustomName:\'{nj}\',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{{type:"minecraft:plains",profession:"minecraft:{prof}",level:5}},Offers:{{Recipes:[]}}}}')
    _ensure.append(f'execute unless entity @e[tag=e2_{key},type=minecraft:zombie_villager] run summon minecraft:zombie_villager {x} {y} {z} {{Tags:["e2_npc","e2_{key}","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,active_effects:[{{id:\"minecraft:fire_resistance\",duration:-1,show_particles:0b}}],Rotation:[180f,0f],VillagerData:{{type:"minecraft:plains",profession:"minecraft:{prof}",level:5}},Offers:{{Recipes:[]}},CanPickUpLoot:0b,ArmorItems:[{{}},{{}},{{}},{{id:\"minecraft:leather_helmet\",Count:1b}}]}}')
    _ensure.append(f'execute as @e[tag=e2_{key},type=minecraft:zombie_villager] at @s run data merge entity @s {{CustomName:\'{nj}\',CustomNameVisible:0b,CanPickUpLoot:0b,VillagerData:{{type:"minecraft:plains",profession:"minecraft:{prof}",level:5}},Offers:{{Recipes:[]}}}}')
    _mc=f'summon minecraft:chest_minecart {x} {y+0.85:.2f} {z} {{Tags:["e2_gui","e2_gui_{key}","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:\'{nj}\',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{{Name:"minecraft:air"}}}}'
    _npc.append(_mc)
    _ensure.append(f'execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_{key}] run '+_mc)
    _npc.append(f'summon minecraft:interaction {x} {y} {z} {{Tags:["e2_hit_{key}","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}}')
    _ensure.append(f'execute unless entity @e[tag=e2_hit_{key}] run summon minecraft:interaction {x} {y} {z} {{Tags:["e2_hit_{key}","e2_v14"],Invulnerable:1b,PersistenceRequired:1b,width:0.66f,height:2.0f,responsive:1b}}')
    _npc.append(f'summon minecraft:text_display {x} {y+2.1:.2f} {z} {{Tags:["e2_npc_text","e2_text_{key}"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:\'{tj}\',background:0,line_width:220,alignment:"center"}}')
    _npc.append(f'execute as @e[tag=e2_text_{key}] run data merge entity @s {{text:\'{tj}\',background:0,line_width:220,alignment:"center"}}')
    _ensure.append(f'execute unless entity @e[tag=e2_text_{key}] run summon minecraft:text_display {x} {y+2.1:.2f} {z} {{Tags:["e2_npc_text","e2_text_{key}"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,text:\'{tj}\',background:0,line_width:220,alignment:"center"}}')
    _ensure.append(f'execute as @e[tag=e2_text_{key}] run data merge entity @s {{text:\'{tj}\',background:0,line_width:220,alignment:"center"}}')
F('npc/spawn_all','\n'.join(_npc))
import re as _re
_ensure2=[]
for _l in _ensure:
    if _l.startswith('execute positioned') or 'x=900' in _l:
        _ensure2.append(_l); continue
    _l=_re.sub(r'@e\[([^\]]+)\]', r'@e[\1,distance=..64]', _l)
    _ensure2.append('execute positioned 992 70 180 run '+_l if _l.startswith(('kill ','tag ')) else 'execute positioned 992 70 180 '+(_l[8:] if _l.startswith('execute ') else _l))
_ensure=_ensure2
F('npc/ensure','\n'.join(_ensure))
_lf=['schedule function eiv2:loop_fast 10t replace',
 'scoreboard players add #loopn e2_state 1','scoreboard players add #hb_loop e2_state 1',
 'execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_bar',
 'execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_quest']
_lf+=[f'execute positioned 992 70 180 run tp @e[type=minecraft:chest_minecart,tag=e2_gui_{key},distance=..64] {x} {y+0.85:.2f} {z}' for key,name,col,x,y,z,prof,hint in NPCS]
_lf+=[f'execute positioned 992 70 180 run tp @e[tag=e2_{key},type=minecraft:zombie_villager,distance=..64] {x} {y} {z}' for key,name,col,x,y,z,prof,hint in NPCS]
F('loop_fast','\n'.join(_lf))
_lr=['tellraw @a [{\"text\":\"[EIV2] мир сброшен: NPC, мобы и персонаж — с чистого листа\",\"color\":\"gold\"}]', 'execute as @e[tag=e2_npc] run item replace entity @s weapon.mainhand with minecraft:air',
 'execute as @e[tag=e2_npc] run item replace entity @s weapon.offhand with minecraft:air',
 'execute as @e[tag=e2_npc] run item replace entity @s armor.head with minecraft:air',
 'execute as @e[tag=e2_npc] run item replace entity @s armor.chest with minecraft:air',
 'execute as @e[tag=e2_npc] run item replace entity @s armor.legs with minecraft:air',
 'execute as @e[tag=e2_npc] run item replace entity @s armor.feet with minecraft:air',
 'execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s weapon.mainhand with minecraft:air',
 'execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s weapon.offhand with minecraft:air',
 'execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.head with minecraft:air',
 'execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.chest with minecraft:air',
 'execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.legs with minecraft:air',
 'execute as @e[type=minecraft:zombie_villager,x=900,dx=200,y=40,dy=70,z=120,dz=140] run item replace entity @s armor.feet with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.0 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.1 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.2 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.3 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.4 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.5 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.6 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.7 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.8 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.9 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.10 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.11 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.12 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.13 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.14 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.15 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.16 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.17 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.18 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.19 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.20 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.21 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.22 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.23 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.24 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.25 with minecraft:air',
 'execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run item replace entity @s container.26 with minecraft:air',
'kill @e[tag=e2_mob]', 'kill @e[type=minecraft:chest_minecart,tag=e2_gui]','kill @e[tag=e2_npc]','kill @e[type=minecraft:text_display,tag=e2_npc_text]','kill @e[type=minecraft:text_display,x=975,y=65,z=165,dx=35,dy=15,dz=35]','kill @e[type=minecraft:item,x=850,dx=320,y=0,dy=140,z=-300,dz=720]','kill @e[type=minecraft:villager,x=900,dx=200,y=40,dy=70,z=120,dz=140]','kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]']
for key,*_r in NPCS: _lr.append(f'kill @e[tag=e2_hit_{key}]')
for _k in [m['key'] for m in ALLMOBS.values()]:
    for _i in range(0): _lr.append(f'kill @e[tag=e2_drop_{_k}_p{_i}]')
    _lr.append(f'kill @e[tag=e2_drop_{_k}]')
for _k in ('mage','hybrid','phys','baron','raid'): _lr.append(f'function eiv2:boss/missing_{_k}')
for _k in ('mage','hybrid','phys','baron','raid'): _lr.append(f'scoreboard players set #t_{_k} e2_state 0'); _lr.append(f'scoreboard players set #alive_{_k} e2_state 0')
_lr.append('kill @e[tag=e2_dropmark]')
_lr.append('kill @e[type=minecraft:text_display,tag=e2_boss_lbl]')
_lr.append('kill @e[type=minecraft:text_display,tag=e2_npc_text]')
_lr.append('function eiv2:npc/ensure')
F('load_reset','\n'.join(_lr))
F('admin/give','\n'.join('give @s '+give_str(_iid,0,1) for _iid in ['sword_t1','sword_t2l','sword_t2m','sword_t3','sword_leg','sword_art']))
_diag=['tellraw @s [{"text":"=== DIAG v49 ===","color":"gold","bold":true}]',
 'tellraw @s ["loop: ",{"score":{"name":"#loopn","objective":"e2_state"}}," tick20: ",{"score":{"name":"#t20n","objective":"e2_state"}}," loadn: ",{"score":{"name":"#loadn","objective":"e2_state"}}]',
 'tellraw @s ["ты: lvl ",{"score":{"name":"@s","objective":"e2_lvl"}}," cls ",{"score":{"name":"@s","objective":"e2_cls"}}," stage ",{"score":{"name":"@s","objective":"e2_qstage"}}," loadid ",{"score":{"name":"@s","objective":"e2_loadid"}}," hp ",{"score":{"name":"@s","objective":"e2_hpd"}}," heal10 ",{"score":{"name":"@s","objective":"e2_heal10"}}]']
for _nm3,_tg3 in (('Бран','elder'),('Мира','merchant'),('Олаф','trainer'),('Гром','smith'),('Рем','crafter')):
    _diag.append(f'execute if entity @e[tag=e2_{_tg3},type=minecraft:zombie_villager] run tellraw @s [{{"text":"{_nm3}: тело OK","color":"green"}}]')
    _diag.append(f'execute unless entity @e[tag=e2_{_tg3},type=minecraft:zombie_villager] run tellraw @s [{{"text":"{_nm3}: НЕТ тела","color":"red"}}]')
    _diag.append(f'execute if entity @e[type=minecraft:chest_minecart,tag=e2_gui_{_tg3}] run tellraw @s [{{"text":"{_nm3}: вагонетка OK","color":"green"}}]')
    _diag.append(f'execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_{_tg3}] run tellraw @s [{{"text":"{_nm3}: НЕТ вагонетки","color":"red"}}]')
    _diag.append(f'execute store result score #by e2_tmp run data get entity @e[tag=e2_{_tg3},type=minecraft:zombie_villager,limit=1] Pos[1] 1')
    _diag.append(f'tellraw @s ["{_nm3} тело Y: ",{{"score":{{"name":"#by","objective":"e2_tmp"}}}}]')
_diag.append('execute if items entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,limit=1] container.11 * run tellraw @s [{\"text\":\"Олаф: кнопка на месте (слот 11 занят)\",\"color\":\"green\"}]')
_diag.append('execute unless items entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,limit=1] container.11 * run tellraw @s [{\"text\":\"Олаф: слот 11 ПУСТ (окно не нарисовано)\",\"color\":\"red\"}]')
_diag.append('execute if entity @e[tag=e2_hit_trainer] run tellraw @s [{\"text\":\"Олаф: хитбокс OK\",\"color\":\"green\"}]')
_diag.append('execute unless entity @e[tag=e2_hit_trainer] run tellraw @s [{\"text\":\"Олаф: НЕТ хитбокса\",\"color\":\"red\"}]')
_diag+=['scoreboard players set #dcnt e2_tmp 0','execute as @e[tag=e2_mob] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["E2_mob count: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]','scoreboard players set #dcnt e2_tmp 0','execute as @e[tag=e2_npc] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["E2_npc count: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]','scoreboard players set #dcnt e2_tmp 0','execute as @e[type=minecraft:text_display,tag=e2_pop] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["Pops: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]','scoreboard players set #dcnt e2_tmp 0','execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["GUI carts: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]']
F('admin/diag','\n'.join(_diag))
F('npc/tick20','\n'.join(['scoreboard players add #t20n e2_state 1','execute as @e[tag=e2_npc] at @s facing entity @a[sort=nearest,limit=1,distance=..14] feet run tp @s ~ ~ ~',
 'execute as @e[tag=e2_mob] unless score @s e2_mlvl matches 1.. run kill @s','execute as @e[tag=e2_mob] run function eiv2:combat/nameplate_prep','execute as @e[tag=e2_mob] unless data entity @s active_effects[{id:"minecraft:fire_resistance"}] run effect give @s minecraft:fire_resistance 600 0 true','function eiv2:combat/leash']))
_int=['scoreboard players set #done e2_tmp 0']
for key,*_ in NPCS:
    _int.append(f'execute if score #done e2_tmp matches 0 if entity @e[tag=e2_{key},sort=nearest,limit=1,distance=..5] run function eiv2:npc/{key}')
    _int.append(f'execute if score #done e2_tmp matches 0 if entity @e[tag=e2_{key},sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1')
_int.append('execute if score #done e2_tmp matches 0 run tellraw @s [{"text":"Рядом нет NPC (нужно ≤5 блоков).","color":"gray"}]')
F('npc/interact','\n'.join(_int))
def btn(text,cmd,color='yellow'):
    return {'text':text,'color':color,'clickEvent':{'action':'run_command','value':cmd},'hoverEvent':{'action':'show_text','contents':'Нажми!'}}
def say(name,color,lines):
    out=[]
    for ln in lines: out.append([{'text':f'{name}: ','color':color,'bold':True},{'text':ln,'color':'white'}])
    return out
def emit_tell(fn,parts):
    lines=[]
    if fn.startswith('npc/'): lines.append(f'advancement revoke @s only eiv2:{fn}')
    for p in parts:
        if isinstance(p,list): lines.append('tellraw @s '+J_(p))
        else: lines.append('tellraw @s '+J_([p]))
    F(fn,'\n'.join(lines))
# старейшина
_el=['execute if score @s e2_qstage matches 0 run function eiv2:npc/elder_s0',
 'execute if score @s e2_qstage matches 1 run tellraw @s '+J_([{'text':'Старейшина Ульрик: ','color':'gold','bold':True},{'text':'Наставник Олаф ждёт у южного края площади. Выбери класс — без класса меч не поднимешься.','color':'white'}]),
 'execute if score @s e2_qstage matches 2 run function eiv2:npc/elder_s2',
 'execute if score @s e2_qstage matches 21 run function eiv2:npc/elder_s21',
 'execute if score @s e2_qstage matches 3 run function eiv2:npc/elder_s3',
 'execute if score @s e2_qstage matches 4 run function eiv2:npc/elder_s4',
 'execute if score @s e2_qstage matches 5 run function eiv2:npc/elder_s5',
 'execute if score @s e2_qstage matches 6 run function eiv2:npc/elder_s6',
 'execute if score @s e2_qstage matches 7 run function eiv2:npc/elder_s7']
F('npc/elder','advancement revoke @s only eiv2:npc/elder\n'+'\n'.join(_el))
emit_tell('npc/elder_s0', say('Старейшина Ульрик','gold',['Лощины — мой дом тридцать лет. Залив кишит тварями, дорога к маяку мертва, а в глубине кто-то большой не спит. Начнём с простого: убей 10 обычных тварей за городом.'])+[[btn('▶ Взять квест «Первые мобы»','/function eiv2:quest/q1a')]])
emit_tell('npc/elder_s2', say('Старейшина Ульрик','gold',['Цветы залива — не букеты. Ремиус варит из них эссенцию: она идёт в зелья лечения, живое злато и ремонт снаряжения. Собери 8 Цветков залива.'])+[[btn('▶ Взять квест «Руки из озера»','/function eiv2:quest/q2a')]])
emit_tell('npc/elder_s21', say('Старейшина Ульрик','gold',['Неси цветы — Ремиус ждёт эссенцию для своей лавки.'])+[[btn('✔ Сдать цветы (8)','/function eiv2:quest/q2turn')]])
emit_tell('npc/elder_s3', say('Старейшина Ульрик','gold',['Теперь серьёзнее: слабые элитки третьего ранга — Портовый надзиратель и Страж маяка. Красные имена. Убей одну, любую.'])+[[btn('✔ Завершить','/function eiv2:quest/q3turn')]])
emit_tell('npc/elder_s4', say('Старейшина Ульрик','gold',['Хранитель Маяка — босс третьего ранга на северной арене у воды. Сета со слабых элиток хватит. Он держит маяк и северную дорогу.'])+[[btn('✔ Завершить','/function eiv2:quest/q4turn')]])
emit_tell('npc/elder_s5', say('Старейшина Ульрик','gold',['Три босса четвёртого ранга: Страж Карьера, Громила Залива и Хозяйка Глубин. Иди по одному, с вещами Хранителя.'])+[[btn('✔ Завершить','/function eiv2:quest/q5turn')]])
emit_tell('npc/elder_s6', say('Старейшина Ульрик','gold',['Левиафан-молодняк — крутая элитка четвёртого ранга. Стережёт южные перевалы. Проверь себя перед вратами.'])+[[btn('✔ Завершить','/function eiv2:quest/q6turn')]])
emit_tell('npc/elder_s7', say('Старейшина Ульрик','gold',['Врата в Бездну — на юго-западной арене. Нужны 3 осколка врат: падают с боссов и сильных элиток. Архаэль, утопший бог, — пятый ранг. Без живого злата туда не ходи.'])+[[btn('▶ Открыть врата (3 осколка)','/function eiv2:quest/raid_gate','light_purple')]])
def quest_fn(fn,stage,prog,need,rewards,give=None,msg=None):
    L=[f'scoreboard players set @s e2_qstage {stage}']
    if need is not None: L.append(f'scoreboard players set @s e2_qneed {need}')
    if prog is not None: L.append(f'scoreboard players set @s e2_qprog {prog}')
    for kind,amt in rewards:
        if kind=='xp': L.append(f'scoreboard players add @s e2_xp {amt}')
        if kind=='money': L.append(f'scoreboard players add @s e2_money {amt}')
    if give:
        for iid,cnt in give: L.append('give @s '+give_str(iid,0,cnt))
    L.append('execute if score @s e2_xp >= @s e2_need run function eiv2:player/levelup_check')
    L.append('playsound minecraft:ui.toast.challenge_complete master @s')
    L.append('tellraw @s '+J_([{'text':msg or '✔ Квест принят/сдан!','color':'green'}]))
    F('quest/'+fn,'\n'.join(L))
quest_fn('q1a',1,0,10,[('xp',10)],msg='✔ Квест «Первые мобы»: убей 10 любых тварей за городом — Прибрежный вор, Топляк-грузчик, Тростниковая тварь, Озёрный слизень, Дикий вепрь или Утопленник-рыбак (белые имена, пачки у воды и полей). Сдай — Старейшине Ульрику на площади.')
quest_fn('q2a',21,0,8,[],msg='✔ Квест «Руки из озера»: собери 8 Цветков залива (красные маки у города и по берегу). Сдай — Ульрику.')
F('quest/q2turn','\n'.join([
 'execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run tellraw @s [{"text":"Не хватает Цветков залива (нужно 8).","color":"red"}]',
 'execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run return 0',
 'clear @s minecraft:poppy 8',
 'scoreboard players add @s e2_xp 150','scoreboard players add @s e2_money 60',
 'scoreboard players set @s e2_qstage 3','scoreboard players set @s e2_qprog 0','scoreboard players set @s e2_qneed 1',
 'give @s '+give_str('star_s',0,1),
 'function eiv2:player/levelup_check',
 'tellraw @s [{"text":"✔ «Руки из озера» сдано! Дальше: слабая элитка 3 уровня (Надзиратель или Страж маяка).","color":"green"}]']))
def turn_fn(fn,need_stage,chk,stage,need,rewards,give=None,msg=''):
    L=[f'execute unless score @s e2_qprog >= @s e2_qneed run tellraw @s [{{"text":"Цель ещё не выполнена ({chk}).","color":"red"}}]',
       f'execute unless score @s e2_qprog >= @s e2_qneed run return 0',
       f'scoreboard players set @s e2_qstage {stage}']
    if need is not None: L.append(f'scoreboard players set @s e2_qneed {need}')
    L.append('scoreboard players set @s e2_qprog 0')
    for kind,amt in rewards:
        L.append(f'scoreboard players add @s e2_{kind} {amt}')
    if give:
        for iid,cnt in give: L.append('give @s '+give_str(iid,0,cnt))
    L+=['function eiv2:player/levelup_check','tellraw @s [{"text":"%s","color":"green"}]'%msg]
    F('quest/'+fn,'\n'.join(L))
turn_fn('q1turn',1,'обычные мобы 0/10',2,0,[('xp',120),('money',50)],[('star_s',1)],'✔ Первые мобы готовы! Дальше: 8 Цветков залива у Ульрика.')
turn_fn('q3turn',3,'слабая элитка ур.3',4,1,[('xp',250),('money',100)],[('star_s',1),('bread2',4)],'✔ Слабые элитки готовы! Теперь босс 3 уровня: Хранитель Маяка на северной арене.')
turn_fn('q4turn',4,'Хранитель Маяка (босс ур.3)',5,3,[('xp',400),('money',150)],[('star_b',1)],'✔ Босс ур.3 повержен! Дальше: три босса ур.4 — с его вещами.')
turn_fn('q5turn',5,'боссы 0/3',6,1,[('xp',500),('money',300)],[('star_b',1)],'✔ Три босса ур.4 пали! Перед финалом — крутая элитка Левиафан (ур.4).')
turn_fn('q6turn',6,'Левиафан',7,0,[('xp',900),('money',600)],[('star_b',2)],'✔ Левиафан готов! Нужны 3 осколка — и врата на юго-западной арене.')
F('quest/raid_gate','\n'.join([
 'execute unless items entity @s container.* minecraft:amethyst_shard[custom_data~{e2_item:"shard"}] run tellraw @s [{"text":"Нужно 3 Осколка врат (падают с боссов).","color":"red"}]',
 'execute unless items entity @s container.* minecraft:amethyst_shard[custom_data~{e2_item:"shard"}] run return 0',
 'execute if score #alive_raid e2_state matches 1 run tellraw @s [{"text":"Рейд-босс уже в Бездне!","color":"red"}]',
 'execute if score #alive_raid e2_state matches 1 run return 0',
 'clear @s minecraft:amethyst_shard 3',
 'function eiv2:boss/spawn_raid',
 'tellraw @s [{"text":"🌀 Врата открыты! Архаэль ждёт на юго-западной арене (902, 304).","color":"light_purple","bold":true}]']))
# тренер и классы
STARTER={1:['sword_t1'],2:['wand_t1'],3:['axe_t1','shield_t1']}
ARMOR_T1=['helm_t1','chest_t1','legs_t1','boots_t1']
emit_tell('npc/trainer', say('Наставник Олаф','green',['Я учил мечников и магов ещё до затопления Лощин. Выбери путь — стартовый комплект сразу в руки. Класс даётся один раз.'])+[
 [btn('⚔ Мечник (крит)','/function eiv2:class/choose_1','red')],
 [btn('🔮 Маг','/function eiv2:class/choose_2','light_purple')],
 [btn('🪓 Танк с топором (вампиризм)','/function eiv2:class/choose_3','gold')]])
for c in (1,2,3):
    L=['execute if score @s e2_cls matches 1.. run tellraw @s [{"text":"Ты уже выбрал класс.","color":"red"}]',
     'execute if score @s e2_cls matches 1.. run return 0',
     f'scoreboard players set @s e2_cls {c}']
    for iid in STARTER[c]+ARMOR_T1: L.append('give @s '+give_str(iid,0,1))
    L+=['scoreboard players add @s e2_xp 30',
     'scoreboard players add @s e2_money 20',
     'function eiv2:player/levelup_check',
     'tellraw @s [{"text":"✔ Класс выбран! Квесты — у Старейшины Ульрика на площади.","color":"green"}]',
     'playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.2']
    F(f'class/choose_{c}','\n'.join(L))
emit_tell('npc/merchant', say('Торговка Ярина','aqua',['Ярина с Дальнего рынка. Скупаю руду, цветы и трофеи: Ремиусу нужны реагенты, Дурину — железо. Зелья варю не я, но продаю честно.'])+[
 [btn('🧪 Зелье лечения — 12 монет','/function eiv2:shop/buy_potion_hp','red')],
 [btn('⭐ Звезда заточки — 60 монет','/function eiv2:shop/buy_star_s','gold')],
 [btn('⭐ Благословенная звезда — 250 монет','/function eiv2:shop/buy_star_b','aqua')],
 [btn('🍞 Хлеб — 3 монеты','/function eiv2:shop/buy_bread2','white')],
 [btn('💰 Продать руду/цветы/железо/эссенцию/жемчуг/свечу','/function eiv2:npc/sell_menu','green')]])
SHOP_BUY=[('potion_hp',12),('star_s',60),('star_b',250),('bread2',3)]
for iid,cost in SHOP_BUY:
    F(f'shop/buy_{iid}','\n'.join([
     f'execute unless score @s e2_money matches {cost}.. run tellraw @s [{{"text":"Не хватает монет.","color":"red"}}]',
     f'execute unless score @s e2_money matches {cost}.. run return 0',
     f'scoreboard players remove @s e2_money {cost}',
     'give @s '+give_str(iid,0,1),
     'playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.5']))
emit_tell('npc/sell_menu', say('Торговка Ярина','aqua',['Скупаю по честной цене:'])+[
 [btn('Продать Озёрную руду (4)','/function eiv2:shop/sell_lake_ore','green')],
 [btn('Продать Цветок залива (3)','/function eiv2:shop/sell_bay_flower','green')],
 [btn('Продать Озёрное железо (10)','/function eiv2:shop/sell_lake_iron','green')],
 [btn('Продать Эссенцию цветка (9)','/function eiv2:shop/sell_flower_essence','green')],
 [btn('Продать Жемчужину левиафана (40)','/function eiv2:shop/sell_pearl','green')],
 [btn('Продать Свечу маяка (35)','/function eiv2:shop/sell_candle','green')]])
for iid,cost in [('lake_ore',4),('bay_flower',3),('lake_iron',10),('flower_essence',9),('pearl',40),('candle',35)]:
    mat=ITEMS[iid]['mat']
    F(f'shop/sell_{iid}','\n'.join([
     f'execute unless items entity @s container.* minecraft:{mat}[custom_data~{{e2_item:\"{iid}\"}}] run tellraw @s [{{\"text\":\"Нет предмета для продажи.\",\"color\":\"red\"}}]',
     f'execute unless items entity @s container.* minecraft:{mat}[custom_data~{{e2_item:\"{iid}\"}}] run return 0',
     f'clear @s minecraft:{mat} 1',
     f'scoreboard players add @s e2_money {cost}',
     'playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2']))
F('npc/merchant2','function eiv2:npc/merchant')  # заглушка совместимости
emit_tell('npc/smith', say('Кузнец Дурин','red',['Дурин — кузнец третьего поколения Лощин. Заточка — дело нервное: предмет МОЖЕТ СЛОМАТЬСЯ с +0. Благословенная звезда добавляет +12% к шансу. Звезды: с мобов и боссов, либо у Миры.'])+[
 [btn('🔨 Заточить предмет в руке','/function eiv2:enhance/start','gold')]])
_sb=['scoreboard players set #c15 e2_tmp 15',
 'execute unless entity @e[tag=e2_smith,distance=..7] run tellraw @s [{"text":"Нужен кузнец рядом (7 блоков).","color":"red"}]',
 'execute unless entity @e[tag=e2_smith,distance=..7] run return 0',
 'execute unless data entity @s SelectedItem.components."minecraft:custom_data".e2_enh run tellraw @s [{"text":"Держи в руке предмет Эйвары для заточки.","color":"red"}]',
 'execute unless data entity @s SelectedItem.components."minecraft:custom_data".e2_enh run return 0',
 'execute store result score #el e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_enh 1',
 'execute if score #el e2_tmp matches 10.. run tellraw @s [{"text":"Предел заточки +10.","color":"red"}]',
 'execute if score #el e2_tmp matches 10.. run return 0',
 'scoreboard players operation #cost e2_tmp = #el e2_tmp',
 'scoreboard players operation #cost e2_tmp *= #c15 e2_tmp',
 'scoreboard players operation #cost e2_tmp += #c10 e2_tmp',
 'execute unless score @s e2_money >= #cost e2_tmp run tellraw @s [{"text":"Не хватает монет на заточку.","color":"red"}]',
 'execute unless score @s e2_money >= #cost e2_tmp run return 0',
 'scoreboard players set #starok e2_tmp 0','scoreboard players set #bonus e2_tmp 0',
 'execute if items entity @s container.* minecraft:nether_star[custom_data~{e2_item:"star_s"}] run scoreboard players set #starok e2_tmp 1',
 'execute if score #starok e2_tmp matches 1 run clear @s minecraft:nether_star 1',
 'execute if score #starok e2_tmp matches 0 if items entity @s container.* minecraft:dragon_head[custom_data~{e2_item:"star_b"}] run clear @s minecraft:dragon_head 1',
 'execute if score #starok e2_tmp matches 0 if items entity @s container.* minecraft:dragon_head[custom_data~{e2_item:"star_b"}] run scoreboard players set #bonus e2_tmp 12',
 'execute if score #starok e2_tmp matches 0 if items entity @s container.* minecraft:dragon_head[custom_data~{e2_item:"star_b"}] run scoreboard players set #starok e2_tmp 1',
 'execute if score #starok e2_tmp matches 0 run tellraw @s [{"text":"Нужна Звезда заточки (с мобов/боссов или у Миры).","color":"red"}]',
 'execute if score #starok e2_tmp matches 0 run return 0',
 'scoreboard players operation @s e2_money -= #cost e2_tmp',
 'execute store result score #roll e2_tmp run random value 1..100',
 'scoreboard players operation #roll e2_tmp -= #bonus e2_tmp',
 'scoreboard players set #succeed e2_tmp 0']
for _iid,_it in ITEMS.items():
    if _it['kind']=='mat' or _iid=='shield_t1': continue
    _sb.append(f'execute if items entity @s weapon.mainhand *[custom_data~{{e2_item:\"{_iid}\"}}] run function eiv2:enhance/{_iid}')
_sb+=['execute if score #succeed e2_tmp matches 0 run item replace entity @s weapon.mainhand with minecraft:air',
 'execute if score #succeed e2_tmp matches 0 run tellraw @s [{"text":"💥 Предмет СЛОМАЛСЯ при заточке!","color":"red","bold":true}]',
 'execute if score #succeed e2_tmp matches 0 run playsound minecraft:entity.item.break master @s',
 'execute if score #succeed e2_tmp matches 1 run tellraw @s [{"text":"✔ Заточка успешна!","color":"green"}]',
 'execute if score #succeed e2_tmp matches 1 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.4']
F('enhance/start','\n'.join(_sb))
print('part3b done')

# ---------- крафты ----------
class CR: 
    def __init__(s,i,r,mats,unl=None,cnt=1): s.id,s.result,s.mats,s.unlock,s.cnt=i,r,mats,unl,cnt
CREC=[CR('lake_iron','lake_iron',[('lake_ore',2)]),
 CR('flower_essence','flower_essence',[('bay_flower',2)]),
 CR('living_gold','living_gold',[('lake_iron',2),('flower_essence',1),('candle',1)],RECBITS['rec_living_gold']),
 CR('sword_t1','sword_t1',[('lake_iron',4),('flower_essence',2)]),
 CR('axe_t1','axe_t1',[('lake_iron',4),('flower_essence',2)]),
 CR('wand_t1','wand_t1',[('lake_iron',2),('flower_essence',2)]),
 CR('helm_t1','helm_t1',[('lake_iron',2),('flower_essence',1),('flesh',1)]),
 CR('chest_t1','chest_t1',[('lake_iron',4),('flower_essence',2)]),
 CR('legs_t1','legs_t1',[('lake_iron',3),('flower_essence',2)]),
 CR('boots_t1','boots_t1',[('lake_iron',2),('flower_essence',1),('fiber',1)]),
 CR('shield_t1','shield_t1',[('lake_iron',2),('flower_essence',1)])]
CREC.append(CR('potion_hp','potion_hp',[('hide',1),('flower_essence',1)]))
for _iid in ['sword_t2l','sword_t2m','axe_t2l','axe_t2m','scep_t2','staff_t2m']:
    CREC.append(CR(_iid,_iid,[('lake_iron',6),('flower_essence',3),('living_gold',1)],RECBITS['rec_'+_iid]))
for _iid in ['helm_t2p','legs_t2p','boots_t2p','helm_t2m','legs_t2m','boots_t2m']:
    CREC.append(CR(_iid,_iid,[('lake_iron',5),('flower_essence',2),('living_gold',1)],RECBITS['rec_'+_iid]))
for _iid in ['chest_t2p','chest_t2m']:
    CREC.append(CR(_iid,_iid,[('lake_iron',6),('flower_essence',3),('living_gold',2)],RECBITS['rec_'+_iid]))
for _iid in ['sword_t3','axe_t3','staff_t3']:
    CREC.append(CR(_iid,_iid,[('living_gold',2),('alloy',1),('flower_essence',2)],RECBITS['rec_'+_iid]))
for _iid in ['helm_t3','chest_t3','legs_t3','boots_t3']:
    CREC.append(CR(_iid,_iid,[('living_gold',2),('alloy',1),('flower_essence',1)],RECBITS['rec_'+_iid]))
CREC.append(CR('sword_art','sword_art',[('sword_leg',1),('essence_fallen',2),('living_gold',3)],ARTIFACT_BIT))
CREC.append(CR('axe_art','axe_art',[('axe_leg',1),('essence_fallen',2),('living_gold',3)],ARTIFACT_BIT))
CREC.append(CR('wand_art','wand_art',[('staff_t3',1),('essence_fallen',2),('living_gold',3)],ARTIFACT_BIT))
for c in CREC:
    L=[]
    if c.unlock is not None:
        L+=[f'execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes',
            f'scoreboard players set #bit{c.unlock} e2_tmp {1<<c.unlock}',
            f'scoreboard players operation #q e2_tmp = #bits e2_tmp',
            f'scoreboard players operation #q e2_tmp /= #bit{c.unlock} e2_tmp',
            'scoreboard players operation #q e2_tmp %= #c2 e2_tmp',
            f'scoreboard players operation #bits e2_tmp = #q e2_tmp',
            f'scoreboard players operation #bits e2_tmp *= #bit{c.unlock} e2_tmp',
            f'execute unless score #bits e2_tmp matches {1<<c.unlock} run tellraw @s [{{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}}]',
            f'execute unless score #bits e2_tmp matches {1<<c.unlock} run return 0']
    ok=True
    for iid,n in c.mats:
        mat=ITEMS[iid]['mat']; nm=ITEMS[iid]['name']
        L.append(f'execute unless items entity @s container.* minecraft:{mat}[custom_data~{{e2_item:\"{iid}\"}}] run tellraw @s [{{\"text\":\"Не хватает: {nm} ×{n}\",\"color\":\"red\"}}]')
        L.append(f'execute unless items entity @s container.* minecraft:{mat}[custom_data~{{e2_item:\"{iid}\"}}] run return 0')
    for iid,n in c.mats: L.append(f'clear @s minecraft:{ITEMS[iid]["mat"]} {n}')
    L.append('give @s '+give_str(c.result,0,c.cnt))
    L.append(f'tellraw @s [{{"text":"✔ Создано: {ITEMS[c.result]["name"]}","color":"green"}}]')
    L.append('playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2')
    F('craft/'+c.id,'\n'.join(L))
_cl=[{'text':'Алхимик Ремиус: ','color':'light_purple','bold':True},{'text':'Крафт по рецептам. Рецепты-предметы падают с элит и боссов.','color':'white'}]
_clines=[[{'text':'Алхимик Ремиус: ','color':'light_purple','bold':True},{'text':'Крафт по рецептам. Рецепты-предметы падают с элит и боссов.','color':'white'}]]
for c in CREC:
    mats=', '.join(f'{ITEMS[i]["name"]}×{n}' for i,n in c.mats)
    lock='' if c.unlock is None else ' 🔒нужен рецепт'
    _clines.append([btn(f'⚒ {ITEMS[c.result]["name"]}{lock} ({mats})', '/function eiv2:craft/'+c.id, 'aqua')])
emit_tell('npc/crafter', _clines)

# ---------- боссы: тик, ИИ, смерть ----------
def ai_prelude(k):
    return [f'scoreboard players add #ab_{k} e2_state 1',
     'execute store result score #hp e2_tmp run data get entity @s Health 1',
     'execute store result score #mh e2_tmp run attribute @s minecraft:max_health get',
     'scoreboard players operation #pct e2_tmp = #hp e2_tmp',
     'scoreboard players operation #pct e2_tmp *= #c100 e2_tmp',
     'execute if score #mh e2_tmp matches 1.. run scoreboard players operation #pct e2_tmp /= #mh e2_tmp',
     'execute store result bossbar e2_bossbar value run scoreboard players get #pct e2_tmp',
     'bossbar set e2_bossbar players @a[distance=..60]']
def heal_pct(pct):
    return ['execute store result score #mh e2_tmp run attribute @s minecraft:max_health get',
     f'scoreboard players operation #mh e2_tmp /= #c{100//pct if 100//pct else 1} e2_tmp' if 100//pct else 'scoreboard players operation #mh e2_tmp /= #c10 e2_tmp',
     'execute store result score #ch e2_tmp run data get entity @s Health 1',
     'scoreboard players operation #ch e2_tmp += #mh e2_tmp',
     'execute store result entity @s Health float 1 run scoreboard players get #ch e2_tmp']
# mage
L=ai_prelude('mage')+[
 'execute if score #ab_mage e2_state matches 45 run tellraw @a[distance=..30] [{"text":"Хранитель Маяка заряжает заклинание!","color":"light_purple"}]',
 'execute if score #ab_mage e2_state matches 50 as @a[distance=..7] at @s run damage @s 6 eiv2:magic by @e[tag=e2_boss_mage,limit=1]',
 'execute if score #ab_mage e2_state matches 50 run particle minecraft:witch ~ ~1 ~ 0.5 0.5 0.5 0.1 26',
 'execute if score #ab_mage e2_state matches 50 run playsound minecraft:entity.evoker.cast_spell master @a[distance=..30] ~ ~ ~',
 'execute if score #ab_mage e2_state matches 190 run function eiv2:boss/blink_mage',
 'execute if score #ab_mage e2_state matches 240.. run scoreboard players set #ab_mage e2_state 0',
 'execute if score #pct e2_tmp matches ..50 if score #ph_mage e2_state matches 0 run function eiv2:boss/phase_mage',
 'execute if score #pct e2_tmp matches ..25 if score #enr_mage e2_state matches 0 run function eiv2:boss/enrage_mage']
F('boss/ai_mage','\n'.join(L))
F('boss/blink_mage','particle minecraft:portal ~ ~1 ~ 0.4 0.4 0.4 0.2 24\nexecute at @a[sort=nearest,limit=1,distance=..24] run tp @s ~ ~1 ~\nparticle minecraft:portal ~ ~1 ~ 0.4 0.4 0.4 0.2 24')
F('boss/phase_mage','\n'.join(['scoreboard players set #ph_mage e2_state 1','tellraw @a[distance=..30] [{"text":"Хранитель подпитывается тьмой и зовёт утопленников!","color":"dark_purple"}]']+heal_pct(10)+summon_inline('drowned',22,3,1,0.26,1.0,6,4)+summon_inline('drowned',22,3,1,0.26,1.0,6,4)))
F('boss/enrage_mage','\n'.join(['scoreboard players set #enr_mage e2_state 1',
 'attribute @s minecraft:attack_damage base set 5','attribute @s minecraft:movement_speed base set 0.34',
 'tellraw @a[distance=..30] [{"text":"Хранитель в ярости!","color":"red"}]']))
# hybrid
L=ai_prelude('hybrid')+[
 'execute if score #ab_hybrid e2_state matches 60 run tellraw @a[distance=..30] [{"text":"Страж Карьера замахивается секирой...","color":"gold"}]',
 'execute if score #ab_hybrid e2_state matches 70 as @a[distance=..4] at @s run damage @s 9 minecraft:mob_attack by @e[tag=e2_boss_hybrid,limit=1]',
 'execute if score #ab_hybrid e2_state matches 70 run particle minecraft:large_smoke ~ ~0.5 ~ 1 0.3 1 0.1 24',
 'execute if score #ab_hybrid e2_state matches 70 run playsound minecraft:entity.ravager.attack master @a[distance=..30] ~ ~ ~',
 'execute if score #ab_hybrid e2_state matches 130 as @a[distance=..5] at @s run damage @s 5 eiv2:magic by @e[tag=e2_boss_hybrid,limit=1]',
 'execute if score #ab_hybrid e2_state matches 130 run particle minecraft:witch ~ ~1 ~ 0.6 0.4 0.6 0.1 20',
 'execute if score #ab_hybrid e2_state matches 200.. run scoreboard players set #ab_hybrid e2_state 0',
 'execute if score #pct e2_tmp matches ..50 if score #ph_hybrid e2_state matches 0 run function eiv2:boss/phase_hybrid',
 'execute if score #pct e2_tmp matches ..25 if score #enr_hybrid e2_state matches 0 run function eiv2:boss/enrage_hybrid']
F('boss/ai_hybrid','\n'.join(L))
F('boss/phase_hybrid','\n'.join(['scoreboard players set #ph_hybrid e2_state 1','tellraw @a[distance=..30] [{"text":"Страж Карьера зовёт вепря!","color":"gold"}]']+summon_inline('piglin_brute',56,6,2,0.30,1.0,5,3)))
F('boss/enrage_hybrid','\n'.join(['scoreboard players set #enr_hybrid e2_state 1','attribute @s minecraft:attack_damage base set 14','attribute @s minecraft:movement_speed base set 0.36','tellraw @a[distance=..30] [{"text":"Страж в ярости!","color":"red"}]']))
# phys
L=ai_prelude('phys')+[
 'execute if score #ab_phys e2_state matches 55 run tellraw @a[distance=..30] [{"text":"Громила топает землю...","color":"red"}]',
 'execute if score #ab_phys e2_state matches 60 as @a[distance=..4] at @s run damage @s 14 minecraft:mob_attack by @e[tag=e2_boss_phys,limit=1]',
 'execute if score #ab_phys e2_state matches 60 run particle minecraft:large_smoke ~ ~0.5 ~ 1.2 0.3 1.2 0.1 30',
 'execute if score #ab_phys e2_state matches 60 run playsound minecraft:entity.ravager.roar master @a[distance=..30] ~ ~ ~',
 'execute if score #ab_phys e2_state matches 150 run effect give @a[distance=..8] minecraft:slowness 2 1 true',
 'execute if score #ab_phys e2_state matches 150 run tellraw @a[distance=..30] [{"text":"Громила ревёт! Земля дрожит!","color":"red"}]',
 'execute if score #ab_phys e2_state matches 200.. run scoreboard players set #ab_phys e2_state 0',
 'execute if score #pct e2_tmp matches ..66 if score #ph_phys e2_state matches 0 run function eiv2:boss/phase_phys',
 'execute if score #pct e2_tmp matches ..25 if score #enr_phys e2_state matches 0 run function eiv2:boss/enrage_phys']
F('boss/ai_phys','\n'.join(L))
F('boss/phase_phys','\n'.join(['scoreboard players set #ph_phys e2_state 1','tellraw @a[distance=..30] [{"text":"Громила втаптывает слизней в бой!","color":"red"}]']+summon_inline('slime',64,3,0,0.22,1.6,4,3)+summon_inline('slime',64,3,0,0.22,1.6,4,3)))
F('boss/enrage_phys','\n'.join(['scoreboard players set #enr_phys e2_state 1','attribute @s minecraft:attack_damage base set 10','attribute @s minecraft:movement_speed base set 0.34','tellraw @a[distance=..30] [{"text":"Громила в ярости!","color":"red"}]']))
# baron
L=ai_prelude('baron')+[
 'scoreboard players add #ab2_baron e2_state 1',
 'execute if score #ab2_baron e2_state matches 20 as @a[distance=..5] at @s run damage @s 2 eiv2:magic by @e[tag=e2_boss_baron,limit=1]',
 'execute if score #ab2_baron e2_state matches 20.. run scoreboard players set #ab2_baron e2_state 0',
 'execute if score #ab_baron e2_state matches 50 run tellraw @a[distance=..30] [{"text":"Хозяйка Глубин взывает к бездне!","color":"dark_purple"}]',
 'execute if score #ab_baron e2_state matches 55 as @a[distance=..6] at @s run damage @s 8 eiv2:magic by @e[tag=e2_boss_baron,limit=1]',
 'execute if score #ab_baron e2_state matches 55 run particle minecraft:soul ~ ~1 ~ 0.6 0.4 0.6 0.05 24',
 'execute if score #ab_baron e2_state matches 120.. run scoreboard players set #ab_baron e2_state 0',
 'execute if score #pct e2_tmp matches ..66 if score #ph1_baron e2_state matches 0 run function eiv2:boss/phase_baron1',
 'execute if score #pct e2_tmp matches ..33 if score #ph2_baron e2_state matches 0 run function eiv2:boss/phase_baron2',
 'execute if score #pct e2_tmp matches ..25 if score #enr_baron e2_state matches 0 run function eiv2:boss/enrage_baron']
F('boss/ai_baron','\n'.join(L))
F('boss/phase_baron1','\n'.join(['scoreboard players set #ph1_baron e2_state 1','tellraw @a[distance=..30] [{"text":"Хозяйка зовёт Теней под пирсом!","color":"dark_purple"}]']+summon_inline('stray',75,5,3,0.36,1.05,9,5)+summon_inline('stray',75,5,3,0.36,1.05,9,5)))
F('boss/phase_baron2','\n'.join(['scoreboard players set #ph2_baron e2_state 1','tellraw @a[distance=..30] [{"text":"Хозяйка зовёт Теней под пирсом!","color":"dark_purple"}]']+summon_inline('stray',75,5,3,0.36,1.05,9,5)+summon_inline('stray',75,5,3,0.36,1.05,9,5)))
F('boss/enrage_baron','\n'.join(['scoreboard players set #enr_baron e2_state 1','attribute @s minecraft:attack_damage base set 15','attribute @s minecraft:movement_speed base set 0.40','tellraw @a[distance=..30] [{"text":"Хозяйка в ярости!","color":"red"}]']))
# raid
L=ai_prelude('raid')+[
 'execute if score #ab_raid e2_state matches 85 run tellraw @a[distance=..40] [{"text":"☄ Архаэль зовёт метеорит! Отойди!","color":"light_purple","bold":true}]',
 'execute if score #ab_raid e2_state matches 90 run function eiv2:boss/meteor_cast',
 'execute if score #ab_raid e2_state matches 140 as @a[distance=..8] at @s run damage @s 10 eiv2:magic by @e[tag=e2_boss_raid,limit=1]',
 'execute if score #ab_raid e2_state matches 140 run particle minecraft:end_rod ~ ~1 ~ 0.8 0.4 0.8 0.1 30',
 'execute if score #ab_raid e2_state matches 180.. run scoreboard players set #ab_raid e2_state 0',
 'execute if score #pct e2_tmp matches ..66 if score #shstage e2_state matches 0 run function eiv2:boss/raid_shield1',
 'execute if score #pct e2_tmp matches ..33 if score #shstage e2_state matches 1 run function eiv2:boss/raid_shield2',
 'execute if score #shield_up e2_state matches 1 unless entity @e[tag=e2_raid_add,distance=..35] run function eiv2:boss/raid_shielddown',
 'execute if score #pct e2_tmp matches ..20 if score #enr_raid e2_state matches 0 run function eiv2:boss/enrage_raid']
F('boss/ai_raid','\n'.join(L))
F('boss/meteor_cast','execute at @a[sort=nearest,limit=1,distance=..40] run summon minecraft:armor_stand ~ ~ ~ {Tags:["e2_met"],Marker:1b,Invisible:1b}\nschedule function eiv2:boss/meteor_hit 40t')
F('boss/meteor_hit','execute as @e[tag=e2_met,limit=1] at @s run function eiv2:boss/meteor_hit2\nkill @e[tag=e2_met,limit=1]')
F('boss/meteor_hit2','execute as @a[distance=..3.5] run damage @s 14 eiv2:magic by @e[tag=e2_boss_raid,limit=1]\nparticle minecraft:explosion ~ ~1 ~ 1 0.6 1 0.1 20\nplaysound minecraft:entity.generic.explode master @a[distance=..40] ~ ~ ~ 0.8 1')
def raid_shield(n):
    L=[f'scoreboard players set #shstage e2_state {n}','scoreboard players set #shield_up e2_state 1',
     'effect give @s minecraft:resistance 999999 5 true',
     'tellraw @a[distance=..40] [{"text":"🛡 Архаэль прячется за щитом! Убей его капитанов!","color":"light_purple","bold":true}]']
    for _ in range(3): L+=summon_inline('zombie_villager',240,8,5,0.25,1.2,10,6,',"e2_raid_add","e2_elite"')
    return '\n'.join(L)
F('boss/raid_shield1', raid_shield(1))
F('boss/raid_shield2', raid_shield(2))
F('boss/raid_shielddown','\n'.join(['scoreboard players set #shield_up e2_state 0','effect clear @s minecraft:resistance','tellraw @a[distance=..40] [{"text":"Щит Архаэля пал! Бей!","color":"green","bold":true}]']))
F('boss/enrage_raid','\n'.join(['scoreboard players set #enr_raid e2_state 1','attribute @s minecraft:attack_damage base set 10','attribute @s minecraft:movement_speed base set 0.38','tellraw @a[distance=..40] [{"text":"Архаэль в ярости! Конец близок!","color":"red","bold":true}]']))
# tick_all + смерть/награды
_ta=[]
for _bid,_b in sorted(BOSSES.items()):
    _k=_b['key']; _pt=BOSS_PTS[_k]
    _ta.append(f'execute if score #gt e2_state matches 0 if score #alive_{_k} e2_state matches 1 positioned {_pt[0]} {_pt[1]} {_pt[2]} if entity @a[distance=..80] unless entity @e[tag=e2_boss_{_k}] run function eiv2:boss/missing_{_k}')
    _ta.append(f'execute if score #gt e2_state matches 0 if score #alive_{_k} e2_state matches 0 run scoreboard players remove #t_{_k} e2_state 1')
    _ta.append(f'execute if score #alive_{_k} e2_state matches 1 if entity @e[tag=e2_boss_{_k}] run scoreboard players add #bage_{_k} e2_state 1')
    _ta.append(f'execute if score #gt e2_state matches 0 if score #alive_{_k} e2_state matches 1 if score #bage_{_k} e2_state matches 100.. as @e[tag=e2_boss_{_k},limit=1] unless entity @a[distance=..40] run function eiv2:boss/missing_{_k}')
    _ta.append(f'execute if score #gt e2_state matches 0 if score #alive_{_k} e2_state matches 0 if score #t_{_k} e2_state matches ..0 positioned {_pt[0]} {_pt[1]} {_pt[2]} if entity @a[distance=..30] unless entity @e[tag=e2_drop_{_k}] run function eiv2:boss/spawn_{_k}')
    _ta.append(f'execute if score #alive_{_k} e2_state matches 1 as @e[tag=e2_boss_{_k},limit=1] at @s run function eiv2:boss/ai_{_k}')
    F(f'boss/death_{_k}','\n'.join([
     f'scoreboard players set #alive_{_k} e2_state 0',f'scoreboard players set #bage_{_k} e2_state 0',
     f'scoreboard players set #t_{_k} e2_state {_b["resp"]}',
     f'scoreboard players set #ph_{_k} e2_state 0',f'scoreboard players set #ph1_{_k} e2_state 0',f'scoreboard players set #ph2_{_k} e2_state 0',
     f'scoreboard players set #enr_{_k} e2_state 0',
     'scoreboard players set #shstage e2_state 0','scoreboard players set #shield_up e2_state 0',
     f'scoreboard players set #ab_{_k} e2_state 0',
     'bossbar set e2_bossbar visible false',
     f'execute positioned {_pt[0]} {_pt[1]} {_pt[2]} as @a[distance=..45] run function eiv2:boss/reward_{_k}',
     f'tellraw @a[distance=..90] [{{"text":"🏆 Босс повержен: {_b["name"]} !","color":"gold","bold":true}}]',
     f'playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] {_pt[0]} {_pt[1]} {_pt[2]}']))
    F(f'boss/missing_{_k}','\n'.join([f'kill @e[tag=e2_boss_{_k}]',f'scoreboard players set #alive_{_k} e2_state 0',f'scoreboard players set #bage_{_k} e2_state 0',f'scoreboard players set #t_{_k} e2_state {_b["resp"]}',f'scoreboard players set #ph_{_k} e2_state 0',f'scoreboard players set #ph1_{_k} e2_state 0',f'scoreboard players set #ph2_{_k} e2_state 0',f'scoreboard players set #enr_{_k} e2_state 0','scoreboard players set #shstage e2_state 0','scoreboard players set #shield_up e2_state 0',f'scoreboard players set #ab_{_k} e2_state 0','bossbar set e2_bossbar visible false']))
    _bit={'mage':1,'hybrid':2,'phys':4,'baron':8,'raid':16}[_k]
    _rw=[f'scoreboard players set #bk e2_tmp {_bit}',
         'scoreboard players operation #bk0 e2_tmp = #bk e2_tmp',
         'scoreboard players operation #q e2_tmp = @s e2_bk',
         'scoreboard players operation #q e2_tmp /= #bk0 e2_tmp',
         'scoreboard players operation #q e2_tmp %= #c2 e2_tmp',
         'scoreboard players operation #bk e2_tmp = #q e2_tmp',
         'scoreboard players operation #bk e2_tmp *= #bk0 e2_tmp',
         f'execute if score #bk e2_tmp matches 0 run scoreboard players add @s e2_xp {_b["xp"]}',
         f'execute if score #bk e2_tmp matches 0 run scoreboard players add @s e2_money {_b["money"]}',
         f'execute if score #bk e2_tmp matches 1.. run scoreboard players add @s e2_xp {_b["xp"]//5}',
         f'execute if score #bk e2_tmp matches 1.. run scoreboard players add @s e2_money {_b["money"]//3}',
         f'scoreboard players set #bk e2_tmp {_bit}',
         'scoreboard players operation #q e2_tmp = @s e2_bk',
         'scoreboard players operation #q e2_tmp /= #bk e2_tmp',
         'scoreboard players operation #q e2_tmp %= #c2 e2_tmp',
         'execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_bk += #bk e2_tmp',
         f'scoreboard players add @s e2_pit_{_k} 1',
         f'execute if score @s e2_pit_{_k} matches 8.. run function eiv2:boss/pity_{_k}']
    if _k=='mage': _rw.append('execute if score @s e2_qstage matches 4 run function eiv2:quest/progress')
    if _k in ('hybrid','phys','baron'): _rw.append('execute if score @s e2_qstage matches 5 run function eiv2:quest/progress')
    if _k=='raid':
        _rw+=['scoreboard players add @s e2_raidkills 1',
               f'scoreboard players set #bit{ARTIFACT_BIT} e2_tmp {1<<ARTIFACT_BIT}',
               f'scoreboard players operation #q e2_tmp = @s e2_recipes',
               f'scoreboard players operation #q e2_tmp /= #bit{ARTIFACT_BIT} e2_tmp',
               'scoreboard players operation #q e2_tmp %= #c2 e2_tmp',
               f'execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_recipes += #bit{ARTIFACT_BIT} e2_tmp',
               'tellraw @s [{"text":"🔓 Открыты рецепты артефактов у Алхимика!","color":"light_purple"}]']
    _rw+=['function eiv2:player/levelup_check','tag @s add e2_vac','schedule function eiv2:combat/vacuum 2t']
    F(f'boss/reward_{_k}','\n'.join(_rw))
    if _k=='raid':
        F('boss/pity_raid','\n'.join(['scoreboard players set @s e2_pit_raid 0','give @s '+give_str('essence_fallen',0,1),'tellraw @s [{"text":"Гарантированная награда: Эссенция падшего!","color":"gold"}]']))
    else:
        F(f'boss/pity_{_k}','\n'.join([f'scoreboard players set @s e2_pit_{_k} 0','give @s '+give_str(_b['leg'],0,1),'tellraw @s [{"text":"🎁 Гарантированная легендарная часть за 8 убийств босса!","color":"gold","bold":true}]','playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3']))
F('boss/tick_all','\n'.join(_ta))

# ---------- спавнер по точкам ----------
def spawn_at(mid, point, idx):
    spawn_fn(mid, point)
    _k=ALLMOBS[mid]["key"]
    for _nm,_tg in ((f'mob_spawn_{_k}',f'mob_spawn_{_k}_p{idx}'),(f'mob_land_{_k}',f'mob_land_{_k}_p{idx}')):
        _s=os.path.join(ROOT,f'data/eiv2/function/{_nm}.mcfunction')
        if os.path.exists(_s):
            _t=open(_s,encoding='utf-8').read()
            _t=_t.replace(f'e2_drop_{_k}',f'e2_drop_{_k}_p{idx}').replace(f'e2pt_{_k}',f'e2pt_{_k}_p{idx}').replace(f'mob/land_{_k}',f'mob/land_{_k}_p{idx}').replace(f'"e2pt_{_k}_p{idx}"',f'"e2pt_{_k}_p{idx}","e2sp_{_k}_p{idx}"')
            open(_s,'w',encoding='utf-8').write(_t)
            os.rename(_s,os.path.join(ROOT,f'data/eiv2/function/{_tg}.mcfunction'))
_sp=[]
PTS['white']=[[1040,69,64],[1043,66,48],[1083,70,25],[1076,99,128],[878,55,51],[942,69,119],[1040,71,283],[1100,61,198],[902,69,304],[861,63,210]]
_wt0=[6,5,1,3,1,3,2,4,4,3]
_wpts=[]
for _pt in PTS['white']:
    for _dx,_dz in [(0,0),(15,0),(-15,0),(0,15),(0,-15),(15,15),(-15,-15),(15,-15),(-15,15),(8,8)]: _wpts.append([_pt[0]+_dx,_pt[1],_pt[2]+_dz])
PTS['white']=_wpts
_wt=[_t for _t in _wt0 for _ in range(10)]
for i,pt in enumerate(PTS['white']):
    mid=_wt[i]; spawn_at(mid,pt,i)
    _k=ALLMOBS[mid]["key"]
    F(f'spawner/pt_{_k}_p{i}', '\n'.join([
     f'execute store result score #c e2_tmp if entity @e[tag=e2sp_{_k}_p{i}]',
     f'execute if score #c e2_tmp matches 2.. run scoreboard players set #spt_{_k}_p{i} e2_state 30',
     'execute if score #c e2_tmp matches 2.. run return 0',
     f'execute if score #spt_{_k}_p{i} e2_state matches 1.. run scoreboard players remove #spt_{_k}_p{i} e2_state 1',
     f'execute if score #spt_{_k}_p{i} e2_state matches 1.. run return 0',
     f'execute if score #c e2_tmp matches ..1 unless entity @a[distance=..7] unless entity @e[tag=e2_drop_{_k}_p{i}] run function eiv2:mob_spawn_{_k}_p{i}']))
    _sp.append(f'execute positioned {pt[0]} {pt[1]} {pt[2]} if entity @a[distance=..20] run function eiv2:spawner/pt_{_k}_p{i}')
    _sp.append(f'execute positioned {pt[0]} {pt[1]} {pt[2]} unless entity @a[distance=..32] run scoreboard players set #spt_{_k}_p{i} e2_state 0')
    _sp.append(f'execute positioned {pt[0]} {pt[1]} {pt[2]} if entity @a[distance=..32] as @e[tag=e2sp_{_k}_p{i},distance=20..] run function eiv2:combat/leash_back')
PTS['elite']=[[851,54,-7],[904,55,37],[994,55,-200],[851,63,98],[886,58,105],[906,61,138]]
_et20=[7,8,8,9,10,11]
_epts=[]
for _pt in PTS['elite']:
    for _dx,_dz in [(0,0),(15,0)]: _epts.append([_pt[0]+_dx,_pt[1],_pt[2]+_dz])
PTS['elite']=_epts
_et2=[_t for _t in _et20 for _ in range(2)]
for i,pt in enumerate(PTS['elite']):
    mid=_et2[i]; spawn_at(mid,pt,i)
    _k=ALLMOBS[mid]["key"]
    F(f'spawner/pt_{_k}_p{i}', '\n'.join([
     f'execute store result score #c e2_tmp if entity @e[tag=e2sp_{_k}_p{i}]',
     f'execute if score #c e2_tmp matches 2.. run scoreboard players set #spt_{_k}_p{i} e2_state 30',
     'execute if score #c e2_tmp matches 2.. run return 0',
     f'execute if score #spt_{_k}_p{i} e2_state matches 1.. run scoreboard players remove #spt_{_k}_p{i} e2_state 1',
     f'execute if score #spt_{_k}_p{i} e2_state matches 1.. run return 0',
     f'execute if score #c e2_tmp matches ..1 unless entity @a[distance=..7] unless entity @e[tag=e2_drop_{_k}_p{i}] run function eiv2:mob_spawn_{_k}_p{i}']))
    _sp.append(f'execute positioned {pt[0]} {pt[1]} {pt[2]} if entity @a[distance=..20] run function eiv2:spawner/pt_{_k}_p{i}')
    _sp.append(f'execute positioned {pt[0]} {pt[1]} {pt[2]} unless entity @a[distance=..32] run scoreboard players set #spt_{_k}_p{i} e2_state 0')
    _sp.append(f'execute positioned {pt[0]} {pt[1]} {pt[2]} if entity @a[distance=..32] as @e[tag=e2sp_{_k}_p{i},distance=20..] run function eiv2:combat/leash_back')
_sh=len(_sp)//2
F('spawner/tick_a','\n'.join(_sp[:_sh]))
F('spawner/tick_b','\n'.join(_sp[_sh:]))
F('spawner/tick','\n'.join(_sp))

# ---------- узлы сбора ----------
_gi=[]; _gt=[]
for i,pt in enumerate(PTS['flower']):
    blk='poppy' if i%2==0 else 'dandelion'
    _gi.append(f'setblock {pt[0]} {pt[1]} {pt[2]} minecraft:{blk}')
    _gt.append(f'execute unless block {pt[0]} {pt[1]} {pt[2]} minecraft:{blk} if score #node{i} e2_state matches 0 run scoreboard players set #node{i} e2_state 60')
    _gt.append(f'execute if score #node{i} e2_state matches 1.. run scoreboard players remove #node{i} e2_state 1')
    _gt.append(f'execute if score #node{i} e2_state matches 0 unless block {pt[0]} {pt[1]} {pt[2]} minecraft:{blk} run setblock {pt[0]} {pt[1]} {pt[2]} minecraft:{blk}')
for i,pt in enumerate(PTS['ore']):
    j=i+100
    blk='iron_ore' if i%2==0 else 'copper_ore'
    _gi.append(f'setblock {pt[0]} {pt[1]} {pt[2]} minecraft:{blk}')
    _gt.append(f'execute unless block {pt[0]} {pt[1]} {pt[2]} minecraft:{blk} if score #node{j} e2_state matches 0 run scoreboard players set #node{j} e2_state 120')
    _gt.append(f'execute if score #node{j} e2_state matches 1.. run scoreboard players remove #node{j} e2_state 1')
    _gt.append(f'execute if score #node{j} e2_state matches 0 unless block {pt[0]} {pt[1]} {pt[2]} minecraft:{blk} run setblock {pt[0]} {pt[1]} {pt[2]} minecraft:{blk}')
F('gather/init','\n'.join([f'scoreboard players set #node{i} e2_state 0' for i in range(len(PTS['flower']))]+[f'scoreboard players set #node{i+100} e2_state 0' for i in range(len(PTS['ore']))]+_gi))
F('gather/tick','\n'.join(_gt))
print('part3c done')

# flatten: все функции плоско в корне function/ (без подпапок), ссылки eiv2:<folder>/ -> eiv2:<folder>_
_FOLDERS=['admin','boss','class','combat','craft','enhance','gather','mob','npc','player','quest','shop','spawner','unlock']
for _dp,_dn,_fs in os.walk(os.path.join(ROOT,'data')):
    for _f in _fs:
        if _f.endswith(('.mcfunction','.json')):
            _p=os.path.join(_dp,_f); _t=open(_p,encoding='utf-8').read(); _o=_t
            for _fd in _FOLDERS: _t=_t.replace(f'eiv2:{_fd}/',f'eiv2:{_fd}_')
            if _t!=_o: open(_p,'w',encoding='utf-8').write(_t)
_lf=os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')
_lt=open(_lf,encoding='utf-8').read()
if 'EIV2 LOAD OK' not in _lt:
    open(_lf,'w',encoding='utf-8').write('tellraw @a [{"text":"[EIV2] v49 LOAD OK | diag: /trigger e2_trig set 200","color":"green"}]\ntitle @a title {\"text\":\"EIVARA II v49\",\"color\":\"gold\",\"bold\":true}\ngamerule doDaylightCycle false\ntime set day\nweather clear 1000000\nscoreboard objectives add e2_state dummy\n'+_lt)

# ---------- инлайн ensure в tick + диагностика в чат ----------
try:
    _ens=open(os.path.join(ROOT,'data/eiv2/function/npc_ensure.mcfunction'),encoding='utf-8').read()
    _tp=os.path.join(ROOT,'data/eiv2/function/main_tick.mcfunction')
    _tt=open(_tp,encoding='utf-8').read()
    if 'function eiv2:npc_ensure' in _tt and 'summon minecraft:zombie_villager 988' not in _tt:
        pass # v5: tick without inline ensure
    if False and 'TICK OK' not in _tt:
        _tt='execute unless score #tick_v5 e2_state matches 1 run tellraw @a [{"text":"[EIV2] TICK OK","color":"green"}]\nexecute unless score #tick_v5 e2_state matches 1 run scoreboard players set #tick_v5 e2_state 1\n'+_tt
    open(_tp,'w',encoding='utf-8').write(_tt)
    _ap=os.path.join(ROOT,'data/eiv2/function/admin_menu.mcfunction')
    _at=open(_ap,encoding='utf-8').read()
    if False and 'matches 102' not in _at:
        _at=_at.rstrip('\n')+'\nexecute if score @s e2_trig matches 102 run give @s '+give_str('sword_t1',0,1)+'\n'
        open(_ap,'w',encoding='utf-8').write(_at)
    _lf2=os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')
    _lt2=open(_lf2,encoding='utf-8').read()
    if False and 'e2test' not in _lt2:
        _diag=('kill @e[tag=e2test]\n'
         'summon minecraft:zombie_villager 991 72 178 {Tags:["e2test"]}\n'
         'execute if entity @e[tag=e2test] run tellraw @a [{"text":"[EIV2] TEST bare villager EXISTS","color":"green"}]\n'
         'execute unless entity @e[tag=e2test] run tellraw @a [{"text":"[EIV2] TEST bare villager MISSING","color":"red"}]\n'
         'execute unless entity @e[tag=e2_elder,type=minecraft:zombie_villager] run tellraw @a [{"text":"[EIV2] missing: elder","color":"red"}]\n'
         'execute unless entity @e[tag=e2_merchant,type=minecraft:zombie_villager] run tellraw @a [{"text":"[EIV2] missing: merchant","color":"red"}]\n'
         'execute unless entity @e[tag=e2_trainer,type=minecraft:zombie_villager] run tellraw @a [{"text":"[EIV2] missing: trainer","color":"red"}]\n'
         'execute unless entity @e[tag=e2_smith,type=minecraft:zombie_villager] run tellraw @a [{"text":"[EIV2] missing: smith","color":"red"}]\n'
         'execute unless entity @e[tag=e2_crafter,type=minecraft:zombie_villager] run tellraw @a [{"text":"[EIV2] missing: crafter","color":"red"}]\n'
         'execute if entity @e[tag=e2_elder,type=minecraft:zombie_villager] run tellraw @a [{"text":"[EIV2] elder OK","color":"green"}]\n')
        _lt2=_lt2.replace('setworldspawn', _diag+'setworldspawn', 1)
        open(_lf2,'w',encoding='utf-8').write(_lt2)
    print('inline+diag postprocess done')
except Exception as _e:
    print('inline+diag skipped:',_e)


# ---------- v4 диагностика: маркеры билда, тесты призыва, инлайн мечей ----------
try:
    _am=os.path.join(ROOT,'data/eiv2/function/admin_menu.mcfunction')
    _a=open(_am,encoding='utf-8').read()
    if False and 'ADMIN MENU RUN' not in _a:
        _a='tellraw @s [{"text":"[EIV2] ADMIN MENU RUN","color":"aqua"}]\n'+_a
    if False and 'matches 103' not in _a:
        _a=_a.rstrip('\n')+'\nexecute if score @s e2_trig matches 103 run give @s minecraft:iron_sword\n'
    if 'e2_item:"sword_art"' not in _a:
        _swords=['sword_t1','sword_t2l','sword_t2m','sword_t3','sword_leg','sword_art']
        _rep='\n'.join('execute if score @s e2_trig matches 101 run give @s '+give_str(_i,0,1) for _i in _swords)
        _a=_a.replace('execute if score @s e2_trig matches 101 run function eiv2:admin_give', _rep)
    open(_am,'w',encoding='utf-8').write(_a)
    _lf3=os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')
    _l3=open(_lf3,encoding='utf-8').read()
    if False and 'e2test2' not in _l3:
        _d2=('kill @e[tag=e2test2]\n'
         'summon minecraft:zombie_villager 994 72 178 {Tags:["e2test2"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}\n'
         'execute if entity @e[tag=e2test2] run tellraw @a [{"text":"[EIV2] TEST full-NBT villager EXISTS","color":"green"}]\n'
         'execute unless entity @e[tag=e2test2] run tellraw @a [{"text":"[EIV2] TEST full-NBT villager MISSING","color":"red"}]\n')
        _l3=_l3.replace('setworldspawn', _d2+'setworldspawn',1)
    if False and 'BUILD v5' not in _l3:
        _l3=_l3.replace('setworldspawn','tellraw @a [{"text":"[EIV2] BUILD v5 diag","color":"light_purple"}]\nsetworldspawn',1)
    open(_lf3,'w',encoding='utf-8').write(_l3)
    _tkp=os.path.join(ROOT,'data/eiv2/function/main_tick.mcfunction')
    _tk=open(_tkp,encoding='utf-8').read()
    if 'TICK OK v5' not in _tk:
        _tk=_tk.replace('[EIV2] TICK OK','[EIV2] TICK OK v5')
        open(_tkp,'w',encoding='utf-8').write(_tk)
    print('v4 diag done')
except Exception as _e:
    print('v4 diag skipped:',_e)


# ---------- GUI в стиле eivar: окно-вагонетка у NPC, кнопки-предметы ----------
try:
    _GT={'elder':('Старейшина Ульрик','gold'),'merchant':('Торговка Ярина','aqua'),'trainer':('Наставник Олаф','green'),'smith':('Кузнец Дурин','red'),'crafter':('Алхимик Ремиус','light_purple')}
    _ALLACTS=[]
    def _fill():
        return [f'item replace entity @s container.{i} with minecraft:black_stained_glass_pane[custom_data={{e2_gui:1b}},hide_tooltip={{}}]' for i in range(27)]
    def _item(icon,name,color,act,lore=None):
        _nm=name+(' — '+lore if lore else '')
        return f"minecraft:{icon}[custom_name='{J_({'text':_nm,'color':color,'italic':False,'bold':True})}',custom_data={{e2_gui:1b,e2_act:{act}}},max_stack_size=1]"
    def _btn(slot,icon,name,color,act,lore=None):
        return f'item replace entity @s container.{slot} with '+_item(icon,name,color,act,lore)
    def _iname(iid,fb): return ITEMS.get(iid,{}).get('name',fb)
    def _imat(iid,fb): return ITEMS.get(iid,{}).get('mat',fb)
    def _ga(act,body,close=False):
        _ALLACTS.append(act)
        L=['clear @s *[custom_data~{e2_gui:1b}]']+body
        L.append('execute as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..8,sort=nearest,limit=1] run function eiv2:gui_draw')
        F(f'gui/a_{act}','\n'.join(L))
    _ga(900,[])
    # тренер: выбор класса (закрывает окно)
    F('gui/draw_trainer','\n'.join(_fill()+[_btn(4,'paper','Выбери класс','yellow',900,'Нажми на оружие ниже'),_btn(11,'iron_sword','Мечник (крит)','green',101,'Стартовый комплект мечника'),_btn(13,'blaze_rod','Маг','light_purple',102,'Стартовый комплект мага'),_btn(15,'iron_axe','Танк с топором','red',103,'Стартовый комплект танка')]))
    _ga(101,['function eiv2:class_choose_1'],close=True)
    _ga(102,['function eiv2:class_choose_2'],close=True)
    _ga(103,['function eiv2:class_choose_3'],close=True)
    # старейшина: динамическая кнопка по стадии
    _d=_fill()+[_btn(4,'writable_book','Задания','yellow',900,'Текущий квест')]
    for _st,_act,_fx,_lb in [(0,201,'quest_q1a','Взять квест: Первые мобы'),(2,202,'quest_q2a','Взять квест: Руки из озера'),(3,203,'quest_q3turn','Завершить квест'),(4,204,'quest_q4turn','Завершить квест'),(5,205,'quest_q5turn','Завершить квест'),(6,206,'quest_q6turn','Завершить квест'),(7,207,'quest_raid_gate','Открыть врата (3 осколка)')]:
        _d.append(f"execute as @a[distance=..10,sort=nearest,limit=1] if score @s e2_qstage matches {_st} run item replace entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder] container.13 with "+_item('writable_book',_lb,'yellow',_act))
        _ga(_act,[f'function eiv2:{_fx}'])
    _d.append("execute as @a[distance=..10,sort=nearest,limit=1] if score @s e2_qstage matches 1 if score @s e2_qprog < @s e2_qneed run item replace entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder] container.13 with "+_item('paper','Первые мобы: убей 10 обычных тварей','gray',900))
    _d.append("execute as @a[distance=..10,sort=nearest,limit=1] if score @s e2_qstage matches 1 if score @s e2_qprog >= @s e2_qneed run item replace entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder] container.13 with "+_item('writable_book','Завершить квест: Первые мобы','yellow',208))
    _ga(208,['function eiv2:quest_q1turn'])
    F('gui/draw_elder','\n'.join(_d))
    # лавка: покупка (верх) и продажа (низ)
    _d=_fill()+[_btn(4,'paper','Лавка Миры','aqua',900,'Покупка — верхний ряд, продажа — нижний')]
    _buy=[('potion_hp',301,'12 монет'),('star_s',302,'60 монет'),('star_b',303,'250 монет'),('bread2',304,'3 монеты')]
    for _i,(_iid,_act,_pr) in enumerate(_buy):
        _d.append(_btn(10+_i,_imat(_iid,'paper'),_iname(_iid,'Товар'),"yellow",_act,f'Купить — {_pr}'))
        _ga(_act,[f'function eiv2:shop_buy_{_iid}'])
    _sell=[('lake_ore',311),('bay_flower',312),('lake_iron',313),('flower_essence',314),('pearl',315),('candle',316)]
    for _i,(_iid,_act) in enumerate(_sell):
        _d.append(_btn(19+_i,_imat(_iid,'paper'),'Продать: '+_iname(_iid,'ресурс'),'green',_act,'Нажми — продать всё, что есть'))
        _ga(_act,[f'function eiv2:shop_sell_{_iid}'])
    F('gui/draw_merchant','\n'.join(_d))
    # кузнец
    F('gui/draw_smith','\n'.join(_fill()+[_btn(4,'paper','Заточка Грома','red',900,'Цена: 10+15 за уровень'),_btn(13,'anvil','Заточить предмет в руке','red',401,'Нужна звезда. Провал ломает предмет!')]))
    _ga(401,['function eiv2:enhance_start'])
    # крафты: страницы по 18 рецептов
    _res_list=[]
    for _c in CREC:
        _r=None
        for _a in ('out','res','result','item','iid','id'):
            _v=getattr(_c,_a,None)
            if isinstance(_v,str): _r=_v; break
        if _r and _r in ITEMS: _res_list.append((_r,_c))
    if not _res_list:
        _fd=os.path.join(ROOT,'data/eiv2/function')
        for _fn in sorted(os.listdir(_fd)):
            if _fn.startswith('craft_') and _fn.endswith('.mcfunction'):
                _r=_fn[6:-12]
                if _r in ITEMS: _res_list.append((_r,None))
        print('v7 craft fallback list:',len(_res_list))
    _maxp=(len(_res_list)-1)//18 if _res_list else 0
    _d=_fill()+[_btn(0,'paper','< Назад','gray',590),_btn(8,'paper','Вперёд >','gray',591),_btn(4,'crafting_table','Крафты Рема','light_purple',900,'Клик — создать предмет')]
    for _i,(_r,_c) in enumerate(_res_list):
        _slot=9+(_i%18); _pg=_i//18
        _cost=', '.join(f"{ITEMS[m]['name']} x{n}" for m,n in _c.mats) if _c is not None else 'Нажми — создать'
        _d.append(f"execute if score #gui_page e2_state matches {_pg} run "+_btn(_slot,ITEMS[_r]['mat'],ITEMS[_r]['name'],'yellow',500+_i,_cost))
        _ga(500+_i,[f'function eiv2:craft_{_r}'])
    _ga(590,['scoreboard players set #gui_page e2_state 0'])
    _ga(591,[f'scoreboard players set #gui_page e2_state {_maxp}'])
    F('gui/draw_crafter','\n'.join(_d))
    print('v7 craft recipes in GUI:',len(_res_list),'pages:',_maxp+1)
    # архивариус: база мобов и боссов
    _GT['archivist']=('Архивариус Таль','yellow')
    _ARCH=[ALLMOBS[i] for i in range(1,12)]+[BOSSES[i] for i in range(21,26)]
    def _L2(iid, chance, cnt=1):
        _e={'type':'minecraft:item','name':'minecraft:'+ITEMS[iid]['mat'],
           'functions':[{'function':'minecraft:set_components','components':comp_item(iid)}]}
        if cnt!=1: _e['functions'].append({'function':'minecraft:set_count','count':{'type':'minecraft:uniform','min':cnt[0],'max':cnt[1]}})
        if chance is not None: _e['conditions']=[{'condition':'minecraft:random_chance','chance':chance}]
        return _e
    def _drops_of(_m):
        globals()['L']=_L2
        _ent=boss_entries(_m) if _m['key'] in BOSS_PTS else (elite_entries(_m) if _m.get('elite') else white_entries(_m))
        _out=[]
        for _e in _ent:
            _iid=None
            for _fn in _e.get('functions',[]):
                if _fn.get('function')=='minecraft:set_components':
                    _iid=_fn.get('components',{}).get('minecraft:custom_data',{}).get('e2_item')
            _mat=_e.get('name','').split(':')[-1]
            _ch=1.0
            for _cd in _e.get('conditions',[]):
                if _cd.get('condition')=='minecraft:random_chance': _ch=_cd.get('chance',1.0)
            if _iid and _iid in ITEMS: _out.append((_ch,ITEMS[_iid]['name'],ITEMS[_iid]['mat']))
            elif _mat: _out.append((_ch,_mat,_mat))
        _out.sort(reverse=True)
        return _out[:8]
    _ga(600,['scoreboard players set #arch_sel e2_state 0'])
    _amain=_fill()+[_btn(4,'book','Архивариус Таль','yellow',900,'База мобов и боссов')]
    for _i,_m in enumerate(_ARCH):
        _icon='nether_star' if _m['et']=='wither' else _m['et']+'_spawn_egg'
        _col='red' if _m['key'] in BOSS_PTS else ('gold' if _m.get('elite') else 'white')
        _kind='Босс' if _m['key'] in BOSS_PTS else ('Элита' if _m.get('elite') else 'Обычный моб')
        _amain.append(_btn(9+_i,_icon,f"Lv{_m['lvl']} {_m['name']}",_col,601+_i,_kind))
        _ga(601+_i,[f'scoreboard players set #arch_sel e2_state {_i+1}'])
    F('gui/draw_archivist_main','\n'.join(_amain))
    _apage=_fill()+[_btn(0,'arrow','< К списку','gray',600,'Назад'),_btn(26,'barrier','Закрыть','red',900)]
    for _i,_m in enumerate(_ARCH):
        _sel=_i+1; _g=f'execute if score #arch_sel e2_state matches {_sel} run '
        _kind='Босс' if _m['key'] in BOSS_PTS else ('Элита' if _m.get('elite') else 'Обычный моб')
        _apage.append(_g+_btn(4,'paper',f"{_m['name']} · Lv{_m['lvl']}",'yellow',600,_kind))
        _apage.append(_g+_btn(10,'paper',f"HP: {_m['hp']}",'red',600,f"Физ.атака {_m.get('pd',0)} · Маг.атака {_m.get('md',0)}"))
        _apage.append(_g+_btn(11,'paper',f"Броня: физ {_m.get('arm',0)} / маг {_m.get('marm',0)}",'aqua',600,f"XP {_m.get('xp',0)}"))
        _apage.append(_g+_btn(12,'paper',f"Награда: {_m.get('xp',0)} XP, {_m.get('money',0)} монет",'gold',600,'Скорость '+str(_m.get('spd',''))))
        for _j,(_ch,_nm,_mt) in enumerate(_drops_of(_m)):
            _apage.append(_g+_btn(19+_j,_mt,_nm,'white',600,f'Шанс {round(_ch*100)}%'))
    F('gui/draw_archivist_page','\n'.join(_apage))
    F('gui/draw_archivist','\n'.join([
        'execute unless score #arch_sel e2_state matches 0.. run scoreboard players set #arch_sel e2_state 0',
        'execute if score #arch_sel e2_state matches 0 run function eiv2:gui_draw_archivist_main',
        'execute if score #arch_sel e2_state matches 1.. run function eiv2:gui_draw_archivist_page']))
    # диспетчер отрисовки + открытие окон
    F('gui/draw','\n'.join(f'execute if entity @s[tag=e2_gui_{k}] run function eiv2:gui_draw_{k}' for k in _GT))
    for _k,(_nm,_col) in _GT.items():
        F(f'gui/open_{_k}','\n'.join([
            f"execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_{_k}] at @e[tag=e2_{_k},type=minecraft:zombie_villager] run summon minecraft:chest_minecart ~ ~0.85 ~ {{Tags:[\"e2_gui\",\"e2_gui_{_k}\",\"e2_v14\"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{{\"text\":\"{_nm}\",\"color\":\"{_col}\"}}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{{Name:\"minecraft:air\"}}}}",
            f'execute as @e[type=minecraft:chest_minecart,tag=e2_gui_{_k}] run function eiv2:gui_draw',
            'playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.6 1.1']))
    # клик-обработчик (паттерн eivar gui/click)
    _cl=[]
    for _act in _ALLACTS:
        for _slot in ('player.cursor','container.*','armor.*','weapon.offhand'):
            _cl.append(f'execute if items entity @s {_slot} *[custom_data~{{e2_act:{_act}}}] run return run function eiv2:gui_a_{_act}')
    _cl+=['clear @s *[custom_data~{e2_gui:1b}]','execute as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..8,sort=nearest,limit=1] run function eiv2:gui_draw']
    F('gui/click','\n'.join(_cl))
    # вход по NPC: окно + подсказка вместо чат-меню
    _HINT={'elder':'кликни по окну у меня на груди — там задания.','trainer':'кликни по окну у меня на груди и выбери класс.','merchant':'кликни по окну у меня на груди.','smith':'кликни по окну у меня на груди.','crafter':'кликни по окну у меня на груди.'}
    _HINT['archivist']='кликни по окну у меня на груди — покажу базу мобов и боссов.'
    for _k,(_nm,_col) in _GT.items():
        F(f'npc/{_k}','\n'.join([f'advancement revoke @s only eiv2:npc/{_k}',f'function eiv2:gui_open_{_k}','execute if score @s e2_hintcd matches 0 run tellraw @s '+J_([{'text':_nm+': ','color':_col,'bold':True},{'text':_HINT[_k],'color':'white'}]),'scoreboard players set @s e2_hintcd 600']))
    _tp3=os.path.join(ROOT,'data/eiv2/function/main_tick.mcfunction')
    _tt3=open(_tp3,encoding='utf-8').read()
    if 'tag=e2_gui_elder] 988' not in _tt3:
        _pins='\n'.join([]+['execute if score #gt e2_state matches 0 as @e[tag=e2_npc] run data merge entity @s {Fire:0}','execute if score #gt e2_state matches 0 as @e[tag=e2_mob] run data merge entity @s {Fire:0}'])
        _a3='execute if score #gt e2_state matches 16 run function eiv2:npc_ensure'
        assert _a3 in _tt3, 'tick anchor missing'
        _tt3=_tt3.replace(_a3,_pins+'\n'+_a3,1)
        open(_tp3,'w',encoding='utf-8').write(_tt3)
    _lrp=os.path.join(ROOT,'data/eiv2/function/load_reset.mcfunction')
    _lrt=open(_lrp,encoding='utf-8').read()
    for _k in ('elder','merchant','trainer','smith','crafter'):
        _lrt+=f'\nadvancement revoke @a only eiv2:npc/{_k}'
    open(_lrp,'w',encoding='utf-8').write(_lrt)
    # строки детекта GUI в tick (как eivar tick)
    _tp=os.path.join(ROOT,'data/eiv2/function/main_tick.mcfunction')
    _t=open(_tp,encoding='utf-8').read()
    _anchor='execute as @a at @s run function eiv2:player_tick'
    if 'gui_click' not in _t and _anchor in _t:
        _ins=_anchor+'\n'+'\n'.join([f"execute as @a at @s if items entity @s {_s} *[custom_data~{{e2_gui:1b}}] run function eiv2:gui_click" for _s in ('player.cursor','container.*','armor.*','weapon.offhand')])
        _t=_t.replace(_anchor,_ins,1)
        open(_tp,'w',encoding='utf-8').write(_t)
    print('v7 GUI done, acts:',len(_ALLACTS))
except Exception as _e:
    import traceback; traceback.print_exc(); print('v7 GUI skipped:',_e)


# ---------- HUD как в eivar: actionbar, боссбар квеста, всплывающий урон ----------
try:
    _SEG=('{"text":"❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_ph"},"color":"red"},'
     '{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_hpm"},"color":"red"},'
     '{"text":"  ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},'
     '{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},'
     '{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},'
     '{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"},'
                         '{"text":"","color":"dark_red","italic":false}')
    _HUDL=[
     'scoreboard players operation @s e2_mhpd = @s e2_mhpdisp',
     'scoreboard players operation @s e2_hpd = @s e2_ph',
     'scoreboard players operation @s e2_hpd /= #c10 e2_tmp',
     'scoreboard players operation @s e2_heal10 = @s e2_heal100',
     'execute if score @s e2_hflash matches 1.. run scoreboard players remove @s e2_hflash 1',
     'scoreboard players operation @s e2_heal10 += #c5 e2_tmp',
     'scoreboard players operation @s e2_heal10 /= #c10 e2_tmp',
     'scoreboard players operation @s e2_healw = @s e2_heal10',
     'scoreboard players operation @s e2_healw /= #c10 e2_tmp',
     'scoreboard players operation @s e2_healf = @s e2_heal10',
     'scoreboard players operation @s e2_healf %= #c10 e2_tmp',
     'execute if score @s e2_heal10 matches ..9 if score @s e2_hflash matches 1.. run title @s actionbar ["",{"text":"+0.","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_heal10"},"color":"green","bold":true},{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]',
     'execute if score @s e2_heal10 matches ..9 unless score @s e2_hflash matches 1.. run title @s actionbar ["",{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]',
     'execute unless score @s e2_heal10 matches ..9 if score @s e2_hflash matches 1.. run title @s actionbar ["",{"text":"+","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_healw"},"color":"green","bold":true},{"text":".","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_healf"},"color":"green","bold":true},{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]',
     'execute unless score @s e2_heal10 matches ..9 unless score @s e2_hflash matches 1.. run title @s actionbar ["",{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]',
     'scoreboard players set #qpc e2_tmp 0',
     'execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp = @s e2_qprog',
     'execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp *= #c100 e2_tmp',
     'execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp /= @s e2_qneed',
     'execute store result bossbar eiv2:quest value run scoreboard players get #qpc e2_tmp',
     'execute if score @s e2_qstage matches 1..8 run bossbar set eiv2:quest players @s',
     'execute if score @s e2_qstage matches 21 run bossbar set eiv2:quest players @s',
     'execute if score @s e2_qstage matches 1..8 run bossbar set eiv2:quest visible false',
     'execute if score @s e2_qstage matches 21 run bossbar set eiv2:quest visible false',
     'execute unless score @s e2_qstage matches 1..8 unless score @s e2_qstage matches 21 run bossbar set eiv2:quest visible false',
     'execute if score @s e2_qstage matches 0 run bossbar set eiv2:quest name ["",{"text":"Первые мобы","color":"yellow","italic":false},{"text":": возьми квест у Ульрика","color":"white","italic":false}]',
     'execute if score @s e2_qstage matches 1 run bossbar set eiv2:quest name ["",{"text":"Первые мобы","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  обычных тварей","color":"gray","italic":false}]',
     'execute if score @s e2_qstage matches 2 run bossbar set eiv2:quest name ["",{"text":"Руки из озера","color":"yellow","italic":false},{"text":": возьми у Ульрика","color":"white","italic":false}]',
     'execute if score @s e2_qstage matches 21 run bossbar set eiv2:quest name ["",{"text":"Руки из озера","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  Цветок залива","color":"gray","italic":false}]',
     'execute if score @s e2_qstage matches 3 run bossbar set eiv2:quest name ["",{"text":"Слабая элитка","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  (ур.3)","color":"gray","italic":false}]',
     'execute if score @s e2_qstage matches 4 run bossbar set eiv2:quest name ["",{"text":"Босс ур.3","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  Хранитель Маяка","color":"gray","italic":false}]',
     'execute if score @s e2_qstage matches 5 run bossbar set eiv2:quest name ["",{"text":"Боссы ур.4","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  повержено","color":"gray","italic":false}]',
     'execute if score @s e2_qstage matches 6 run bossbar set eiv2:quest name ["",{"text":"Крутая элитка","color":"yellow","italic":false},{"text":": ","color":"white","italic":false},{"score":{"name":"@s","objective":"e2_qprog"},"color":"green"},{"text":"/","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_qneed"},"color":"green"},{"text":"  Левиафан (ур.4)","color":"gray","italic":false}]',
     'execute if score @s e2_qstage matches 7 run bossbar set eiv2:quest name ["",{"text":"Врата в Бездну","color":"yellow","italic":false},{"text":": нужны 3 осколка","color":"white","italic":false}]',
     'execute if score @s e2_qstage matches 8 run bossbar set eiv2:quest name ["",{"text":"Архаэль ур.5","color":"light_purple","italic":false},{"text":": финальный босс на юго-западной арене","color":"white","italic":false}]',
     'function eiv2:hud_side',
    ]
    F('hud/bar','\n'.join(_HUDL[:11]))
    F('hud/side','\n'.join([
     'scoreboard players operation #qp e2_tmp = @s e2_qprog',
     'scoreboard players operation #qn e2_tmp = @s e2_qneed',
     'scoreboard players operation #ql e2_tmp = @s e2_lvl',
     'team modify e2q5 prefix ["",{"text":"Ур. ","color":"aqua","italic":false},{"score":{"name":"#ql","objective":"e2_tmp"},"color":"yellow","italic":false}]',
     'execute if score @s e2_qstage matches 0 run team modify e2q1 prefix {"text":"Первый шаг","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 0 run team modify e2q2 prefix {"text":"возьми квест","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 0 run team modify e2q3 prefix {"text":"Старейшина Ульрик · площадь","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 0 run team modify e2q4 prefix {"text":"","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 1 run team modify e2q1 prefix {"text":"Первые мобы","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 1 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]',
     'execute if score @s e2_qstage matches 1 run team modify e2q3 prefix {"text":"вор · топляк · тростник · слизень · вепрь · утопленник","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 1 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 2 run team modify e2q1 prefix {"text":"Руки из озера","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 2 run team modify e2q2 prefix {"text":"возьми квест","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 2 run team modify e2q3 prefix {"text":"Ульрик · площадь","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 2 run team modify e2q4 prefix {"text":"","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 21 run team modify e2q1 prefix {"text":"Руки из озера","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 21 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]',
     'execute if score @s e2_qstage matches 21 run team modify e2q3 prefix {"text":"Цветок залива · маки у города","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 21 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 3 run team modify e2q1 prefix {"text":"Слабая элитка · ур.3","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 3 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]',
     'execute if score @s e2_qstage matches 3 run team modify e2q3 prefix {"text":"Надзиратель или Страж маяка","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 3 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 4 run team modify e2q1 prefix {"text":"Босс ур.3","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 4 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]',
     'execute if score @s e2_qstage matches 4 run team modify e2q3 prefix {"text":"Хранитель Маяка · северная арена","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 4 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 5 run team modify e2q1 prefix {"text":"Боссы ур.4","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 5 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]',
     'execute if score @s e2_qstage matches 5 run team modify e2q3 prefix {"text":"Страж Карьера · Громила Залива · Хозяйка Глубин","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 5 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 6 run team modify e2q1 prefix {"text":"Крутая элитка · ур.4","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 6 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]',
     'execute if score @s e2_qstage matches 6 run team modify e2q3 prefix {"text":"Левиафан-молодняк","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 6 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 7 run team modify e2q1 prefix {"text":"Врата в Бездну","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 7 run team modify e2q2 prefix {"text":"нужны 3 осколка","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 7 run team modify e2q3 prefix {"text":"Юго-западная арена","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 7 run team modify e2q4 prefix {"text":"Откроет Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 8 run team modify e2q1 prefix {"text":"Архаэль · ур.5","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 8 run team modify e2q2 prefix {"text":"финальный босс","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 8 run team modify e2q3 prefix {"text":"Юго-западная арена","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 8 run team modify e2q4 prefix {"text":"","color":"yellow","italic":false}',
    ]))
    F('hud/quest','\n'.join(_HUDL[12:]))
    _lfp=os.path.join(ROOT,'data/eiv2/function/loop_fast.mcfunction')
    _lft=open(_lfp,encoding='utf-8').read()
    pass # hud_bar via function call only
    open(_lfp,'w',encoding='utf-8').write(_lft)
    F('combat/popup','$summon minecraft:text_display ~$(off) ~1.7 ~ {billboard:"center",Tags:["e2_pop"],background:0,alignment:"center",shadow:1b,see_through:1b,text:\'{"text":"$(sign)$(d)","color":"$(c)","bold":true}\'}')
    F('combat/popup_h','$summon minecraft:text_display ~$(off) ~1.7 ~ {billboard:"center",Tags:["e2_pop"],background:0,alignment:"center",shadow:1b,see_through:1b,text:\'{"text":"+$(w).$(f)","color":"green","bold":true}\'}')
    F('combat/pop_float','\n'.join(['tp @s ~ ~0.07 ~','scoreboard players add @s e2_tmp 1','execute if score @s e2_tmp matches 14.. run kill @s']))
    F('combat/popup_normal','\n'.join([
     'scoreboard players operation #pd e2_tmp = #wdp e2_tmp',
     'scoreboard players operation #pd e2_tmp += #wdm e2_tmp',
     'scoreboard players operation #pd e2_tmp /= #10 e2_state',
     'execute if score #pd e2_tmp matches ..0 run scoreboard players set #pd e2_tmp 1',
     'execute store result storage e2:tmppop d int 1 run scoreboard players get #pd e2_tmp',
     'data modify storage e2:tmppop sign set value "-"',
     'data modify storage e2:tmppop c set value "white"',
     'execute store result storage e2:tmppop off float 0.1 run random value -5..5',
     'execute at @s run function eiv2:combat_popup with storage e2:tmppop']))
    F('combat/popup_heal','\n'.join([
     'scoreboard players operation #pw e2_tmp = #appl e2_tmp',
     'scoreboard players operation #pw e2_tmp /= #c10 e2_tmp',
     'scoreboard players operation #pf e2_tmp = #appl e2_tmp',
     'scoreboard players operation #pf e2_tmp %= #c10 e2_tmp',
     'execute store result storage e2:tmppop w int 1 run scoreboard players get #pw e2_tmp',
     'execute store result storage e2:tmppop f int 1 run scoreboard players get #pf e2_tmp',
     'execute store result storage e2:tmppop off float 0.1 run random value -5..5',
     'execute at @a[tag=e2_atk,limit=1] run function eiv2:combat_popup_h with storage e2:tmppop',
     'particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 1']))
    _FD=os.path.join(ROOT,'data/eiv2/function')
    _p=os.path.join(_FD,'combat_hit.mcfunction'); _t=open(_p,encoding='utf-8').read()
    if 'combat_popup_normal' not in _t:
        _t='scoreboard players set #critf e2_tmp 0\n'+_t
        _t=_t.replace('function eiv2:combat_nameplate_prep','execute unless score #critf e2_tmp matches 1 run function eiv2:combat_popup_normal\nfunction eiv2:combat_nameplate_prep',1)
        open(_p,'w',encoding='utf-8').write(_t)
    _p=os.path.join(_FD,'combat_crit.mcfunction'); _t=open(_p,encoding='utf-8').read()
    if 'e2:tmppop' not in _t:
        _t=_t.rstrip('\n')+'\n'+'\n'.join([
         'scoreboard players set #critf e2_tmp 1',
         'scoreboard players operation #pd e2_tmp = #wdp e2_tmp',
         'scoreboard players operation #pd e2_tmp += #wdm e2_tmp',
         'scoreboard players operation #pd e2_tmp *= #15 e2_state',
         'scoreboard players operation #pd e2_tmp /= #c100 e2_tmp',
         'execute if score #pd e2_tmp matches ..0 run scoreboard players set #pd e2_tmp 1',
         'execute store result storage e2:tmppop d int 1 run scoreboard players get #pd e2_tmp',
         'data modify storage e2:tmppop sign set value "-"',
         'data modify storage e2:tmppop c set value "gold"',
         'execute store result storage e2:tmppop off float 0.1 run random value -5..5',
         'execute at @s run function eiv2:combat_popup with storage e2:tmppop'])+'\n'
        open(_p,'w',encoding='utf-8').write(_t)
    _p=os.path.join(_FD,'combat_heal_attacker.mcfunction'); _t=open(_p,encoding='utf-8').read()
    if False and 'e2_vshow' not in _t:
        _t=_t.rstrip('\n')+'\n'+'\n'.join([
         'scoreboard players operation #hv e2_tmp = #hv3 e2_tmp',
         'scoreboard players operation #hv e2_tmp /= #10 e2_state',
         'execute if score #hv e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_vshow += #hv e2_tmp',
         'execute if score #hv e2_tmp matches 1.. at @a[tag=e2_atk,limit=1] run function eiv2:combat_popup_heal'])+'\n'
        open(_p,'w',encoding='utf-8').write(_t)
    _p=os.path.join(_FD,'player_tick20.mcfunction'); _t=open(_p,encoding='utf-8').read()
    if 'hud_bar' not in _t:
        _ls=_t.split('\n')
        for _i,_l in enumerate(_ls):
            if _l.startswith('title @s actionbar'): _ls[_i]='# hud вынесен в player_tick (v13)'
        open(_p,'w',encoding='utf-8').write('\n'.join(_ls))
    _p=os.path.join(_FD,'main_tick.mcfunction'); _t=open(_p,encoding='utf-8').read()
    _anchor='execute as @a at @s run function eiv2:player_tick'
    if 'combat_pop_float' not in _t and _anchor in _t:
        _t=_t.replace(_anchor,'execute as @e[type=minecraft:text_display,tag=e2_pop] at @s run function eiv2:combat_pop_float\n'+_anchor,1)
        open(_p,'w',encoding='utf-8').write(_t)
    _p=os.path.join(_FD,'main_load.mcfunction'); _t=open(_p,encoding='utf-8').read()
    if 'e2_vshow' not in _t:
        _t=_t.rstrip('\n')+'\n'+'\n'.join([
         'scoreboard objectives add e2_vshow dummy',
         'scoreboard players set #10 e2_state 10',
         'scoreboard players set #15 e2_state 15',
         'bossbar add eiv2:quest {"text":"Квест","color":"yellow","italic":false}',
         'bossbar set eiv2:quest color yellow',
         'bossbar set eiv2:quest max 100',
         'bossbar set eiv2:quest value 0'])+'\n'
        open(_p,'w',encoding='utf-8').write(_t)
    print('v9 HUD done')
except Exception as _e:
    print('v9 HUD skipped:',_e)


# ---------- v11: фикс отзыва npc-адвансментов (id со слэшем) + сброс зависших в load ----------
try:
    _p=os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')
    _t=open(_p,encoding='utf-8').read()
    if 'advancement revoke @a only eiv2:npc/trainer' not in _t:
        _t=_t.rstrip('\n')+'\n'+'\n'.join('advancement revoke @a only eiv2:npc/%s'%_k for _k in ['elder','merchant','trainer','smith','crafter'])+'\n'
        open(_p,'w',encoding='utf-8').write(_t)
    print('v11 npc revoke fix done')
except Exception as _e:
    print('v11 skipped:',_e)

# ---------- v14: подписи боссов (сюжетные места) ----------
_LBL={'mage':'Порт · северная гавань','hybrid':'Карьер · запад','phys':'Пирс · залив','baron':'Южный берег','raid':'Кольцевая арена · Врата в Бездну'}
_ll=[]
for _bid,_b in sorted(BOSSES.items()):
    _k=_b['key']; _pt=BOSS_PTS[_k]
    _lj=J_({'text':f"👑 {_b['name']}",'color':'red','bold':True,'extra':[{'text':f" Lv{_b['lvl']} · {_LBL[_k]}",'color':'gray','bold':False}]})
    _ll.append(f'execute unless entity @e[tag=e2_lbl_{_k}] run summon minecraft:text_display {_pt[0]} {_pt[1]+3:.1f} {_pt[2]} {{Tags:["e2_boss_lbl","e2_lbl_{_k}"],Invulnerable:1b,PersistenceRequired:1b,billboard:"center",see_through:1b,background:0,line_width:260,alignment:"center",text:\'{_lj}\'}}')
F('boss/labels','\n'.join(_ll))
print('v14 boss labels done')

# ---------- аудит, ZIP, баланс ----------
import re
allfiles=[]
for dp,_,fns in os.walk(ROOT):
    for fn in fns: allfiles.append(os.path.join(dp,fn))
badjson=[]
for p in allfiles:
    if p.endswith('.json'):
        try: json.load(open(p,encoding='utf-8'))
        except Exception as e: badjson.append((p,str(e)[:80]))
fnfiles={os.path.relpath(p,os.path.join(ROOT,'data/eiv2/function'))[:-len('.mcfunction')].replace(os.sep,'/') for p in allfiles if '/function/' in p and p.endswith('.mcfunction')}
refs=set()
for p in allfiles:
    if p.endswith('.mcfunction'):
        for m in re.findall(r'function\s+eiv2:([a-z0-9_/]+)', open(p,encoding='utf-8').read()): refs.add(m)
missing=sorted(r for r in refs if r not in fnfiles)
print('files:',len(allfiles),'functions:',len(fnfiles),'refs:',len(refs))
print('bad json:',badjson[:5] if badjson else 'none')
print('missing functions:',missing if missing else 'none')
README='''ЭЙВАРА II — локация 1: Портовый город (датапак eiv2, Minecraft 1.20.2)

УСТАНОВКА: распаковать папку eiv2 в <мир>/datapacks/ и сделать /reload в игре.
Игроки при первом входе телепортируются на площадь города №1 (991, 70, 178).

ИГРА: ПКМ по груди NPC — диалоги (подсказка над головой). Старейшина Ульрик (квесты) → Наставник Олаф (класс) →
фарм белых мобов у воды/полей (Прибрежный сет 3-5%) → красные элиты (порт север, холмы запад)
→ крафт у Алхимика Рема → заточка у Кузнеца Грома → 3 босса → Хозяйка Глубин → рейд.

АДМИН: /trigger e2_trig set 1..6 (хил/звёзды/монеты/телепорт/спавн маг-босса/уровень 8), 9 — справка.

ЗАТОЧКА: держи предмет в руке у кузнеца, жми кнопку в диалоге. ЛОМАЕТСЯ с +0 при провале!
Макс +10. Благословенная звезда +12% к шансу.

ВНИМАНИЕ: датапак переопределяет лут маков/одуванчиков/железной и медной руды во ВСЁМ мире
(наши узлы сбора). Игроки в выживании (survival). Рейд: 3 Осколка врат → кнопка у Старейшины (этап 7 квеста).
'''
open('EIVARA2_README.txt','w',encoding='utf-8').write(README)
# ---------- v49: revoke боевых адвансментов (после flatten, id с прямым слешем) ----------
try:
    _FD2=os.path.join(ROOT,'data/eiv2/function')
    for _fn,_adv in (('combat_hurt_entity','eiv2:combat/hurt_entity'),('combat_death','eiv2:combat/death'),('combat_player_hurt_magic','eiv2:combat/hurt_magic')):
        _p=os.path.join(_FD2,_fn+'.mcfunction')
        _t=open(_p,encoding='utf-8').read()
        if 'advancement revoke' not in _t:
            open(_p,'w',encoding='utf-8').write(f'advancement revoke @s only {_adv}\n'+_t)
    _p=os.path.join(_FD2,'main_load.mcfunction')
    _t=open(_p,encoding='utf-8').read()
    if 'eiv2:combat/hurt_entity' not in _t:
        open(_p,'w',encoding='utf-8').write(_t.rstrip('\n')+'\nadvancement revoke @a only eiv2:combat/hurt_entity\nadvancement revoke @a only eiv2:combat/death\nadvancement revoke @a only eiv2:combat/hurt_magic\n')
except Exception as _e:
    print('v49 combat revokes skipped:',_e)

with zipfile.ZipFile('Eivara2_loc1.zip','w',zipfile.ZIP_DEFLATED) as z:
    z.write('EIVARA2_README.txt')
    for p in allfiles:
        z.write(p, os.path.join('eiv2', os.path.relpath(p,ROOT)))
print('zip: Eivara2_loc1.zip', os.path.getsize('Eivara2_loc1.zip'))
# баланс-документ
B=['# Локация 1 — баланс (все цифры придуманные нами по ТЗ-соотношениям)','',
 '## Боссы (профили по ТЗ: маг / гибрид / физ / ступень / рейд)']
for bid,b in sorted(BOSSES.items()):
    B.append(f"- **{b['name']}** Lv{b['lvl']} ({b['key']}): HP {b['hp']}, физ {b['pd']}, маг {b['md']}, броня физ {b['arm']}/маг {b['marm']}, XP {b['xp']}, респавн {b['resp']}c, точка {BOSS_PTS[b['key']]}")
B.append('\n## Мобы')
for mid,m in sorted(MOBS.items()):
    B.append(f"- {'ЭЛИТА' if m.get('elite') else 'белый'} {m['name']} Lv{m['lvl']}: HP {m['hp']}, физ {m['pd']}, маг {m['md']}, XP {m['xp']}, монет {m['money']}")
B.append('\n## Тиры дропа')
B+=['- Тир-1 Прибрежный (белые мобы): оружие 3%, шлем/боты 5%, грудь 3.5%, поножи 4%, щит 2.5%; маты 4–14%; звезда 6%',
 '- Тир-2 фиолет (Legend=физ/крит, Myth=гибрид/маг): сильные белые 0.4%, элиты гот. 1.5%, рецепты элит 1.5%',
 '- Тир-3 шторм (эпик+): рецепты только с элит (капитан/левиафан 0.6%) и боссов (2%); готовое 0.06% боссы / 0.2% рейд',
 '- Легендарный сет: по 0.8% с босса-витрины + ГАРАНТ за 8 убийств (пити); рейд даёт все 4 части по 35%',
 '- Рейд-осколки: с боссов 30% (нужно 3 на врата)']
B.append('\n## Заточка: шансы +0→+10 = '+', '.join(map(str,ENH_CHANCE))+'%; цена 10+15×ур монет; провал = предмет сломан. Благословенная звезда +12%.')
B.append('\n## Гейтинг: 3 босса — тир2 броня + тир3 оружие; Хозяйка — тир3 сет+оружие; рейд — легендарные части.')
B.append('\n## Броня: кап = уровень×10 (75%). Маг. броня режет магазинный урон через хильбэк (резист −1 ед. входящего).')
B.append('\n## География: маг — порт север '+str(BOSS_PTS['mage'])+', гибрид — запад '+str(BOSS_PTS['hybrid'])+', физ — пирс '+str(BOSS_PTS['phys'])+', баронесса — южный берег '+str(BOSS_PTS['baron'])+', рейд — Кольцевая арена '+str(BOSS_PTS['raid'])+'.')
os.makedirs('design',exist_ok=True)
open('design/balance_loc1.md','w',encoding='utf-8').write('\n'.join(B))
print('balance doc written')

# ---------- файл команд выдачи мечей ----------
try:
    with open('give_swords.txt','w',encoding='utf-8') as _f:
        _f.write('# Команды выдачи мечей. Вставь строку целиком в чат игры.\n# Или в игре: /trigger e2_trig set 101 — все мечи сразу.\n\n')
        for _iid in ['sword_t1','sword_t2l','sword_t2m','sword_t3','sword_leg','sword_art']:
            _f.write('# '+ITEMS[_iid]['name']+' (тир '+str(ITEMS[_iid]['tier'])+')\n/give @s '+give_str(_iid,0,1)+'\n\n')
    print('give_swords.txt written')
except Exception as _e:
    print('give_swords skipped:',_e)
