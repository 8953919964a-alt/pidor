setblock 150 0 -82 minecraft:chest
summon minecraft:interaction 150.5 0.5 -81.5 {Tags:["chpt","ct11"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Разлом Бездны","color":"yellow","italic":false}]
