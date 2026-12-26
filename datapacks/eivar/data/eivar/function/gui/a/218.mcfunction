clear @s *[custom_data~{gui:1b}]
function eivar:shop/merchant_2
execute as @e[type=chest_minecart,tag=gui,distance=..8,sort=nearest,limit=1] run function eivar:gui/draw
