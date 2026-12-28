setblock 108 0 117 minecraft:chest
summon minecraft:interaction 108.5 0.5 117.5 {Tags:["chpt","ct11"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лагерь Рваного Знамени","color":"yellow","italic":false}]
