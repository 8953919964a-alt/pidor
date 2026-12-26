scoreboard players set @s d_dyslex 1
title @s title {"text":"Дислексия","color":"dark_red","bold":true}
title @s subtitle {"text":"текст почти невозможно прочитать","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Дислексия","color":"red","bold":true},{"text":" — текст почти невозможно прочитать","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
