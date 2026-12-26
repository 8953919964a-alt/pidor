execute store result score @s ld_ocd_task run random value 1..4
scoreboard players set @s ld_ocd_time 300
scoreboard players set @s ld_ocd_prog 0
execute if score @s ld_ocd_task matches 1 run function leafxup:ocd/task_jump
execute if score @s ld_ocd_task matches 2 run function leafxup:ocd/task_sneak
execute if score @s ld_ocd_task matches 3 run function leafxup:ocd/task_break
execute if score @s ld_ocd_task matches 4 run function leafxup:ocd/task_place
