advancement revoke @s only eiv2:npc/archivist
function eiv2:gui_open_archivist
execute if score @s e2_hintcd matches 0 run tellraw @s [{"text":"Архивариус Таль: ","color":"yellow","bold":true},{"text":"кликни по окну у меня на груди — покажу базу мобов и боссов.","color":"white"}]
scoreboard players set @s e2_hintcd 600
