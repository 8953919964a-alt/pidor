advancement revoke @s only eiv2:npc/smith
function eiv2:gui_open_smith
execute if score @s e2_hintcd matches 0 run tellraw @s [{"text":"Кузнец Дурин: ","color":"red","bold":true},{"text":"кликни по окну у меня на груди.","color":"white"}]
scoreboard players set @s e2_hintcd 600
