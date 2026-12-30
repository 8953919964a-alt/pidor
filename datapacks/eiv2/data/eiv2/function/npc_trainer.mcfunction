advancement revoke @s only eiv2:npc/trainer
function eiv2:gui_open_trainer
execute if score @s e2_hintcd matches 0 run tellraw @s [{"text":"Наставник Олаф: ","color":"green","bold":true},{"text":"кликни по окну у меня на груди и выбери класс.","color":"white"}]
scoreboard players set @s e2_hintcd 600
