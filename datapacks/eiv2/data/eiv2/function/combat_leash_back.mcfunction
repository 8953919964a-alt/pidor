execute as @s run function eiv2:combat_leash_home
execute store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
scoreboard players set @s e2_lasthp -1
