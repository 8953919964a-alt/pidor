setblock 112 0 -106 minecraft:chest
summon minecraft:interaction 112.5 0.5 -105.5 {Tags:["chpt","ct10"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Пепельные пустоши","color":"yellow","italic":false}]
