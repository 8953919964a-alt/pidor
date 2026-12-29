execute in eivar2:realm2 run tp @s 0 201 3 180 0
function eivar2:realm/hub
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 10 0 true
tellraw @s ["",{"text":"Ты входишь в Реалм II. Осколки Эйвара дрожат.","color":"light_purple"}]
function eivar2:realm/give_book
function eivar2:realm/key_item
function eivar2:realm/hub_links
