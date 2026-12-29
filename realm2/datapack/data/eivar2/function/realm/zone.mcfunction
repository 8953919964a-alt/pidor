execute store result score #x r2tmp run data get entity @s Pos[0] 1
execute store result score #z r2tmp run data get entity @s Pos[2] 1
execute if score #x r2tmp matches ..-1 run scoreboard players operation #x r2tmp *= #-1 r2c
execute if score #z r2tmp matches ..-1 run scoreboard players operation #z r2tmp *= #-1 r2c
execute store result score #m r2tmp run scoreboard players get #x r2tmp
execute if score #z r2tmp > #m r2tmp run scoreboard players operation #m r2tmp = #z r2tmp
tag @s remove r2_zone_1
tag @s remove r2_zone_2
tag @s remove r2_zone_3
tag @s remove r2_zone_4
tag @s remove r2_zone_5
execute if score #m r2tmp matches ..300 run tag @s add r2_zone_1
execute if score #m r2tmp matches 301..600 run tag @s add r2_zone_2
execute if score #m r2tmp matches 601..900 run tag @s add r2_zone_3
execute if score #m r2tmp matches 901..1200 run tag @s add r2_zone_4
execute if score #m r2tmp matches 1201.. run tag @s add r2_zone_5
