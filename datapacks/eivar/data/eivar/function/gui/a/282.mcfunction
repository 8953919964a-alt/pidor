clear @s *[custom_data~{gui:1b}]
function eivar:gui/done8
execute as @e[type=chest_minecart,tag=gui,distance=..8,sort=nearest,limit=1] run function eivar:gui/draw
