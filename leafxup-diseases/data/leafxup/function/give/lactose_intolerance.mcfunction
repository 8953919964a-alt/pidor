scoreboard players set @s d_lact 1
title @s title {"text":"Непереносимость лактозы","color":"dark_red","bold":true}
title @s subtitle {"text":"молоко мгновенно убивает вас","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Непереносимость лактозы","color":"red","bold":true},{"text":" — молоко мгновенно убивает вас","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
