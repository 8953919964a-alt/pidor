execute at @e[tag=hkey,limit=1] run kill @e[type=minecraft:armor_stand,tag=hkey,limit=1]
execute at @e[tag=hkey_item,limit=1] run kill @e[type=minecraft:item,tag=hkey_item,limit=1]
give @s minecraft:tripwire_hook 1
title @s title {"text":"🔑 Ржавый ключ","color":"gold","bold":true}
tellraw @s {"text":"Ржавый ключ от решётки подвала. Решётка — у лестницы на востоке первого этажа.","color":"gold"}
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.8
experience add @s 2 levels
scoreboard players set #chapter horror_var 2
schedule function horror:scare/whisper_delayed 60t
