clear @s
function eiv2:player_init
scoreboard players set @s e2_hintcd 0
scoreboard players operation @s e2_loadid = #loadn e2_state
