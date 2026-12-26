execute at @e[tag=hp4,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp4,limit=1]
execute at @e[tag=hp4,limit=1] run kill @e[type=minecraft:item,tag=hp4_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
effect give @s minecraft:darkness 2 0 true
tellraw @s {"text":"📄 Страница дневника (4/8): День 4. Он научился подражать голосам. Если услышишь маму — не отвечай.","color":"yellow","italic":true}
