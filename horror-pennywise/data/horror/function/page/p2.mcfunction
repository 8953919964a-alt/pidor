execute at @e[tag=hp2,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp2,limit=1]
execute at @e[tag=hp2,limit=1] run kill @e[type=minecraft:item,tag=hp2_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (2/8): День 2. Мы заколотили окна. Он всё равно внутри дома. Я слышу, как он считает ступеньки.","color":"yellow","italic":true}
