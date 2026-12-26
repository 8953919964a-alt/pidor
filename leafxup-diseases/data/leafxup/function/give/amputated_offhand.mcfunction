scoreboard players set @s d_off 1
item replace entity @s weapon.offhand with air
title @s title {"text":"Ампутация второй руки","color":"dark_red","bold":true}
title @s subtitle {"text":"второй руки нет: всё во второй руке сразу пропадает","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Ампутация второй руки","color":"red","bold":true},{"text":" — второй руки нет: всё во второй руке сразу пропадает","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
