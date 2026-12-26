execute if entity @s[gamemode=creative] run tag @s add reldo
execute if entity @s[name=maximm] run tag @s add reldo
execute if entity @s[name=maximm1] run tag @s add reldo
execute if entity @s[name=iBaxa] run tag @s add reldo
execute unless entity @s[tag=reldo] run return run tellraw @s ["",{"text":"Обновление датапака доступно только владельцу сервера.","color":"red","italic":false}]
tag @s remove reldo
tellraw @s ["",{"text":"🔄 Обновляю датапак (аналогично /reload)...","color":"yellow","italic":false}]
data modify storage eivar:pty reload_pending set value 1b
reload
