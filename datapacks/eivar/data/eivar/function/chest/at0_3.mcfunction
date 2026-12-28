setblock 114 0 120 minecraft:chest
summon minecraft:interaction 114.5 0.5 120.5 {Tags:["chpt","ct3"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лагерь Рваного Знамени","color":"yellow","italic":false}]
