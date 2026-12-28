setblock 122 0 -102 minecraft:chest
summon minecraft:interaction 122.5 0.5 -101.5 {Tags:["chpt","ct1"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Пепельные пустоши","color":"yellow","italic":false}]
