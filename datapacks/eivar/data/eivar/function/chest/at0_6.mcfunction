setblock -155 0 41 minecraft:chest
summon minecraft:interaction -154.5 0.5 41.5 {Tags:["chpt","ct6"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лунный лог","color":"yellow","italic":false}]
