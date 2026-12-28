setblock 99 0 -19 minecraft:chest
summon minecraft:interaction 99.5 0.5 -18.5 {Tags:["chpt","ct8"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Медный кряж","color":"yellow","italic":false}]
