scoreboard players set @s d_leg 1
title @s title {"text":"Ампутация ноги","color":"dark_red","bold":true}
title @s subtitle {"text":"ходить почти невозможно — только прыжками","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Ампутация ноги","color":"red","bold":true},{"text":" — ходить почти невозможно — только прыжками","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
