execute at @e[tag=hp3,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp3,limit=1]
execute at @e[tag=hp3,limit=1] run kill @e[type=minecraft:item,tag=hp3_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (3/8): День 3. Ключ спрятал наверху. Подвал не открывать. Что бы ни стучало оттуда.","color":"yellow","italic":true}
