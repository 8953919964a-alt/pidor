execute if score @s e2_xp < @s e2_need run return 0
scoreboard players operation @s e2_xp -= @s e2_need
scoreboard players add @s e2_lvl 1
execute if score @s e2_lvl matches 2 run scoreboard players set @s e2_need 182
execute if score @s e2_lvl matches 3 run scoreboard players set @s e2_need 348
execute if score @s e2_lvl matches 4 run scoreboard players set @s e2_need 551
execute if score @s e2_lvl matches 5 run scoreboard players set @s e2_need 788
execute if score @s e2_lvl matches 6 run scoreboard players set @s e2_need 1055
execute if score @s e2_lvl matches 7 run scoreboard players set @s e2_need 1350
execute if score @s e2_lvl matches 8 run scoreboard players set @s e2_need 1671
execute if score @s e2_lvl matches 9 run scoreboard players set @s e2_need 2018
execute if score @s e2_lvl matches 10 run scoreboard players set @s e2_need 2389
execute if score @s e2_lvl matches 11 run scoreboard players set @s e2_need 2782
execute if score @s e2_lvl matches 12 run scoreboard players set @s e2_need 3198
execute if score @s e2_lvl matches 13 run scoreboard players set @s e2_need 3635
execute if score @s e2_lvl matches 14 run scoreboard players set @s e2_need 4092
execute if score @s e2_lvl matches 15 run scoreboard players set @s e2_need 4570
execute if score @s e2_lvl matches 16 run scoreboard players set @s e2_need 5067
execute if score @s e2_lvl matches 17 run scoreboard players set @s e2_need 5583
execute if score @s e2_lvl matches 18 run scoreboard players set @s e2_need 6118
execute if score @s e2_lvl matches 19 run scoreboard players set @s e2_need 6670
execute if score @s e2_lvl matches 20 run scoreboard players set @s e2_need 7241
execute if score @s e2_lvl matches 21 run scoreboard players set @s e2_need 7829
execute if score @s e2_lvl matches 22 run scoreboard players set @s e2_need 8434
execute if score @s e2_lvl matches 23 run scoreboard players set @s e2_need 9056
execute if score @s e2_lvl matches 24 run scoreboard players set @s e2_need 9694
execute if score @s e2_lvl matches 25 run scoreboard players set @s e2_need 10348
execute if score @s e2_lvl matches 26 run scoreboard players set @s e2_need 11018
execute if score @s e2_lvl matches 27 run scoreboard players set @s e2_need 11704
execute if score @s e2_lvl matches 28 run scoreboard players set @s e2_need 12405
execute if score @s e2_lvl matches 29 run scoreboard players set @s e2_need 13122
execute if score @s e2_lvl matches 30 run scoreboard players set @s e2_need 13853
scoreboard players operation #hp e2_tmp = @s e2_lvl
scoreboard players operation #hp e2_tmp -= #c1 e2_tmp
scoreboard players operation #hp e2_tmp *= #c4 e2_tmp
scoreboard players operation #hp e2_tmp += #c20 e2_tmp
execute store result attribute @s minecraft:generic.max_health base run scoreboard players get #hp e2_tmp
execute store result entity @s Health double 1 run scoreboard players get #hp e2_tmp
tellraw @s [{"text":"⬆ Новый уровень: ","color":"gold"},{"score":{"name":"@s","objective":"e2_lvl"},"color":"gold","bold":true}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1
particle minecraft:happy_villager ~ ~1 ~ 0.5 0.5 0.5 0.1 24
function eiv2:player/levelup_check
