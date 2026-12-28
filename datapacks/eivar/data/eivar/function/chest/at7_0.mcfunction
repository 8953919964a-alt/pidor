setblock 86 0 104 minecraft:chest
summon minecraft:interaction 86.5 0.5 104.5 {Tags:["chpt","ct0"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лагерь Рваного Знамени","color":"yellow","italic":false}]
