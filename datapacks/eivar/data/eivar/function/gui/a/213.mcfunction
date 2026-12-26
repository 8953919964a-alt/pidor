clear @s *[custom_data~{gui:1b}]
function eivar:craft/gordey_0
execute as @e[type=chest_minecart,tag=gui,distance=..8,sort=nearest,limit=1] run function eivar:gui/draw
