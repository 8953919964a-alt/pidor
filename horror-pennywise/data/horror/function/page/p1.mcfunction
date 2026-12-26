execute at @e[tag=hp1,limit=1] run kill @e[type=minecraft:armor_stand,tag=hp1,limit=1]
execute at @e[tag=hp1,limit=1] run kill @e[type=minecraft:item,tag=hp1_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
tellraw @s {"text":"📄 Страница дневника (1/8): День 1. Дождь идёт третью неделю. Шарик у окна всё время поворачивается ко мне...","color":"yellow","italic":true}
