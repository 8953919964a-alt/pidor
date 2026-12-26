scoreboard players set @s d_pollen 1
scoreboard players set @s ld_pollen_cd 0
title @s title {"text":"Аллергия на пыльцу","color":"dark_red","bold":true}
title @s subtitle {"text":"цветы рядом вызывают отравление","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Аллергия на пыльцу","color":"red","bold":true},{"text":" — цветы рядом вызывают отравление","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
