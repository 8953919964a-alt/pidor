scoreboard players set @s d_arthr 1
title @s title {"text":"Артрит","color":"dark_red","bold":true}
title @s subtitle {"text":"добыча блоков сильно замедлена","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Артрит","color":"red","bold":true},{"text":" — добыча блоков сильно замедлена","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
