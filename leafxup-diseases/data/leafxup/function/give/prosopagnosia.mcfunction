scoreboard players set @s d_prosop 1
title @s title {"text":"Прозопагнозия","color":"dark_red","bold":true}
title @s subtitle {"text":"все мобы выглядят одинаково","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Прозопагнозия","color":"red","bold":true},{"text":" — все мобы выглядят одинаково","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
