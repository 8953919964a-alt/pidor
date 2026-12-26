scoreboard players set @s d_adhd 1
scoreboard players set @s ld_adhd_cd 15
title @s title {"text":"СДВГ","color":"dark_red","bold":true}
title @s subtitle {"text":"выбранный слот хотбара сам переключается","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"СДВГ","color":"red","bold":true},{"text":" — выбранный слот хотбара сам переключается","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
