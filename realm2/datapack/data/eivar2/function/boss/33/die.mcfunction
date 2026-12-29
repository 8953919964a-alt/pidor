bossbar set eivar2:b33 visible false
execute at @e[tag=r2bc33] run function eivar2:boss/33/reward
execute at @e[tag=r2bc33] run tellraw @a ["",{"text":"Мшистый Древень повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc33]
scoreboard players set #b33 r2state 0
