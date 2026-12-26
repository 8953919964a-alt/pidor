scoreboard players set @s d_insom 1
title @s title {"text":"Бессонница","color":"dark_red","bold":true}
title @s subtitle {"text":"вы не можете спать в кровати","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Бессонница","color":"red","bold":true},{"text":" — вы не можете спать в кровати","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
