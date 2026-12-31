function eiv2:player_gap_aura
execute store result score @s e2_sat10 run data get entity @s saturationLevel 10
execute store result score @s e2_food run data get entity @s foodLevel 1
execute store result score @s e2_ph run data get entity @s Health 10
execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig
