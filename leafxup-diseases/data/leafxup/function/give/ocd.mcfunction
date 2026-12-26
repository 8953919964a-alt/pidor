scoreboard players set @s d_ocd 1
scoreboard players set @s ld_ocd_task 0
scoreboard players set @s ld_ocd_cd 200
title @s title {"text":"ОКР","color":"dark_red","bold":true}
title @s subtitle {"text":"выполняйте навязчивые задания вовремя, иначе будет больно","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"ОКР","color":"red","bold":true},{"text":" — выполняйте навязчивые задания вовремя, иначе будет больно","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
