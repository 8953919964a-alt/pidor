execute if score #mtimer horror_var matches 1.. run scoreboard players remove #mtimer horror_var 1
execute if score #ambtimer horror_var matches 1.. run scoreboard players remove #ambtimer horror_var 1
execute if score #chapter horror_var matches 2..4 if score #ambtimer horror_var matches ..0 run function horror:scare/mini
execute if score #ambtimer horror_var matches ..0 run function horror:monster/amb_reset
execute at @e[tag=hhide] if entity @a[distance=..3] run function horror:monster/hidden
execute if score #mstate horror_var matches 1 if score #mtimer horror_var matches ..0 run function horror:monster/start_chase
execute if score #mstate horror_var matches 0 if score #chapter horror_var matches 3..3 if score #mtimer horror_var matches ..0 run function horror:monster/approach
execute if score #mstate horror_var matches 2 run function horror:monster/chase_tick
execute if score #mstate horror_var matches 4 run function horror:monster/final_tick
