setblock 89 0 -93 minecraft:chest
summon minecraft:interaction 89.5 0.5 -92.5 {Tags:["chpt","ct1"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Пепельные пустоши","color":"yellow","italic":false}]
