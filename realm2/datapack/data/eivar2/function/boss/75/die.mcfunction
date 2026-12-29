bossbar set eivar2:b75 visible false
execute at @e[tag=r2bc75] run function eivar2:boss/75/reward
execute at @e[tag=r2bc75] run tellraw @a ["",{"text":"Бездонный Голос Бездны повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc75]
scoreboard players set #b75 r2state 0
