scoreboard players set @s d_klepto 1
scoreboard players set @s ld_klepto_cd 0
title @s title {"text":"Клептомания","color":"dark_red","bold":true}
title @s subtitle {"text":"вы не можете выбрасывать предметы","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Клептомания","color":"red","bold":true},{"text":" — вы не можете выбрасывать предметы","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
