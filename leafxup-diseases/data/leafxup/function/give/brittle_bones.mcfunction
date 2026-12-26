scoreboard players set @s d_bone 1
scoreboard players set @s ld_fallmax 0
title @s title {"text":"Хрупкие кости","color":"dark_red","bold":true}
title @s subtitle {"text":"урон от падения удвоен","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Хрупкие кости","color":"red","bold":true},{"text":" — урон от падения удвоен","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
