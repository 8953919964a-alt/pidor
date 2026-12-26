scoreboard players set @s d_dement 1
scoreboard players set @s ld_dement_cd 20
title @s title {"text":"Деменция","color":"dark_red","bold":true}
title @s subtitle {"text":"предметы в инвентаре сами перемешиваются","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Деменция","color":"red","bold":true},{"text":" — предметы в инвентаре сами перемешиваются","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
