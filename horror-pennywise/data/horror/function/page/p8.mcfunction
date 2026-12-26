execute at @e[tag=hp8,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp8,limit=1]
execute at @e[tag=hp8,limit=1] run kill @e[type=minecraft:item,tag=hp8_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (8/8): День 8. Если ты читаешь это — у восточных ворот есть выход. Беги и не оглядывайся.","color":"yellow","italic":true}
