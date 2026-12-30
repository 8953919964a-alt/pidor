advancement revoke @s only eiv2:npc/crafter
function eiv2:gui_open_crafter
execute if score @s e2_hintcd matches 0 run tellraw @s [{"text":"Алхимик Ремиус: ","color":"light_purple","bold":true},{"text":"кликни по окну у меня на груди.","color":"white"}]
scoreboard players set @s e2_hintcd 600
