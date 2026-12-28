setblock 123 0 -122 minecraft:chest
summon minecraft:interaction 123.5 0.5 -121.5 {Tags:["chpt","ct2"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Пепельные пустоши","color":"yellow","italic":false}]
