advancement revoke @s only eiv2:npc/elder
function eiv2:gui_open_elder
execute if score @s e2_hintcd matches 0 run tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"кликни по окну у меня на груди — там задания.","color":"white"}]
scoreboard players set @s e2_hintcd 600
