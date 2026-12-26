/* ============================================================
   data.js — собственные данные фан-клона Revolution Idle.
   Прогрессии вдохновлены официальным wiki, но это упрощённый фан-клон:
   не все поздние формулы и баланс аудированы. Изображения оригинальной игры не используются.
   ============================================================ */
(function (global) {
  "use strict";

  const CIRCLES = [
    { key: "red",       name: "Красный",     color: "#ef5350", cost: "4",     cm: 1.20, lap: 0.200 },
    { key: "orange",    name: "Оранжевый",   color: "#ff9800", cost: "100",   cm: 1.24, lap: 0.100 },
    { key: "yellow",    name: "Жёлтый",      color: "#fdd835", cost: "1e3",   cm: 1.28, lap: 0.067 },
    { key: "green",     name: "Зелёный",     color: "#66bb6a", cost: "1e4",   cm: 1.32, lap: 0.050 },
    { key: "turquoise", name: "Бирюзовый",   color: "#26c6da", cost: "1e6",   cm: 1.36, lap: 0.040 },
    { key: "cyan",      name: "Голубой",     color: "#00bcd4", cost: "1e9",   cm: 1.40, lap: 0.033 },
    { key: "blue",      name: "Синий",       color: "#42a5f5", cost: "1e12",  cm: 1.44, lap: 0.029 },
    { key: "purple",    name: "Фиолетовый",  color: "#ab47bc", cost: "1e15",  cm: 1.48, lap: 0.025 },
    { key: "pink",      name: "Розовый",     color: "#ec407a", cost: "1e18",  cm: 1.52, lap: 0.022 },
    { key: "white",     name: "Белый",       color: "#eceff1", cost: "1e27",  cm: 1.56, lap: 0.020 },
  ];

  const PROMOTIONS = [
    { key: "mult", name: "Прирост множителей", short: "Mult Gain", icon: "×" },
    { key: "laps", name: "Скорость оборотов", short: "Lap Speed", icon: "↻" },
    { key: "asc",  name: "Сила вознесения", short: "Asc. Power", icon: "↑" },
    { key: "power",name: "Сила промоции", short: "Promotion Power", icon: "✦" },
  ];

  // col/row — положение узла в дереве Infinity Upgrades.
  const IU = [
    { id:"1;1", col:1,row:1,cost:"1",name:"Поколение бесконечности",desc:"Множитель генератора × ∞; открывает автопокупку." },
    { id:"2;1", col:2,row:1,cost:"1",name:"Экспоненциальная коробка",desc:"+0.01 к общему показателю." },
    { id:"2;2", col:2,row:2,cost:"1",name:"Авто-вознесение",desc:"Открывает автоматическое вознесение." },
    { id:"3;1", col:3,row:1,cost:"1",name:"Быстрые обороты",desc:"×1.1 к скорости оборотов." },
    { id:"4;1", col:4,row:1,cost:"3",name:"Ещё быстрее",desc:"×1.2 к скорости оборотов." },
    { id:"5;1", col:5,row:1,cost:"3",name:"Долгое престижирование",desc:"P.Mult растёт со временем в бесконечности." },
    { id:"5;2", col:5,row:2,cost:"3",name:"Твёрдый показатель",desc:"Общий показатель растёт от ∞." },
    { id:"5;3", col:5,row:3,cost:"3",name:"Авто-престиж",desc:"Открывает автоматический престиж." },
    { id:"6;1", col:6,row:1,cost:"3",name:"Мощное вознесение",desc:"+2 к силе вознесения." },
    { id:"6;2", col:6,row:2,cost:"3",name:"Вознесение к вознесению",desc:"Сила вознесения растёт от ∞." },
    { id:"7;1", col:7,row:1,cost:"5",name:"Челленджи!",desc:"Открывает 9 челленджей бесконечности." },
    { id:"8;1", col:8,row:1,cost:"16",name:"Генератор и время",desc:"G1 растёт со временем бесконечности." },
    { id:"8;2", col:8,row:2,cost:"32",name:"Генератор и сила",desc:"G1 растёт от генераторной силы." },
    { id:"8;3", col:8,row:3,cost:"16",name:"Генератор и константа",desc:"G1 ×5." },
    { id:"9;1", col:9,row:1,cost:"128",name:"G2 и время",desc:"G2 растёт со временем бесконечности." },
    { id:"9;2", col:9,row:2,cost:"128",name:"G2 и константа",desc:"G2 ×3." },
    { id:"10;1",col:10,row:1,cost:"256",name:"Авто-работа",desc:"Открывает автоматизацию промоций." },
    { id:"11;1",col:11,row:1,cost:"300",name:"Слабые генераторы",desc:"G1 растёт от текущего IP." },
    { id:"11;2",col:11,row:2,cost:"400",name:"Средние генераторы",desc:"G2 растёт от текущего IP." },
    { id:"12;1",col:12,row:1,cost:"512",name:"Первый, но лучше",desc:"∞ усиливают G2." },
    { id:"13;1",col:13,row:1,cost:"600",name:"Маленький подарок",desc:"+1 к силе вознесения." },
    { id:"14;1",col:14,row:1,cost:"1024",name:"Первый для первого",desc:"Промоция 1 сильнее от её уровня." },
    { id:"14;2",col:14,row:2,cost:"1024",name:"Эффективность V",desc:"База показателя гена — 0.75." },
    { id:"15;1",col:15,row:1,cost:"2048",name:"Авто-бесконечность",desc:"Открывает автоматический Infinity." },
    { id:"15;2",col:15,row:2,cost:"2048",name:"Быстрый прирост IP",desc:"IP растёт от времени челленджей." },
    { id:"15;3",col:15,row:3,cost:"2048",name:"Сила первого гена",desc:"G1 растёт от времени челленджей." },
    { id:"15;4",col:15,row:4,cost:"2048",name:"Сила второго гена",desc:"G2 растёт от времени челленджей." },
    { id:"16;1",col:16,row:1,cost:"5000",name:"Бесконечности в IP",desc:"IP растёт от количества ∞." },
    { id:"16;2",col:16,row:2,cost:"5000",name:"Сильное вознесение",desc:"Сила вознесения растёт от ∞." },
    { id:"16;3",col:16,row:3,cost:"5000",name:"Усиленные промоции",desc:"Промоция 4 растёт от времени EC9." },
    { id:"17;1",col:17,row:1,cost:"1e6",name:"Очередь третьего",desc:"G3 растёт от ∞." },
    { id:"17;2",col:17,row:2,cost:"2e6",name:"Быстрая бесконечность",desc:"∞ растут от времени челленджей." },
    { id:"17;3",col:17,row:3,cost:"1e6",name:"Буст первого",desc:"G1 ×10." },
    { id:"18;1",col:18,row:1,cost:"2e11",name:"Пассивные бесконечности",desc:"Пассивные ∞ от лучшего времени Infinity.",repeat:true },
    { id:"18;2",col:18,row:2,cost:"1e11",name:"Четвёртый от третьего",desc:"G4 растёт от купленных G3.",repeat:true },
    { id:"18;3",col:18,row:3,cost:"1e11",name:"Третий от второго",desc:"G3 растёт от купленных G2.",repeat:true },
    { id:"19;1",col:19,row:1,cost:"1e12",name:"Почти единица",desc:"База показателя гена — 0.9." },
    { id:"19;2",col:19,row:2,cost:"3e12",name:"Эра инфляции",desc:"Промоция 3 растёт от генераторного множителя.",repeat:true },
    { id:"19;3",col:19,row:3,cost:"1e12",name:"Эффективность челленджей",desc:"×3 к скорости оборотов.",repeat:true },
    { id:"20;1",col:20,row:1,cost:"1e21",name:"Так быстро, как сильно",desc:"Генераторы растут от лучшего Infinity.",repeat:true },
    { id:"20;2",col:20,row:2,cost:"1e27",name:"Динамический показатель",desc:"Показатель гена растёт от генераторной силы.",repeat:true },
    { id:"21;1",col:21,row:1,cost:"1e33",name:"Падающая звезда",desc:"Открывает звёзды и стардуст.",last:true },
  ];

  const GENERATOR_BASES = ["10","100","1e3","1e4","1e5","1e6","1e7","1e8","1e9","1e10"];
  const GENERATORS = GENERATOR_BASES.map((base, i) => ({ id: i + 1, name: "Генератор " + (i + 1), base }));

  const CHALLENGES = [
    { id:1,name:"Ионизированная скорость",handicap:"Промоции 2 и 4 отключены.",reward:"Промоции 2 и 4 становятся сильнее." },
    { id:2,name:"Спуск",handicap:"Сила вознесения делится на 4.",reward:"Сила вознесения ×1.2." },
    { id:3,name:"Первый корень",handicap:"Общий показатель −0.4.",reward:"Общий показатель +0.03." },
    { id:4,name:"Крутой подъём",handicap:"Прирост престижа и промоций в степени 0.4.",reward:"+1 уровень всем промоциям после Infinity." },
    { id:5,name:"Уволен с работы",handicap:"Все промоции значительно слабее.",reward:"Все промоции немного сильнее." },
    { id:6,name:"Сток",handicap:"Множители затухают, минимум 1.",reward:"Все генераторы ×2." },
    { id:7,name:"Квадратичное деление",handicap:"Множители делятся на (время)^2.",reward:"Множители × (время)^0.2." },
    { id:8,name:"Без вознесений",handicap:"Вознесения отключены.",reward:"Базовая сила вознесения +2." },
    { id:9,name:"Изоляционизм",handicap:"Доступны только первые 4 цвета.",reward:"×2 ∞ и разблокировка Break Infinity." },
  ];

  const ETERNITY_MILESTONES = [
    { sigma:1,name:"Вехи и макросы",reward:"Открывает вехи вечности и макросы." },
    { sigma:2,name:"Постоянная автоматика",reward:"Автоматизация сохраняется при вечности." },
    { sigma:3,name:"Зоопарк",reward:"Открывает зоопарк и AP." },
    { sigma:5,name:"Бесплатные революции",reward:"Покупка цветов больше не тратит ⵙ." },
    { sigma:7,name:"Авто-корректор IP",reward:"Открывает авто-корректор IP." },
    { sigma:8,name:"Челленджи вечности",reward:"Открывает Eternity Challenges." },
    { sigma:12,name:"Авто-дерево Infinity",reward:"Автопокупка улучшений Infinity." },
    { sigma:14,name:"Авто-генераторы",reward:"Автопокупка генераторов." },
    { sigma:16,name:"Авто-звёзды и вечность",reward:"Авто звёзд, стардуста и вечности." },
    { sigma:32,name:"Слом вечности",reward:"IP больше не ограничен ~1.79e308." },
    { sigma:100,name:"Прирост IP",reward:"×1.05 к IP за Σ, мягкий предел 1000 Σ." },
  ];

  const ANIMAL_MILESTONES = [
    { count:1,name:"Slowdown",reward:"Обмен скорости оборотов на вознесения." },
    { count:4,name:"Авто Slowdown",reward:"Автоматический Slowdown." },
    { count:7,name:"Лаборатория",reward:"Открывает лабораторию." },
    { count:10,name:"Промоция без сброса",reward:"Промоция больше не сбрасывает дополнительный прогресс." },
    { count:20,name:"Пассивный IP",reward:"100% IP от Infinity каждую секунду (при 10 EC)." },
    { count:48,name:"Бесплатные RP",reward:"+10 уровней всем Lab-улучшениям." },
    { count:81,name:"Временной",reward:"Открывает Dilation." },
  ];

  const EC_MILESTONES = [
    { count:3,name:"Сохранение IC",reward:"Infinity Challenges сохраняются при вечности." },
    { count:5,name:"Престиж без сброса",reward:"Престиж больше не сбрасывает дополнительный прогресс." },
    { count:8,name:"Супernова",reward:"Открывает Supernova." },
    { count:10,name:"Лучшее Infinity",reward:"Лучшее время Infinity сохраняется при вечности." },
    { count:30,name:"RP от Supernova",reward:"Каждые 4 Supernova дают +1 уровня Lab." },
    { count:32,name:"Ещё RP",reward:"Каждые 4 Supernova дают ещё +1 уровня Lab." },
    { count:35,name:"Быстрая прокачка",reward:"Каждые 2 Supernova дают +1 уровня Lab." },
    { count:50,name:"Dilation Tree",reward:"Открывает дерево Dilation." },
    { count:60,name:"Магнит",reward:"×2 шанс магнита." },
  ];

  const LAB_UPGRADES = [
    { key:"ip",name:"Прирост IP",desc:"×4 к IP за уровень." },
    { key:"asc",name:"Сила вознесения",desc:"×(1 + 0.25 × уровень)." },
    { key:"star",name:"База звезды",desc:"×(1 + 0.15 × уровень)." },
    { key:"ep",name:"Прирост EP",desc:"×(1 + 0.5 × уровень)." },
    { key:"gen",name:"Показатель гена",desc:"+0.02 к показателю гена за уровень." },
    { key:"common",name:"Общий показатель",desc:"+0.01 за уровень (мягкий предел 500)." },
  ];

  // Шесть difficulties для каждого из десяти Eternity Challenges.
  const EC = [
    { id:1,name:"Скорость",stat:"Lap Speed",penalties:[20,128,512,2000,7500,"1e236"],targets:["3e4","3e4","3e4","3e4","3e4","1e15"],rewards:[2,4,7,12,20,500],rewardText:"Скорость оборотов" },
    { id:2,name:"Показатель",stat:"Common Exponent",penalties:[0.5,0.4,0.3,0.2,0.1,0.001],targets:["1e150","1e142","1e240","1e13000","1e5600","5e10"],rewards:[0.03,0.05,0.07,0.10,0.20,0.30],rewardText:"Общий показатель" },
    { id:3,name:"Звёзды",stat:"Stars",penalties:[0,0,0,0,0,0],targets:["1.2e4","1.8e4","3e4","4e4","5e4","1.5e13"],rewards:[1,3,5,10,20,50],rewardText:"База звезды" },
    { id:4,name:"Генераторы",stat:"Generator Exponent",penalties:[10,15,20,30,50,"1e10"],targets:["1.5e4","2.5e4","5e4","6e4","7e4","1.5e13"],rewards:[1.03,1.05,1.07,1.10,1.15,1.25],rewardText:"Показатель гена" },
    { id:5,name:"Вознесение",stat:"Ascension Power",penalties:[0.10,0.07,0.05,0.03,0.01,0.001],targets:["6e4","7e4","8e4","1.5e5","2e5","8.7e13"],rewards:[1.5,2,4,10,20,75],rewardText:"Сила вознесения" },
    { id:6,name:"Престиж",stat:"Prestige Bonus",penalties:[0,0,0,0,0,0],targets:["8e4","1.2e5","2e5","4e5","7.5e5","3.33e15"],rewards:[1.05,1.10,1.15,1.20,1.30,1.40],rewardText:"Престиж" },
    { id:7,name:"Лаборатория",stat:"RP Upgrades",penalties:[0,0,0,0,0,0],targets:["1e5","1.2e5","1.5e5","2e5","2.5e5","2.66e14"],rewards:[5,10,15,20,30,100],rewardText:"Бесплатные уровни Lab" },
    { id:8,name:"IP",stat:"IP Gain",penalties:[0.05,0.04,0.03,0.02,0.01,0.001],targets:["1.6e5","2e5","2.5e5","2.5e5","1.8e5","6.2e15"],rewards:[1.02,1.04,1.07,1.10,1.20,1.30],rewardText:"Прирост IP" },
    { id:9,name:"Генераторные множители",stat:"Generators",penalties:[0,0,0,0,0,0],targets:["2.1e5","2.25e5","3e5","4.5e5","7e5","5.8e15"],rewards:[1.1,1.2,1.3,1.4,1.5,1.7],rewardText:"Показатель гена" },
    { id:10,name:"Временной",stat:"Dilation Debuffs",penalties:[3,3,3,3,3,3],targets:["1e6","1e10","1e100","1e308","1e1000","5.6e15"],rewards:[10,50,150,400,1000,"1e7"],rewardText:"Прирост DP" },
  ];

  const DILATION = [
    { id:1,name:"Ослабление штрафов",desc:"Штрафы Dilation слабее на 0.03 за уровень.",base:"1.00",per:"+0.03",cost:"500",growth:"1.1" },
    { id:2,name:"Доход DP",desc:"×1.07 к доходу DP за уровень.",base:"×1.00",per:"×1.07",cost:"10000",growth:"1.2" },
    { id:3,name:"Бесплатные уровни RP",desc:"+3 уровня всем Lab-улучшениям за уровень.",base:"+0.00",per:"+3.00",cost:"1e6",growth:"1.3" },
    { id:4,name:"Общий показатель",desc:"×1.001 к общему показателю за уровень.",base:"×1.00",per:"×1.001",cost:"2e7",growth:"1.4" },
    { id:5,name:"Сила Supernova",desc:"+^0.02 к бонусам Supernova за уровень.",base:"^1.00",per:"+^0.02",cost:"1e9",growth:"1.5" },
    { id:6,name:"Показатель гена",desc:"Множитель показателя гена +0.01 за уровень.",base:"×1.00",per:"+0.01",cost:"1e10",growth:"1.6" },
    { id:7,name:"Прирост EP",desc:"×10 к приросту EP за уровень.",base:"×1.00",per:"×10.00",cost:"1e12",growth:"1.7" },
    { id:8,name:"Сила вознесения",desc:"Множитель силы вознесения +1 за уровень.",base:"×1.00",per:"+1.00",cost:"1e13",growth:"1.8" },
    { id:9,name:"Сила лаборатории",desc:"Множитель силы Lab +0.01 за уровень.",base:"×1.00",per:"+0.01",cost:"1e16",growth:"2" },
  ];

  const DILATION_TREE = [
    { id:"center",axis:"Center",index:1,name:"Не потраченный AP",desc:"Каждый не потраченный AP даёт +0.1% DP; +0.05% за уровень.",max:5 },
    { id:"top1",axis:"Top",index:1,name:"DU1 сильнее",desc:"DU1 на 30% сильнее; +15% за уровень.",max:5,requires:"center" },
    { id:"top2",axis:"Top",index:2,name:"∞ от DP",desc:"Σ в степени 2 усиливают DP; +^0.25 за уровень.",max:5,requires:"top1" },
    { id:"top3",axis:"Top",index:3,name:"Дешёвая Supernova",desc:"Требование Supernova в степени 0.90; ×0.95 за уровень.",max:5,requires:"top2" },
    { id:"top4",axis:"Top",index:4,name:"Bottom сильнее",desc:"Bottom-улучшения на 10% сильнее за уровень.",max:5,requires:"top3" },
    { id:"middle1",axis:"Middle",index:1,name:"DU2 сильнее",desc:"DU2 на 20% сильнее; +10% за уровень.",max:5,requires:"center" },
    { id:"middle2",axis:"Middle",index:2,name:"Пассивные Σ",desc:"Пассивные Σ от лучшего времени; ×2 за уровень.",max:5,requires:"middle1" },
    { id:"middle3",axis:"Middle",index:3,name:"Сила Supernova",desc:"Бонусы Supernova в степени 1.08; +^0.08 за уровень.",max:5,requires:"middle2" },
    { id:"middle4",axis:"Middle",index:4,name:"Middle сильнее",desc:"Middle-улучшения на 10% сильнее за уровень.",max:5,requires:"middle3" },
    { id:"bottom1",axis:"Bottom",index:1,name:"DU3 сильнее",desc:"DU3 на 40% сильнее; +20% за уровень.",max:5,requires:"center" },
    { id:"bottom2",axis:"Bottom",index:2,name:"RP от AP",desc:"Бесплатные уровни RP от не потраченного AP; +1% за уровень.",max:5,requires:"bottom1" },
    { id:"bottom3",axis:"Bottom",index:3,name:"Supernova → DP",desc:"Supernova ×2 к DP; +0.25 за уровень.",max:5,requires:"bottom2" },
    { id:"bottom4",axis:"Bottom",index:4,name:"Top сильнее",desc:"Top-улучшения на 10% сильнее за уровень.",max:5,requires:"bottom3" },
  ];

  const STAR = { baseStart:2.75,baseStep:0.275,expStart:0.40,expStep:0.05,firstCost:"1e33",dustPerSec:0.25 };
  const UNLOCK = { prestige:"1e10",promoteMult:1000,infinity:"1.79e308",eternity:"1.79e308",breakInfScore:"1e3080" };

  // 81 животное зоопарка. Идентификаторы внутренние для этого прототипа;
  // эффекты описаны текстом и имеют машинный тип для игрового движка.
  function A(id,name,emoji,effect,cost,kind,value) { return { id:String(id),name,en:name,emoji,effect,cost,kind,value:value == null ? 1 : value }; }
  const ANIMALS = [
    A(11,"Кот","🐱","IP × Σ",1,"ipSigma"), A(12,"Собака","🐕","Показатель +0.03",2,"scoreAdd",0.03), A(13,"Попугай","🦜","IP × купленные животные",2,"ipAnimals"), A(14,"Рыба","🐟","IP × пройденные EC",2,"ipEC"), A(15,"Фретка","🦡","IP ×100",2,"ipConst",100), A(16,"Суслик","🐿","Показатель ×1.01",12,"scoreMult",1.01), A(17,"Кролик","🐰","База звезды ×1.3",14,"starMult",1.3), A(18,"Ёж","🦔","Показатель +0.01",16,"scoreAdd",0.01), A(19,"Метакот","😺","Показатель пыли ×1.01",18,"dustExpMult",1.01),
    A(21,"Мышь","🐭","Показатель +0.02",2,"scoreAdd",0.02), A(22,"Хомяк","🐹","Скорость ×1.4",3,"lapMult",1.4), A(23,"Морская свинка","🐖","Скорость ×2",3,"lapMult",2), A(24,"Еж","🦫","Скорость ×3",2,"lapMult",3), A(25,"Шиншилла","🐇","Скорость ×5",3,"lapMult",5), A(26,"Белка","🐿","Показатель гена ×1.05",12,"genExpMult",1.05), A(27,"Крыса","🐀","Показатель ×1.005",14,"scoreMult",1.005), A(28,"Крот","🐹","Показатель +0.01",16,"scoreAdd",0.01), A(29,"Джекалоп","🦌","Показатель пыли ×1.01",18,"dustExpMult",1.01),
    A(31,"Курица","🐔","IP × пройденные EM",4,"ipEM"), A(32,"Голубь","🕊","IP × пройденные AM",4,"ipAM"), A(33,"Петух","🐓","Промоция 4 ×1.45",2,"promo4Mult",1.45), A(34,"Утка","🦆","Промоция 3 ×1.5",3,"promo3Mult",1.5), A(35,"Гусь","🪿","Показатель гена ×1.1",4,"genExpMult",1.1), A(36,"Фазан","🦚","Сила вознесения ×2",12,"ascMult",2), A(37,"Павлин","🦚","Показатель пыли ×1.03",14,"dustExpMult",1.03), A(38,"Сова","🦉","Показатель +0.01",16,"scoreAdd",0.01), A(39,"Феникс","🔥","Показатель пыли ×1.01",18,"dustExpMult",1.01),
    A(41,"Свинья","🐷","+1 к базе звезды",4,"starAdd",1), A(42,"Козёл","🐐","Множитель генератора ×3",2,"genMult",3), A(43,"Овца","🐑","Промоция 1 ×10",3,"promo1Mult",10), A(44,"Корова","🐄","EP × (1 + √Σ)",4,"epSigma"), A(45,"Лошадь","🐴","База звезды ×1.3",4,"starMult",1.3), A(46,"Бык","🐂","Показатель пыли +0.05",12,"dustExpAdd",0.05), A(47,"Лама","🦙","Показатель пыли ×1.02",14,"dustExpMult",1.02), A(48,"Альпака","🦙","Показатель +0.01",16,"scoreAdd",0.01), A(49,"Единорог","🦄","Показатель пыли ×1.01",18,"dustExpMult",1.01),
    A(51,"Змея","🐍","EP ×2",10,"epConst",2), A(52,"Лягушка","🐸","Показатель гена ×1.1",12,"genExpMult",1.1), A(53,"Жаба","🐸","Показатель +0.05",14,"scoreAdd",0.05), A(54,"Черепаха","🐢","Показатель пыли +0.1",16,"dustExpAdd",0.1), A(55,"Хамелеон","🦎","База звезды ×1.5",18,"starMult",1.5), A(56,"Морская черепаха","🐢","Показатель пыли ×1.05",20,"dustExpMult",1.05), A(57,"Ящерица","🦎","Показатель пыли ×1.01",22,"dustExpMult",1.01), A(58,"Крокодил","🐊","Показатель +0.01",24,"scoreAdd",0.01), A(59,"Гидра","🐉","Показатель пыли ×1.01",26,"dustExpMult",1.01),
    A(61,"Зебра","🦓","Показатель ×1.01",14,"scoreMult",1.01), A(62,"Жираф","🦒","IP ×1e10",16,"ipConst","1e10"), A(63,"Лев","🦁","IP ×1e7",18,"ipConst","1e7"), A(64,"Бегемот","🦛","IP ×1e6",20,"ipConst","1e6"), A(65,"Носорог","🦏","IP ×1e6",22,"ipConst","1e6"), A(66,"Слон","🐘","IP ×1e6",24,"ipConst","1e6"), A(67,"Муравьед","🐜","IP ×1e6",26,"ipConst","1e6"), A(68,"Коала","🐨","IP ×1e6",28,"ipConst","1e6"), A(69,"Пегас","🐴","IP ×1e6",30,"ipConst","1e6"),
    A(71,"Кролик","🐰","Показатель гена ×1.01",18,"genExpMult",1.01), A(72,"Лиса","🦊","Показатель гена ×1.01",20,"genExpMult",1.01), A(73,"Волк","🐺","Показатель гена ×1.01",22,"genExpMult",1.01), A(74,"Медведь","🐻","Показатель гена ×1.01",24,"genExpMult",1.01), A(75,"Енот","🦝","Показатель гена ×1.01",26,"genExpMult",1.01), A(76,"Бадгер","🦡","Показатель гена ×1.01",28,"genExpMult",1.01), A(77,"Панда","🐼","Показатель гена ×1.01",30,"genExpMult",1.01), A(78,"Вомбат","🐻","Показатель гена ×1.01",32,"genExpMult",1.01), A(79,"Гиппогriff","🦅","Показатель гена ×1.01",34,"genExpMult",1.01),
    A(81,"Кабан","🐗","Показатель ×1.001",22,"scoreMult",1.001), A(82,"Пантера","🐈","Показатель ×1.001",24,"scoreMult",1.001), A(83,"Бобёр","🦫","Показатель ×1.001",26,"scoreMult",1.001), A(84,"Як","🐂","Показатель ×1.001",28,"scoreMult",1.001), A(85,"Рысь","🐈","Показатель ×1.001",30,"scoreMult",1.001), A(86,"Тигр","🐅","Показатель ×1.001",32,"scoreMult",1.001), A(87,"Гиена","🦊","Показатель ×1.001",34,"scoreMult",1.001), A(88,"Обезьяна","🐒","Показатель ×1.001",36,"scoreMult",1.001), A(89,"Дракон","🐉","Показатель ×1.001",38,"scoreMult",1.001),
    A(91,"Пингвин","🐧","База звезды ×1.01",26,"starMult",1.01), A(92,"Белый медведь","🐻‍❄️","База звезды ×1.01",28,"starMult",1.01), A(93,"Тюлень","🦭","База звезды ×1.01",30,"starMult",1.01), A(94,"Морж","🦭","База звезды ×1.01",32,"starMult",1.01), A(95,"Дельфин","🐬","База звезды ×1.01",34,"starMult",1.01), A(96,"Косатка","🐋","База звезды ×1.01",36,"starMult",1.01), A(97,"Летучая мышь","🦇","База звезды ×1.01",38,"starMult",1.01), A(98,"Орёл","🦅","База пыли ×1.01",40,"dustBaseMult",1.01), A(99,"Ну","🐾","Показатель +0.1",100,"scoreAdd",0.1),
  ];

  // A compact, playable achievement set based on the official progression
  // path. Rewards are implemented by the engine; this is not the full 770-entry list.
  const ACHIEVEMENTS = [
    {id:1,name:"A Million",description:"Reach 1,000,000 Score",reward:"+1% к Mult Gain",type:"maxScore",target:"1e6"},
    {id:2,name:"First Ascension",description:"Ascend a buyable",reward:"+1% к Mult Gain",type:"ascensions",target:1},
    {id:3,name:"RGB",description:"Buy Blue",reward:"+1% к Mult Gain",type:"blue"},
    {id:4,name:"Let's Prestige",description:"Prestige for the first time",reward:"+1% к Mult Gain",type:"prestiges",target:1},
    {id:5,name:"More than 1,000!",description:"Make a mult go over 1,000",reward:"+1% к Mult Gain",type:"maxCircleMult",target:1000},
    {id:6,name:"Second Ascension",description:"Reach Ascension 2",reward:"+1% к Mult Gain",type:"ascensions",target:2},
    {id:7,name:"Double Prestige",description:"Prestige twice",reward:"+1% к Mult Gain",type:"prestiges",target:2},
    {id:8,name:"Time for Promotions",description:"Reach x1,000 P.Mult",reward:"+1% к Mult Gain",type:"maxPMult",target:1000},
    {id:9,name:"Color spectrum",description:"Buy White",reward:"+1% к Mult Gain",type:"white"},
    {id:10,name:"Exponential",description:"Reach 1.1 Exponent",reward:"+1% к Mult Gain",type:"maxPExponent",target:1.1},
    {id:11,name:"You Promoted",description:"Promote for the first time",reward:"+1% к Mult Gain",type:"promotions",target:1},
    {id:12,name:"Anti epilepsy",description:"Get a solid circle (10 Laps/s)",reward:"+1% к Mult Gain",type:"solidLap",target:10},
    {id:13,name:"Big Mults",description:"Get x1,000,000 P.Mult",reward:"+1% к Mult Gain",type:"maxPMult",target:"1e6"},
    {id:14,name:"Update when?",description:"Play for 5 hours",reward:"+1% к Mult Gain",type:"playTime",target:18000,unit:"seconds"},
    {id:15,name:"Going further",description:"Reach 1.2 Exponent",reward:"+1% к Mult Gain",type:"maxPExponent",target:1.2},
    {id:16,name:"Is it a big number?",description:"Have 1.00e63 Score",reward:"+1% к Mult Gain",type:"maxScore",target:"1e63"},
    {id:17,name:"Big multiplier",description:"Make all mults be > 1,000",reward:"+1% к Mult Gain",type:"allCircleMult",target:1000},
    {id:18,name:"Good job",description:"Have a lvl 10 Promotion",reward:"+1% к Mult Gain",type:"promotionMax",target:10},
    {id:19,name:"Really good job",description:"Make all Promotions be at least lvl 10",reward:"+1% к Mult Gain",type:"allPromotions",target:10},
    {id:20,name:"You don't need it",description:"Promote without Prestiging",reward:"+1% к Mult Gain",type:"flag",flag:"promotedWithoutPrestige"},
    {id:21,name:"GooGol",description:"Reach 1.00e100 Score",reward:"+1% к Mult Gain",type:"maxScore",target:"1e100"},
    {id:22,name:"Fast scaling",description:"Make base mult gain be ≥ 1",reward:"+1% к Mult Gain",type:"baseMultGain",target:1},
    {id:23,name:"Large steps",description:"Multiply P.Mult by 1,000,000 in one Prestige",reward:"+1% к Mult Gain",type:"flag",flag:"largePrestige"},
    {id:24,name:"Only three",description:"Prestige with only 3 colors",reward:"+1% к Mult Gain",type:"flag",flag:"prestigeWithThree"},
    {id:25,name:"Easy Prestige",description:"Promote without Prestiging and Ascensions",reward:"+1% к Mult Gain",type:"flag",flag:"promotedWithoutPrestigeAsc"},
    {id:26,name:"Hell yeah",description:"Red, Orange and Yellow are at 6th Ascension",reward:"+1% к Mult Gain",type:"ascensions3",target:6},
    {id:27,name:"Real boss",description:"Make all Promotions be at least lvl 50",reward:"+1% к Mult Gain",type:"allPromotions",target:50},
    {id:28,name:"Backwards",description:"Make White mult > Pink mult > … > Red mult",reward:"+1% к Mult Gain",type:"backwards"},
    {id:29,name:"Infinity",description:"Reach Infinity",reward:"+1% к Mult Gain",type:"infinities",target:1},
    {id:30,name:"Rainbow!",description:"Make all circles go solid",reward:"+1% к Mult Gain",type:"allAscended",target:1},
    {id:31,name:"Generations",description:"Reach 10 Generator Power",reward:"+1% к Mult Gain",type:"maxGeneratorPower",target:10},
    {id:32,name:"e616?",description:"Infinity twice",reward:"+1% к Mult Gain",type:"infinities",target:2},
    {id:33,name:"It's getting faster",description:"Infinity in under an hour",reward:"+1% к Mult Gain",type:"fastestInfinity",target:3600,unit:"seconds"},
    {id:34,name:"QOL",description:"Unlock Automation",reward:"Авто-покупка цветов",type:"automation"},
    {id:35,name:"Many of them",description:"Reach 5 Infinities",reward:"×2 к приросту IP",type:"infinities",target:5},
    {id:36,name:"Generators Power",description:"Reach 1,000 GP",reward:"G1 ×1.1",type:"maxGeneratorPower",target:1000},
    {id:37,name:"Two generators?",description:"Buy your 2nd, First Generator",reward:"+1% к Mult Gain",type:"generatorBought",index:0,target:2},
    {id:38,name:"Not so promoted",description:"Infinity with all promotions < lvl 20",reward:"+1% к Mult Gain",type:"flag",flag:"infinityLowPromotions"},
    {id:39,name:"Challenging...",description:"Unlock Infinity Challenges",reward:"+1% к Mult Gain",type:"iu",upgrade:"7;1"},
    {id:40,name:"First problem is solved",description:"Complete Infinity Challenge 1",reward:"+1% к Mult Gain",type:"challenge",challenge:1},
    {id:41,name:"2 strong generators",description:"Reach 1,000,000 GP",reward:"+1% к Mult Gain",type:"maxGeneratorPower",target:"1e6"},
    {id:42,name:"Antimatter Dimensions?",description:"Buy the Second Generator",reward:"+1% к Mult Gain",type:"generatorBought",index:1,target:1},
    {id:43,name:"Four of Nine",description:"Complete Infinity Challenge 4",reward:"×2 к приросту IP",type:"challenge",challenge:4},
    {id:44,name:"Byte IP",description:"Reach 256 IP",reward:"+1% к Mult Gain",type:"maxIP",target:256},
    {id:45,name:"Age of Automation",description:"Unlock Automation for Prestige",reward:"Авто-престиж",type:"autoPrestige"},
    {id:46,name:"More than one thousand",description:"Reach 1,000 IP",reward:"+1% к Mult Gain",type:"maxIP",target:1000},
    {id:47,name:"Poor but cool",description:"Infinity without Promotions",reward:"+1% к Mult Gain",type:"flag",flag:"infinityNoPromotions"},
    {id:48,name:"Byte Infinity",description:"Reach 256 Infinities",reward:"+1% к Mult Gain",type:"infinities",target:256},
    {id:49,name:"It's broken",description:"Break Infinity",reward:"+1% к Mult Gain",type:"flag",flag:"brokeInfinity"},
    {id:50,name:"Can you have exactly 50?",description:"Have 50 Achievements",reward:"Бонус также к генераторам и DP",type:"achievementCount",target:49},
    {id:51,name:"Inflation Era",description:"Reach 1.8e3080 Score",reward:"+1% к Mult Gain",type:"maxScore",target:"1.8e3080"},
    {id:52,name:"The Million Ascends",description:"Reach 1,000,000 IP",reward:"+1% к Mult Gain",type:"maxIP",target:"1e6"},
    {id:53,name:"Too many Infinities",description:"Reach 2,048 Infinities",reward:"+1% к Mult Gain",type:"infinities",target:2048},
    {id:54,name:"Faster challenges",description:"Get all INF Challenges time sum < 10 minutes",reward:"+1% к Mult Gain",type:"challengeTimes",target:600,unit:"seconds"},
    {id:55,name:"One Million in one!",description:"Get 1,000,000 IP in one Infinity",reward:"+1% к Mult Gain",type:"bestIPGain",target:"1e6"},
    {id:56,name:"Half of generators",description:"Buy the Fifth Generator",reward:"+1% к Mult Gain",type:"generatorBought",index:4,target:1},
    {id:57,name:"IP is getting bigger",description:"Have 1.00e15 IP",reward:"+1% к Mult Gain",type:"maxIP",target:"1e15"},
    {id:58,name:"Infinity 32K",description:"Reach 32,768 Infinities",reward:"+1% к Mult Gain",type:"infinities",target:32768},
    {id:59,name:"Generator Exponent is good",description:"Make your Generator Exponent ≥ 1",reward:"+1% к Mult Gain",type:"genExponent",target:1},
    {id:60,name:"The World Leader",description:"Reach lvl 1,000 for All Promotions",reward:"+1% к Mult Gain",type:"allPromotions",target:1000},
    {id:61,name:"Eternal...",description:"Reach Eternity",reward:"+1% к Mult Gain",type:"eternities",target:1},
    {id:62,name:"Mini Zoo",description:"Buy your first Animal",reward:"+1% к Mult Gain",type:"animals",target:1},
    {id:63,name:"Does it go slower?",description:"Slowdown for the first time",reward:"+1% к Mult Gain",type:"slowdowns",target:1},
    {id:64,name:"Eternal Breakdown",description:"Break Eternity",reward:"+1% к Mult Gain",type:"eternities",target:32},
    {id:65,name:"First EC complete!",description:"Complete Eternity Challenge 1 once",reward:"+1% к Mult Gain",type:"ec",target:1},
    {id:66,name:"Start researching",description:"Reach 1 total RP",reward:"+1% к Mult Gain",type:"rp",target:1},
    {id:67,name:"FIRST SUPERNOVA",description:"Reach Supernova 1",reward:"+1% к Mult Gain",type:"supernovae",target:1},
    {id:68,name:"The Deceleration",description:"Unlock Dilation",reward:"+1% к Mult Gain",type:"dilation"},
    {id:69,name:"Trying Dilation",description:"Buy First Dilation Upgrade",reward:"+1% к Mult Gain",type:"du",target:1},
    {id:70,name:"Where is Dilation Tree?",description:"Complete all Eternity Challenges",reward:"+1% к Mult Gain",type:"ec",target:60},
  ];

  const AUTOMATIONS = [
    {key:"buy",name:"Авто-покупка цветов",description:"Покупает доступные уровни выбранных цветов.",unlock:"IU 1;1"},
    {key:"ascend",name:"Авто-вознесение",description:"Возносит цвета при достижении уровня cap.",unlock:"IU 2;2"},
    {key:"prestige",name:"Авто-престиж",description:"Престиж при достижении порога P.Mult и времени.",unlock:"IU 5;3"},
    {key:"promote",name:"Авто-промоция",description:"Промоция по заданному порядку и количеству уровней.",unlock:"IU 10;1"},
    {key:"infinity",name:"Авто-Infinity",description:"Infinity при достижении порога IP и времени.",unlock:"IU 15;1"},
    {key:"iu",name:"Авто-дерево Infinity",description:"Покупает доступные улучшения Infinity.",unlock:"12 Σ"},
    {key:"generators",name:"Авто-генераторы",description:"Покупает доступные генераторы.",unlock:"14 Σ"},
    {key:"stars",name:"Авто-звёзды",description:"Покупает звёзды и улучшения стардуста.",unlock:"16 Σ"},
    {key:"eternity",name:"Авто-Eternity",description:"Eternity при достижении порога EP и времени.",unlock:"16 Σ"},
    {key:"slowdown",name:"Авто-Slowdown",description:"Slowdown, когда скорость всех цветов выше порога.",unlock:"4 животных"},
    {key:"ap",name:"Авто-AP",description:"Покупает AP за выбранный ресурс.",unlock:"3 Σ (прототип)"},
    {key:"animals",name:"Авто-животные",description:"Покупает следующих доступных животных.",unlock:"Зоопарк"},
    {key:"lab",name:"Авто-Lab Base/Mult/Power",description:"Покупает настройки лаборатории за EP.",unlock:"7 животных"},
    {key:"rp",name:"Авто-RP",description:"Распределяет RP между улучшениями лаборатории.",unlock:"7 животных"},
    {key:"supernova",name:"Авто-Supernova",description:"Supernova при достижении requirements.",unlock:"8 EC"},
    {key:"du",name:"Авто-Dilation Upgrades",description:"Покупает доступные DU за DP.",unlock:"Dilation"},
    {key:"dtp",name:"Авто-DTP",description:"Покупает DTP до заданного лимита.",unlock:"Dilation Tree"},
  ];

  global.GAME_DATA = { CIRCLES,PROMOTIONS,IU,GENERATORS,CHALLENGES,ETERNITY_MILESTONES,ANIMAL_MILESTONES,EC_MILESTONES,LAB_UPGRADES,EC,DILATION,DILATION_TREE,ANIMALS,STAR,UNLOCK,ACHIEVEMENTS,AUTOMATIONS };
})(typeof window !== "undefined" ? window : globalThis);
