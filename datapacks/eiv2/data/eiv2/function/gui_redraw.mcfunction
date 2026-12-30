function eiv2:gui_draw
execute store result storage e2:gui role int 1 run scoreboard players get @s e2_guirole
data modify storage e2:gui dirty set value 1b
