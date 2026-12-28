setblock 160 0 -81 minecraft:chest
summon minecraft:interaction 160.5 0.5 -80.5 {Tags:["chpt","ct4"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Разлом Бездны","color":"yellow","italic":false}]
