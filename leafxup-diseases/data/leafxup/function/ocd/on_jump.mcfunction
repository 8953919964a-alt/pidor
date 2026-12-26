scoreboard players operation @s ld_ocd_left -= @s ld_tmp
execute if score @s ld_ocd_left matches 1.. run tellraw @s {"text":"ОКР: осталось прыжков — ","color":"gray","extra":[{"score":{"name":"@s","objective":"ld_ocd_left"},"color":"gold"}]}
execute if score @s ld_ocd_left matches ..0 run function leafxup:ocd/success
