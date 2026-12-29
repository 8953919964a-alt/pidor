scoreboard players add #gt e2_state 1
execute if score #gt e2_state matches 20.. run scoreboard players set #gt e2_state 0
execute as @a at @s run function eiv2:player/tick
function eiv2:npc/ensure
function eiv2:boss/tick_all
execute if score #gt e2_state matches 0 run function eiv2:spawner/tick
execute if score #gt e2_state matches 0 run function eiv2:gather/tick
execute if score #gt e2_state matches 0 run function eiv2:npc/tick20
