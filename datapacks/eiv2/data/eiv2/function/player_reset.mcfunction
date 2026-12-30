title @s title {"text":"EIVARA II v36","color":"gold","bold":true}
tellraw @s [{"text":"EIV2 v36: пак активен. Диагностика: /trigger e2_trig set 200","color":"green"}]
clear @s
function eiv2:player_init
scoreboard players set @s e2_hintcd 0
scoreboard players operation @s e2_loadid = #loadn e2_state
