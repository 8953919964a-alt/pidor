execute if score @s e2_xp < @s e2_need run return 0
scoreboard players operation @s e2_xp -= @s e2_need
scoreboard players add @s e2_lvl 1
execute if score @s e2_lvl matches 2 run scoreboard players set @s e2_need 300
execute if score @s e2_lvl matches 3 run scoreboard players set @s e2_need 600
execute if score @s e2_lvl matches 4 run scoreboard players set @s e2_need 1000
execute if score @s e2_lvl matches 5 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 6 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 7 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 8 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 9 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 10 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 11 run scoreboard players set @s e2_need 2000000000
execute if score @s e2_lvl matches 12 run scoreboard players set @s e2_need 2000000000
scoreboard players operation #hp e2_tmp = @s e2_lvl
scoreboard players operation #hp e2_tmp -= #c1 e2_tmp
scoreboard players operation #hp e2_tmp *= #c3 e2_tmp
scoreboard players operation #hp e2_tmp += #c20 e2_tmp
scoreboard players operation #hp e2_tmp += @s e2_ghp
execute store result storage e2:tmp hp int 1 run scoreboard players get #hp e2_tmp
function eiv2:player_sethp with storage e2:tmp
execute store result entity @s Health double 1 run scoreboard players get #hp e2_tmp
tellraw @s [{"text":"⬆ Новый уровень: ","color":"gold"},{"score":{"name":"@s","objective":"e2_lvl"},"color":"gold","bold":true}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1
particle minecraft:happy_villager ~ ~1 ~ 0.5 0.5 0.5 0.1 24
function eiv2:player_levelup_check
