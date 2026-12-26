scoreboard players set @s d_deaf 1
title @s title {"text":"Глухота","color":"dark_red","bold":true}
title @s subtitle {"text":"вы больше ничего не слышите","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Глухота","color":"red","bold":true},{"text":" — вы больше ничего не слышите","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
