execute unless damage entity @s #eiv2:magic_dmg run return 0
execute store result score #cur e2_tmp run data get entity @s Health 10
scoreboard players operation #taken e2_tmp = @s e2_ph
scoreboard players operation #taken e2_tmp -= #cur e2_tmp
execute if score #taken e2_tmp matches ..0 run return 0
scoreboard players operation #cap e2_tmp = @s e2_lvl
scoreboard players operation #cap e2_tmp *= #c10 e2_tmp
execute if score #cap e2_tmp matches 0 run scoreboard players set #cap e2_tmp 10
scoreboard players operation #red e2_tmp = @s e2_marm
scoreboard players operation #red e2_tmp *= #c75 e2_tmp
scoreboard players operation #red e2_tmp /= #cap e2_tmp
execute if score #red e2_tmp matches 76.. run scoreboard players set #red e2_tmp 75
scoreboard players operation #res10 e2_tmp = @s e2_gres
scoreboard players operation #res10 e2_tmp *= #c10 e2_tmp
scoreboard players operation #taken2 e2_tmp = #taken e2_tmp
scoreboard players operation #taken2 e2_tmp -= #res10 e2_tmp
execute if score #taken2 e2_tmp matches ..-1 run scoreboard players set #taken2 e2_tmp 0
scoreboard players operation #heal e2_tmp = #taken e2_tmp
scoreboard players operation #heal e2_tmp -= #taken2 e2_tmp
scoreboard players operation #x e2_tmp = #taken2 e2_tmp
scoreboard players operation #x e2_tmp *= #red e2_tmp
scoreboard players operation #x e2_tmp /= #c100 e2_tmp
scoreboard players operation #heal e2_tmp += #x e2_tmp
scoreboard players operation #nh e2_tmp = #cur e2_tmp
scoreboard players operation #nh e2_tmp += #heal e2_tmp
execute store result entity @s Health double 0.1 run scoreboard players get #nh e2_tmp
scoreboard players operation @s e2_ph = #nh e2_tmp
