attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.34
execute at @e[tag=horror_penny,limit=1] if entity @a[distance=28..] run function horror:monster/catchup
execute if score #finaltimer horror_var matches 1.. run scoreboard players remove #finaltimer horror_var 1
execute if score #finaltimer horror_var matches ..0 run function horror:monster/final_lightning
