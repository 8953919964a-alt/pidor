scoreboard players set @s e2_guirole 5
execute store result storage e2:gui.role int 1 run scoreboard players get @s e2_guirole
function eiv2:gui_draw_crafter
data modify storage e2:gui dirty set value 1b
playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.6 1.1
