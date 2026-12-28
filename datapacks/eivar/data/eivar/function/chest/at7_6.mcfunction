setblock 159 0 -78 minecraft:chest
summon minecraft:interaction 159.5 0.5 -77.5 {Tags:["chpt","ct6"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Разлом Бездны","color":"yellow","italic":false}]
