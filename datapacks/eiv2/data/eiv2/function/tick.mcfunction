execute unless score #tick_v5 e2_state matches 1 run tellraw @a [{"text":"[EIV2] TICK OK v5","color":"green"}]
execute unless score #tick_v5 e2_state matches 1 run scoreboard players set #tick_v5 e2_state 1
scoreboard players add #gt e2_state 1
execute if score #gt e2_state matches 20.. run scoreboard players set #gt e2_state 0
execute as @a at @s run function eiv2:player_tick
function eiv2:npc_ensure
function eiv2:boss_tick_all
execute if score #gt e2_state matches 0 run function eiv2:spawner_tick
execute if score #gt e2_state matches 0 run function eiv2:gather_tick
execute if score #gt e2_state matches 0 run function eiv2:npc_tick20
