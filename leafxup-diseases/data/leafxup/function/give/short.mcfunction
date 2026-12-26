scoreboard players set @s d_short 1
attribute @s minecraft:scale modifier add leafxup:short -0.35 add_value
attribute @s minecraft:entity_interaction_range modifier add leafxup:short -1 add_value
attribute @s minecraft:block_interaction_range modifier add leafxup:short -1.5 add_value
title @s title {"text":"Карликовость","color":"dark_red","bold":true}
title @s subtitle {"text":"рост на полблока меньше, радиус взаимодействия уменьшен","color":"red"}
tellraw @s {"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{"text":"Карликовость","color":"red","bold":true},{"text":" — рост на полблока меньше, радиус взаимодействия уменьшен","color":"gray","bold":false}]}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
