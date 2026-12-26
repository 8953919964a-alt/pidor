scoreboard players set @s d_schiz 1
scoreboard players set @s ld_schiz_cd 3
title @s title {"text":"Шизофрения","color":"dark_red","bold":true}
title @s subtitle {"text":"галлюцинации: фантомные звуки и сообщения","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Шизофрения","color":"red","bold":true},{"text":" — галлюцинации: фантомные звуки и сообщения","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
