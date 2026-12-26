scoreboard players operation @s ld_tmp *= #-1 ld_var
scoreboard players operation @s ld_dmg = @s ld_tmp
execute if score @s d_bone matches 1 if score @s ld_fallmax matches 30.. run function leafxup:events/brittle
execute if score @s d_bone matches 1 run scoreboard players set @s ld_fallmax 0
execute store result score #r ld_var run random value 1..5
execute if score #r ld_var matches 1 if score @s d_seiz matches 1 if score @s ld_seiz_cd matches ..0 run function leafxup:effects/seizure
execute if score @s ld_food matches ..6 if score @s d_seiz matches 1 if score @s ld_seiz_cd matches ..0 run function leafxup:effects/seizure
