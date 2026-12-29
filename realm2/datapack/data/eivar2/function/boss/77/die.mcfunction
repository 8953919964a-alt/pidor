bossbar set eivar2:b77 visible false
execute at @e[tag=r2bc77] run function eivar2:boss/77/reward
execute at @e[tag=r2bc77] run tellraw @a ["",{"text":"Бездонный Жнец Осколков повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc77]
scoreboard players set #b77 r2state 0
