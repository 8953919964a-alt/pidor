setblock 109 0 8 minecraft:chest
summon minecraft:interaction 109.5 0.5 8.5 {Tags:["chpt","ct9"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Медный кряж","color":"yellow","italic":false}]
