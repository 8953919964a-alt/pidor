bossbar set eivar2:b34 visible false
execute at @e[tag=r2bc34] run function eivar2:boss/34/reward
execute at @e[tag=r2bc34] run tellraw @a ["",{"text":"Мшистый Ловчий повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc34]
scoreboard players set #b34 r2state 0
