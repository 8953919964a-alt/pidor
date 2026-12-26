clear @s *[custom_data~{gui:1b}]
execute as @e[type=chest_minecart,tag=g_drops,distance=..8,limit=1] run scoreboard players set @s gtab 4
execute as @e[type=chest_minecart,tag=g_drops,distance=..8,limit=1] run function eivar:gui/draw
