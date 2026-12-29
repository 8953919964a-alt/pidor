bossbar set eivar2:b86 visible false
execute at @e[tag=r2bc86] run function eivar2:boss/86/reward
execute at @e[tag=r2bc86] run tellraw @a ["",{"text":"Багровый Эхо Эйвара повержен!","color":"gold","bold":true}]
kill @e[tag=r2bc86]
scoreboard players set #b86 r2state 0
