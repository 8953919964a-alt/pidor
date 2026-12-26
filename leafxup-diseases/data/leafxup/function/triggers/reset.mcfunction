scoreboard players set @s ld_reset 0
execute if score @s d_mute matches 1 run tellraw @s {"text":"Немота: вы не можете писать команды в чат.","color":"red"}
execute unless score @s d_mute matches 1 run function leafxup:reset_all
