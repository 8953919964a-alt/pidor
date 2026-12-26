execute at @e[tag=hp7,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp7,limit=1]
execute at @e[tag=hp7,limit=1] run kill @e[type=minecraft:item,tag=hp7_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (7/8): День 7. Цирк всё ещё стоит. Билеты никто не продаёт, но музыка играет каждую ночь.","color":"yellow","italic":true}
