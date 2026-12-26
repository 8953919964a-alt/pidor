scoreboard players set @s d_scolio 1
title @s title {"text":"Сколиоз","color":"dark_red","bold":true}
title @s subtitle {"text":"экран постоянно перекошен набок","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Сколиоз","color":"red","bold":true},{"text":" — экран постоянно перекошен набок","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
