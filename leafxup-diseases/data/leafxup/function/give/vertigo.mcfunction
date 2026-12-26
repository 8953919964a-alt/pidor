scoreboard players set @s d_vert 1
scoreboard players set @s ld_vert_cd 10
title @s title {"text":"Головокружение","color":"dark_red","bold":true}
title @s subtitle {"text":"мир внезапно начинает крениться и вращаться","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Головокружение","color":"red","bold":true},{"text":" — мир внезапно начинает крениться и вращаться","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
