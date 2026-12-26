execute store result score #r ld_var run random value 1..4
execute if score #r ld_var matches 1 run teleport @s ~ ~ ~ ~4 ~2
execute if score #r ld_var matches 2 run teleport @s ~ ~ ~ ~-4 ~-2
execute if score #r ld_var matches 3 run teleport @s ~ ~ ~ ~3 ~-3
execute if score #r ld_var matches 4 run teleport @s ~ ~ ~ ~-3 ~3
