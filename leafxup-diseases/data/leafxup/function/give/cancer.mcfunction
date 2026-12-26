scoreboard players set @s d_canc 1
scoreboard players set @s ld_cancer_stage 0
scoreboard players set @s ld_cancer_t 0
title @s title {"text":"Рак","color":"dark_red","bold":true}
title @s subtitle {"text":"максимальное здоровье медленно уменьшается","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Рак","color":"red","bold":true},{"text":" — максимальное здоровье медленно уменьшается","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
