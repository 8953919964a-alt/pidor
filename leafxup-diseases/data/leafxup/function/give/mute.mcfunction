scoreboard players set @s d_mute 1
title @s title {"text":"Немота","color":"dark_red","bold":true}
title @s subtitle {"text":"вы не можете писать в чат и пользоваться триггерами","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Немота","color":"red","bold":true},{"text":" — вы не можете писать в чат и пользоваться триггерами","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
