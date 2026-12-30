execute unless entity @s[hasitem={item=minecraft:amethyst_shard,components={"minecraft:custom_data":{e2_item:"shard"}},count=3..}] run tellraw @s [{"text":"Нужно 3 Осколка врат (падают с боссов).","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:amethyst_shard,components={"minecraft:custom_data":{e2_item:"shard"}},count=3..}] run return 0
execute if score #alive_raid e2_state matches 1 run tellraw @s [{"text":"Рейд-босс уже в Бездне!","color":"red"}]
execute if score #alive_raid e2_state matches 1 run return 0
clear @s minecraft:amethyst_shard 3
function eiv2:boss_spawn_raid
tellraw @s [{"text":"🌀 Врата открыты! Архаэль ждёт на Кольцевой арене (1010, 265).","color":"light_purple","bold":true}]
