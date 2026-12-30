clear @s *[custom_data~{e2_gui:1b}]
scoreboard players set #arch_sel e2_state 12
execute as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..8,sort=nearest,limit=1] run function eiv2:gui_draw
