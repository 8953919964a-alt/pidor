execute at @e[tag=hp6,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp6,limit=1]
execute at @e[tag=hp6,limit=1] run kill @e[type=minecraft:item,tag=hp6_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (6/8): День 6. Бочки. Только бочки. Встань и замри вплотную — он проходит мимо. Проверено кровью.","color":"yellow","italic":true}
