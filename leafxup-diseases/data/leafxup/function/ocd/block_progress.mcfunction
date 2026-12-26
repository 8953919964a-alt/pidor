scoreboard players remove @s ld_ocd_left 1
execute if score @s ld_ocd_left matches 1.. run tellraw @s {"text":"ОКР: осталось — ","color":"gray","extra":[{"score":{"name":"@s","objective":"ld_ocd_left"},"color":"gold"}]}
execute if score @s ld_ocd_left matches ..0 run function leafxup:ocd/success
