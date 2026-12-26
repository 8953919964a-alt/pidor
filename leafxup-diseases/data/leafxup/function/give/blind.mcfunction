scoreboard players set @s d_blind 1
title @s title {"text":"Слепота","color":"dark_red","bold":true}
title @s subtitle {"text":"вы почти ничего не видите: виден только ближайший блок","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Слепота","color":"red","bold":true},{"text":" — вы почти ничего не видите: виден только ближайший блок","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
