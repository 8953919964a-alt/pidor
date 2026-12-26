execute if score @s ld_pollen_cd matches ..0 run tellraw @s {"text":"Аллергия на пыльцу: глаза слезятся, трудно дышать...","color":"red"}
execute if score @s ld_pollen_cd matches ..0 run scoreboard players set @s ld_pollen_cd 20
function leafxup:effects/pollen
