setblock 107 0 -6 minecraft:chest
summon minecraft:interaction 107.5 0.5 -5.5 {Tags:["chpt","ct11"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Медный кряж","color":"yellow","italic":false}]
