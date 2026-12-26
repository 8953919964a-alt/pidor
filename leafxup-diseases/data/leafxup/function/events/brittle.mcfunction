scoreboard players set @s ld_fallmax 0
execute store result storage leafxup:tmp amt int 1 run scoreboard players get @s ld_dmg
tellraw @s {"text":"Хрупкие кости: урон от падения удвоен!","color":"red"}
function leafxup:damage_macro with storage leafxup:tmp
