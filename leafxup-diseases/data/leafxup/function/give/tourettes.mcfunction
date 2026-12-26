scoreboard players set @s d_tour 1
scoreboard players set @s ld_tour_cd 20
title @s title {"text":"Синдром Туретта","color":"dark_red","bold":true}
title @s subtitle {"text":"камера дёргается, и вы случайно что-то говорите в чат","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Синдром Туретта","color":"red","bold":true},{"text":" — камера дёргается, и вы случайно что-то говорите в чат","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
