scoreboard players set @s d_asthma 1
scoreboard players set @s ld_breath 10
scoreboard players set @s ld_sprintsec 0
title @s title {"text":"Астма","color":"dark_red","bold":true}
title @s subtitle {"text":"долгий непрерывный спринт вызывает приступ удушья","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Астма","color":"red","bold":true},{"text":" — долгий непрерывный спринт вызывает приступ удушья","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
