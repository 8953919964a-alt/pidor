scoreboard players set @s ld_next 0
execute if score @s d_mute matches 1 run tellraw @s {"text":"Немота: вы не можете писать команды в чат.","color":"red"}
execute unless score @s d_mute matches 1 run function leafxup:give_random_and_reset
