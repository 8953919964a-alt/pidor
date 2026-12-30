schedule function eiv2:loop_fast 10t replace
execute unless score #sbclear e2_state matches 1 run scoreboard objectives setdisplay sidebar
execute unless score #sbclear e2_state matches 1 run scoreboard players set #sbclear e2_state 1
gamerule naturalRegeneration false
scoreboard players add #loopn e2_state 1
scoreboard players add #hb_loop e2_state 1
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_bar
