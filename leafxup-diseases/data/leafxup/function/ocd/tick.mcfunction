execute if score @s ld_ocd_task matches 1.. run scoreboard players remove @s ld_ocd_time 1
execute if score @s ld_ocd_task matches 1.. if score @s ld_ocd_time matches ..0 run function leafxup:ocd/fail
execute if score @s ld_ocd_task matches 0 if score @s ld_ocd_cd matches 1.. run scoreboard players remove @s ld_ocd_cd 1
execute if score @s ld_ocd_task matches 0 if score @s ld_ocd_cd matches ..0 run function leafxup:ocd/assign
