execute in eivar2:realm2 run spreadplayers 0 0 12 70 under 320 false @s
tag @s add r2_in
execute in eivar2:realm2 run effect give @s minecraft:slow_falling 20 0 true
tellraw @s ["",{"text":"Осколок опускает тебя в мир. ","color":"light_purple"},{"text":"[Атлас боссов]","color":"red","click_event":{"action":"run_command","value":"function eivar2:menu/bosses"}}]
