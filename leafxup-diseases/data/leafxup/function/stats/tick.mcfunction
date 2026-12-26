execute store result score @s ld_tmp run data get entity @s FallDistance 10
execute if score @s ld_tmp matches 1.. if score @s ld_tmp > @s ld_fallmax ld_var run scoreboard players operation @s ld_fallmax = @s ld_tmp
scoreboard players operation @s ld_tmp = @s ld_health
scoreboard players operation @s ld_tmp -= @s ld_prevhp
execute if score @s ld_tmp matches ..-1 run function leafxup:events/on_damage
scoreboard players operation @s ld_prevhp = @s ld_health
scoreboard players operation @s ld_tmp = @s ld_jump_stat
scoreboard players operation @s ld_tmp -= @s ld_jump_prev
scoreboard players operation @s ld_jump_prev = @s ld_jump_stat
execute if score @s ld_tmp matches 1.. if score @s ld_ocd_task matches 1 run function leafxup:ocd/on_jump
scoreboard players operation @s ld_tmp = @s ld_sneak_stat
scoreboard players operation @s ld_tmp -= @s ld_sneak_prev
scoreboard players operation @s ld_sneak_prev = @s ld_sneak_stat
execute if score @s ld_tmp matches 1.. if score @s ld_ocd_task matches 2 run function leafxup:ocd/on_sneak
scoreboard players operation @s ld_tmp = @s ld_sprint_stat
scoreboard players operation @s ld_tmp -= @s ld_sprint_prev
scoreboard players operation @s ld_sprint_prev = @s ld_sprint_stat
execute if score @s ld_tmp matches 1.. run scoreboard players operation @s ld_sprintsec += @s ld_tmp
