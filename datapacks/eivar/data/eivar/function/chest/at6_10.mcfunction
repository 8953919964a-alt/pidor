setblock 101 0 -7 minecraft:chest
summon minecraft:interaction 101.5 0.5 -6.5 {Tags:["chpt","ct10"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Медный кряж","color":"yellow","italic":false}]
