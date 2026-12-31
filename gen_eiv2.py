# Эйвара II — генератор ДАННЫХ МОДА (v77: датапак удалён полностью, вся RPG — в моде eiv2spawn). Все статы — наши, по ТЗ-соотношениям.
import json, os, math, hashlib, zipfile, random
random.seed(42)
ROOT='design/_dp_gen'  # v77: датапак удалён из игры; генератор пишет только Java-данные мода (временная папка удаляется в конце)
import shutil as _sh
if os.path.isdir(ROOT): _sh.rmtree(ROOT)
def W(rel, text):
    p=os.path.join(ROOT,rel); os.makedirs(os.path.dirname(p),exist_ok=True)
    open(p,'w',encoding='utf-8').write(text)
def F(name, text):  # mcfunction
    W('data/eiv2/function/%s.mcfunction'%name.replace('/','_'), text.rstrip('\n')+'\n')
def J(rel, obj):
    W(rel, json.dumps(obj, ensure_ascii=False, indent=1))
MODROOT='mod/eiv2spawn/src/main/resources'
def JM(rel, obj):  # v73: лут-таблицы живут в моде, а не в датапаке
    p=os.path.join(MODROOT,rel); os.makedirs(os.path.dirname(p),exist_ok=True)
    open(p,'w',encoding='utf-8').write(json.dumps(obj, ensure_ascii=False, indent=1))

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
 'storm':[1330,72,90],
 'colossus':[960,70,480],
 'broodmother':[990,66,-300],
 'nightlord':[660,70,120],
 'abyss':[1340,70,-300],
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
mat('star_s','nether_star','Звезда заточки','white', lore=[{'text':'Расходник заточки: у кузнеца или ПКМ звездой по оружию.','color':'gray'},{'text':'При провале предмет ЛОМАЕТСЯ.','color':'red'}])
mat('star_b','dragon_head','Благословенная звезда заточки','aqua', lore=[{'text':'Расходник заточки: у кузнеца или ПКМ звездой по оружию.','color':'gray'},{'text':'При провале предмет НЕ ломается,','color':'aqua'},{'text':'а теряет 1 уровень заточки.','color':'aqua'}])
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

# --- v77: тир Бездны (ур.6-9 контент; предметы добавляем в КОНЕЦ ITEMS — cmd-индексы старых не сдвигаются) ---
mat('ember','blaze_powder','Тлеющий уголёк','gold',tier=3)
mat('ice_crystal','packed_ice','Ледяной кристалл','aqua',tier=3)
it('sword_abyss','netherite_sword','Клинок Бездны','light_purple',4,'sword',1,dp=100,crit=16,vamp=16,spd=1.6)
it('axe_abyss','netherite_axe','Секира Бездны','light_purple',4,'axe',3,dp=102,crit=12,vamp=20,spd=1.0)
it('staff_abyss','blaze_rod','Посох Бездны','light_purple',4,'staff',2,dm=92,crit=14,vamp=16,spd=1.6)
recipe_item('rec_sword_abyss','Рецепт: Клинок Бездны')
recipe_item('rec_axe_abyss','Рецепт: Секира Бездны')
recipe_item('rec_staff_abyss','Рецепт: Посох Бездны')

# ---------- мобы (локация = зоны арен; шкала 1-5) ----------
# typeid: 1..6 белые (ур.1-2), 7..8 слабые элитки (ур.3), 9..11 крутые элитки (ур.4), 21 босс ур.3, 22..24 боссы ур.4, 25 финальный ур.5
MOBS={
 1:dict(key='vor',    et='zombie',        name='Прибрежный вор',      lvl=1,hp=12, pd=2, md=0, arm=0, spd=0.27,xp=4, money=5, scale=1.0),
 2:dict(key='toplyak',et='husk',          name='Топляк-грузчик',      lvl=2,hp=18, pd=2, md=0, arm=1, spd=0.20,xp=6, money=7, scale=1.15),
 3:dict(key='reed',   et='cave_spider',        name='Тростниковая тварь',  lvl=2,hp=14, pd=2, md=0, arm=0, spd=0.34,xp=6, money=5, scale=1.0),
 4:dict(key='slime',  et='slime',         name='Озёрный слизень',     lvl=2,hp=22, pd=2, md=0, arm=0, spd=0.22,xp=9, money=3, scale=1.6),
 5:dict(key='boar',   et='piglin_brute',        name='Дикий вепрь',         lvl=2,hp=20, pd=3, md=0, arm=1, spd=0.30,xp=10, money=7, scale=1.0),
 6:dict(key='drowner',et='drowned',       name='Утопленник-рыбак',    lvl=2,hp=22, pd=3, md=0, arm=1, spd=0.26,xp=12, money=9, scale=1.0),
 7:dict(key='overseer',et='pillager',     name='Портовый надзиратель',lvl=3,hp=60,pd=4, md=0, arm=3, spd=0.26,xp=15, money=20,scale=1.05, elite=True),
 8:dict(key='keeper', et='witch',         name='Страж маяка',         lvl=3,hp=55,pd=2, md=4, arm=2, spd=0.24,xp=17,money=22,scale=1.0, elite=True),
 9:dict(key='shadow', et='wither_skeleton',         name='Тень под пирсом',     lvl=4,hp=80,pd=5, md=0, arm=3, spd=0.36,xp=24,money=28,scale=1.05, elite=True),
 10:dict(key='captain',et='zombie_villager',name='Капитан утопленников',lvl=4,hp=105,pd=5, md=2, arm=4, spd=0.25,xp=31,money=34,scale=1.2, elite=True),
 11:dict(key='leviathan',et='zombified_piglin',name='Левиафан-молодняк',lvl=4,hp=135,pd=6,md=0, arm=5, spd=0.24,xp=41,money=45,scale=1.3, elite=True),
 # --- v77: новая граница (белые ур.5-7) ---
 12:dict(key='hoglin',et='hoglin',      name='Шипастый вепрь',     lvl=5,hp=46,pd=6,md=0,arm=2,spd=0.30,xp=24,money=16,scale=1.1),
 13:dict(key='roadspider',et='spider',  name='Дорожный паук',      lvl=5,hp=40,pd=6,md=0,arm=0,spd=0.38,xp=23,money=14,scale=1.0),
 14:dict(key='bonesentry',et='skeleton',name='Костяной страж',     lvl=6,hp=50,pd=7,md=0,arm=1,spd=0.28,xp=28,money=20,scale=1.0),
 15:dict(key='frostskel',et='stray',    name='Мёрзлый скелет',     lvl=6,hp=56,pd=7,md=2,arm=1,spd=0.28,xp=31,money=22,scale=1.0),
 16:dict(key='magma',   et='magma_cube',name='Магмовый слизень',   lvl=6,hp=68,pd=8,md=0,arm=0,spd=0.24,xp=34,money=18,scale=1.5),
 17:dict(key='bogman',  et='bogged',    name='Болотный мертвец',   lvl=7,hp=62,pd=7,md=3,arm=1,spd=0.26,xp=36,money=26,scale=1.0),
 # --- v77: элитки новой границы (ур.7-9) ---
 31:dict(key='zogchief',et='zoglin',        name='Вождь Стада',     lvl=7,hp=230,pd=11,md=0,arm=6,spd=0.30,xp=86,money=95,scale=1.35,elite=True),
 32:dict(key='frostpriest',et='illusioner',name='Мёрзлый жрец',     lvl=7,hp=185,pd=6,md=9,arm=4,spd=0.26,xp=81,money=88,scale=1.0,elite=True),
 33:dict(key='bogmother',et='elder_guardian',name='Матерь Топи',   lvl=8,hp=265,pd=9,md=6,arm=6,spd=0.22,xp=105,money=120,scale=1.2,elite=True),
 34:dict(key='executioner',et='enderman',  name='Теневой палач',    lvl=8,hp=245,pd=12,md=0,arm=3,spd=0.34,xp=111,money=125,scale=1.15,elite=True),
 35:dict(key='abyssguard',et='guardian',   name='Страж Бездны',     lvl=9,hp=310,pd=10,md=8,arm=7,spd=0.26,xp=155,money=170,scale=1.25,elite=True),
}
BOSSES={
 21:dict(key='mage',  et='evoker',    name='Хранитель Маяка',   lvl=3, hp=120,pd=2, md=4, arm=3, marm=3, spd=0.26,xp=136, money=200, scale=1.15, resp=300, leg='leg_boots', sig=['staff_t3','rec_staff_t3']),
 22:dict(key='hybrid',et='vindicator',name='Страж Карьера',     lvl=4, hp=150,pd=5, md=3, arm=5,  marm=4, spd=0.30,xp=187, money=300,scale=1.2,  resp=300, leg='leg_chest', sig=['sword_t3','rec_chest_t3']),
 23:dict(key='phys',  et='ravager',   name='Громила Залива',    lvl=4, hp=180,pd=7,md=0, arm=4,  marm=6,spd=0.28,xp=238, money=400,scale=1.35, resp=300, leg='leg_legs',  sig=['axe_leg','rec_axe_t3']),
 24:dict(key='baron', et='blaze',    name='Хозяйка Глубин',    lvl=4, hp=240,pd=5,md=6,arm=6, marm=6,spd=0.32,xp=374, money=800,scale=1.0,  resp=600, leg='leg_helm',  sig=['sword_leg','rec_sword_t3']),
 25:dict(key='raid',  et='warden',    name='Архаэль, Утопший Бог',lvl=5,hp=350,pd=7,md=6,arm=7, marm=7,spd=0.30,xp=510,money=2000,scale=1.2, resp=1200,leg=None,       sig=['essence_fallen']),
 # --- v77: боссы новой границы (ур.6-9) ---
 26:dict(key='storm', et='breeze',   name='Владыка Штормов',    lvl=6,hp=430,pd=8,md=9,arm=6,marm=6,spd=0.30,xp=880,money=2600,scale=1.2,resp=900,leg=None,sig=['sword_abyss','rec_sword_abyss']),
 27:dict(key='colossus',et='creaking',name='Морозный колосс',   lvl=7,hp=580,pd=11,md=4,arm=9,marm=6,spd=0.24,xp=1090,money=3400,scale=1.6,resp=900,leg='leg_chest',sig=['axe_abyss','rec_axe_abyss']),
 28:dict(key='broodmother',et='shulker',name='Матерь Панцирей', lvl=8,hp=650,pd=7,md=13,arm=7,marm=10,spd=0.20,xp=1380,money=4400,scale=1.3,resp=1200,leg='leg_helm',sig=['staff_abyss','rec_staff_abyss']),
 29:dict(key='nightlord',et='phantom', name='Повелитель Ночи',  lvl=8,hp=720,pd=13,md=6,arm=6,marm=8,spd=0.34,xp=1620,money=5400,scale=1.4,resp=1200,leg='leg_legs',sig=['sword_abyss','rec_sword_abyss']),
 30:dict(key='abyss', et='ghast',    name='Сердце Бездны',      lvl=9,hp=950,pd=11,md=15,arm=8,marm=11,spd=0.26,xp=2080,money=8000,scale=1.6,resp=1800,leg=None,sig=['essence_fallen']),
}
ALLMOBS={**MOBS,**BOSSES}

# ---------- SNBT предметов ----------
def uuid_for(s):
    h=hashlib.md5(s.encode()).digest()
    return '[I;%d,%d,%d,%d]'%(i,int.from_bytes(h[12:16],'little',signed=True))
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
    cd={'e2_item':iid,'e2_tier':it['tier'],'e2_enh':lvl,'e2_dp':dp,'e2_dm':dm,'e2_crit':crit,'e2_vamp':vamp,'e2_tag':it['tag'],'e2_par':par,'e2_marm':marm,'e2_res':res,'e2_hp':hp,'e2_bdp':it['dp'],'e2_bdm':it['dm'],'e2_bpar':it['par'],'e2_bmarm':it['marm'],'e2_bhp':it['hp'],'e2_bres':it['res'],'e2_bcrit':it['crit'],'e2_bvamp':it['vamp']}
    if k!='mat': cd['e2_gear']=1
    if iid in RECIPE_ITEMS: cd['e2_recipe']=iid
    cmd=1000+ITORDER.index(iid) if iid in ITORDER else 2000+list(ITEMS).index(iid)
    comp={'minecraft:custom_data':cd,'minecraft:custom_model_data':{'floats':[float(cmd)]},
          'minecraft:custom_name':{'text':nm,'color':it['color'],'italic':False},
          'minecraft:lore':list(lore)}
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
    if isinstance(comp['minecraft:custom_name'],str): comp['minecraft:custom_name']=json.loads(comp['minecraft:custom_name'])
    comp['minecraft:lore']=[json.loads(x) if isinstance(x,str) else x for x in comp['minecraft:lore']]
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
           'leviathan':['axe_t2m','chest_t2p','rec_axe_t2m','rec_chest_t2p','rec_axe_t3','rec_legs_t3'],
           'zogchief':['axe_t2m','chest_t2p','rec_axe_t2m','rec_chest_t2p','shard','rec_axe_abyss'],
           'frostpriest':['staff_t2m','helm_t2p','rec_staff_t2m','rec_helm_t2p','shard','rec_staff_t3'],
           'bogmother':['scep_t2','chest_t2m','rec_scep_t2','rec_chest_t2m','shard','rec_sword_abyss'],
           'executioner':['sword_t2m','legs_t2p','rec_sword_t2m','rec_legs_t2p','shard','rec_sword_abyss'],
           'abyssguard':['axe_t3','chest_t3','rec_axe_t3','rec_chest_t3','alloy','living_gold','shard']}
    for iid in theme.get(k,[]):
        ch=.02 if iid=='shard' else (.015 if iid.startswith('rec_') and not iid.endswith(('_t3','_abyss')) else .006 if iid.endswith(('_t3','_abyss')) else .015)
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
    # v77: боссы новой границы
    if k=='storm': e+=[L('sword_abyss',.02),L('rec_sword_abyss',.008),L('ember',.25),L('star_b',.3)]
    if k=='colossus': e+=[L('axe_abyss',.02),L('rec_axe_abyss',.008),L('leg_chest',.01),L('ice_crystal',.3)]
    if k=='broodmother': e+=[L('staff_abyss',.02),L('rec_staff_abyss',.008),L('leg_helm',.01),L('shard',.5)]
    if k=='nightlord': e+=[L('sword_abyss',.015),L('rec_sword_abyss',.006),L('leg_legs',.01),L('star_b',.4)]
    if k=='abyss': e+=[L('essence_fallen',1.0,(2,3)),L('sword_abyss',.03),L('axe_abyss',.03),L('staff_abyss',.03),
                       L('rec_sword_abyss',.015),L('rec_axe_abyss',.015),L('rec_staff_abyss',.015),
                       L('alloy',.5),L('living_gold',.4),L('star_b',.6,(1,2)),L('shard',.6)]
    return e
for mid,m in ALLMOBS.items():
    if mid in BOSSES: ent=boss_entries(m)
    elif m.get('elite'): ent=elite_entries(m)
    else: ent=white_entries(m)
    JM(f'data/minecraft/loot_table/entities/{m["et"]}.json', loot_table(ent))
# лут блоков-узлов (руда/цветы)
def block_loot(iid, extra=None):
    e=[L(iid,1.0)]
    if extra: e+=extra
    JM(f'data/minecraft/loot_table/blocks/{iid}.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':e}]})
# (файлы блоков ниже именованы по ванильным блокам)
JM('data/minecraft/loot_table/blocks/poppy.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('bay_flower',1.0)]}]})
JM('data/minecraft/loot_table/blocks/dandelion.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('bay_flower',1.0),L('flower_essence',.08)]}]})
JM('data/minecraft/loot_table/blocks/iron_ore.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('lake_ore',1.0,(1,2))]}]})
JM('data/minecraft/loot_table/blocks/copper_ore.json', {'type':'minecraft:block','pools':[{'rolls':1,'entries':[L('lake_ore',1.0,(1,2)),L('lake_iron',.12)]}]})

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
    lines.append("# v77: nameplate_prep в моде (CombatManager)")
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
# обычных мобов спавнит мод eiv2spawn; spawn_fn для MOBS не вызывается
# боссов (21-25) спавнит мод eiv2spawn (BossManager) — в датапаке боссов больше нет

# ---------- заточка: механика ЖИВЁТ В МОДЕ (Sharpen.java), датапак её не делает ----------
ENH_CHANCE=[85,78,70,60,50,42,34,26,18,12]
ENH_COST=lambda l: 10+15*l
print('part2: items',len(ITEMS),'loot tables + spawns + enhance written')

# ---------- мета: пак, теги, тип урона ----------
J('pack.mcmeta', {'pack':{'pack_format':61,'description':'Эйвара II v77 — локация 1: Портовый город'}})
# v77: список оставшихся работ лежит прямо в датапаке (корень пака)
W('REMAINING_TODO.txt', """ЭЙВАРА II — ЧТО ОСТАЛОСЬ СДЕЛАТЬ
=====================================

СДЕЛАНО (v77): контент до 10 уровня — 12 белых мобов, 10 элиток, 10 боссов, тир Бездны, квесты 9-11, дроп со всех мобов, 217 точек спавна. При КАЖДОМ заходе в мир — полный сброс персонажа с нуля (инвентарь пуст, уровень 1, 50 монет, класс/квесты/рецепты/босс-биты/pity занулены), старт в городе (991, 71, 178), в инвентаре только Меню + 6 хлеба.

ОСТАЛОСЬ:
1. Этап 4 миграции: окна NPC (Старейшина, Лавка, Кузнец, Алхимик, Архивариус) перенести из датапака в мод. Сейчас окна датапачные; в моде уже журнал J, маркеры !/?, бой, HUD, заточка, спавн и боссы.
2. Проверить в игре новые зоны границы: высота точек спавна (y) может не совпадать с террейном; отдельно — летающие боссы (Фантом, Гаст, Бриз) и элитки (иллюзионист, эндермен, страж).
3. Проверить скейл крит-попапа в бою: critBonus10 пишется в десятых — сверить цифры визуально.
4. Симуляция до 10 уровня: design/sim_to_arkh.py считает только кап 5; баланс 5-10 обоснован аналитикой в design/EXPANSION_10.md. По желанию — Monte-Carlo до 10-го.
5. GUI Старейшины на стадии 21 (сбор Цветков залива): кнопка пустая; сейчас перекрыто журналом J и маркером ?, для чистоты добавить сдачу в GUI.
6. Мёртвый revoke-блок в генераторе (combat_hurt_entity) — безвреден, можно вырезать.
7. Живой плей-тест темпа 5-10: цель ~2x от времени 1-5; если расходится — крутить NEEDTAB (5-9) в gen_eiv2.py + PlayerStats.java + AzerusHud.java.
""")
J('data/minecraft/tags/function/load.json', {'values':['eiv2:main_load']})
J('data/minecraft/tags/function/tick.json', {'values':['eiv2:main_tick']})
J('data/eiv2/advancement/boot_tick.json',{'criteria':{'tick':{'trigger':'minecraft:tick'},'inv':{'trigger':'minecraft:inventory_changed'}},'requirements':[['tick'],['inv']],'rewards':{'function':'eiv2:boot'}})
J('data/eiv2/damage_type/magic.json', {'message_id':'magic_eiv2','exhaustion':0.1,'scaling':'when_caused_by_living_non_player','death_message_type':'default','effects':'hurt','damage_type_tags':['eiv2:magic_dmg']})
J('data/eiv2/tags/damage_type/magic_dmg.json', {'values':['eiv2:magic','minecraft:magic','minecraft:indirect_magic','minecraft:sonic_boom','minecraft:fireball','minecraft:wither_skull']})

# ---------- load / tick ----------
OBJ=['e2_lvl','e2_xp','e2_need','e2_money','e2_cls','e2_state','e2_tmp','e2_mlvl','e2_mtype','e2_typeid','e2_bossdmg',
     'e2_ph','e2_marm','e2_gres','e2_qstage','e2_qprog','e2_qneed','e2_recipes','e2_raidkills','e2_bk','e2_hpd','e2_mhpd','e2_heal100','e2_heal10','e2_healw','e2_healf','e2_hx','e2_hy','e2_hz','e2_hintcd','e2_loadid','e2_lasthp','e2_hflash','e2_ghp','e2_vrem','e2_swing','e2_side','e2_rega','e2_wdp','e2_wdm','e2_wcrit','e2_wvamp','e2_wtag','e2_pend','e2_hst','e2_mhp10','e2_sat10','e2_food','e2_fcd','e2_vflag','e2_mhpdisp']
load=[
 'setworldspawn 991 70 178',
 'gamerule naturalRegeneration false']
for o in OBJ: load.append('scoreboard objectives add %s dummy'%o)
load.append('scoreboard objectives modify e2_side displayname {"text":"⚔ Задания","color":"gold","bold":true,"italic":false}')
load.append('scoreboard objectives setdisplay sidebar')
load.append('kill @e[tag=e2_mob,tag=!e2_boss]')
load.append('kill @e[type=minecraft:wither,tag=e2_boss_baron]')
load.append('kill @e[type=minecraft:wither,tag=e2_boss]')
load.append('kill @e[tag=e2_boss_lbl]')
for _i in range(1,6):
    load.append(f'team add e2q{_i}')
    load.append(f'team join e2q{_i} #q{_i}')
    load.append(f'scoreboard players set #q{_i} e2_side {6-_i}')
load.append('scoreboard objectives add e2_trig trigger')
load.append('scoreboard objectives add e2_guirole dummy')
load.append('scoreboard objectives add e2_rc minecraft.used:minecraft.carrot_on_a_stick')
for bk in [b['key'] for b in BOSSES.values()]:
    load.append('scoreboard objectives add e2_pit_'+bk+' dummy')
load+=['scoreboard players set #c3 e2_tmp 3','scoreboard players set #c5 e2_tmp 5','scoreboard players set #c10 e2_tmp 10',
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
F('setup','function eiv2:gather/init')  # боссов ведёт мод eiv2spawn (BossManager)
F('main_tick','\n'.join([
 'execute unless score #loadn e2_state matches 1.. run function eiv2:main_load',
 'execute unless score #loopn e2_state matches 1.. run schedule function eiv2:loop_fast 1t',
 'scoreboard players add #hb_tick e2_state 1',
 'scoreboard players add #tickn e2_state 1',
 'scoreboard players add #gt e2_state 1',
 'execute if score #gt e2_state matches 20.. run scoreboard players set #gt e2_state 0',
 'execute as @a at @s run function eiv2:player/tick',
 'execute if score #gt e2_state matches 16 run function eiv2:npc/ensure',
 'execute if score #gt e2_state matches 16 run function eiv2:gather/tick',
 'execute if score #gt e2_state matches 16 run kill @e[type=#minecraft:monsters,tag=!e2_mob,tag=!e2_npc,x=900,y=40,z=120,dx=200,dy=70,dz=140]',
 'execute if score #gt e2_state matches 0 run function eiv2:npc/tick20']))
F('main_driver','\n'.join(['scoreboard players set #drvdead e2_tmp 1','scoreboard players add #hb_drv e2_state 1','function eiv2:main_tick']))
F('sess_pulse','\n'.join(['scoreboard players add #hb_sess e2_state 1','schedule function eiv2:sess_pulse 10t replace']))
F('welcome','title @a title {"text":"EIVARA II v77","color":"gold","bold":true}\ntellraw @a [{"text":"[EIV2] v77 LOAD OK","color":"green"}]')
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
NEEDTAB={1:120,2:300,3:600,4:1000,5:1050,6:1300,7:1600,8:2000,9:2500}  # v77: кап 10. Сумма 5→10 = 8450 при доходе XP/час ~x3 (граничные мобы/элитки/боссы) — время 5→10 ≈ времени 1→5
CARROT_NBT='[minecraft:custom_data={e2_menu:1b},minecraft:custom_name=\'{"text":"Меню Эйвары","color":"yellow"}\',minecraft:lore=[\'{"text":"ПКМ рядом с NPC","color":"gray"}\']]'
F('player/init','\n'.join([
 'scoreboard players set @s e2_lvl 1','scoreboard players set @s e2_xp 0','scoreboard players set @s e2_need %d'%NEEDTAB[1],
 'scoreboard players set @s e2_money 50','scoreboard players set @s e2_cls 0','scoreboard players set @s e2_qstage 0',
 'scoreboard players set @s e2_qprog 0','scoreboard players set @s e2_qneed 0','scoreboard players set @s e2_recipes 0',
 'scoreboard players set @s e2_raidkills 0','scoreboard players set @s e2_pend 0','scoreboard players set @s e2_hst 0','scoreboard players set @s e2_fcd 0','scoreboard players set @s e2_vflag 0','scoreboard players set @s e2_mhpdisp 20','scoreboard players set @s e2_mtype 0','scoreboard players set @s e2_bk 0','scoreboard players set @s e2_pit_mage 0','scoreboard players set @s e2_pit_hybrid 0','scoreboard players set @s e2_pit_phys 0','scoreboard players set @s e2_pit_baron 0','scoreboard players set @s e2_pit_raid 0','scoreboard players set @s e2_pit_storm 0','scoreboard players set @s e2_pit_colossus 0','scoreboard players set @s e2_pit_broodmother 0','scoreboard players set @s e2_pit_nightlord 0','scoreboard players set @s e2_pit_abyss 0','scoreboard players set @s e2_bossdmg 0','scoreboard players set @s e2_vrem 0','scoreboard players set @s e2_vshow 0',
 'effect clear @s','experience set @s 0 levels','experience set @s 0 points',
 'scoreboard players set @s e2_ghp 0','scoreboard players set @s e2_gres 0','scoreboard players set @s e2_marm 0',
 'scoreboard players set @s e2_wdp 0','scoreboard players set @s e2_wdm 0','scoreboard players set @s e2_wcrit 0','scoreboard players set @s e2_wvamp 0','scoreboard players set @s e2_wtag 0',
 'attribute @s minecraft:max_health base set 20',
 'scoreboard players set #h20 e2_tmp 20','execute store result entity @s Health float 1 run scoreboard players get #h20 e2_tmp',
 'data modify entity @s foodLevel set value 20','data modify entity @s foodSaturationLevel set value 20.0f',
 'gamemode survival @s','spawnpoint @s 991 71 178','tp @s 991 71 178',
 'give @s minecraft:carrot_on_a_stick'+CARROT_NBT+' 1',
 'tellraw @s [{"text":"⚓ Эйвара II: Портовый город","color":"gold","bold":true}]',
 'tellraw @s [{"text":"ПКМ по груди NPC. v77 · diag: /trigger e2_trig set 200","color":"gray"}]',
 'playsound minecraft:ui.button.click master @s']))
# v73 (этап 2): player/levelup_check переехала в мод (PlayerStats) — мод следит за e2_xp>=e2_need
F('player/gain_xp','$scoreboard players add @s e2_xp $(amt)')
F('player/gain_money','$scoreboard players add @s e2_money $(amt)')
F('player/reward','\n'.join([
 '$scoreboard players add @s e2_xp $(xp)','$scoreboard players add @s e2_money $(money)',
 'tag @s add e2_killer',
 '$execute store result storage e2:tmph xp int 1 run scoreboard players set #hx e2_tmp $(xp)',
 '$execute store result storage e2:tmph money int 1 run scoreboard players set #hm e2_tmp $(money)',
 'scoreboard players operation #hx e2_tmp /= #c2 e2_tmp',
 'scoreboard players operation #hm e2_tmp /= #c2 e2_tmp',
 'execute store result storage e2:tmph xp int 1 run scoreboard players get #hx e2_tmp',
 'execute store result storage e2:tmph money int 1 run scoreboard players get #hm e2_tmp',
 'execute as @a[distance=..32,limit=10,sort=nearest] unless entity @s[tag=e2_killer] run function eiv2:player/reward_half with storage e2:tmph',
 'tag @s remove e2_killer']))
F('player/reward_half','$scoreboard players add @s e2_xp $(xp)\n$scoreboard players add @s e2_money $(money)')
F('player_sethp','$attribute @s minecraft:max_health base set $(hp)')
# constants c1,c2,c4,c20
load_extra=['scoreboard players set #c1 e2_tmp 1','scoreboard players set #c2 e2_tmp 2','scoreboard players set #c4 e2_tmp 4','scoreboard players set #c20 e2_tmp 20','gamerule doDaylightCycle false','time set day','weather clear 1000000','difficulty normal','gamerule doMobSpawning false','gamerule doFireTick false','gamerule naturalRegeneration false','data modify storage e2:hud heal set value 0.0']
_t=open(os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')).read()
_t=_t.replace('scoreboard players set #c3 e2_tmp 3', 'scoreboard players set #c3 e2_tmp 3\n'+'\n'.join(load_extra))
open(os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction'),'w').write(_t)

# v73 (этап 2): player/gear_stats переехала в мод (PlayerStats.recomputeGear)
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
 'execute unless score @s e2_loadid = #loadn e2_state run scoreboard players operation @s e2_loadid = #loadn e2_state',
 'execute unless score @s e2_lvl matches 1.. run function eiv2:player/init',
 'execute if score @s e2_lvl matches 1.. if score @s e2_need matches ..0 run scoreboard players set @s e2_need 120',
 'execute store result score @s e2_ph run data get entity @s Health 10',
 'execute if score @s e2_rc matches 1.. run function eiv2:npc/interact',
 'execute if score @s e2_rc matches 1.. run scoreboard players set @s e2_rc 0',
 'execute if score @s e2_trig matches 1.. run function eiv2:admin/menu',
 'execute if score @s e2_trig matches 1.. run scoreboard players set @s e2_trig 0',
 'execute if score #gt e2_state matches 0 run function eiv2:player/tick20',
 'execute if score #gt e2_state matches 4 run function eiv2:player/recipe_scan',
   'execute if score @s e2_hintcd matches 1.. run scoreboard players remove @s e2_hintcd 1']))
F('player/reset','\n'.join(['title @s title {"text":"EIVARA II v77","color":"gold","bold":true}','tellraw @s [{"text":"EIV2 v77: пак активен. Диагностика: /trigger e2_trig set 200","color":"green"}]','clear @s','function eiv2:player/init','scoreboard players set @s e2_hintcd 0','scoreboard players operation @s e2_loadid = #loadn e2_state']))
F('player/tick20','\n'.join([
 'function eiv2:player/gap_aura',
 'execute store result score @s e2_sat10 run data get entity @s saturationLevel 10',
 'execute store result score @s e2_food run data get entity @s foodLevel 1',
 'execute store result score @s e2_ph run data get entity @s Health 10',
 # v73: gear_stats/maxHP/attack_speed=1024/clamp_over — в моде (PlayerStats); здесь gap_aura + синк еды/HP
 'execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig']))
F('admin/menu','\n'.join([
 'execute if score @s e2_trig matches 1 run effect give @s minecraft:instant_health 1 4 true',
 'execute if score @s e2_trig matches 1 run effect give @s minecraft:saturation 1 10 true',
 'execute if score @s e2_trig matches 2 run give @s '+give_str('star_s',0,3),
 'execute if score @s e2_trig matches 2 run give @s '+give_str('star_b',0,1),
 'execute if score @s e2_trig matches 3 run scoreboard players add @s e2_money 500',
 'execute if score @s e2_trig matches 4 run tp @s 991 71 178',
 'execute if score @s e2_trig matches 5 run tellraw @s [{"text":"Боссов спавнит мод: подойди к арене босса (или /eiv2spawn bossspawn <key> с правами 2+)","color":"gold"}]',
 'execute if score @s e2_trig matches 6 run scoreboard players set @s e2_lvl 8',
 'execute if score @s e2_trig matches 100 run function eiv2:npc/ensure',
 'execute if score @s e2_trig matches 101 run function eiv2:admin/give',
 'execute if score @s e2_trig matches 200 run function eiv2:admin/diag',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_elder,type=eiv2:npc] run tellraw @s [{"text":"DIAG нет тела: elder","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_merchant,type=eiv2:npc] run tellraw @s [{"text":"DIAG нет тела: merchant","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_trainer,type=eiv2:npc] run tellraw @s [{"text":"DIAG нет тела: trainer","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_smith,type=eiv2:npc] run tellraw @s [{"text":"DIAG нет тела: smith","color":"red"}]',
 'execute if score @s e2_trig matches 100 unless entity @e[tag=e2_crafter,type=eiv2:npc] run tellraw @s [{"text":"DIAG нет тела: crafter","color":"red"}]',
 'execute if score @s e2_trig matches 100 if entity @e[tag=e2_elder,type=eiv2:npc] run tellraw @s [{"text":"DIAG: NPC-комплект Ульрика на месте (мод)","color":"green"}]',
 'execute if score @s e2_trig matches 0 run tellraw @s [{"text":"Админ: /trigger e2_trig set 1=хил 2=звёзды 3=+500 монет 4=ТФ на площадь 5=спавн маг-босса 6=ур.8 101=все мечи","color":"gray"}]']))
print('part3a done')

# ---------- бой ----------
# v77 (этап 3): весь combat/* переехал в мод (CombatManager) — урон/крит/вамп/смерть/неймплейты/поводок/капитан/вакуум/попапы
F('quest/progress','\n'.join([
 'scoreboard players add @s e2_qprog 1',
 'execute if score @s e2_qprog >= @s e2_qneed run tellraw @s [{"text":"✔ Цель квеста выполнена! Возвращайся к Старейшине.","color":"green","bold":true}]',
 'execute if score @s e2_qprog >= @s e2_qneed run playsound minecraft:ui.toast.challenge_complete master @s']))
# адвансменты боя
# v77: боевые адвансменты удалены — бой ведёт мод (ServerLivingEntityEvents)
abc=1
# NPC открывает мод по ПКМ (кастомный житель eiv2:npc), адвансмент клика по хитбоксу не нужен

# ---------- рецепты-предметы (разблокировки) ----------
RECBITS={}
for _i,_rid in enumerate(['rec_living_gold']+['rec_'+x for x in ['sword_t2l','sword_t2m','axe_t2l','axe_t2m','scep_t2','staff_t2m','helm_t2p','chest_t2p','legs_t2p','boots_t2p','helm_t2m','chest_t2m','legs_t2m','boots_t2m']]+['rec_'+x for x in ['sword_t3','axe_t3','staff_t3','helm_t3','chest_t3','legs_t3','boots_t3']]+['rec_sword_abyss','rec_axe_abyss','rec_staff_abyss']):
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
_npc=['kill @e[type=minecraft:villager,tag=e2_npc]','kill @e[type=minecraft:zombie_villager,tag=e2_npc]','kill @e[type=minecraft:chest_minecart,tag=e2_gui]','kill @e[tag=e2_hit_elder]','kill @e[tag=e2_hit_merchant]','kill @e[tag=e2_hit_trainer]','kill @e[tag=e2_hit_smith]','kill @e[tag=e2_hit_crafter]','kill @e[tag=e2_npc_text]']
_ensure=['kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]','kill @e[type=minecraft:villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]']
for key,name,col,x,y,z,prof,hint in NPCS:
    nj=J_({'text':name,'color':col,'bold':True})
    pass  # v70: предметы у NPC не удаляем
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
 'execute unless score #sbclear e2_state matches 1 run scoreboard objectives setdisplay sidebar',
 'execute unless score #sbclear e2_state matches 1 run scoreboard players set #sbclear e2_state 1',
 'gamerule naturalRegeneration false',
 'scoreboard players add #loopn e2_state 1','scoreboard players add #hb_loop e2_state 1',
 'execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_bar']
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
'kill @e[tag=e2_mob]', 'kill @e[type=minecraft:chest_minecart,tag=e2_gui]','kill @e[type=minecraft:villager,tag=e2_npc]','kill @e[type=minecraft:zombie_villager,tag=e2_npc]','kill @e[type=minecraft:text_display,tag=e2_npc_text]','kill @e[type=minecraft:text_display,x=975,y=65,z=165,dx=35,dy=15,dz=35]','kill @e[type=minecraft:item,x=850,dx=320,y=0,dy=140,z=-300,dz=720]','kill @e[type=minecraft:villager,x=900,dx=200,y=40,dy=70,z=120,dz=140]','kill @e[type=minecraft:zombie_villager,tag=!e2_npc,x=900,dx=200,y=40,dy=70,z=120,dz=140]']
for key,*_r in NPCS: _lr.append(f'kill @e[tag=e2_hit_{key}]')
for _k in [m['key'] for m in ALLMOBS.values()]:
    for _i in range(0): _lr.append(f'kill @e[tag=e2_drop_{_k}_p{_i}]')
    _lr.append(f'kill @e[tag=e2_drop_{_k}]')
_lr.append('kill @e[tag=e2_dropmark]')
_lr.append('kill @e[type=minecraft:text_display,tag=e2_boss_lbl]')
_lr.append('kill @e[type=minecraft:text_display,tag=e2_npc_text]')
_lr.append('function eiv2:npc/ensure')
F('load_reset','\n'.join(_lr))
F('admin/give','\n'.join('give @s '+give_str(_iid,0,1) for _iid in ['sword_t1','sword_t2l','sword_t2m','sword_t3','sword_leg','sword_art']))
_diag=['tellraw @s [{"text":"=== DIAG v77 ===","color":"gold","bold":true}]',
 'tellraw @s ["loop: ",{"score":{"name":"#loopn","objective":"e2_state"}}," tick20: ",{"score":{"name":"#t20n","objective":"e2_state"}}," loadn: ",{"score":{"name":"#loadn","objective":"e2_state"}}]',
 'tellraw @s ["ты: lvl ",{"score":{"name":"@s","objective":"e2_lvl"}}," cls ",{"score":{"name":"@s","objective":"e2_cls"}}," stage ",{"score":{"name":"@s","objective":"e2_qstage"}}," loadid ",{"score":{"name":"@s","objective":"e2_loadid"}}," hp ",{"score":{"name":"@s","objective":"e2_hpd"}}," heal10 ",{"score":{"name":"@s","objective":"e2_heal10"}}]']
for _nm3,_tg3 in (('Бран','elder'),('Мира','merchant'),('Олаф','trainer'),('Гром','smith'),('Рем','crafter')):
    _diag.append(f'execute if entity @e[tag=e2_{_tg3},type=eiv2:npc] run tellraw @s [{{"text":"{_nm3}: тело OK","color":"green"}}]')
    _diag.append(f'execute unless entity @e[tag=e2_{_tg3},type=eiv2:npc] run tellraw @s [{{"text":"{_nm3}: НЕТ тела","color":"red"}}]')
    _diag.append(f'execute if entity @e[tag=e2_{_tg3},type=eiv2:npc] run tellraw @s [{{"text":"{_nm3}: NPC OK","color":"green"}}]')
    _diag.append(f'execute unless entity @e[tag=e2_{_tg3},type=eiv2:npc] run tellraw @s [{{"text":"{_nm3}: нет NPC","color":"red"}}]')
    _diag.append(f'execute store result score #by e2_tmp run data get entity @e[tag=e2_{_tg3},type=eiv2:npc,limit=1] Pos[1] 1')
    _diag.append(f'tellraw @s ["{_nm3} тело Y: ",{{"score":{{"name":"#by","objective":"e2_tmp"}}}}]')
_diag+=['scoreboard players set #dcnt e2_tmp 0','execute as @e[tag=e2_mob] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["E2_mob count: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]','scoreboard players set #dcnt e2_tmp 0','execute as @e[tag=e2_npc] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["E2_npc count: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]','scoreboard players set #dcnt e2_tmp 0','execute as @e[type=minecraft:text_display,tag=e2_pop] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["Pops: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]','scoreboard players set #dcnt e2_tmp 0','execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run scoreboard players add #dcnt e2_tmp 1','tellraw @s ["GUI carts (must be 0): ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]']
F('admin/diag','\n'.join(_diag))
F('npc/tick20','\n'.join(['scoreboard players add #t20n e2_state 1','execute as @e[tag=e2_npc] at @s facing entity @a[sort=nearest,limit=1,distance=..14] feet run tp @s ~ ~ ~']))
# v77: kill-without-mlvl/nameplate/fire-res/leash переехали в мод (CombatManager скан)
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
 'execute if score @s e2_qstage matches 7 run function eiv2:npc/elder_s7',
 'execute if score @s e2_qstage matches 8 run function eiv2:npc/elder_s8',
 'execute if score @s e2_qstage matches 9 run function eiv2:npc/elder_s9',
 'execute if score @s e2_qstage matches 10 run function eiv2:npc/elder_s10',
 'execute if score @s e2_qstage matches 11 run function eiv2:npc/elder_s11']
F('npc/elder','advancement revoke @s only eiv2:npc/elder\n'+'\n'.join(_el))
emit_tell('npc/elder_s0', say('Старейшина Ульрик','gold',['Лощины — мой дом тридцать лет. Залив кишит тварями, дорога к маяку мертва, а в глубине кто-то большой не спит. Начнём с простого: убей 10 обычных тварей за городом.'])+[[btn('▶ Взять квест «Первые мобы»','/function eiv2:quest/q1a')]])
emit_tell('npc/elder_s2', say('Старейшина Ульрик','gold',['Цветы залива — не букеты. Ремиус варит из них эссенцию: она идёт в зелья лечения, живое злато и ремонт снаряжения. Собери 8 Цветков залива.'])+[[btn('▶ Взять квест «Руки из озера»','/function eiv2:quest/q2a')]])
emit_tell('npc/elder_s21', say('Старейшина Ульрик','gold',['Неси цветы — Ремиус ждёт эссенцию для своей лавки.'])+[[btn('✔ Сдать цветы (8)','/function eiv2:quest/q2turn')]])
emit_tell('npc/elder_s3', say('Старейшина Ульрик','gold',['Теперь серьёзнее: слабые элитки третьего ранга — Портовый надзиратель и Страж маяка. Красные имена. Убей одну, любую.'])+[[btn('✔ Завершить','/function eiv2:quest/q3turn')]])
emit_tell('npc/elder_s4', say('Старейшина Ульрик','gold',['Хранитель Маяка — босс третьего ранга на северной арене у воды. Сета со слабых элиток хватит. Он держит маяк и северную дорогу.'])+[[btn('✔ Завершить','/function eiv2:quest/q4turn')]])
emit_tell('npc/elder_s5', say('Старейшина Ульрик','gold',['Три босса четвёртого ранга: Страж Карьера, Громила Залива и Хозяйка Глубин. Иди по одному, с вещами Хранителя.'])+[[btn('✔ Завершить','/function eiv2:quest/q5turn')]])
emit_tell('npc/elder_s6', say('Старейшина Ульрик','gold',['Левиафан-молодняк — крутая элитка четвёртого ранга. Стережёт южные перевалы. Проверь себя перед вратами.'])+[[btn('✔ Завершить','/function eiv2:quest/q6turn')]])
emit_tell('npc/elder_s7', say('Старейшина Ульрик','gold',['Врата в Бездну — на юго-западной арене. Нужны 3 осколка врат: падают с боссов и сильных элиток. Архаэль, утопший бог, — пятый ранг. Без живого злата туда не ходи.'])+[[btn('▶ Открыть врата (3 осколка)','/function eiv2:quest/raid_gate','light_purple')]])
emit_tell('npc/elder_s8', say('Старейшина Ульрик','gold',['Врата открыты — Архаэль ждёт на юго-западной арене. А когда он падёт, возвращайся: из Бездны уже выползает новая граница тварей.'])+[[btn('▶ Взять квест «Новая граница»','/function eiv2:quest/q7a','gold')]])
emit_tell('npc/elder_s9', say('Старейшина Ульрик','gold',['Граница кипит: восток, север, юг, запад за кольцом дорог. Убей 15 обычных тварей — белых имён.'])+[[btn('✔ Завершить границу','/function eiv2:quest/q7turn','gold')]])
emit_tell('npc/elder_s10', say('Старейшина Ульрик','gold',['Теперь красные имена границы. Двух любых элиток хватит — Вождя Стада на востоке, Жреца на севере, Матерь Топи на юге, Палача на западе, Стража Бездны на дальнем юго-востоке.'])+[[btn('✔ Завершить элиток','/function eiv2:quest/q8turn','gold')]])
emit_tell('npc/elder_s11', say('Старейшина Ульрик','gold',['Боссы границы: Владыка Штормов (восток), Морозный колосс (север), Матерь Панцирей (юг), Повелитель Ночи (запад). Троих — и Сердце Бездны на дальнем юго-востоке открыто для тебя.'])+[[btn('✔ Завершить боссов','/function eiv2:quest/q9turn','gold')]])
def quest_fn(fn,stage,prog,need,rewards,give=None,msg=None):
    L=[f'scoreboard players set @s e2_qstage {stage}']
    if need is not None: L.append(f'scoreboard players set @s e2_qneed {need}')
    if prog is not None: L.append(f'scoreboard players set @s e2_qprog {prog}')
    for kind,amt in rewards:
        if kind=='xp': L.append(f'scoreboard players add @s e2_xp {amt}')
        if kind=='money': L.append(f'scoreboard players add @s e2_money {amt}')
    if give:
        for iid,cnt in give: L.append('give @s '+give_str(iid,0,cnt))
    L.append('playsound minecraft:ui.toast.challenge_complete master @s')
    L.append('tellraw @s '+J_([{'text':msg or '✔ Квест принят/сдан!','color':'green'}]))
    F('quest/'+fn,'\n'.join(L))
quest_fn('q1a',1,0,10,[('xp',3)],msg='✔ Квест «Первые мобы»: убей 10 любых тварей за городом — Прибрежный вор, Топляк-грузчик, Тростниковая тварь, Озёрный слизень, Дикий вепрь или Утопленник-рыбак (белые имена, пачки у воды и полей). Сдай — Старейшине Ульрику на площади.')
quest_fn('q2a',21,0,8,[],msg='✔ Квест «Руки из озера»: собери 8 Цветков залива (красные маки у города и по берегу). Сдай — Ульрику.')
F('quest/q2turn','\n'.join([
 'execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run tellraw @s [{"text":"Не хватает Цветков залива (нужно 8).","color":"red"}]',
 'execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run return 0',
 'clear @s minecraft:poppy 8',
 'scoreboard players add @s e2_xp 51','scoreboard players add @s e2_money 60',
 'scoreboard players set @s e2_qstage 3','scoreboard players set @s e2_qprog 0','scoreboard players set @s e2_qneed 1',
 'give @s '+give_str('star_s',0,1),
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
    L+=['tellraw @s [{"text":"%s","color":"green"}]'%msg]
    F('quest/'+fn,'\n'.join(L))
turn_fn('q1turn',1,'обычные мобы 0/10',2,0,[('xp',41),('money',50)],[('star_s',1)],'✔ Первые мобы готовы! Дальше: 8 Цветков залива у Ульрика.')
turn_fn('q3turn',3,'слабая элитка ур.3',4,1,[('xp',85),('money',100)],[('star_s',1)],'✔ Слабые элитки готовы! Теперь босс 3 уровня: Хранитель Маяка на северной арене.')
turn_fn('q4turn',4,'Хранитель Маяка (босс ур.3)',5,3,[('xp',136),('money',150)],[('star_b',1)],'✔ Босс ур.3 повержен! Дальше: три босса ур.4 — с его вещами.')
turn_fn('q5turn',5,'боссы 0/3',6,1,[('xp',170),('money',300)],[('star_b',1)],'✔ Три босса ур.4 пали! Перед финалом — крутая элитка Левиафан (ур.4).')
turn_fn('q6turn',6,'Левиафан',7,0,[('xp',306),('money',600)],[('star_b',2)],'✔ Левиафан готов! Нужны 3 осколка — и врата на юго-западной арене.')
F('quest/raid_gate','\n'.join([
 'execute unless items entity @s container.* minecraft:amethyst_shard[custom_data~{e2_item:"shard"}] run tellraw @s [{"text":"Нужно 3 Осколка врат (падают с боссов).","color":"red"}]',
 'execute unless items entity @s container.* minecraft:amethyst_shard[custom_data~{e2_item:"shard"}] run return 0',
 'clear @s minecraft:amethyst_shard 3',
 'scoreboard players set @s e2_qstage 8',
 'tellraw @s [{"text":"🌀 Врата открыты! Архаэль ждёт на юго-западной арене (902, 304).","color":"light_purple","bold":true}]']))
# --- v77: квесты новой границы (стадии 9-11; прогресс белых/элиток — CombatManager, боссов — BossManager questStage=11) ---
quest_fn('q7a',9,0,15,[('xp',10)],msg='✔ Квест «Новая граница»: Архаэль пал, но из Бездны выползают новые твари — за кольцом дорог: восток, север, юг и запад. Убей 15 обычных тварей (белые имена; старые тоже считаются). Сдай — Старейшине Ульрику.')
turn_fn('q7turn',9,'новая граница 0/15',10,2,[('xp',400),('money',800)],[('star_b',1)],'✔ Граница удержана! Теперь красные элитки границы: Вождь Стада, Мёрзлый жрец, Матерь Топи, Теневой палач или Страж Бездны — любых двух.')
turn_fn('q8turn',10,'граничные элитки 0/2',11,3,[('xp',700),('money',1500)],[('star_b',2)],'✔ Элитки границы пали! Дальше — боссы новой границы: Владыка Штормов, Морозный колосс, Матерь Панцирей, Повелитель Ночи. Понадобятся клинки Бездны.')
turn_fn('q9turn',11,'боссы границы 0/3',12,0,[('xp',1200),('money',3000)],[('essence_fallen',1),('star_b',2)],'✔ Боссы границы повержены! Осталось Сердце Бездны на дальнем юго-востоке — последний враг Лощин. Оно того стоит.')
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
# v77: тир Бездны (рецепты падают с граничных элиток/боссов)
CREC.append(CR('sword_abyss','sword_abyss',[('sword_t3',1),('alloy',2),('living_gold',2),('ember',2)],RECBITS['rec_sword_abyss']))
CREC.append(CR('axe_abyss','axe_abyss',[('axe_t3',1),('alloy',2),('living_gold',2),('ember',2)],RECBITS['rec_axe_abyss']))
CREC.append(CR('staff_abyss','staff_abyss',[('staff_t3',1),('alloy',2),('living_gold',2),('ice_crystal',2)],RECBITS['rec_staff_abyss']))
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

# ---------- боссы живут в моде eiv2spawn (BossManager.java): спавн, AI, фазы, смерть, награды ----------
# обычных мобов спавнит мод eiv2spawn (config/eiv2spawn.json); в датапаке остались только боссы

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
_FOLDERS=['admin','boot','boss','class','combat','craft','enhance','gather','mob','npc','player','quest','shop','spawner','unlock']
for _dp,_dn,_fs in os.walk(os.path.join(ROOT,'data')):
    for _f in _fs:
        if _f.endswith(('.mcfunction','.json')):
            _p=os.path.join(_dp,_f); _t=open(_p,encoding='utf-8').read(); _o=_t
            for _fd in _FOLDERS: _t=_t.replace(f'eiv2:{_fd}/',f'eiv2:{_fd}_')
            if _t!=_o: open(_p,'w',encoding='utf-8').write(_t)
_lf=os.path.join(ROOT,'data/eiv2/function/main_load.mcfunction')
_lt=open(_lf,encoding='utf-8').read()
if 'EIV2 LOAD OK' not in _lt:
    open(_lf,'w',encoding='utf-8').write('tellraw @a [{"text":"[EIV2] v77 LOAD OK | diag: /trigger e2_trig set 200","color":"green"}]\ntitle @a title {\"text\":\"EIVARA II v77\",\"color\":\"gold\",\"bold\":true}\ngamerule doDaylightCycle false\ntime set day\nweather clear 1000000\nscoreboard objectives add e2_state dummy\n'+_lt)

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
        _pane='{"id":"minecraft:black_stained_glass_pane","count":1,"components":{"minecraft:custom_data":{e2_gui:1b},"minecraft:hide_tooltip":{}}}'
        return ['data modify storage e2:gui items set value []']+[f'data modify storage e2:gui items append value {_pane}' for i in range(27)]
    def _item(icon,name,color,act,lore=None):
        _nm=name+(' — '+lore if lore else '')
        return f"minecraft:{icon}[custom_name='{J_({'text':_nm,'color':color,'italic':False,'bold':True})}',custom_data={{e2_gui:1b,e2_act:{act}}},max_stack_size=1]"
    def _itemnbt(icon,name,color,act,lore=None):
        _lr=''
        if lore: _lr=',"minecraft:lore":['+J_({'text':lore,'color':'gray','italic':False})+']'
        return '{"id":"minecraft:%s","count":1,"components":{"minecraft:custom_name":%s%s,"minecraft:custom_data":{e2_gui:1b,e2_act:%d},"minecraft:max_stack_size":1}}'%(icon,J_({'text':name,'color':color,'italic':False,'bold':True}),_lr,act)
    def _btn(slot,icon,name,color,act,lore=None):
        return f'data modify storage e2:gui items[{slot}] set value '+_itemnbt(icon,name,color,act,lore)
    def _iname(iid,fb): return ITEMS.get(iid,{}).get('name',fb)
    def _imat(iid,fb): return ITEMS.get(iid,{}).get('mat',fb)
    def _ga(act,body,close=False):
        _ALLACTS.append(act)
        L=['clear @s *[custom_data~{e2_gui:1b}]']+body
        L.append('function eiv2:gui_redraw')
        F(f'gui/a_{act}','\n'.join(L))
    _ga(900,[])
    # тренер: выбор класса (закрывает окно)
    F('gui/draw_trainer','\n'.join(_fill()+[_btn(4,'paper','Выбери класс','yellow',900,'Нажми на оружие ниже'),_btn(11,'iron_sword','Мечник (крит)','green',101,'Стартовый комплект мечника'),_btn(13,'blaze_rod','Маг','light_purple',102,'Стартовый комплект мага'),_btn(15,'iron_axe','Танк с топором','red',103,'Стартовый комплект танка')]))
    _ga(101,['function eiv2:class_choose_1'],close=True)
    _ga(102,['function eiv2:class_choose_2'],close=True)
    _ga(103,['function eiv2:class_choose_3'],close=True)
    # старейшина: динамическая кнопка по стадии
    _d=_fill()+[_btn(4,'writable_book','Задания','yellow',900,'Текущий квест')]
    for _st,_act,_fx,_lb in [(0,201,'quest_q1a','Взять квест: Первые мобы'),(2,202,'quest_q2a','Взять квест: Руки из озера'),(3,203,'quest_q3turn','Завершить квест'),(4,204,'quest_q4turn','Завершить квест'),(5,205,'quest_q5turn','Завершить квест'),(6,206,'quest_q6turn','Завершить квест'),(7,207,'quest_raid_gate','Открыть врата (3 осколка)'),(8,209,'quest_q7a','Взять квест: Новая граница'),(9,210,'quest_q7turn','Завершить квест'),(10,211,'quest_q8turn','Завершить квест'),(11,212,'quest_q9turn','Завершить квест')]:
        _d.append(f"execute as @a[distance=..10,sort=nearest,limit=1] if score @s e2_qstage matches {_st} run data modify storage e2:gui items[13] set value "+_itemnbt('writable_book',_lb,'yellow',_act))
        _ga(_act,[f'function eiv2:{_fx}'])
    _d.append("execute as @a[distance=..10,sort=nearest,limit=1] if score @s e2_qstage matches 1 if score @s e2_qprog < @s e2_qneed run data modify storage e2:gui items[13] set value "+_itemnbt('paper','Первые мобы: убей 10 обычных тварей','gray',900))
    _d.append("execute as @a[distance=..10,sort=nearest,limit=1] if score @s e2_qstage matches 1 if score @s e2_qprog >= @s e2_qneed run data modify storage e2:gui items[13] set value "+_itemnbt('writable_book','Завершить квест: Первые мобы','yellow',208))
    _ga(208,['function eiv2:quest_q1turn'])
    F('gui/draw_elder','\n'.join(_d))
    # лавка: покупка (верх) и продажа (низ)
    _d=_fill()+[_btn(4,'paper','Лавка Миры','aqua',900,'Покупка — верхний ряд, продажа — нижний')]
    _buy=[('potion_hp',301,'12 монет'),('star_s',302,'60 монет'),('star_b',303,'250 монет')]
    for _i,(_iid,_act,_pr) in enumerate(_buy):
        _d.append(_btn(10+_i,_imat(_iid,'paper'),_iname(_iid,'Товар'),"yellow",_act,f'Купить — {_pr}'))
        _ga(_act,[f'function eiv2:shop_buy_{_iid}'])
    _sell=[('lake_ore',311),('bay_flower',312),('lake_iron',313),('flower_essence',314),('pearl',315),('candle',316)]
    for _i,(_iid,_act) in enumerate(_sell):
        _d.append(_btn(19+_i,_imat(_iid,'paper'),'Продать: '+_iname(_iid,'ресурс'),'green',_act,'Нажми — продать всё, что есть'))
        _ga(_act,[f'function eiv2:shop_sell_{_iid}'])
    F('gui/draw_merchant','\n'.join(_d))
    # кузнец
    F('gui/draw_smith','\n'.join(_fill()+[_btn(4,'paper','Заточка Грома','red',900,'Звезда + ЛКМ по предмету в инвентаре')]))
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
    _ARCH=[ALLMOBS[i] for i in sorted(ALLMOBS) if i not in BOSSES]+[BOSSES[i] for i in sorted(BOSSES)]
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
    _ROLEORD={'elder':1,'merchant':2,'trainer':3,'smith':4,'crafter':5,'archivist':6}
    F('gui/draw','\n'.join(f'execute if score @s e2_guirole matches {_ROLEORD[k]} run function eiv2:gui_draw_{k}' for k in _GT))
    F('gui/redraw','function eiv2:gui_draw\nexecute store result storage e2:gui role int 1 run scoreboard players get @s e2_guirole\ndata modify storage e2:gui dirty set value 1b')
    for _k,(_nm,_col) in _GT.items():
        F(f'gui/open_{_k}','\n'.join([
            f'scoreboard players set @s e2_guirole {_ROLEORD[_k]}',
            f'function eiv2:gui_draw_{_k}',
            'execute store result storage e2:gui role int 1 run scoreboard players get @s e2_guirole',
            'data modify storage e2:gui dirty set value 1b',
            'playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.6 1.1']))
    # клик-обработчик (паттерн eivar gui/click)
    _cl=[]
    for _act in _ALLACTS:
        _cl.append(f'execute if score #act e2_state matches {_act} run return run function eiv2:gui_a_{_act}')
    _cl+=['scoreboard players set @s e2_guirole 0','clear @s *[custom_data~{e2_gui:1b}]']
    F('gui/click','\n'.join(_cl))
    # вход по NPC: окно + подсказка вместо чат-меню
    _HINT={'elder':'кликни по окну у меня на груди — там задания.','trainer':'кликни по окну у меня на груди и выбери класс.','merchant':'кликни по окну у меня на груди.','smith':'кликни по окну у меня на груди.','crafter':'кликни по окну у меня на груди.'}
    _HINT['archivist']='кликни по окну у меня на груди — покажу базу мобов и боссов.'
    for _k,(_nm,_col) in _GT.items():
        F(f'npc/{_k}',f'function eiv2:gui_open_{_k}')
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
    open(_lrp,'w',encoding='utf-8').write(_lrt)
    # строки детекта GUI в tick (как eivar tick)
    _tp=os.path.join(ROOT,'data/eiv2/function/main_tick.mcfunction')
    _t=open(_tp,encoding='utf-8').read()
    _anchor='execute as @a at @s run function eiv2:player_tick'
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
     'scoreboard players set #qpc e2_tmp 0',
     'execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp = @s e2_qprog',
     'execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp *= #c100 e2_tmp',
     'execute if score @s e2_qneed matches 1.. run scoreboard players operation #qpc e2_tmp /= @s e2_qneed',
     'execute store result bossbar eiv2:quest value run scoreboard players get #qpc e2_tmp',
     'execute if score @s e2_qstage matches 1..11 run bossbar set eiv2:quest players @s',
     'execute if score @s e2_qstage matches 21 run bossbar set eiv2:quest players @s',
     'execute if score @s e2_qstage matches 1..11 run bossbar set eiv2:quest visible false',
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
     'execute if score @s e2_qstage matches 9 run bossbar set eiv2:quest name ["",{"text":"Новая граница","color":"yellow","italic":false},{"text":": убей 15 обычных тварей","color":"white","italic":false}]',
     'execute if score @s e2_qstage matches 10 run bossbar set eiv2:quest name ["",{"text":"Элитки границы","color":"yellow","italic":false},{"text":": убей 2 красные элитки границы","color":"white","italic":false}]',
     'execute if score @s e2_qstage matches 11 run bossbar set eiv2:quest name ["",{"text":"Боссы границы","color":"yellow","italic":false},{"text":": убей 3 боссов новой границы","color":"white","italic":false}]',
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
     'execute if score @s e2_qstage matches 9 run team modify e2q1 prefix {"text":"Новая граница","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 9 run team modify e2q2 prefix {"text":"15 обычных тварей","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 9 run team modify e2q3 prefix {"text":"За кольцом дорог","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 9 run team modify e2q4 prefix {"text":"Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 10 run team modify e2q1 prefix {"text":"Элитки границы","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 10 run team modify e2q2 prefix {"text":"2 красные элитки","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 10 run team modify e2q3 prefix {"text":"Новая граница","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 10 run team modify e2q4 prefix {"text":"Ульрик","color":"yellow","italic":false}',
     'execute if score @s e2_qstage matches 11 run team modify e2q1 prefix {"text":"Боссы границы","color":"gold","bold":true,"italic":false}',
     'execute if score @s e2_qstage matches 11 run team modify e2q2 prefix {"text":"3 босса границы","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 11 run team modify e2q3 prefix {"text":"Новая граница","color":"gray","italic":true}',
     'execute if score @s e2_qstage matches 11 run team modify e2q4 prefix {"text":"Ульрик","color":"yellow","italic":false}',
    ]))
    F('hud/quest','\n'.join(_HUDL[12:]))
    _lfp=os.path.join(ROOT,'data/eiv2/function/loop_fast.mcfunction')
    _lft=open(_lfp,encoding='utf-8').read()
    pass # hud_bar via function call only
    open(_lfp,'w',encoding='utf-8').write(_lft)
    # v77: попапы-цифры в моде (CombatManager.spawnPopup)
    _FD=os.path.join(ROOT,'data/eiv2/function')
    # v77: патчи combat_hit/crit/heal_attacker удалены вместе с файлами (бой в моде)
    _p=os.path.join(_FD,'player_tick20.mcfunction'); _t=open(_p,encoding='utf-8').read()
    if 'hud_bar' not in _t:
        _ls=_t.split('\n')
        for _i,_l in enumerate(_ls):
            if _l.startswith('title @s actionbar'): _ls[_i]='# hud вынесен в player_tick (v13)'
        open(_p,'w',encoding='utf-8').write('\n'.join(_ls))
    # v77: pop_float в main_tick удалён — попапы ведёт мод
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
    if False and 'advancement revoke @a only eiv2:npc/trainer' not in _t:
        _t=_t.rstrip('\n')+'\n'+'\n'.join('advancement revoke @a only eiv2:npc/%s'%_k for _k in ['elder','merchant','trainer','smith','crafter'])+'\n'
        open(_p,'w',encoding='utf-8').write(_t)
    print('v11 npc revoke fix done')
except Exception as _e:
    print('v11 skipped:',_e)

# подписи боссов рисует мод (BossManager.ensureLabels)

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

ЗАТОЧКА (делает МОД eiv2spawn, не датапак): возьми звезду и жми ЛКМ по предмету в инвентаре
(или звезда в главной руке + клик в воздух с предметом в левой руке). Шанс виден в подсказке при наведении.
Обычная звезда: при провале предмет ЛОМАЕТСЯ. Благословенная звезда: предмет не ломается, а теряет 1 уровень заточки.
Макс +10.

ВНИМАНИЕ: датапак переопределяет лут маков/одуванчиков/железной и медной руды во ВСЁМ мире
(наши узлы сбора). Игроки в выживании (survival). Рейд: 3 Осколка врат → кнопка у Старейшины (этап 7 квеста).
'''
open('EIVARA2_README.txt','w',encoding='utf-8').write(README)
# ---------- v70: revoke боевых адвансментов (после flatten, id с прямым слешем) ----------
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
    print('v70 combat revokes skipped:',_e)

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
B.append('\\n## Заточка (механика в МОДЕ eiv2spawn: звезда + ЛКМ по предмету в инвентаре; датапак заточку НЕ делает): шансы +0→+10 = '+', '.join(map(str,ENH_CHANCE))+'%; цена 10+15×ур монет; провал с обычной звездой = предмет сломан; благословенная звезда при провале снимает 1 уровень заточки.')
B.append('\n## Гейтинг: 3 босса — тир2 броня + тир3 оружие; Хозяйка — тир3 сет+оружие; рейд — легендарные части.')
B.append('\n## Броня: кап = уровень×10 (75%). Маг. броня режет магазинный урон через хильбэк (резист −1 ед. входящего).')
B.append('\n## География: маг — порт север '+str(BOSS_PTS['mage'])+', гибрид — запад '+str(BOSS_PTS['hybrid'])+', физ — пирс '+str(BOSS_PTS['phys'])+', баронесса — южный берег '+str(BOSS_PTS['baron'])+', рейд — Кольцевая арена '+str(BOSS_PTS['raid'])+'.')
os.makedirs('design',exist_ok=True)
open('design/balance_loc1.md','w',encoding='utf-8').write('\n'.join(B))
print('balance doc written')

# ---------- v77: Java-данные для мода (ItemData/RecipeData/ArchivistData) ----------
def _jesc(s): return s.replace('\\','\\\\').replace('"','\\"')
try:
    _jd=os.path.join('mod/eiv2spawn/src/main/java/eiv2/spawn')
    _lines=['package eiv2.spawn;','','import java.util.Map;','','/** СГЕНЕРИРОВАНО gen_eiv2.py (v77): SNBT-строки выдачи предметов для мода (датапак удалён). Не править вручную. */','public class ItemData {','    public static final Map<String, String> SNBT = Map.ofEntries(']
    _ents=[]
    for _iid in ITEMS:
        _s=give_str(_iid,0,1)
        assert _s.endswith(' 1'), _iid
        _raw=_s[:-2]
        if '[' in _raw:  # v77: сразу NBT-compound {id,count,components} — мод парсит StringNbtReader+fromNbtOrEmpty
            _idp,_cm=_raw.split('[',1)
            _raw='{id:"%s",count:1,components:{%s}}'%(_idp,_cm[:-1] if _cm.endswith(']') else _cm)
        _ents.append('        Map.entry("%s", "%s")'%(_iid,_jesc(_raw)))
    _lines.append(',\n'.join(_ents))
    _lines.append('    );')
    _lines.append('    public static final Map<String, String> NAMES = Map.ofEntries(')
    _lines.append(',\n'.join('        Map.entry("%s", "%s")'%(_iid,_jesc(ITEMS[_iid]['name'])) for _iid in ITEMS))
    _lines.append('    );')
    _lines.append('}')
    open(os.path.join(_jd,'ItemData.java'),'w',encoding='utf-8').write('\n'.join(_lines)+'\n')
    print('ItemData.java written:',len(ITEMS))
    _rl=['package eiv2.spawn;','','/** СГЕНЕРИРОВАНО gen_eiv2.py (v77): рецепты крафта для мода. Не править вручную. */','public class RecipeData {','    public record Recipe(String out, int bit, String[] mats, int[] counts, int cnt) {}','    public static final Recipe[] RECIPES = {']
    for _c in CREC:
        _bit=_c.unlock if _c.unlock is not None else -1
        _ms=','.join('"'+m+'"' for m,n in _c.mats)
        _ns=','.join(str(n) for m,n in _c.mats)
        _rl.append('        new Recipe("%s", %d, new String[]{%s}, new int[]{%s}, %d),'%(_c.result,_bit,_ms,_ns,_c.cnt))
    _rl.append('    };')
    _rl.append('}')
    open(os.path.join(_jd,'RecipeData.java'),'w',encoding='utf-8').write('\n'.join(_rl)+'\n')
    print('RecipeData.java written:',len(CREC))
    _al=['package eiv2.spawn;','','/** СГЕНЕРИРОВАНО gen_eiv2.py (v77): база архивариуса для мода. Не править вручную. */','public class ArchivistData {','    public record Drop(int chancePct, String name, String mat) {}','    public record Entry(String name, int lvl, int hp, int pd, int md, int arm, int marm, int xp, int money, String spd, String kind, String icon, Drop[] drops) {}','    public static final Entry[] ENTRIES = {']
    for _m in _ARCH:
        _kind='Босс' if _m['key'] in BOSS_PTS else ('Элита' if _m.get('elite') else 'Обычный моб')
        _icon='nether_star' if _m['et']=='wither' else _m['et']+'_spawn_egg'
        _drops=','.join('new Drop(%d, "%s", "%s")'%(round(_ch*100),_jesc(_nm),_jesc(_mt)) for _ch,_nm,_mt in _drops_of(_m))
        _al.append('        new Entry("%s", %d, %d, %d, %d, %d, %d, %d, %d, "%s", "%s", "%s", new Drop[]{%s}),'%(_jesc(_m['name']),_m['lvl'],_m['hp'],_m.get('pd',0),_m.get('md',0),_m.get('arm',0),_m.get('marm',0),_m.get('xp',0),_m.get('money',0),_jesc(str(_m.get('spd',''))),_kind,_icon,_drops))
    _al.append('    };')
    _al.append('}')
    open(os.path.join(_jd,'ArchivistData.java'),'w',encoding='utf-8').write('\n'.join(_al)+'\n')
    print('ArchivistData.java written:',len(_ARCH))
except Exception as _e:
    print('v77 java data emitters skipped:',_e)
    raise

# ---------- файл команд выдачи мечей ----------
try:
    with open('give_swords.txt','w',encoding='utf-8') as _f:
        _f.write('# Команды выдачи мечей. Вставь строку целиком в чат игры.\n# Или в игре: /trigger e2_trig set 101 — все мечи сразу.\n\n')
        for _iid in ['sword_t1','sword_t2l','sword_t2m','sword_t3','sword_leg','sword_art']:
            _f.write('# '+ITEMS[_iid]['name']+' (тир '+str(ITEMS[_iid]['tier'])+')\n/give @s '+give_str(_iid,0,1)+'\n\n')
    print('give_swords.txt written')
except Exception as _e:
    print('give_swords skipped:',_e)

# v77: временная папка датапака не нужна — сносим
try:
    if os.path.isdir(ROOT): _sh.rmtree(ROOT)
    print('dp temp removed')
except Exception as _e:
    print('dp temp cleanup skipped:',_e)
