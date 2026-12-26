execute unless score @s horror_joined matches 1 run function horror:init_player
execute if score @s horror_reset matches 1.. run function horror:reset
scoreboard players enable @s horror_reset
execute store result score @s hpx run data get entity @s Pos[0] 1
execute store result score @s hpy run data get entity @s Pos[1] 1
execute store result score @s hpz run data get entity @s Pos[2] 1
execute if score @s horror_deaths > @s horror_lastdeath run function horror:on_death
scoreboard players operation @s horror_lastdeath = @s horror_deaths
execute if score #chapter horror_var matches 0 run function horror:ch0/check
execute if score #chapter horror_var matches 1 run function horror:ch1/check
execute if score #chapter horror_var matches 2 run function horror:ch2/check
execute if score #chapter horror_var matches 3 run function horror:ch3/check
execute if score #chapter horror_var matches 4 run function horror:ch4/check
function horror:pages/check
scoreboard players add @s horror_enter 1
execute if score @s horror_enter matches 100 run function horror:countdown/warn
execute if score @s horror_enter matches 140 run function horror:countdown/n3
execute if score @s horror_enter matches 160 run function horror:countdown/n2
execute if score @s horror_enter matches 180 run function horror:countdown/n1
execute if score @s horror_enter matches 200 run function horror:intro/join_scare
scoreboard players add @s horror_sec 1
execute if score @s horror_sec matches 20.. run function horror:actionbar
