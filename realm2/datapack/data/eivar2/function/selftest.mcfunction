tellraw @s ["",{"text":"Проверка пака eivar2","color":"gold","bold":true},{"text":"  (v1.1)","color":"gray"}]
scoreboard players set #h r2tmp 0
execute in eivar2:realm2 positioned 0 198 0 if block ~ ~ ~ minecraft:polished_deepslate run scoreboard players set #h r2tmp 1
execute if score #h r2tmp matches 1 run tellraw @s ["",{"text":"Хаб в 0 200 0: ","color":"gray"},{"text":"построен","color":"green"}]
execute if score #h r2tmp matches 0 run tellraw @s ["",{"text":"Хаб в 0 200 0: ","color":"gray"},{"text":"нет — /function eivar2:realm/hub","color":"red"}]
execute in eivar2:realm2 store result score #nb r2tmp if entity @e[tag=r2_b]
tellraw @s ["",{"text":"Боссов сейчас в реалме: ","color":"gray"},{"score":{"name":"#nb","objective":"r2tmp"}}]
execute in eivar2:realm2 store result score #nm r2tmp if entity @e[tag=r2m]
tellraw @s ["",{"text":"Мобов реалма: ","color":"gray"},{"score":{"name":"#nm","objective":"r2tmp"}}]
execute in eivar2:realm2 store result score #np r2tmp if entity @a[tag=r2_in]
tellraw @s ["",{"text":"Игроков внутри реалма: ","color":"gray"},{"score":{"name":"#np","objective":"r2tmp"}}]
execute store result score #lv r2tmp run scoreboard players get @s lvl
tellraw @s ["",{"text":"Твой уровень: ","color":"gray"},{"score":{"name":"#lv","objective":"r2tmp"}}]
tellraw @s ["",{"text":"Если хаб «построен», а босс не появился — ","color":"gray"},{"text":"зайди через /function eivar2:boss/tp/74","color":"aqua"}]
