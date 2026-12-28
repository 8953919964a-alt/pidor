setblock 46 0 158 minecraft:chest
summon minecraft:interaction 46.5 0.5 158.5 {Tags:["chpt","ct6"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Бухта Мёртвого прилива","color":"yellow","italic":false}]
