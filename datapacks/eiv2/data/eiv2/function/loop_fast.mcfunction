schedule function eiv2:loop_fast 10t replace
scoreboard players add #loopn e2_state 1
scoreboard players add #hb_loop e2_state 1
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_bar
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_quest
