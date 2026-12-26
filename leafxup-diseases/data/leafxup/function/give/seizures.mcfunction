scoreboard players set @s d_seiz 1
scoreboard players set @s ld_seiz_cd 0
title @s title {"text":"Эпилепсия","color":"dark_red","bold":true}
title @s subtitle {"text":"приступы судорог от урона и сильного голода","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Эпилепсия","color":"red","bold":true},{"text":" — приступы судорог от урона и сильного голода","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
