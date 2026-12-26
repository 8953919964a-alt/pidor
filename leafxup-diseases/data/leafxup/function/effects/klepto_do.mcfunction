execute if score @s ld_klepto_cd matches ..0 run tellraw @s {"text":"Клептомания: вы не можете выбрасывать предметы!","color":"red"}
execute if score @s ld_klepto_cd matches ..0 run scoreboard players set @s ld_klepto_cd 20
execute as @e[type=minecraft:item,distance=..1.5] run function leafxup:effects/klepto_item
