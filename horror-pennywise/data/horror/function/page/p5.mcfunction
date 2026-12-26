execute at @e[tag=hp5,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp5,limit=1]
execute at @e[tag=hp5,limit=1] run kill @e[type=minecraft:item,tag=hp5_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (5/8): День 5. Канализация — его дом. Шары он развесил сам. Он ведёт меня по кругу.","color":"yellow","italic":true}
