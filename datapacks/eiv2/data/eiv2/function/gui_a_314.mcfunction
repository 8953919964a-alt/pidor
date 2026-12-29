clear @s *[custom_data~{e2_gui:1b}]
function eiv2:shop_sell_flower_essence
execute as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..8,sort=nearest,limit=1] run function eiv2:gui_draw
