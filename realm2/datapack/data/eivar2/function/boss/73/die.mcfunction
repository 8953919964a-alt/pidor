bossbar set eivar2:b73 visible false
execute at @e[tag=r2bc73] run function eivar2:boss/73/reward
execute at @e[tag=r2bc73] run tellraw @a ["",{"text":"Пепельный Тиран повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc73]
scoreboard players set #b73 r2state 0
