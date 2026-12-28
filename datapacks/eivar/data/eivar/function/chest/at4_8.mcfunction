setblock 137 0 -70 minecraft:chest
summon minecraft:interaction 137.5 0.5 -69.5 {Tags:["chpt","ct8"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Разлом Бездны","color":"yellow","italic":false}]
