tag @s remove r2_in
execute in minecraft:overworld run tp @s 0 100 136
tellraw @s ["",{"text":"Ты возвращаешься в Эйвар.","color":"gray"}]
function eivar2:realm/key_item
