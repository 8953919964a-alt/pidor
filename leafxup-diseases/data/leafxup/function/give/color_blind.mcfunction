scoreboard players set @s d_color 1
title @s title {"text":"Дальтонизм","color":"dark_red","bold":true}
title @s subtitle {"text":"мир стал чёрно-белым","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Дальтонизм","color":"red","bold":true},{"text":" — мир стал чёрно-белым","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
