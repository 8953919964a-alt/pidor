execute in eivar2:realm2 run tp @s 0 201 3 180 0
function eivar2:realm/hub
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 6 0 true
tellraw @s ["",{"text":"Осколок Реалма подхватил тебя и вернул в Хаб.","color":"light_purple"}]
