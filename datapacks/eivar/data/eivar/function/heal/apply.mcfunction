execute store result score @s cur run data get entity @s Health 10
execute if score @s cur matches ..0 run return run scoreboard players set @s pend 0
execute store result score #m tmp run attribute @s minecraft:max_health get 10
execute if score @s cur >= #m tmp run return run scoreboard players set @s pend 0
scoreboard players operation #d tmp = @s cur
scoreboard players operation #d tmp += @s pend
scoreboard players operation #d tmp < #m tmp
scoreboard players operation #d tmp -= #m tmp
execute store result storage eivar:tmp h.d double 0.1 run scoreboard players get #d tmp
function eivar:heal/mod with storage eivar:tmp h
effect give @s instant_health 1 5 true
scoreboard players set @s pend 0
scoreboard players set @s hst 2
