setblock 61 0 154 minecraft:chest
summon minecraft:interaction 61.5 0.5 154.5 {Tags:["chpt","ct0"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Бухта Мёртвого прилива","color":"yellow","italic":false}]
