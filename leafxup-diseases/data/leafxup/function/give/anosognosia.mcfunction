scoreboard players set @s d_anos 1
title @s title {"text":"Анозогнозия","color":"dark_red","bold":true}
title @s subtitle {"text":"вы больше не видите список своих болезней","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Анозогнозия","color":"red","bold":true},{"text":" — вы больше не видите список своих болезней","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
