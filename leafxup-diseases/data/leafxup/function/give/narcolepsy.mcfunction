scoreboard players set @s d_narco 1
scoreboard players set @s ld_narco_cd 30
title @s title {"text":"Нарколепсия","color":"dark_red","bold":true}
title @s subtitle {"text":"вы внезапно засыпаете посреди дня","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Нарколепсия","color":"red","bold":true},{"text":" — вы внезапно засыпаете посреди дня","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
