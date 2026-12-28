setblock -154 0 40 minecraft:chest
summon minecraft:interaction -153.5 0.5 40.5 {Tags:["chpt","ct2"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лунный лог","color":"yellow","italic":false}]
