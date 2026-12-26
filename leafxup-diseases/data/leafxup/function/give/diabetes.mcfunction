scoreboard players set @s d_diab 1
title @s title {"text":"Диабет","color":"dark_red","bold":true}
title @s subtitle {"text":"сладкая еда наносит урон","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Диабет","color":"red","bold":true},{"text":" — сладкая еда наносит урон","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
