bossbar set eivar2:b53 visible false
execute at @e[tag=r2bc53] run function eivar2:boss/53/reward
execute at @e[tag=r2bc53] run tellraw @a ["",{"text":"Кварцевый Титан повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc53]
scoreboard players set #b53 r2state 0
