setblock 140 0 -76 minecraft:chest
summon minecraft:interaction 140.5 0.5 -75.5 {Tags:["chpt","ct2"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Разлом Бездны","color":"yellow","italic":false}]
