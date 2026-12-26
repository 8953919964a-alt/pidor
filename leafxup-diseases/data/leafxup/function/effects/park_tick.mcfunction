scoreboard players add @s ld_park_t 1
execute if score @s ld_park_t matches 4.. run function leafxup:effects/park_jitter
execute if score @s ld_park_t matches 4.. run scoreboard players set @s ld_park_t 0
