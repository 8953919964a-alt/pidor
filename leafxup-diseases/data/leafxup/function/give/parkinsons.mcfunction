scoreboard players set @s d_park 1
scoreboard players set @s ld_park_t 0
title @s title {"text":"Болезнь Паркинсона","color":"dark_red","bold":true}
title @s subtitle {"text":"прицел постоянно трясётся","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Болезнь Паркинсона","color":"red","bold":true},{"text":" — прицел постоянно трясётся","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
